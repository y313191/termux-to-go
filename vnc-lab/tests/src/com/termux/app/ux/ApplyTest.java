package com.termux.app.ux;

import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.Map;

public class ApplyTest {
    static int pass = 0, fail = 0;
    static void check(String n, boolean ok, String d) {
        if (ok) { pass++; System.out.println("PASS " + n); }
        else { fail++; System.out.println("FAIL " + n + " :: " + d); }
    }

    static final String SRC =
        "client\ndev tun\nproto tcp-client\nremote 8.217.193.93 1094\n" +
        "resolv-retry infinite\nnobind\npersist-key\npersist-tun\n" +
        "remote-cert-tls server\nauth SHA256\n" +
        "data-ciphers AES-256-GCM:AES-128-GCM\ntls-version-min 1.2\nverb 3\n" +
        "# keep me\ncustom-thing 1 2\n" +
        "<ca>\nCA-BODY\n</ca>\n" +
        "<cert>\nCERT-BODY\n</cert>\n" +
        "<key>\nKEY-BODY\n</key>\n" +
        "<tls-crypt>\nTC-BODY\n</tls-crypt>\n";

    /** Mirrors the values the UI would produce for SRC without user edits. */
    static Map<String, String> baseVals() {
        Map<String, String> v = new LinkedHashMap<>();
        v.put("name", "p");
        v.put("remotes", "8.217.193.93 1094");
        v.put("proxyAddr", "");
        v.put("connTimeout", ""); v.put("pollTimeout", "");
        v.put("retryMax", ""); v.put("resolvRetry", "infinite");
        v.put("ifconfig", ""); v.put("dnsList", ""); v.put("domainList", "");
        v.put("routes", ""); v.put("routeMetric", "");
        v.put("ca", "CA-BODY"); v.put("cert", "CERT-BODY"); v.put("key", "KEY-BODY");
        v.put("tlsKey", "TC-BODY");
        v.put("dataCiphers", "AES-256-GCM:AES-128-GCM");
        v.put("cipherFallback", ""); v.put("authAlg", "SHA256");
        v.put("tlsMin", "1.2"); v.put("verifyName", "");
        v.put("tunMtu", ""); v.put("mssfix", ""); v.put("fragment", "");
        v.put("keepalive", ""); v.put("renegSec", ""); v.put("verb", "3");
        return v;
    }

    static Map<String, String> baseChoices() {
        Map<String, String> c = new LinkedHashMap<>();
        c.put("dev", "tun"); c.put("compat", "");
        c.put("proto", "tcp-client"); c.put("proxyType", "none");
        c.put("ignorePushedDns", "0"); c.put("redirectGw", "0"); c.put("routeNopull", "0");
        c.put("topology", "");
        c.put("authUserPass", "0"); c.put("authNocache", "0");
        c.put("tlsMode", "tls-crypt"); c.put("keyDir", "");
        c.put("remoteCertTls", "1");
        c.put("persistTun", "1"); c.put("persistKey", "1"); c.put("nobind", "1");
        c.put("floatOpt", "0"); c.put("remoteRandom", "0"); c.put("compress", "off");
        c.put("appMode", "all");
        return c;
    }

    static String run(Map<String,String> v, Map<String,String> c) {
        UxOvpnDoc d = UxOvpnDoc.load(SRC);
        UxOvpnMapper.applyFields(d, v, c);
        return d.toText();
    }

    public static void main(String[] a) {
        // 1. no edits -> document unchanged
        String t = run(baseVals(), baseChoices());
        check("no-op keeps file identical", t.equals(SRC), diff(SRC, t));

        // 2. compat mode added exactly once, nothing else moves
        Map<String,String> c = baseChoices();
        c.put("compat", "2.4.0");
        t = run(baseVals(), c);
        check("compat written", count(t, "compat-mode 2.4.0") == 1, t);
        check("compat only adds one line", t.split("\n").length == SRC.split("\n").length + 1,
                "lines " + t.split("\n").length + " vs " + SRC.split("\n").length);
        check("compat keeps unknown + comment", t.contains("# keep me") && t.contains("custom-thing 1 2"), t);

        // 3. DNS set
        Map<String,String> v = baseVals();
        v.put("dnsList", "1.1.1.1, 8.8.8.8");
        t = run(v, baseChoices());
        check("dns two lines", count(t, "dhcp-option DNS") == 2, t);

        // 4. global gateway on
        c = baseChoices();
        c.put("redirectGw", "1");
        t = run(baseVals(), c);
        check("redirect-gateway def1", t.contains("redirect-gateway def1"), t);

        // 5. tunnel type change
        c = baseChoices();
        c.put("dev", "tap");
        t = run(baseVals(), c);
        check("dev tap", t.contains("dev tap") && !t.contains("dev tun"), t);

        // 6. clearing cert removes block but keeps others
        v = baseVals();
        v.put("cert", "");
        t = run(v, baseChoices());
        check("cert block removed", !t.contains("CERT-BODY") && !t.contains("<cert>"), t);
        check("other blocks kept", t.contains("CA-BODY") && t.contains("KEY-BODY")
                && t.contains("TC-BODY"), t);

        // 7. tls mode off drops tls-crypt block
        c = baseChoices();
        c.put("tlsMode", "none");
        v = baseVals();
        v.put("tlsKey", "");
        t = run(v, c);
        check("tls-crypt dropped", !t.contains("TC-BODY") && !t.contains("<tls-crypt>"), t);

        // 8. timeout set then cleared
        v = baseVals();
        v.put("connTimeout", "15");
        t = run(v, baseChoices());
        check("timeout added", t.contains("connect-timeout 15"), t);
        t = run(baseVals(), baseChoices());
        check("timeout absent by default", !t.contains("connect-timeout"), t);

        // 9. compress off keeps nothing new
        check("compress off silent", !run(baseVals(), baseChoices()).contains("compress"), "");

        System.out.println("\n== " + pass + " passed, " + fail + " failed ==");
        if (fail > 0) System.exit(1);
    }

    static int count(String s, String n) {
        int c = 0, i = 0;
        while ((i = s.indexOf(n, i)) >= 0) { c++; i += n.length(); }
        return c;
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
