package com.termux.app;

import androidx.drawerlayout.widget.DrawerLayout;

import com.termux.app.terminal.TermuxTerminalSessionActivityClient;
import com.termux.terminal.TerminalSession;

/**
 * COMPILE-TIME STUB ONLY - the real TermuxActivity lives inside the APK, never ship this.
 *
 * <p>继承 Activity 只是为了让 {@code AlertDialog.Builder(activity)} 这类需要 Context 的调用
 * 在编译期成立（真机上的 TermuxActivity 本来就是 Activity）。
 */
public class TermuxActivity extends android.app.Activity {

    public static TermuxActivity getLastInstance() {
        return null;
    }

    public TermuxService getTermuxService() {
        return null;
    }

    public DrawerLayout getDrawer() {
        return null;
    }

    public android.content.Context getApplicationContext() {
        return null;
    }

    public TermuxTerminalSessionActivityClient getTermuxTerminalSessionClient() {
        return null;
    }

    public TerminalSession getCurrentSession() {
        return null;
    }
}
