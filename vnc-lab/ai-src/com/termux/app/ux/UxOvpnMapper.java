package com.termux.app.ux;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/**
 * Pure mapping between editor field values and a {@link UxOvpnDoc}.
 *
 * <p>Deliberately free of Android types so the whole save path can be unit-tested on a plain JVM
 * (see {@code tests/run.sh}). Every directive the UI exposes is written here and nowhere else.
 *
 * <p>Conventions: a field value of {@code ""} means "not set" and removes the directive; choice
 * values {@code "1"/"0"} model toggles.
 */
public final class UxOvpnMapper {

    private UxOvpnMapper() {
    }

    public static void applyFields(UxOvpnDoc doc, Map<String, String> vals,
                                   Map<String, String> chs) {
        // basic
        setOrRemove(doc, "dev", pick(chs, "dev"));
        setOrRemove(doc, "compat-mode", pick(chs, "compat"));

        // servers
        doc.setAll("remote", lines(vals, "remotes"));
        setOrRemove(doc, "proto", pick(chs, "proto"));
        String proxyType = pick(chs, "proxyType");
        doc.remove("http-proxy");
        doc.remove("socks-proxy");
        String proxyAddr = pick(vals, "proxyAddr");
        if ("http".equals(proxyType) && !proxyAddr.isEmpty()) {
            doc.set("http-proxy", proxyAddr);
        } else if ("socks".equals(proxyType) && !proxyAddr.isEmpty()) {
            doc.set("socks-proxy", proxyAddr);
        }
        setOrRemove(doc, "connect-timeout", pick(vals, "connTimeout"));
        setOrRemove(doc, "server-poll-timeout", pick(vals, "pollTimeout"));
        setOrRemove(doc, "connect-retry-max", pick(vals, "retryMax"));
        setOrRemove(doc, "resolv-retry", pick(vals, "resolvRetry"));

        // ip / dns
        setOrRemove(doc, "ifconfig", pick(vals, "ifconfig"));
        doc.setDhcp("DNS", splitList(pick(vals, "dnsList")));
        doc.setDhcp("DOMAIN", splitList(pick(vals, "domainList")));
        setPullFilterDns(doc, on(chs, "ignorePushedDns"));

        // routing
        setFlagValue(doc, "redirect-gateway", on(chs, "redirectGw"), "def1");
        if (on(chs, "routeNopull")) {
            doc.set("route-nopull", null);
        } else {
            doc.remove("route-nopull");
        }
        doc.setAll("route", lines(vals, "routes"));
        setOrRemove(doc, "route-metric", pick(vals, "routeMetric"));
        setOrRemove(doc, "topology", pick(chs, "topology"));

        // auth / encryption
        doc.setBlock("ca", pick(vals, "ca"));
        doc.setBlock("cert", pick(vals, "cert"));
        doc.setBlock("key", pick(vals, "key"));
        if (on(chs, "authUserPass")) {
            doc.set("auth-user-pass", null);
        } else {
            doc.remove("auth-user-pass");
        }
        if (on(chs, "authNocache")) {
            doc.set("auth-nocache", null);
        } else {
            doc.remove("auth-nocache");
        }
        String tlsMode = pick(chs, "tlsMode");
        doc.setBlock("tls-auth", "tls-auth".equals(tlsMode) ? pick(vals, "tlsKey") : "");
        doc.setBlock("tls-crypt", "tls-crypt".equals(tlsMode) ? pick(vals, "tlsKey") : "");
        setOrRemove(doc, "key-direction", pick(chs, "keyDir"));
        setOrRemove(doc, "data-ciphers", pick(vals, "dataCiphers"));
        setOrRemove(doc, "data-ciphers-fallback", pick(vals, "cipherFallback"));
        setOrRemove(doc, "auth", pick(vals, "authAlg"));
        setOrRemove(doc, "tls-version-min", pick(vals, "tlsMin"));
        if (on(chs, "remoteCertTls")) {
            doc.set("remote-cert-tls", "server");
        } else {
            doc.remove("remote-cert-tls");
        }
        setOrRemove(doc, "verify-x509-name", pick(vals, "verifyName"));

        // advanced
        setFlagOnly(doc, "persist-tun", on(chs, "persistTun"));
        setFlagOnly(doc, "persist-key", on(chs, "persistKey"));
        setFlagOnly(doc, "nobind", on(chs, "nobind"));
        setFlagOnly(doc, "float", on(chs, "floatOpt"));
        setFlagOnly(doc, "remote-random", on(chs, "remoteRandom"));
        setOrRemove(doc, "tun-mtu", pick(vals, "tunMtu"));
        setOrRemove(doc, "mssfix", pick(vals, "mssfix"));
        setOrRemove(doc, "fragment", pick(vals, "fragment"));
        applyCompress(doc, pick(chs, "compress"));
        setOrRemove(doc, "keepalive", pick(vals, "keepalive"));
        setOrRemove(doc, "reneg-sec", pick(vals, "renegSec"));
        setOrRemove(doc, "verb", pick(vals, "verb"));
    }

    // ------------------------------------------------------------------ helpers

    private static String pick(Map<String, String> m, String key) {
        String v = m == null ? null : m.get(key);
        return v == null ? "" : v;
    }

    private static boolean on(Map<String, String> m, String key) {
        return "1".equals(pick(m, key));
    }

    private static List<String> lines(Map<String, String> m, String key) {
        List<String> out = new ArrayList<>();
        String raw = pick(m, key);
        if (raw.isEmpty()) {
            return out;
        }
        for (String l : raw.split("\n")) {
            if (!l.trim().isEmpty()) {
                out.add(l.trim());
            }
        }
        return out;
    }

    static List<String> splitList(String raw) {
        List<String> out = new ArrayList<>();
        if (raw == null || raw.trim().isEmpty()) {
            return out;
        }
        for (String p : raw.split("[,，\\s]+")) {
            if (!p.trim().isEmpty()) {
                out.add(p.trim());
            }
        }
        return out;
    }

    private static void setOrRemove(UxOvpnDoc doc, String name, String value) {
        if (value == null || value.trim().isEmpty()) {
            doc.remove(name);
        } else {
            doc.set(name, value);
        }
    }

    private static void setFlagOnly(UxOvpnDoc doc, String name, boolean on) {
        if (on) {
            doc.set(name, null);
        } else {
            doc.remove(name);
        }
    }

    private static void setFlagValue(UxOvpnDoc doc, String name, boolean on, String value) {
        if (on) {
            doc.set(name, value);
        } else {
            doc.remove(name);
        }
    }

    private static void setPullFilterDns(UxOvpnDoc doc, boolean ignore) {
        final String needle = "dhcp-option DNS";
        List<String[]> all = doc.getAll("pull-filter");
        List<String> keep = new ArrayList<>();
        boolean already = false;
        for (String[] a : all) {
            String joined = joinArgs(a);
            if (joined.contains(needle)) {
                if (ignore) {
                    already = true;
                    keep.add(joined);
                }
            } else {
                keep.add(joined);
            }
        }
        if (ignore && !already) {
            keep.add("ignore \"" + needle + "\"");
        }
        doc.setAll("pull-filter", keep);
    }

    private static void applyCompress(UxOvpnDoc doc, String mode) {
        // compress and comp-lzo are mutually exclusive: drop both, then re-add the chosen one.
        boolean hadComp = doc.has("compress");
        boolean hadLzo = doc.has("comp-lzo");
        doc.remove("compress");
        doc.remove("comp-lzo");
        if ("lz4".equals(mode)) {
            doc.set("compress", "lz4-v2");
        } else if ("lzo".equals(mode)) {
            doc.set("comp-lzo", "adaptive");
        } else if (hadComp || hadLzo) {
            // turning compression off in a profile that had it: declare stub so the server agrees
            doc.set("compress", "stub-v2");
        }
    }

    private static String joinArgs(String[] args) {
        if (args == null || args.length == 0) {
            return "";
        }
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < args.length; i++) {
            if (i > 0) {
                sb.append(' ');
            }
            sb.append(args[i]);
        }
        return sb.toString();
    }
}
