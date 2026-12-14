package com.termux.app.ux;

import android.app.Activity;

/**
 * 底部导航「5 主 tab + 更多」的 index 映射。
 *
 * <p>背景：原来 7 个 tab 平铺在 58dp 底栏，每个只有 ~38dp 宽，太挤。现在底栏只放 5 个高频
 * tab（首页/文件/远程/服务/浏览）+ 1 个「更多」入口；点「更多」切到一个真实的「更多」页面
 * （{@link UxMorePage}），里面用卡片列表展示「工具」「设置」等次要入口。
 *
 * <p>页面数组 mPages 共 8 个（index 0~7），底栏 tab 6 个。这里维护 tab→page 映射，
 * smali 里的 bindTabs 点击回调和 showPage 高亮循环都来查这张表。
 */
public final class UxTabNav {

    private UxTabNav() {
    }

    /** 底栏 tab 位置 → page index。最后一个 7 是「更多」页面。 */
    public static final int[] TAB_TO_PAGE = {0, 1, 2, 3, 6, 7};

    /** 「更多」页面在 mPages 里的 index。 */
    public static final int MORE_PAGE = 7;

    /** 底栏 tab 数量（5 主 + 1 更多）。 */
    public static final int TAB_COUNT = TAB_TO_PAGE.length;

    /** 「更多」按钮的 tab index。 */
    public static final int MORE_INDEX = TAB_COUNT - 1;

    /** 收进「更多」页面的次要页面（工具=4、设置=5），选中时让「更多」按钮保持高亮。 */
    private static final int[] MORE_GROUP_PAGES = {4, 5};

    /** page index → tab 位置；工具(4)/设置(5) 归到「更多」按钮，其余不在主 tab 的返回 -1。 */
    public static int pageToTab(int page) {
        for (int i = 0; i < TAB_TO_PAGE.length; i++) {
            if (TAB_TO_PAGE[i] == page) {
                return i;
            }
        }
        for (int p : MORE_GROUP_PAGES) {
            if (p == page) {
                return MORE_INDEX;
            }
        }
        return -1;
    }

    /** tab 位置 → page index；越界返回 -1。 */
    public static int tabToPage(int tab) {
        if (tab < 0 || tab >= TAB_TO_PAGE.length) {
            return -1;
        }
        return TAB_TO_PAGE[tab];
    }

    /**
     * 底栏 tab 点击统一入口：把 tab 位置转成 page index 再切页。
     * smali 里 bindTabs 的点击回调直接调这一个静态方法。
     */
    public static void onTabClick(Activity act, int tab) {
        int page = tabToPage(tab);
        if (page >= 0) {
            ((UxShellActivity) act).switchTo(page);
        }
    }
}
