package com.termux.app.ux;

import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/**
 * Line-preserving model of a .ovpn profile.
 *
 * <p>The editor works on this instead of regenerating the file from scratch: only the directives
 * the UI actually maps are rewritten, everything else (comments, unknown options,
 * {@code <connection>} blocks, ordering) survives verbatim. That matters because servers ship
 * hand-tuned profiles and silently dropping an option means the tunnel behaves differently.
 *
 * <p>Directives inside inline blocks ({@code <ca>}, {@code <cert>}, {@code <key>}, ...) are never
 * touched by {@link #set}/{@link #remove}; blocks are handled through {@link #getBlock} /
 * {@link #setBlock}.
 */
public final class UxOvpnDoc {

    private static final class Parsed {
        String name;      // lower-case directive name, null when not a directive
        String[] args;
        boolean inBlock;
        String blockTag;  // lower-case tag when this line opens a block
    }

    private final List<String> lines = new ArrayList<>();
    private final List<Parsed> meta = new ArrayList<>();

    private UxOvpnDoc() {
    }

    public static UxOvpnDoc load(String text) {
        UxOvpnDoc doc = new UxOvpnDoc();
        String src = text == null ? "" : text;
        String openTag = "";
        for (String raw : src.split("\r?\n", -1)) {
            doc.lines.add(raw);
            doc.meta.add(parseLine(raw, openTag));
            Parsed p = doc.meta.get(doc.meta.size() - 1);
            if (p.inBlock) {
                if (p.blockTag != null) {
                    openTag = p.blockTag;          // opening <tag>
                } else if (isBlockEnd(raw)) {
                    openTag = "";                  // closing </tag>
                }
            }
        }
        // A trailing empty line from split() is harmless but keeps toText() from growing.
        while (!doc.lines.isEmpty() && doc.lines.get(doc.lines.size() - 1).trim().isEmpty()
                && doc.lines.size() > 1 && doc.meta.get(doc.meta.size() - 1).name == null
                && !doc.meta.get(doc.meta.size() - 1).inBlock) {
            doc.lines.remove(doc.lines.size() - 1);
            doc.meta.remove(doc.meta.size() - 1);
        }
        return doc;
    }

    private static boolean isBlockEnd(String raw) {
        String t = raw.trim();
        return t.startsWith("</") && t.endsWith(">");
    }

    private static Parsed parseLine(String raw, String openTag) {
        Parsed p = new Parsed();
        String t = raw.trim();
        if (!openTag.isEmpty()) {
            p.inBlock = true;
            if (isBlockEnd(t)) {
                p.blockTag = null;
            }
            return p;
        }
        if (t.startsWith("<") && t.endsWith(">") && t.length() > 2) {
            p.inBlock = true;
            p.blockTag = t.substring(1, t.length() - 1).trim().toLowerCase(Locale.ROOT);
            return p;
        }
        if (t.isEmpty() || t.startsWith("#") || t.startsWith(";")) {
            return p;
        }
        String[] parts = t.split("\\s+");
        p.name = parts[0].toLowerCase(Locale.ROOT);
        p.args = new String[parts.length - 1];
        System.arraycopy(parts, 1, p.args, 0, parts.length - 1);
        return p;
    }

    // ------------------------------------------------------------------ read

    /** First argument of the first matching directive, or "" when absent. */
    public String get(String name) {
        String[] a = getArgs(name);
        return a.length > 0 ? a[0] : "";
    }

    public String[] getArgs(String name) {
        for (int i = 0; i < meta.size(); i++) {
            Parsed p = meta.get(i);
            if (p.name != null && p.name.equalsIgnoreCase(name)) {
                return p.args;
            }
        }
        return new String[0];
    }

    /**
     * True when the option is present, either as a directive or as an inline block of the same
     * name. Both forms are equivalent to OpenVPN ({@code <tls-crypt>...</tls-crypt>} == option
     * {@code tls-crypt}), and the editor relies on this to decide whether TLS auth is configured.
     */
    public boolean has(String name) {
        for (Parsed p : meta) {
            if (p.name != null && p.name.equalsIgnoreCase(name)) {
                return true;
            }
            if (p.inBlock && p.blockTag != null && p.blockTag.equalsIgnoreCase(name)) {
                return true;
            }
        }
        return false;
    }

    /** First argument of the first {@code dhcp-option} whose subtype matches (e.g. DNS). */
    public List<String> getDhcp(String subtype) {
        List<String> out = new ArrayList<>();
        for (Parsed p : meta) {
            if (p.name != null && "dhcp-option".equals(p.name) && p.args.length >= 2
                    && p.args[0].equalsIgnoreCase(subtype)) {
                out.add(p.args[1]);
            }
        }
        return out;
    }

    /** All arguments of every matching directive, in file order. */
    public List<String[]> getAll(String name) {
        List<String[]> out = new ArrayList<>();
        for (Parsed p : meta) {
            if (p.name != null && p.name.equalsIgnoreCase(name)) {
                out.add(p.args);
            }
        }
        return out;
    }

    /** Body of {@code <tag>...</tag>} without the delimiters; "" when absent. */
    public String getBlock(String tag) {
        String want = tag.toLowerCase(Locale.ROOT);
        boolean inside = false;
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < lines.size(); i++) {
            Parsed p = meta.get(i);
            String t = lines.get(i).trim();
            if (!inside) {
                if (p.inBlock && want.equals(p.blockTag)) {
                    inside = true;
                }
            } else {
                if (isBlockEnd(t)) {
                    return sb.toString();
                }
                sb.append(lines.get(i)).append('\n');
            }
        }
        return inside ? sb.toString() : "";
    }

    // ----------------------------------------------------------------- write

    /** Replace the first occurrence, drop duplicates; append near the top when absent. */
    public void set(String name, String value) {
        String line = value == null || value.trim().isEmpty()
                ? name
                : name + " " + value.trim();
        setLines(name, null, java.util.Collections.singletonList(line));
    }

    /** Append the flag form of a directive when {@code on}, remove every occurrence otherwise. */
    public void setFlag(String name, boolean on, String value) {
        if (!on) {
            remove(name);
            return;
        }
        set(name, value);
    }

    /** Replace every occurrence of a multi-value directive. */
    public void setAll(String name, List<String> values) {
        List<String> out = new ArrayList<>();
        if (values != null) {
            for (String v : values) {
                if (v != null && !v.trim().isEmpty()) {
                    out.add(name + " " + v.trim());
                }
            }
        }
        setLines(name, null, out);
    }

    /** Replace every {@code dhcp-option <subtype> value} line (DNS, DOMAIN, ...). */
    public void setDhcp(String subtype, List<String> values) {
        List<String> out = new ArrayList<>();
        if (values != null) {
            for (String v : values) {
                if (v != null && !v.trim().isEmpty()) {
                    out.add("dhcp-option " + subtype + " " + v.trim());
                }
            }
        }
        int firstAt = -1;
        for (int i = meta.size() - 1; i >= 0; i--) {
            Parsed p = meta.get(i);
            if (p.name != null && "dhcp-option".equals(p.name) && p.args.length >= 1
                    && p.args[0].equalsIgnoreCase(subtype)) {
                firstAt = i;
                lines.remove(i);
                meta.remove(i);
            }
        }
        if (firstAt < 0) {
            firstAt = insertionPoint();
        }
        for (int k = 0; k < out.size(); k++) {
            int at = Math.min(firstAt + k, lines.size());
            lines.add(at, out.get(k));
            meta.add(at, parseLine(out.get(k), ""));
        }
    }

    public void remove(String name) {
        setLines(name, null, new ArrayList<String>());
    }

    /**
     * Core mutator: removes every directive line matching (name, subtype) and splices
     * {@code replacement} at the position of the first match, or before the first inline block
     * when the directive is new.
     */
    private void setLines(String name, String subtype, List<String> replacement) {
        int firstAt = -1;
        for (int i = meta.size() - 1; i >= 0; i--) {
            Parsed p = meta.get(i);
            if (p.name != null && p.name.equalsIgnoreCase(name)
                    && (subtype == null || (p.args.length > 0 && p.args[0].equalsIgnoreCase(subtype)))) {
                firstAt = i;
                lines.remove(i);
                meta.remove(i);
            }
        }
        if (firstAt < 0) {
            firstAt = insertionPoint();
        }
        for (int k = 0; k < replacement.size(); k++) {
            String line = replacement.get(k);
            int at = Math.min(firstAt + k, lines.size());
            lines.add(at, line);
            meta.add(at, parseLine(line, ""));
        }
    }

    /** First line that opens an inline block; new directives go just above it. */
    private int insertionPoint() {
        for (int i = 0; i < lines.size(); i++) {
            Parsed p = meta.get(i);
            if (p.inBlock && p.blockTag != null) {
                return i;
            }
        }
        return lines.size();
    }

    /**
     * Replace or create an inline block. {@code body} empty removes the block and its directive.
     */
    public void setBlock(String tag, String body) {
        String want = tag.toLowerCase(Locale.ROOT);
        // Replace in place when the block already exists: removing and re-inserting would move it
        // to the top of the block section and silently reorder ca/cert/key/tls-crypt.
        int existing = findBlockStart(want);
        int at;
        if (existing >= 0) {
            int end = findBlockEnd(existing);
            for (int i = end; i >= existing; i--) {
                lines.remove(i);
                meta.remove(i);
            }
            at = existing;
        } else {
            at = insertionPoint();
        }
        if (body == null || body.trim().isEmpty()) {
            return;
        }
        String clean = body.replace("\r\n", "\n").trim();
        List<String> add = new ArrayList<>();
        add.add("<" + want + ">");
        for (String l : clean.split("\n")) {
            add.add(l);
        }
        add.add("</" + want + ">");
        for (int k = 0; k < add.size(); k++) {
            lines.add(at + k, add.get(k));
            meta.add(at + k, parseLine(add.get(k), k == 0 ? "" : want));
        }
    }

    private int findBlockStart(String tag) {
        for (int i = 0; i < lines.size(); i++) {
            Parsed p = meta.get(i);
            if (p.inBlock && tag.equals(p.blockTag)) {
                return i;
            }
        }
        return -1;
    }

    private int findBlockEnd(int start) {
        for (int i = start + 1; i < lines.size(); i++) {
            if (isBlockEnd(lines.get(i).trim())) {
                return i;
            }
        }
        return start;
    }

    public boolean isEmpty() {
        for (Parsed p : meta) {
            if (p.name != null) {
                return false;
            }
        }
        return true;
    }

    public String toText() {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < lines.size(); i++) {
            sb.append(lines.get(i));
            if (i < lines.size() - 1) {
                sb.append('\n');
            }
        }
        String out = sb.toString().trim();
        return out.isEmpty() ? "" : out + "\n";
    }
}
