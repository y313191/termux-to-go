package com.termux.app.ux;

import android.util.Log;

import com.termux.app.TermuxActivity;
import com.termux.app.TermuxService;
import com.termux.shared.termux.shell.command.runner.terminal.TermuxSession;

/**
 * 在 Termux 里新开一个终端标签执行一条命令，用于抽屉卡片这类「一键安装 / 一键运行」入口。
 *
 * <p>走的是 TermuxService.createTermuxSession(...)（内部会通知会话列表刷新），
 * 拿到 TermuxSession 后把它切成当前会话，用户就能直接看到安装日志。
 * 命令本身要自己负责在结束时停留（例如 read），否则进程退出后标签会自动被收起。
 */
public final class UxSessionLauncher {

    private static final String TAG = "UxSessionLauncher";

    private static final String PREFIX = "/data/data/com.termux/files/usr";
    private static final String HOME = "/data/data/com.termux/files/home";
    private static final String BASH = PREFIX + "/bin/bash";

    private UxSessionLauncher() {
    }

    /**
     * @return null 表示已经成功拉起会话；否则返回给用户看的失败原因。
     */
    public static String start(String sessionName, String command) {
        try {
            TermuxActivity activity = TermuxActivity.getLastInstance();
            if (activity == null) {
                return "请先回到终端页再试";
            }
            TermuxService service = activity.getTermuxService();
            if (service == null) {
                service = TermuxService.getInstance();
            }
            if (service == null) {
                return "终端服务还没就绪，稍后再点一次";
            }
            TermuxSession session = service.createTermuxSession(
                    BASH,
                    new String[]{"-c", command},
                    null,
                    HOME,
                    false,
                    sessionName);
            if (session == null) {
                return "无法创建终端会话";
            }
            if (activity.getTermuxTerminalSessionClient() != null) {
                activity.getTermuxTerminalSessionClient().setCurrentSession(session.getTerminalSession());
            }
            return null;
        } catch (Throwable t) {
            Log.e(TAG, "start failed", t);
            return "启动失败：" + t.getClass().getSimpleName();
        }
    }
}
