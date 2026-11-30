package com.termux.app.ux;

import android.app.Activity;
import android.util.Log;
import android.view.View;

/**
 * Wires the bottom tab bar (terminal / services) into TermuxActivity.
 * Called once from TermuxActivity.onCreate. Also restores services that
 * were enabled in the previous session.
 */
public final class ServiceTabHelper {

    private static final String TAG = "ServiceTabHelper";

    private ServiceTabHelper() {
    }

    public static void install(final Activity a) {
        try {
            View tabT = a.findViewById(ServicePanelView.id(a, "tab_terminal"));
            View tabS = a.findViewById(ServicePanelView.id(a, "tab_service"));
            if (tabT == null || tabS == null) {
                Log.w(TAG, "tab bar views not found");
                return;
            }
            tabT.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    ServicePanelView.show(a, false);
                }
            });
            tabS.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    ServicePanelView.show(a, true);
                }
            });
            // terminal tab active by default
            ServicePanelView.show(a, false);
            // restore last session's services
            ServicePanelView.restoreAsync(a);
        } catch (Throwable t) {
            Log.e(TAG, "install failed", t);
        }
    }
}
