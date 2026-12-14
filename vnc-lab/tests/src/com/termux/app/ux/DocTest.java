package com.termux.app.ux;

import java.util.Arrays;
import java.util.List;

public class DocTest {
    static int pass = 0, fail = 0;

    static void check(String name, boolean ok, String detail) {
        if (ok) { pass++; System.out.println("PASS " + name); }
        else { fail++; System.out.println("FAIL " + name + " :: " + detail); }
    }

    public static void main(String[] a) {
        String src =
            "client\n" +
            "dev tun\n" +
            "proto tcp-client\n" +
            "remote 8.217.193.93 1094\n" +
            "resolv-retry infinite\n" +
            "nobind\n" +
            "persist-key\n" +
            "persist-tun\n" +
            "remote-cert-tls server\n" +
            "auth SHA256\n" +
            "data-ciphers AES-256-GCM:AES-128-GCM\n" +
            "tls-version-min 1.2\n" +
            "verb 3\n" +
            "# comment stays\n" +
            "some-unknown-option foo bar\n" +
            "<ca>\n" +
            "-----BEGIN CERTIFICATE-----\n" +
            "AAAA\n" +
            "-----END CERTIFICATE-----\n" +
            "</ca>\n" +
            "<tls-crypt>\n" +
            "-----BEGIN OpenVPN Static key V1-----\n" +
            "BBBB\n" +
            "-----END OpenVPN Static key V1-----\n" +
            "</tls-crypt>\n";

        // 1. round-trip must be lossless
        UxOvpnDoc d = UxOvpnDoc.load(src);
        check("roundtrip", d.toText().equals(src), diff(src, d.toText()));

        // 2. change compat-mode -> exactly one added line, everything else intact
        d = UxOvpnDoc.load(src);
        d.set("compat-mode", "2.4.0");
        String t = d.toText();
        check("compat added once", count(t, "compat-mode 2.4.0") == 1, t);
        check("compat keeps original lines", t.contains("proto tcp-client")
                && t.contains("some-unknown-option foo bar") && t.contains("# comment stays"), t);
        check("compat block intact", t.contains("BBBB") && t.contains("AAAA"), t);

        // 3. change existing scalar in place
        d = UxOvpnDoc.load(src);
        d.set("verb", "5");
        t = d.toText();
        check("verb replaced", t.contains("verb 5") && !t.contains("verb 3"), t);
        check("verb line count stable", t.split("\n").length == src.split("\n").length, t);

        // 4. dns multi add
        d = UxOvpnDoc.load(src);
        d.setDhcp("DNS", Arrays.asList("1.1.1.1", "8.8.8.8"));
        t = d.toText();
        check("dns added", count(t, "dhcp-option DNS") == 2, t);
        d.setDhcp("DNS", Arrays.asList("9.9.9.9"));
        t = d.toText();
        check("dns replaced", count(t, "dhcp-option DNS") == 1 && t.contains("9.9.9.9"), t);

        // 5. remove nonexistent -> no change
        d = UxOvpnDoc.load(src);
        d.remove("redirect-gateway");
        check("remove absent is noop", d.toText().equals(src), diff(src, d.toText()));

        // 6. add redirect-gateway before first block
        d = UxOvpnDoc.load(src);
        d.set("redirect-gateway", "def1");
        t = d.toText();
        check("gateway added", t.contains("redirect-gateway def1"), t);
        check("gateway placed before block", t.indexOf("redirect-gateway def1") < t.indexOf("<ca>"), t);

        // 7. block rewrite identical content -> unchanged
        d = UxOvpnDoc.load(src);
        String ca = d.getBlock("ca");
        d.setBlock("ca", ca);
        check("block rewrite stable", d.toText().equals(src), diff(src, d.toText()));

        // 8. replace remotes (multi)
        d = UxOvpnDoc.load(src);
        d.setAll("remote", Arrays.asList("a.example.com 1194", "b.example.com 443 udp"));
        t = d.toText();
        check("remotes replaced", t.contains("remote a.example.com 1194")
                && t.contains("remote b.example.com 443 udp")
                && !t.contains("8.217.193.93"), t);
        check("remotes count", count(t, "remote ") == 2, t);

        // 9. flag form
        d = UxOvpnDoc.load(src);
        d.set("auth-nocache", null);
        check("flag written bare", d.toText().contains("auth-nocache\n"), d.toText());

        // 9b. has() must recognise inline blocks (tls-crypt lives as a block, not a directive)
        d = UxOvpnDoc.load(src);
        check("has sees tls-crypt block", d.has("tls-crypt"), "has(tls-crypt)=false");
        check("has sees ca block", d.has("ca"), "has(ca)=false");
        check("has absent option", !d.has("redirect-gateway"), "false positive");

        // 10. getters
        d = UxOvpnDoc.load(src);
        check("get dev", "tun".equals(d.get("dev")), d.get("dev"));
        check("get proto", "tcp-client".equals(d.get("proto")), d.get("proto"));
        check("has tls-crypt block", d.getBlock("tls-crypt").contains("BBBB"), d.getBlock("tls-crypt"));

        System.out.println("\n== " + pass + " passed, " + fail + " failed ==");
        if (fail > 0) System.exit(1);
    }

    static int count(String s, String needle) {
        int n = 0, i = 0;
        while ((i = s.indexOf(needle, i)) >= 0) { n++; i += needle.length(); }
        return n;
    }

    static String diff(String a, String b) {
        String[] x = a.split("\n"), y = b.split("\n");
        StringBuilder sb = new StringBuilder();
        int m = Math.max(x.length, y.length);
        for (int i = 0; i < m; i++) {
            String l = i < x.length ? x[i] : "<none>";
            String r = i < y.length ? y[i] : "<none>";
            if (!l.equals(r)) sb.append("L").append(i).append(" [").append(l).append("] != [").append(r).append("]\n");
        }
        return sb.toString();
    }
}
