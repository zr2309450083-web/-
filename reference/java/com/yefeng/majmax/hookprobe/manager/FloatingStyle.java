package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.InsetDrawable;
import android.graphics.drawable.RippleDrawable;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.wind.meditor.utils.NodeValue;
import java.util.Map;
import java.util.WeakHashMap;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.math.MathKt;
import kotlin.ranges.RangesKt;

/* JADX INFO: compiled from: AiFloatingStyle.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000h\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\b\n\u0002\b5\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\u0007\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0013\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\t\b\u0001\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u000e\u0010\u0019\u001a\u00020\u00122\u0006\u0010\u001a\u001a\u00020\u0012J\u000e\u0010\u001b\u001a\u00020\u00122\u0006\u0010\u001a\u001a\u00020\u0012J\u0006\u0010\u001c\u001a\u00020\u0012J\u000e\u0010\u001d\u001a\u00020\u00122\u0006\u0010\u001a\u001a\u00020\u0012J\u0006\u0010\u001e\u001a\u00020\u0012J\u000e\u0010E\u001a\u00020\u00122\u0006\u0010F\u001a\u00020\u0012J\u0016\u0010G\u001a\u00020H2\u0006\u0010I\u001a\u00020\u00112\u0006\u0010F\u001a\u00020\u0012J\u000e\u0010J\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0012J\u000e\u0010J\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020KJ\u0006\u0010L\u001a\u00020KJ\u0006\u0010M\u001a\u00020KJ\u0006\u0010N\u001a\u00020KJ\u0006\u0010O\u001a\u00020KJ3\u0010R\u001a\u00020S2\u0006\u0010T\u001a\u00020\u00122\b\b\u0002\u0010U\u001a\u00020K2\n\b\u0002\u0010V\u001a\u0004\u0018\u00010\u00122\b\b\u0002\u0010W\u001a\u00020\u0012¢\u0006\u0002\u0010XJ)\u0010Y\u001a\u00020S2\u0006\u0010T\u001a\u00020\u00122\n\b\u0002\u0010V\u001a\u0004\u0018\u00010\u00122\b\b\u0002\u0010W\u001a\u00020\u0012¢\u0006\u0002\u0010ZJ\u0016\u0010[\u001a\u00020\\2\u0006\u0010\u001a\u001a\u00020\u00122\u0006\u0010]\u001a\u00020^J\u000e\u0010_\u001a\u00020\\2\u0006\u0010`\u001a\u00020^J\u0006\u0010a\u001a\u00020\\J\u0006\u0010b\u001a\u00020\\J3\u0010c\u001a\u00020\\2\u0006\u0010T\u001a\u00020\u00122\b\b\u0002\u0010U\u001a\u00020K2\n\b\u0002\u0010V\u001a\u0004\u0018\u00010\u00122\b\b\u0002\u0010d\u001a\u00020\u0012¢\u0006\u0002\u0010eJ\u000e\u0010f\u001a\u00020\\2\u0006\u0010T\u001a\u00020\u0012J\u000e\u0010g\u001a\u00020S2\u0006\u0010\u001a\u001a\u00020\u0012J\u0018\u0010h\u001a\u00020S2\u0006\u0010T\u001a\u00020\u00122\b\b\u0002\u0010U\u001a\u00020KJ\u0006\u0010i\u001a\u00020\\J\u0006\u0010j\u001a\u00020\\J\u0006\u0010k\u001a\u00020\\J\u000e\u0010l\u001a\u00020\\2\u0006\u0010m\u001a\u00020^J\u0010\u0010n\u001a\u00020\\2\b\b\u0002\u0010o\u001a\u00020\u0012J\u0010\u0010p\u001a\u00020K2\u0006\u0010o\u001a\u00020\u0012H\u0002J,\u0010q\u001a\u00020\u00112\u0006\u0010\u0013\u001a\u00020r2\b\b\u0002\u0010o\u001a\u00020K2\b\b\u0002\u0010F\u001a\u00020\u00122\b\b\u0002\u0010s\u001a\u00020^J\u0010\u0010t\u001a\u00020u2\b\b\u0002\u0010v\u001a\u00020\u0012J\u0010\u0010w\u001a\u00020x2\b\b\u0002\u0010v\u001a\u00020\u0012J\u0006\u0010/\u001a\u00020xJ\"\u0010y\u001a\u00020\u00112\u0006\u0010\u0013\u001a\u00020r2\b\b\u0002\u0010o\u001a\u00020K2\b\b\u0002\u0010F\u001a\u00020\u0012J\u000e\u0010z\u001a\u00020\u00112\u0006\u0010\u0013\u001a\u00020rJ\u000e\u0010{\u001a\u00020x2\u0006\u0010|\u001a\u00020^J\u0010\u0010}\u001a\u00020\u00122\u0006\u0010~\u001a\u00020\u0012H\u0002J\u0015\u0010\u007f\u001a\u00020\u0012*\u00020\u00122\u0007\u0010\u0080\u0001\u001a\u00020\u0012H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u0011\u0010\u0006\u001a\u00020\u00038F¢\u0006\u0006\u001a\u0004\b\u0007\u0010\bR\u001a\u0010\t\u001a\u00020\nX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000b\u0010\f\"\u0004\b\r\u0010\u000eR\u001a\u0010\u000f\u001a\u000e\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\u00120\u0010X\u0082\u0004¢\u0006\u0002\n\u0000R$\u0010\u0014\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0012@FX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0015\u0010\u0016\"\u0004\b\u0017\u0010\u0018R\u0011\u0010\u001f\u001a\u00020\u00128F¢\u0006\u0006\u001a\u0004\b \u0010\u0016R\u0011\u0010!\u001a\u00020\u00128F¢\u0006\u0006\u001a\u0004\b\"\u0010\u0016R\u0011\u0010#\u001a\u00020\u00128F¢\u0006\u0006\u001a\u0004\b$\u0010\u0016R\u0011\u0010%\u001a\u00020\u0012¢\u0006\b\n\u0000\u001a\u0004\b&\u0010\u0016R\u0014\u0010'\u001a\u00020\u0012X\u0086D¢\u0006\b\n\u0000\u001a\u0004\b(\u0010\u0016R\u0014\u0010)\u001a\u00020\u0012X\u0086D¢\u0006\b\n\u0000\u001a\u0004\b*\u0010\u0016R\u0011\u0010+\u001a\u00020\u00128F¢\u0006\u0006\u001a\u0004\b,\u0010\u0016R\u0011\u0010-\u001a\u00020\u00128F¢\u0006\u0006\u001a\u0004\b.\u0010\u0016R\u0011\u0010/\u001a\u00020\u00128F¢\u0006\u0006\u001a\u0004\b0\u0010\u0016R\u0011\u00101\u001a\u00020\u0012¢\u0006\b\n\u0000\u001a\u0004\b2\u0010\u0016R\u0011\u00103\u001a\u00020\u0012¢\u0006\b\n\u0000\u001a\u0004\b4\u0010\u0016R\u0011\u00105\u001a\u00020\u0012¢\u0006\b\n\u0000\u001a\u0004\b6\u0010\u0016R\u0011\u00107\u001a\u00020\u0012¢\u0006\b\n\u0000\u001a\u0004\b8\u0010\u0016R\u0011\u00109\u001a\u00020\u0012¢\u0006\b\n\u0000\u001a\u0004\b:\u0010\u0016R\u0011\u0010;\u001a\u00020\u00128F¢\u0006\u0006\u001a\u0004\b<\u0010\u0016R\u0011\u0010=\u001a\u00020\u00128F¢\u0006\u0006\u001a\u0004\b>\u0010\u0016R\u0011\u0010?\u001a\u00020\u00128F¢\u0006\u0006\u001a\u0004\b@\u0010\u0016R\u0011\u0010A\u001a\u00020\u00128F¢\u0006\u0006\u001a\u0004\bB\u0010\u0016R\u0011\u0010C\u001a\u00020\u00128F¢\u0006\u0006\u001a\u0004\bD\u0010\u0016R\u0014\u0010P\u001a\u00020\u0012X\u0086D¢\u0006\b\n\u0000\u001a\u0004\bQ\u0010\u0016¨\u0006\u0081\u0001"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/FloatingStyle;", "", "context", "Landroid/content/Context;", "<init>", "(Landroid/content/Context;)V", "host", "getHost", "()Landroid/content/Context;", NodeValue.Application.THEME, "Lcom/yefeng/majmax/hookprobe/manager/FloatingTheme;", "getTheme", "()Lcom/yefeng/majmax/hookprobe/manager/FloatingTheme;", "setTheme", "(Lcom/yefeng/majmax/hookprobe/manager/FloatingTheme;)V", "textColors", "Ljava/util/WeakHashMap;", "Landroid/widget/TextView;", "", "value", "backgroundOpacity", "getBackgroundOpacity", "()I", "setBackgroundOpacity", "(I)V", "panelColor", "alphaPercent", "bubbleColor", "panelStroke", "cardColor", "cardStroke", "accent", "getAccent", "accentSoft", "getAccentSoft", "accentText", "getAccentText", "onAccent", "getOnAccent", "ink", "getInk", "inkSoft", "getInkSoft", "muted", "getMuted", "faint", "getFaint", "divider", "getDivider", "danger", "getDanger", "dangerTrack", "getDangerTrack", "dangerStroke", "getDangerStroke", "warn", "getWarn", "good", "getGood", "trackOff", "getTrackOff", "ripple", "getRipple", "tabSelectedFill", "getTabSelectedFill", "tabTrack", "getTabTrack", "tabText", "getTabText", "textInk", "color", "textColor", "", "view", "dp", "", "bubbleRadius", "panelRadius", "innerRadius", "capsuleRadius", "touchTarget", "getTouchTarget", "shape", "Landroid/graphics/drawable/GradientDrawable;", "fill", "radius", "stroke", "strokeWidth", "(IFLjava/lang/Integer;I)Landroid/graphics/drawable/GradientDrawable;", "circle", "(ILjava/lang/Integer;I)Landroid/graphics/drawable/GradientDrawable;", "panelBackground", "Landroid/graphics/drawable/Drawable;", "collapsed", "", "statusPill", "live", "switchThumb", "switchTrack", "tinted", "pressed", "(IFLjava/lang/Integer;I)Landroid/graphics/drawable/Drawable;", "capsule", "card", "pill", "valueTag", "dangerOutline", "tabTrackBar", "tabBackground", "selected", "chromeButton", "size", "circleRadius", "text", "", "bold", "row", "Landroid/widget/LinearLayout;", "height", "spacer", "Landroid/view/View;", "centered", "section", "statusDot", AssistLaunch.RUNNING, "alpha", "percent", "composite", "base", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class FloatingStyle {
    public static final int $stable = 8;
    private int backgroundOpacity;
    private final Context context;
    private final int danger;
    private final int dangerStroke;
    private final int dangerTrack;
    private final int good;
    private final int ink;
    private final int inkSoft;
    private final int onAccent;
    private final WeakHashMap<TextView, Integer> textColors;
    private FloatingTheme theme;
    private final int touchTarget;
    private final int warn;

    public FloatingStyle(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        this.context = context;
        this.theme = FloatingTheme.INSTANCE.fromKey(context.getSharedPreferences(FloatingBallVisibility.PREFS, 0).getString(NodeValue.Application.THEME, null));
        this.textColors = new WeakHashMap<>();
        this.backgroundOpacity = RangesKt.coerceIn(context.getSharedPreferences(FloatingBallVisibility.PREFS, 0).getInt("opacity", 100), 25, 100);
        this.onAccent = Color.rgb(45, 38, 48);
        this.ink = BrandPalette.FLOATING_INK;
        this.inkSoft = BrandPalette.FLOATING_INK_SOFT;
        this.danger = Color.rgb(240, 136, 136);
        this.dangerTrack = Color.argb(18, 240, 136, 136);
        this.dangerStroke = Color.argb(100, 240, 136, 136);
        this.warn = Color.rgb(233, 194, 133);
        this.good = Color.rgb(120, 216, 178);
        this.touchTarget = 44;
    }

    /* JADX INFO: renamed from: getHost, reason: from getter */
    public final Context getContext() {
        return this.context;
    }

    public final FloatingTheme getTheme() {
        return this.theme;
    }

    public final void setTheme(FloatingTheme floatingTheme) {
        Intrinsics.checkNotNullParameter(floatingTheme, "<set-?>");
        this.theme = floatingTheme;
    }

    public final int getBackgroundOpacity() {
        return this.backgroundOpacity;
    }

    public final void setBackgroundOpacity(int i) {
        int i2 = this.backgroundOpacity;
        this.backgroundOpacity = RangesKt.coerceIn(i, 25, 100);
        for (Map.Entry<TextView, Integer> entry : this.textColors.entrySet()) {
            TextView key = entry.getKey();
            Integer value = entry.getValue();
            int currentTextColor = key.getCurrentTextColor();
            Intrinsics.checkNotNull(value);
            if (currentTextColor == AiFloatingStyleKt.floatingTextInk(i2, value.intValue(), this.theme.getMuted(), this.theme.getFaint())) {
                key.setTextColor(textInk(value.intValue()));
            }
        }
    }

    public final int panelColor(int alphaPercent) {
        return composite(alpha(alphaPercent), this.theme.getPanelTop());
    }

    public final int bubbleColor(int alphaPercent) {
        return composite(alpha(alphaPercent), this.theme.getPanelBottom());
    }

    public final int panelStroke() {
        return this.theme.getCardStroke();
    }

    public final int cardColor(int alphaPercent) {
        return composite(alpha(alphaPercent), this.theme.getCard());
    }

    public final int cardStroke() {
        return this.theme.getCardStroke();
    }

    public final int getAccent() {
        return this.theme.getAccent();
    }

    public final int getAccentSoft() {
        return AiFloatingStyleKt.compositeFloatingAlpha(30, getAccent());
    }

    public final int getAccentText() {
        return getAccent();
    }

    public final int getOnAccent() {
        return this.onAccent;
    }

    public final int getInk() {
        return this.ink;
    }

    public final int getInkSoft() {
        return this.inkSoft;
    }

    public final int getMuted() {
        return this.theme.getMuted();
    }

    public final int getFaint() {
        return this.theme.getFaint();
    }

    public final int getDivider() {
        return AiFloatingStyleKt.compositeFloatingAlpha(115, this.theme.getCardStroke());
    }

    public final int getDanger() {
        return this.danger;
    }

    public final int getDangerTrack() {
        return this.dangerTrack;
    }

    public final int getDangerStroke() {
        return this.dangerStroke;
    }

    public final int getWarn() {
        return this.warn;
    }

    public final int getGood() {
        return this.good;
    }

    public final int getTrackOff() {
        return this.theme.getTrack();
    }

    public final int getRipple() {
        return AiFloatingStyleKt.compositeFloatingAlpha(35, getAccent());
    }

    public final int getTabSelectedFill() {
        return getAccent();
    }

    public final int getTabTrack() {
        return this.theme.getTabTrack();
    }

    public final int getTabText() {
        return getMuted();
    }

    public final int textInk(int color) {
        return AiFloatingStyleKt.floatingTextInk(this.backgroundOpacity, color, this.theme.getMuted(), this.theme.getFaint());
    }

    public final void textColor(TextView view, int color) {
        Intrinsics.checkNotNullParameter(view, "view");
        this.textColors.put(view, Integer.valueOf(color));
        view.setTextColor(textInk(color));
    }

    public final int dp(int value) {
        return MathKt.roundToInt(value * this.context.getResources().getDisplayMetrics().density);
    }

    public final int dp(float value) {
        return MathKt.roundToInt(value * this.context.getResources().getDisplayMetrics().density);
    }

    public final float bubbleRadius() {
        return dp(26);
    }

    public final float panelRadius() {
        return dp(20);
    }

    public final float innerRadius() {
        return dp(14);
    }

    public final float capsuleRadius() {
        return dp(16);
    }

    public final int getTouchTarget() {
        return this.touchTarget;
    }

    public static /* synthetic */ GradientDrawable shape$default(FloatingStyle floatingStyle, int i, float f, Integer num, int i2, int i3, Object obj) {
        if ((i3 & 2) != 0) {
            f = floatingStyle.innerRadius();
        }
        if ((i3 & 4) != 0) {
            num = null;
        }
        if ((i3 & 8) != 0) {
            i2 = 1;
        }
        return floatingStyle.shape(i, f, num, i2);
    }

    public final GradientDrawable shape(int fill, float radius, Integer stroke, int strokeWidth) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(0);
        gradientDrawable.setColor(fill);
        gradientDrawable.setCornerRadius(radius);
        if (stroke != null) {
            gradientDrawable.setStroke(RangesKt.coerceAtLeast(dp(strokeWidth * 0.5f), 1), stroke.intValue());
        }
        return gradientDrawable;
    }

    public static /* synthetic */ GradientDrawable circle$default(FloatingStyle floatingStyle, int i, Integer num, int i2, int i3, Object obj) {
        if ((i3 & 2) != 0) {
            num = null;
        }
        if ((i3 & 4) != 0) {
            i2 = 1;
        }
        return floatingStyle.circle(i, num, i2);
    }

    public final GradientDrawable circle(int fill, Integer stroke, int strokeWidth) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(1);
        gradientDrawable.setColor(fill);
        if (stroke != null) {
            gradientDrawable.setStroke(RangesKt.coerceAtLeast(dp(strokeWidth), 1), stroke.intValue());
        }
        return gradientDrawable;
    }

    public final Drawable panelBackground(int alphaPercent, boolean collapsed) {
        if (collapsed) {
            return shape$default(this, bubbleColor(alphaPercent), bubbleRadius(), Integer.valueOf(panelStroke()), 0, 8, null);
        }
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{panelColor(alphaPercent), composite(alpha(alphaPercent), this.theme.getPanelBottom())});
        gradientDrawable.setCornerRadius(panelRadius());
        gradientDrawable.setStroke(RangesKt.coerceAtLeast(dp(0.5f), 1), panelStroke());
        return gradientDrawable;
    }

    public final Drawable statusPill(boolean live) {
        return shape$default(this, live ? AiFloatingStyleKt.compositeFloatingAlpha(28, this.good) : getTabTrack(), dp(14), null, 0, 12, null);
    }

    public final Drawable switchThumb() {
        GradientDrawable gradientDrawableCircle$default = circle$default(this, Color.rgb(255, 248, 236), null, 0, 6, null);
        gradientDrawableCircle$default.setSize(dp(18), dp(18));
        return gradientDrawableCircle$default;
    }

    public final Drawable switchTrack() {
        GradientDrawable gradientDrawableShape$default = shape$default(this, getTrackOff(), dp(12), null, 0, 12, null);
        gradientDrawableShape$default.setSize(dp(38), dp(24));
        return gradientDrawableShape$default;
    }

    public static /* synthetic */ Drawable tinted$default(FloatingStyle floatingStyle, int i, float f, Integer num, int i2, int i3, Object obj) {
        if ((i3 & 2) != 0) {
            f = floatingStyle.innerRadius();
        }
        if ((i3 & 4) != 0) {
            num = null;
        }
        if ((i3 & 8) != 0) {
            i2 = floatingStyle.getRipple();
        }
        return floatingStyle.tinted(i, f, num, i2);
    }

    public final Drawable tinted(int fill, float radius, Integer stroke, int pressed) {
        return new RippleDrawable(ColorStateList.valueOf(pressed), shape$default(this, fill, radius, stroke, 0, 8, null), shape$default(this, -1, radius, null, 0, 12, null));
    }

    public final Drawable capsule(int fill) {
        return tinted$default(this, fill, capsuleRadius(), null, 0, 12, null);
    }

    public final GradientDrawable card(int alphaPercent) {
        return shape(cardColor(alphaPercent), innerRadius(), Integer.valueOf(cardStroke()), 1);
    }

    public static /* synthetic */ GradientDrawable pill$default(FloatingStyle floatingStyle, int i, float f, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            f = floatingStyle.dp(11);
        }
        return floatingStyle.pill(i, f);
    }

    public final GradientDrawable pill(int fill, float radius) {
        return shape$default(this, fill, radius, null, 0, 12, null);
    }

    public final Drawable valueTag() {
        return shape(getAccentSoft(), dp(14), Integer.valueOf(AiFloatingStyleKt.compositeFloatingAlpha(65, getAccent())), 1);
    }

    public final Drawable dangerOutline() {
        return tinted$default(this, this.dangerTrack, capsuleRadius(), Integer.valueOf(this.dangerStroke), 0, 8, null);
    }

    public final Drawable tabTrackBar() {
        return shape$default(this, getTabTrack(), dp(14), null, 0, 12, null);
    }

    public final Drawable tabBackground(boolean selected) {
        return selected ? tinted$default(this, getTabSelectedFill(), dp(12), null, 0, 12, null) : tinted$default(this, 0, dp(12), null, 0, 12, null);
    }

    public static /* synthetic */ Drawable chromeButton$default(FloatingStyle floatingStyle, int i, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            i = 32;
        }
        return floatingStyle.chromeButton(i);
    }

    public final Drawable chromeButton(int size) {
        int iDp = dp(RangesKt.coerceAtLeast(this.touchTarget - size, 0) / 2.0f);
        return new RippleDrawable(ColorStateList.valueOf(getRipple()), new InsetDrawable((Drawable) shape$default(this, AiFloatingStyleKt.compositeFloatingAlpha(150, getTabTrack()), dp(8), null, 0, 12, null), iDp), new InsetDrawable((Drawable) shape$default(this, -1, dp(8), null, 0, 12, null), iDp));
    }

    private final float circleRadius(int size) {
        return (size * this.context.getResources().getDisplayMetrics().density) / 2.0f;
    }

    public static /* synthetic */ TextView text$default(FloatingStyle floatingStyle, String str, float f, int i, boolean z, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            f = 13.0f;
        }
        if ((i2 & 4) != 0) {
            i = floatingStyle.inkSoft;
        }
        if ((i2 & 8) != 0) {
            z = false;
        }
        return floatingStyle.text(str, f, i, z);
    }

    public final TextView text(String value, float size, int color, boolean bold) {
        Intrinsics.checkNotNullParameter(value, "value");
        TextView textView = new TextView(this.context);
        textView.setText(value);
        textView.setTextSize(size);
        textColor(textView, color);
        textView.setTypeface(Typeface.create(Typeface.DEFAULT, bold ? 1 : 0));
        textView.setFontFeatureSettings("tnum");
        textView.setIncludeFontPadding(false);
        textView.setGravity(16);
        textView.setLineSpacing(dp(2), 1.0f);
        return textView;
    }

    public static /* synthetic */ LinearLayout row$default(FloatingStyle floatingStyle, int i, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            i = 52;
        }
        return floatingStyle.row(i);
    }

    public final LinearLayout row(int height) {
        LinearLayout linearLayout = new LinearLayout(this.context);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setMinimumHeight(dp(RangesKt.coerceAtLeast(height, this.touchTarget)));
        linearLayout.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        return linearLayout;
    }

    public static /* synthetic */ View spacer$default(FloatingStyle floatingStyle, int i, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            i = 6;
        }
        return floatingStyle.spacer(i);
    }

    public final View spacer(int height) {
        View view = new View(this.context);
        view.setLayoutParams(new LinearLayout.LayoutParams(-1, dp(height)));
        return view;
    }

    public final View divider() {
        View view = new View(this.context);
        view.setBackgroundColor(getDivider());
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, RangesKt.coerceAtLeast(dp(1), 1));
        layoutParams.topMargin = dp(6);
        layoutParams.bottomMargin = dp(6);
        view.setLayoutParams(layoutParams);
        return view;
    }

    public static /* synthetic */ TextView centered$default(FloatingStyle floatingStyle, String str, float f, int i, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            f = 12.0f;
        }
        if ((i2 & 4) != 0) {
            i = floatingStyle.getMuted();
        }
        return floatingStyle.centered(str, f, i);
    }

    public final TextView centered(String value, float size, int color) {
        Intrinsics.checkNotNullParameter(value, "value");
        TextView textViewText$default = text$default(this, value, size, color, false, 8, null);
        textViewText$default.setGravity(17);
        return textViewText$default;
    }

    public final TextView section(String value) {
        Intrinsics.checkNotNullParameter(value, "value");
        TextView textViewText = text(value, 10.0f, getMuted(), true);
        textViewText.setPadding(dp(2), 0, 0, dp(4));
        return textViewText;
    }

    public final View statusDot(boolean running) {
        View view = new View(this.context);
        view.setBackground(circle$default(this, running ? this.good : Color.rgb(96, 108, 128), null, 0, 6, null));
        view.setLayoutParams(new LinearLayout.LayoutParams(dp(8), dp(8)));
        return view;
    }

    private final int alpha(int percent) {
        return AiFloatingStyleKt.floatingAlphaOfPercent(percent);
    }

    private final int composite(int i, int i2) {
        return AiFloatingStyleKt.compositeFloatingAlpha(i, i2);
    }
}
