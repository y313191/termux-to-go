package com.termux.app.ux;

import android.annotation.SuppressLint;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.view.View;

/**
 * OpenCode 的方形 logo，按官方 favicon（512x512）的几何比例自绘，外层做圆角裁切。
 *
 * <p>为什么要自绘而不是用 {@code R.drawable}：本项目的 ux 代码是用 javac 单独编译后注入 dex 的，
 * 编译期没有生成 {@code R}，引用资源只能靠 {@code getIdentifier} 的字符串查找，不如直接画干净。
 * 图形数据来自 opencode.ai/favicon.svg：深底 #131010、白色「回」字外框、内部 #5A5858 实心块。
 */
public class UxOpenCodeIcon extends View {

    private static final int COLOR_BG = UxTokens.INK;
    private static final int COLOR_INNER = UxTokens.MUTED;
    private static final int COLOR_FRAME = UxTokens.ON_INK;

    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Path clip = new Path();
    private final Path frame = new Path();
    private final RectF box = new RectF();

    public UxOpenCodeIcon(Context context) {
        super(context);
        paint.setStyle(Paint.Style.FILL);
    }

    @SuppressLint("DrawAllocation")
    @Override
    protected void onDraw(Canvas canvas) {
        final float w = getWidth();
        final float h = getHeight();
        if (w <= 0 || h <= 0) {
            return;
        }
        final float size = Math.min(w, h);
        final float left = (w - size) / 2f;
        final float top = (h - size) / 2f;
        final float s = size / 512f; // 官方 viewBox 是 512

        box.set(left, top, left + size, top + size);
        clip.reset();
        clip.addRoundRect(box, size * 0.22f, size * 0.22f, Path.Direction.CW);

        canvas.save();
        canvas.clipPath(clip);

        paint.setColor(COLOR_BG);
        canvas.drawRect(box, paint);

        // 内部灰色实心块：(192,224)-(320,352)
        paint.setColor(COLOR_INNER);
        canvas.drawRect(left + 192 * s, top + 224 * s, left + 320 * s, top + 352 * s, paint);

        // 白色「回」字：外框 (128,96)-(384,416)，内框 (192,160)-(320,352) 用 even-odd 挖空
        frame.reset();
        frame.setFillType(Path.FillType.EVEN_ODD);
        frame.addRect(left + 128 * s, top + 96 * s, left + 384 * s, top + 416 * s, Path.Direction.CW);
        frame.addRect(left + 192 * s, top + 160 * s, left + 320 * s, top + 352 * s, Path.Direction.CW);
        paint.setColor(COLOR_FRAME);
        canvas.drawPath(frame, paint);

        canvas.restore();
    }
}
