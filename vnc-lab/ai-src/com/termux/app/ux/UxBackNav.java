package com.termux.app.ux;

import android.app.Activity;
import android.view.View;

/**
 * 二级页面（工具/设置）的返回按钮绑定助手。
 *
 * <p>工具/设置现在收进「更多」页，作为二级页面进入。它们的顶部有一个返回按钮（id
 * {@code ux_settings_back}，工具页在代码里建），点击回「更多」页。设置页是手改 smali，
 * 不方便写匿名 OnClickListener，所以把绑定逻辑抽到这个 Java 类，smali 里一行调用即可。
 */
public final class UxBackNav {

    private UxBackNav() {
    }

    /** 给 root 里 id 为 {@code ux_settings_back} 的返回按钮绑定「回更多页」。 */
    public static void installBack(final Activity act, View root) {
        if (root == null) {
            return;
        }
        try {
            int id = root.getResources().getIdentifier("ux_settings_back", "id",
                    act.getPackageName());
            if (id == 0) {
                return;
            }
            View back = root.findViewById(id);
            if (back == null) {
                return;
            }
            back.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    goMore(act);
                }
            });
        } catch (Throwable ignored) {
        }
    }

    /** 切到「更多」页（供返回按钮/返回键共用）。 */
    public static void goMore(Activity act) {
        try {
            ((UxShellActivity) act).switchTo(UxTabNav.MORE_PAGE);
        } catch (Throwable ignored) {
        }
    }
}
