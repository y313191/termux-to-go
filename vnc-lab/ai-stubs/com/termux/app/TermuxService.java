package com.termux.app;

import com.termux.shared.termux.shell.command.runner.terminal.TermuxSession;
import com.termux.terminal.TerminalSession;

/** COMPILE-TIME STUB ONLY - the real TermuxService lives inside the APK, never ship this. */
public class TermuxService {

    public static TermuxService getInstance() {
        return null;
    }

    public TermuxSession createTermuxSession(String executablePath, String[] arguments,
                                             String stdin, String workingDirectory,
                                             boolean isFailSafe, String sessionName) {
        return null;
    }

    public int removeTermuxSession(TerminalSession session) {
        return -1;
    }
}
