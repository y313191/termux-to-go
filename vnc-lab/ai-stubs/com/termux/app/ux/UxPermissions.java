package com.termux.app.ux;

import java.io.File;

/** COMPILE-TIME STUB ONLY - real class lives inside the APK, never ship this. */
public class UxPermissions {
    public static final int S_IRUSR = 0400;
    public static final int S_IWUSR = 0200;
    public static final int S_IXUSR = 0100;
    public static final int S_IRGRP = 0040;
    public static final int S_IWGRP = 0020;
    public static final int S_IXGRP = 0010;
    public static final int S_IROTH = 0004;
    public static final int S_IWOTH = 0002;
    public static final int S_IXOTH = 0001;

    public static boolean apply(File file, int mode) { return false; }
    public static int modeOf(File file) { return 0; }
    public static String octal(int mode) { return ""; }
    public static String symbolic(int mode) { return ""; }
}
