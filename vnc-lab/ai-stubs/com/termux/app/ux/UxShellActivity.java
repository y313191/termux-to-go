package com.termux.app.ux;

import android.app.Activity;
import android.content.Context;
import android.view.ViewGroup;
import java.io.File;

/** COMPILE-TIME STUB ONLY - real class lives inside the APK, never ship this. */
public class UxShellActivity extends Activity {
    public static void applyNightModePreference(Context context) {
    }

    public static int dp(Context context, int v) { return v; }

    public ViewGroup getPageContainer() { return null; }

    public boolean hasStorageAccess() { return false; }

    public boolean requestStorageAccess() { return false; }

    public boolean isStorageRequestPending() { return false; }

    public void clearStorageRequest() {}

    public String getTermuxHomePath() { return "/"; }

    public void toast(String text) {}

    public void toast(int resId) {}

    public void copyToClipboard(String text) {}

    public void openTerminalAt(File file) {}

    public void runInTerminal(String cwd, String command) {}

    public void switchTo(int index) {}

    public void refreshFilesPage() {}

    public String prettyPath(String path) { return path; }
}
