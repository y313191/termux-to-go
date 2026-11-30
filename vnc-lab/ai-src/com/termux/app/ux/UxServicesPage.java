package com.termux.app.ux;

import android.app.Activity;
import android.content.Context;
import android.view.ViewGroup;

/**
 * "Services" bottom-tab page for the Ux shell: embedded web file server
 * and FTP server switches (reuses ServicePanelView UI and server engines).
 */
public class UxServicesPage extends UxBasePage {

    private ServicePanelView panel;

    public UxServicesPage(UxShellActivity a) {
        super(a);
    }

    @Override
    public void onCreate(Context ctx, ViewGroup container) {
        panel = new ServicePanelView((Activity) ctx);
        container.addView(panel, new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        root = panel;
        // bring back services that were left running in the previous session
        try {
            ServicePanelView.restoreAsync((Activity) ctx);
        } catch (Throwable ignored) {
        }
    }

    @Override
    public void onShow() {
        if (panel != null) {
            panel.applyTheme();
            panel.refresh();
        }
    }
}
