package com.termux.terminal;

/** COMPILE-TIME STUB ONLY - the real class lives inside the APK, never ship this. */
public class TerminalSession {

    /** Session handle used by TermuxActivity to attach the view to this session. */
    public String mHandle;

    public int getPid() {
        return 0;
    }

    /** True while the shell process behind this session is alive. */
    public boolean isRunning() {
        return false;
    }

    public void write(byte[] data, int offset, int count) {
    }
}
