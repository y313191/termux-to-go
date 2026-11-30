package com.termux.app.ux;

import android.app.Activity;
import android.view.View;
import android.view.ViewGroup;
import android.content.Context;
import android.view.KeyEvent;

/** COMPILE-TIME STUB ONLY - real class lives inside the APK, never ship this. */
public class UxBasePage {
    protected final UxShellActivity activity;
    protected View root;
    protected UxBasePage(UxShellActivity a) { this.activity = a; }
    public View getView() { return root; }
    public boolean onBackPressed() { return false; }
    public void onHide() {}
    public void onShow() {}
    public void onSessionsChanged() {}
    public boolean dispatchKeyEvent(KeyEvent e) { return false; }
    public void onCreate(Context c, ViewGroup v) {}
}
