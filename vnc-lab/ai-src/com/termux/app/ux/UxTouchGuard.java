package com.termux.app.ux;

import android.content.Context;
import android.view.MotionEvent;
import android.widget.FrameLayout;

/**
 * A container that ignores the touches the auto clicker injects.
 *
 * <p>The clicker taps at the position of its marker, and the marker can easily sit on top of
 * Termux's own controls: the "开启" button of the tool page starts the run, and the very
 * click that starts it lands on that same button a second later. The button would then read
 * as a "stop" request and switch the run off again - the clicker clicks exactly once and
 * then silently stops.
 *
 * <p>Such an injected tap is not a user action, so it must not activate anything. This
 * container drops it before it reaches its children. Real touches are passed through
 * untouched.
 */
public class UxTouchGuard extends FrameLayout {

    public UxTouchGuard(Context c) {
        super(c);
    }

    @Override
    public boolean dispatchTouchEvent(MotionEvent event) {
        // Swallow the whole gesture: the down event as well as the move and up events that
        // follow it belong to the same injected tap.
        if (UxClickService.isInjectedEvent(event)) {
            return true;
        }
        return super.dispatchTouchEvent(event);
    }
}
