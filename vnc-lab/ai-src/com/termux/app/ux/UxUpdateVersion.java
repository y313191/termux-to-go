package com.termux.app.ux;

/**
 * 更新功能的内置版本号（字符串格式）。
 *
 * 格式：{@code rc0.118-v{M}.{MM}}，其中：
 * <ul>
 *   <li>{@code rc0.118} 是主版本（对应 Termux 0.118 基线的 release-candidate 标识，固定不变）；</li>
 *   <li>{@code v{M}.{MM}} 是迭代号：{@code M} 为大版本，{@code MM} 为小版本（两位小数）。</li>
 * </ul>
 * 每次小改动只给 {@code .MM} 加 1（如 {@code v13.01} → {@code v13.02}）；大改动才升 {@code M}。
 *
 * <p>build-svc.sh 在 {@code --release} 发布时会用 sed 精确改写下面的字符串，
 * 让它与 GitHub Release 的 tag 保持一致。请勿手动改格式（有 BEGIN/END 标记）。
 *
 * <p>版本比较统一走 {@link UxUpdateCard#versionValue(String)}：把迭代号转成可比较的
 * 单调整数（{@code M*1000 + MM}），旧纯数字 tag（如 {@code v13}）也映射到同一量纲
 * （{@code M*1000 + 0}），从而老设备能平滑升级到新格式。
 */
public final class UxUpdateVersion {
    // BUILD_VERSION_BEGIN
    public static final String LOCAL_VERSION = "rc0.118-v14.11";
    // BUILD_VERSION_END

    private UxUpdateVersion() {}

    public static String get() {
        return LOCAL_VERSION;
    }
}
