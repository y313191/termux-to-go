package com.termux.app.ux;

import java.util.Locale;

/**
 * Minimal reader for OpenVPN client profiles (.ovpn).
 *
 * <p>This does not implement the OpenVPN protocol. It only extracts the fields needed for the
 * profile list, import validation and the connection summary. The real parse/validation is done
 * by the OpenVPN 3 engine via {@code ClientAPI_EvalConfig}.
 */
public final class UxOvpnConfig {

    public String remoteHost = "";
    public String remotePort = "";
    public String proto = "";
    public String dev = "";
    public String cipher = "";
    public boolean authUserPass = false;
    public boolean hasCa = false;
    public boolean hasCert = false;
    public boolean hasKey = false;
    public boolean hasTlsAuth = false;
    public boolean hasTlsCrypt = false;
    public boolean keyEncrypted = false;
    /** Points at files outside the profile (ca ca.crt etc.) - cannot work on Android. */
    public boolean externalFiles = false;
    public int remoteCount = 0;

    private UxOvpnConfig() {
    }

    public static UxOvpnConfig parse(String text) {
        UxOvpnConfig cfg = new UxOvpnConfig();
        if (text == null) {
            return cfg;
        }
        String block = "";
        for (String raw : text.split("\\r?\\n")) {
            String line = raw.trim();
            if (line.isEmpty()) {
                continue;
            }
            if (line.startsWith("<") && line.endsWith(">") && line.length() > 2) {
                String tag = line.substring(1, line.length() - 1).trim().toLowerCase(Locale.ROOT);
                if (tag.startsWith("/")) {
                    block = "";
                } else if ("connection".equals(tag)) {
                    // <connection> is structural: remote lines inside it still matter.
                    block = "";
                } else {
                    block = tag;
                    if (tag.startsWith("ca")) {
                        cfg.hasCa = true;
                    } else if (tag.startsWith("cert")) {
                        cfg.hasCert = true;
                    } else if (tag.startsWith("key")) {
                        cfg.hasKey = true;
                    } else if (tag.startsWith("tls-auth")) {
                        cfg.hasTlsAuth = true;
                    } else if (tag.startsWith("tls-crypt")) {
                        cfg.hasTlsCrypt = true;
                    }
                }
                continue;
            }
            if (!block.isEmpty()) {
                if (block.startsWith("key") && line.contains("ENCRYPTED")) {
                    cfg.keyEncrypted = true;
                }
                continue;
            }
            if (line.startsWith("#") || line.startsWith(";")) {
                continue;
            }
            String[] parts = line.split("\\s+");
            if (parts.length == 0) {
                continue;
            }
            String key = parts[0].toLowerCase(Locale.ROOT);
            if ("remote".equals(key) && parts.length >= 2) {
                cfg.remoteHost = parts[1];
                cfg.remotePort = "1194";
                if (parts.length >= 3 && parts[2].matches("\\d+")) {
                    cfg.remotePort = parts[2];
                    if (parts.length >= 4) {
                        cfg.proto = normalizeProto(parts[3]);
                    }
                } else if (parts.length >= 3) {
                    cfg.proto = normalizeProto(parts[2]);
                }
                cfg.remoteCount++;
            } else if ("proto".equals(key) && parts.length >= 2) {
                String v = normalizeProto(parts[1]);
                if (!v.isEmpty()) {
                    cfg.proto = v;
                }
            } else if ("dev".equals(key) && parts.length >= 2) {
                cfg.dev = parts[1];
            } else if ("cipher".equals(key) && parts.length >= 2) {
                cfg.cipher = parts[1];
            } else if ("auth-user-pass".equals(key)) {
                cfg.authUserPass = true;
                if (parts.length >= 2) {
                    cfg.externalFiles = true;
                }
            } else if (("ca".equals(key) || "cert".equals(key) || "key".equals(key)
                    || "tls-auth".equals(key) || "tls-crypt".equals(key)
                    || "tls-crypt-v2".equals(key)) && parts.length >= 2) {
                cfg.externalFiles = true;
            }
        }
        if (cfg.remotePort.isEmpty()) {
            cfg.remotePort = "1194";
        }
        return cfg;
    }

    private static String normalizeProto(String value) {
        if (value == null) {
            return "";
        }
        String v = value.toLowerCase(Locale.ROOT);
        if (v.startsWith("udp")) {
            return "UDP";
        }
        if (v.startsWith("tcp")) {
            return "TCP";
        }
        return "";
    }

    /** Returns an import error, or null when the text looks like a client profile. */
    public static String validate(String text) {
        if (text == null || text.trim().length() < 10) {
            return "配置为空或过短。";
        }
        UxOvpnConfig cfg = parse(text);
        if (cfg.remoteHost.isEmpty()) {
            return "找不到 remote <服务器> <端口> 行，不像客户端 .ovpn 配置。";
        }
        if (!text.contains("<ca>") && !text.contains("remote-cert-tls")) {
            // TLS without a CA inline may still work with system roots; warn but allow the engine
            // to make the final decision.
            return null;
        }
        return null;
    }

    public boolean needsUserPass() {
        return authUserPass;
    }

    public String serverSummary() {
        if (remoteHost.isEmpty()) {
            return "服务器未定义";
        }
        StringBuilder sb = new StringBuilder(remoteHost).append(':').append(remotePort);
        if (!proto.isEmpty()) {
            sb.append(" · ").append(proto);
        }
        if (!dev.isEmpty()) {
            sb.append(" · ").append(dev);
        }
        if (remoteCount > 1) {
            sb.append(" · +").append(remoteCount - 1);
        }
        return sb.toString();
    }

    public String inlineSummary() {
        StringBuilder sb = new StringBuilder();
        if (hasCa) {
            sb.append("CA ");
        }
        if (hasCert) {
            sb.append("cert ");
        }
        if (hasKey) {
            sb.append("key ");
        }
        if (hasTlsAuth || hasTlsCrypt) {
            sb.append("tls ");
        }
        if (authUserPass) {
            sb.append("账号 ");
        }
        return sb.toString().trim();
    }

    public static String suggestName(String fileName) {
        if (fileName == null) {
            return "配置";
        }
        String name = fileName.trim();
        int slash = Math.max(name.lastIndexOf('/'), name.lastIndexOf('\\'));
        if (slash >= 0) {
            name = name.substring(slash + 1);
        }
        String lower = name.toLowerCase(Locale.ROOT);
        if (lower.endsWith(".ovpn") || lower.endsWith(".conf")) {
            name = name.substring(0, name.length() - 5);
        }
        return name.trim().isEmpty() ? "配置" : name.trim();
    }
}
