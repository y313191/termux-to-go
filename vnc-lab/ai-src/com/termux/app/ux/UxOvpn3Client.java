package com.termux.app.ux;

import android.net.VpnService;
import android.os.Build;
import android.os.ParcelFileDescriptor;

import net.openvpn.ovpn3.ClientAPI_Config;
import net.openvpn.ovpn3.ClientAPI_EvalConfig;
import net.openvpn.ovpn3.ClientAPI_Event;
import net.openvpn.ovpn3.ClientAPI_ExternalPKICertRequest;
import net.openvpn.ovpn3.ClientAPI_ExternalPKISignRequest;
import net.openvpn.ovpn3.ClientAPI_LogInfo;
import net.openvpn.ovpn3.ClientAPI_OpenVPNClient;
import net.openvpn.ovpn3.ClientAPI_ProvideCreds;
import net.openvpn.ovpn3.ClientAPI_Status;
import net.openvpn.ovpn3.ClientAPI_StringVec;
import net.openvpn.ovpn3.ClientAPI_TransportStats;
import net.openvpn.ovpn3.DnsAddress;
import net.openvpn.ovpn3.DnsDomain;
import net.openvpn.ovpn3.DnsOptions;
import net.openvpn.ovpn3.DnsServer;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;

/**
 * OpenVPN 3 engine bound to Android's VpnService.
 *
 * <p>The native core does the real TLS handshake, authentication, encryption and packet
 * transport. This class only supplies the TUN descriptor, routes/DNS and socket protection.
 *
 * <p>Licence: OpenVPN 3 Core is MPL-2.0 OR AGPL-3.0. The prebuilt libovpn3.so and the SWIG
 * bindings under net.openvpn.ovpn3 come from the same upstream build and keep their original
 * licence; they must stay byte-for-byte from one build (JNI signatures are version-specific).
 */
public final class UxOvpn3Client extends ClientAPI_OpenVPNClient {

    static {
        try {
            System.loadLibrary("ovpn3");
        } catch (Throwable ignored) {
            // ovpncliJNI already loads it; keep this as a belt-and-braces guard.
        }
    }

    private static final class Route {
        final String address;
        final int prefix;
        final boolean ipv6;

        Route(String address, int prefix, boolean ipv6) {
            this.address = address;
            this.prefix = prefix;
            this.ipv6 = ipv6;
        }
    }

    private final UxVpnService service;
    private final String profileName;
    private final String configText;
    private final String username;
    private final String password;
    private final String keyPassword;

    private String prepareError;
    private String builderError;

    private String localIp;
    private int localPrefix;
    private String localIp6;
    private int localPrefix6;
    private int mtu = 1500;
    private final List<Route> routes = new ArrayList<>();
    private final List<Route> excludedRoutes = new ArrayList<>();
    private final List<String> dnsServers = new ArrayList<>();
    private final List<String> searchDomains = new ArrayList<>();

    public UxOvpn3Client(UxVpnService service, String profileName, String configText,
                         String username, String password, String keyPassword) {
        this.service = service;
        this.profileName = profileName;
        this.configText = configText;
        this.username = username;
        this.password = password;
        this.keyPassword = keyPassword;
    }

    public String getPrepareError() {
        return prepareError;
    }

    /** Validate the profile with the real engine and hand over credentials, if any. */
    public boolean prepare() {
        try {
            UxOvpnConfig profile = UxOvpnConfig.parse(configText);
            if (profile.externalFiles) {
                prepareError = "配置引用了外部文件（ca/cert/key/tls-auth 或 auth-user-pass <文件>）。"
                        + "当前仅支持内联 <ca>/<cert>/<key>/<tls-crypt> 块与弹窗输入的账号密码。";
                return false;
            }
            if (profile.keyEncrypted && (keyPassword == null || keyPassword.isEmpty())) {
                prepareError = "私钥已加密，需要输入私钥密码。";
                return false;
            }
            if (profile.needsUserPass() && (username == null || username.isEmpty())) {
                prepareError = "配置使用 auth-user-pass，需要输入账号和密码。";
                return false;
            }

            ClientAPI_Config config = new ClientAPI_Config();
            config.setContent(configText);
            config.setTunPersist(false);
            config.setCompressionMode("asym");
            config.setInfo(true);
            config.setGuiVersion("Termux-To-Go Android");
            config.setPlatformVersion("Android " + Build.VERSION.RELEASE
                    + " (API " + Build.VERSION.SDK_INT + ")");
            config.setAllowLocalLanAccess(false);
            config.setEnableRouteEmulation(false);
            config.setRetryOnAuthFailed(false);
            config.setAutologinSessions(false);
            config.setDco(false);
            config.setGoogleDnsFallback(false);
            if (keyPassword != null && !keyPassword.isEmpty()) {
                config.setPrivateKeyPassword(keyPassword);
            }

            ClientAPI_EvalConfig ec = eval_config(config);
            if (ec.getError()) {
                prepareError = "OpenVPN 3 引擎拒绝该配置: " + safe(ec.getMessage());
                return false;
            }
            if (ec.getExternalPki()) {
                prepareError = "配置要求外部 PKI（系统证书存储），当前只支持内联证书。";
                return false;
            }
            if (ec.getPrivateKeyPasswordRequired()
                    && (keyPassword == null || keyPassword.isEmpty())) {
                prepareError = "引擎要求输入私钥密码。";
                return false;
            }

            log("引擎: " + safe(net.openvpn.ovpn3.ClientAPI_OpenVPNClientHelper.platform()));
            log("配置: " + profileName + " · " + safe(ec.getRemoteHost()) + ":"
                    + safe(ec.getRemotePort()) + " " + safe(ec.getRemoteProto()));

            if (username != null && !username.isEmpty()) {
                ClientAPI_ProvideCreds pc = new ClientAPI_ProvideCreds();
                pc.setUsername(username);
                pc.setPassword(password == null ? "" : password);
                ClientAPI_Status st = provide_creds(pc);
                if (st.getError()) {
                    prepareError = "引擎拒绝账号密码: " + safe(st.getStatus())
                            + " " + safe(st.getMessage());
                    return false;
                }
            }
            return true;
        } catch (Throwable t) {
            prepareError = "初始化 OpenVPN 3 失败: " + t.getClass().getSimpleName()
                    + (t.getMessage() == null ? "" : ": " + t.getMessage());
            return false;
        }
    }

    /** Blocking: runs the real session until stop() or failure. Call from a background thread. */
    public void runSession() {
        ClientAPI_Status status;
        try {
            log("OpenVPN 3 connect() 已启动");
            status = connect();
            log("OpenVPN 3 connect() 返回: " + safe(status.getStatus())
                    + " " + safe(status.getMessage()));
        } catch (Throwable t) {
            if (!service.isStopping()) {
                service.engineFailure("OpenVPN 3 异常: " + t.getClass().getSimpleName()
                        + (t.getMessage() == null ? "" : ": " + t.getMessage()));
            }
            return;
        }
        if (service.isStopping()) {
            return;
        }
        if (status.getError()) {
            StringBuilder msg = new StringBuilder("OpenVPN 3: ").append(safe(status.getStatus()));
            if (status.getMessage() != null && !status.getMessage().isEmpty()) {
                msg.append(" — ").append(status.getMessage());
            }
            if (builderError != null) {
                msg.append(" / ").append(builderError);
            }
            service.engineFailure(msg.toString());
        } else {
            service.engineFinished();
        }
    }

    public void pollTraffic() {
        try {
            ClientAPI_TransportStats stats = transport_stats();
            if (stats != null) {
                service.engineTraffic(stats.getBytesIn(), stats.getBytesOut());
            }
        } catch (Throwable ignored) {
        }
    }

    private void log(String text) {
        UxVpnState.log(service, text);
    }

    @Override
    public void log(ClientAPI_LogInfo info) {
        if (info == null || info.getText() == null) {
            return;
        }
        String text = info.getText();
        if (text.length() > 3000) {
            text = text.substring(0, 3000) + "…";
        }
        log("OVPN: " + text);
        for (String line : text.split("\\r?\\n")) {
            if (line.contains("TLS Error") || line.contains("AUTH_FAILED")
                    || line.contains("Cannot open") || line.contains("Options error")) {
                service.engineHint(line);
                break;
            }
        }
    }

    @Override
    public void event(ClientAPI_Event event) {
        if (event == null) {
            return;
        }
        String name = safe(event.getName());
        String info = safe(event.getInfo());
        log("EVENT " + name + (info.isEmpty() ? "" : ": " + info));
        if (event.getFatal()) {
            service.engineFailure("OpenVPN 3: " + name + (info.isEmpty() ? "" : " — " + info));
        } else if ("CONNECTED".equals(name)) {
            service.engineConnected();
        } else if ("AUTH_FAILED".equals(name)) {
            service.engineFailure("OpenVPN 3 认证失败" + (info.isEmpty() ? "" : ": " + info));
        } else {
            service.engineStage(name, info);
        }
    }

    @Override
    public boolean socket_protect(int socket, String remote, boolean ipv6) {
        boolean ok;
        try {
            ok = service.protect(socket);
        } catch (Throwable t) {
            ok = false;
        }
        log("socket_protect " + safe(remote) + " -> " + ok);
        return ok;
    }

    @Override
    public boolean tun_builder_new() {
        localIp = null;
        localIp6 = null;
        localPrefix = 0;
        localPrefix6 = 0;
        routes.clear();
        excludedRoutes.clear();
        dnsServers.clear();
        searchDomains.clear();
        mtu = 1500;
        return true;
    }

    @Override
    public boolean tun_builder_set_layer(int layer) {
        return layer == 3;
    }

    @Override
    public boolean tun_builder_set_remote_address(String address, boolean ipv6) {
        return true;
    }

    @Override
    public boolean tun_builder_add_address(String address, int prefixLength, String gateway,
                                           boolean ipv6, boolean net30) {
        if (ipv6) {
            localIp6 = address;
            localPrefix6 = prefixLength;
        } else {
            localIp = address;
            localPrefix = prefixLength;
        }
        return true;
    }

    @Override
    public boolean tun_builder_set_route_metric_default(int metric) {
        return true;
    }

    @Override
    public boolean tun_builder_reroute_gw(boolean ipv4, boolean ipv6, long flags) {
        // Global proxy: honour the server's redirect-gateway for both families.
        if (ipv4) {
            routes.add(new Route("0.0.0.0", 0, false));
        }
        if (ipv6) {
            routes.add(new Route("::", 0, true));
        }
        return true;
    }

    @Override
    public boolean tun_builder_add_route(String address, int prefixLength, int metric,
                                         boolean ipv6) {
        if ("remote_host".equals(address)) {
            return false;
        }
        routes.add(new Route(address, prefixLength, ipv6));
        return true;
    }

    @Override
    public boolean tun_builder_exclude_route(String address, int prefixLength, int metric,
                                             boolean ipv6) {
        excludedRoutes.add(new Route(address, prefixLength, ipv6));
        return true;
    }

    @Override
    public boolean tun_builder_set_dns_options(DnsOptions dns) {
        if (dns == null) {
            return true;
        }
        try {
            for (DnsDomain domain : dns.getSearch_domains()) {
                if (domain != null && domain.getDomain() != null && !domain.getDomain().isEmpty()) {
                    searchDomains.add(domain.getDomain());
                }
            }
            TreeMap<Integer, DnsServer> sorted = new TreeMap<>(dns.getServers());
            for (Map.Entry<Integer, DnsServer> entry : sorted.entrySet()) {
                DnsServer server = entry.getValue();
                if (server == null) {
                    continue;
                }
                if (DnsServer.Security.Yes.equals(server.getDnssec())) {
                    continue;
                }
                if (!DnsServer.Transport.Unset.equals(server.getTransport())
                        && !DnsServer.Transport.Plain.equals(server.getTransport())) {
                    // DoH/DoT servers cannot be expressed through VpnService.Builder.
                    continue;
                }
                for (DnsAddress address : server.getAddresses()) {
                    if (address == null) {
                        continue;
                    }
                    if (address.getPort() == 0 || address.getPort() == 53) {
                        if (!dnsServers.contains(address.getAddress())) {
                            dnsServers.add(address.getAddress());
                        }
                    }
                }
            }
            return true;
        } catch (Throwable t) {
            log("DNS 回调异常: " + t.getClass().getSimpleName());
            return true;
        }
    }

    @Override
    public boolean tun_builder_set_mtu(int value) {
        if (value > 0) {
            mtu = value;
        }
        return true;
    }

    @Override
    public boolean tun_builder_set_session_name(String name) {
        return true;
    }

    @Override
    public boolean tun_builder_set_proxy_http(String host, int port) {
        return true;
    }

    @Override
    public boolean tun_builder_set_proxy_https(String host, int port) {
        return false;
    }

    @Override
    public boolean tun_builder_add_wins_server(String address) {
        return false;
    }

    @Override
    public boolean tun_builder_set_allow_family(int af, boolean allow) {
        return true;
    }

    @Override
    public boolean tun_builder_set_allow_local_dns(boolean allow) {
        return true;
    }

    @Override
    public ClientAPI_StringVec tun_builder_get_local_networks(boolean ipv6) {
        return new ClientAPI_StringVec();
    }

    @Override
    public int tun_builder_establish() {
        builderError = null;
        if (localIp == null && localIp6 == null) {
            builderError = "服务器未提供 TUN 本地地址";
            log("TUN establish: " + builderError);
            return -1;
        }
        try {
            VpnService.Builder builder = service.newTunBuilder();
            builder.setSession("OpenVPN · " + profileName);
            applyPerApp(builder);
            if (mtu > 0) {
                builder.setMtu(mtu);
            }
            if (localIp != null) {
                builder.addAddress(localIp, localPrefix);
            }
            if (localIp6 != null) {
                builder.addAddress(localIp6, localPrefix6);
            }
            for (String dns : dnsServers) {
                try {
                    builder.addDnsServer(dns);
                } catch (Throwable t) {
                    log("DNS 添加失败 " + dns + ": " + t.getClass().getSimpleName());
                }
            }
            for (String domain : searchDomains) {
                try {
                    builder.addSearchDomain(domain);
                } catch (Throwable ignored) {
                }
            }
            for (Route r : routes) {
                try {
                    builder.addRoute(r.address, r.prefix);
                } catch (Throwable t) {
                    log("路由添加失败 " + r.address + "/" + r.prefix
                            + ": " + t.getClass().getSimpleName());
                }
            }

            // Force a global tunnel: the goal is "proxy every app", so a profile that does not
            // push redirect-gateway must still route all traffic into the TUN. The underlying
            // sockets are protected via socket_protect(), so this cannot loop back.
            boolean hasDefaultV4 = false;
            boolean hasDefaultV6 = false;
            for (Route r : routes) {
                if (r.prefix == 0) {
                    if (r.ipv6) {
                        hasDefaultV6 = true;
                    } else {
                        hasDefaultV4 = true;
                    }
                }
            }
            if (!hasDefaultV4) {
                try {
                    // redirect-gateway "def1" style: two /1 routes cover every IPv4 address while
                    // leaving more specific on-link routes (LAN, adb over Wi-Fi, VPN server) intact.
                    // A plain 0.0.0.0/0 would also swallow the LAN and cut local debugging.
                    builder.addRoute("0.0.0.0", 1);
                    builder.addRoute("128.0.0.0", 1);
                    log("全局路由 0.0.0.0/1 + 128.0.0.0/1 已添加");
                } catch (Throwable t) {
                    log("全局路由添加失败: " + t.getClass().getSimpleName());
                }
            }
            if (localIp6 != null && !hasDefaultV6) {
                try {
                    builder.addRoute("::", 1);
                    builder.addRoute("8000::", 1);
                    log("全局路由 ::/1 + 8000::/1 已添加");
                } catch (Throwable t) {
                    log("IPv6 全局路由添加失败: " + t.getClass().getSimpleName());
                }
            }
            if (Build.VERSION.SDK_INT >= 33) {
                for (Route r : excludedRoutes) {
                    try {
                        builder.excludeRoute(new android.net.IpPrefix(
                                java.net.InetAddress.getByName(r.address), r.prefix));
                    } catch (Throwable t) {
                        log("排除路由失败 " + r.address + "/" + r.prefix
                                + ": " + t.getClass().getSimpleName());
                    }
                }
            }
            try {
                builder.setUnderlyingNetworks(null);
                builder.setMetered(false);
            } catch (Throwable ignored) {
            }

            log("TUN: local=" + (localIp == null ? localIp6 + "/" + localPrefix6
                    : localIp + "/" + localPrefix) + " mtu=" + mtu
                    + " routes=" + routes.size() + " dns=" + dnsServers.size());

            ParcelFileDescriptor pfd = builder.establish();
            if (pfd == null) {
                builderError = "VpnService.Builder.establish() 返回 null";
                log("TUN establish: " + builderError);
                return -1;
            }
            int fd = pfd.detachFd();
            log("TUN 已建立, fd=" + fd);
            return fd;
        } catch (Throwable t) {
            builderError = t.getClass().getSimpleName()
                    + (t.getMessage() == null ? "" : ": " + t.getMessage());
            log("TUN establish 失败: " + builderError);
            return -1;
        }
    }

    /** Restricts the tunnel to (or excludes) selected packages when per-app mode is on. */
    private void applyPerApp(VpnService.Builder builder) {
        try {
            String mode = UxVpnAppStore.mode(service);
            if (UxVpnAppStore.MODE_ALL.equals(mode)) {
                return;
            }
            Set<String> apps = UxVpnAppStore.apps(service);
            int applied = 0;
            for (String pkg : apps) {
                try {
                    if (UxVpnAppStore.MODE_ALLOW.equals(mode)) {
                        builder.addAllowedApplication(pkg);
                    } else {
                        builder.addDisallowedApplication(pkg);
                    }
                    applied++;
                } catch (Throwable ignored) {
                }
            }
            log("分流: " + mode + " 已应用 " + applied + "/" + apps.size() + " 个应用");
        } catch (Throwable t) {
            log("分流设置应用失败: " + t.getClass().getSimpleName());
        }
    }

    @Override
    public void external_pki_cert_request(ClientAPI_ExternalPKICertRequest request) {
        if (request != null) {
            request.setError(true);
            request.setErrorText("External PKI is not supported");
        }
        log("External PKI certificate request rejected");
    }

    @Override
    public void external_pki_sign_request(ClientAPI_ExternalPKISignRequest request) {
        if (request != null) {
            request.setError(true);
            request.setErrorText("External PKI is not supported");
        }
        log("External PKI sign request rejected");
    }

    private static String safe(String value) {
        return value == null ? "" : value;
    }
}
