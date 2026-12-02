package com.termux.app.ux;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.view.View;

/**
 * 青龙面板的入口图标：青绿渐变圆角方块 + 白色「青」字。
 *
 * <p>和 {@link UxOpenCodeIcon} 一样自绘，不用 {@code R.drawable} —— ux 代码是 javac 单独编译后
 * 注入 dex 的，编译期没有生成 {@code R}。青龙官方 logo 是一条龙，19dp 下糊成一团，
 * 这里退化成「深青底 + 单字」，在抽屉 38dp 见方里辨识度更高。
 */
public class UxQinglongIcon extends View {

    private static final int COLOR_TOP = 0xFF11806A;
    private static final int COLOR_BOTTOM = 0xFF0B5F52;
    private static final int COLOR_TEXT = 0xFFFFFFFF;

    private final Paint bgPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint textPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Path clip = new Path();
    private final RectF box = new RectF();

    public UxQinglongIcon(Context context) {
        super(context);
        textPaint.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        textPaint.setTextAlign(Paint.Align.CENTER);
        textPaint.setColor(COLOR_TEXT);
    }

    @Override
    protected void onDraw(Canvas canvas) {
        final float w = getWidth();
        final float h = getHeight();
        if (w <= 0 || h <= 0) {
            return;
        }
        final float r = Math.min(w, h) * 0.22f;

        box.set(0, 0, w, h);
        clip.reset();
        clip.addRoundRect(box, r, r, Path.Direction.CW);
        canvas.save();
        canvas.clipPath(clip);

        bgPaint.setShader(new LinearGradient(0, 0, w, h, COLOR_TOP, COLOR_BOTTOM, Shader.TileMode.CLAMP));
        canvas.drawRect(box, bgPaint);
        bgPaint.setShader(null);

        textPaint.setTextSize(h * 0.62f);
        Paint.FontMetrics fm = textPaint.getFontMetrics();
        float baseline = h / 2f - (fm.ascent + fm.descent) / 2f;
        canvas.drawText("青", w / 2f, baseline, textPaint);

        canvas.restore();
    }
}
