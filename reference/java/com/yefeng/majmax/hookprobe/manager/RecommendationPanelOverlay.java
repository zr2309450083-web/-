package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.text.TextPaint;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.WindowManager;
import android.view.WindowMetrics;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.core.app.NotificationCompat;
import com.google.common.primitives.Ints;
import com.yefeng.majmax.hookprobe.helper.GameMenuText;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.ranges.RangesKt;
import kotlin.sequences.SequencesKt;
import kotlin.text.StringsKt;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: RecommendationPanelOverlay.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000P\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\b\f\b\u0001\u0018\u0000 &2\u00020\u0001:\u0001&B\u001b\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\u001c\u0010\u001a\u001a\u00020\u001b2\b\u0010\u001c\u001a\u0004\u0018\u00010\u000f2\b\b\u0002\u0010\u0004\u001a\u00020\u0018H\u0007J\b\u0010\u001d\u001a\u00020\u001bH\u0002J\b\u0010\u001e\u001a\u00020\u0016H\u0002J\b\u0010\u001f\u001a\u00020\u001bH\u0002J\u0018\u0010 \u001a\u00020\u001b2\b\u0010!\u001a\u0004\u0018\u00010\u00112\u0006\u0010\"\u001a\u00020\u0018J\u0010\u0010#\u001a\u00020\u001b2\u0006\u0010$\u001a\u00020\rH\u0002J\u0006\u0010%\u001a\u00020\u001bR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u0018\u0010\b\u001a\n \n*\u0004\u0018\u00010\t0\tX\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u000bR\u0010\u0010\f\u001a\u0004\u0018\u00010\rX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0013X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0013X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u0018X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006'"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;", "", "context", "Landroid/content/Context;", "host", "Landroid/view/ViewGroup;", "<init>", "(Landroid/content/Context;Landroid/view/ViewGroup;)V", "windows", "Landroid/view/WindowManager;", "kotlin.jvm.PlatformType", "Landroid/view/WindowManager;", "root", "Landroid/widget/FrameLayout;", "signature", "", "lastResult", "Lorg/json/JSONObject;", "renderedWidth", "", "renderedHeight", "language", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "languageSeeded", "", "hostTagSeen", "setLanguageTag", "", "tag", "refreshOverlayLanguage", "seedLanguage", "ensureLanguage", "update", "result", "enabled", "positionPanel", "frame", "close", "Companion", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class RecommendationPanelOverlay {
    private static final int WRAP_LINES = 2;
    private final Context context;
    private final ViewGroup host;
    private boolean hostTagSeen;
    private ManagerLanguage language;
    private boolean languageSeeded;
    private JSONObject lastResult;
    private int renderedHeight;
    private int renderedWidth;
    private FrameLayout root;
    private String signature;
    private final WindowManager windows;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;

    public final void setLanguageTag(String str) throws JSONException {
        setLanguageTag$default(this, str, false, 2, null);
    }

    public RecommendationPanelOverlay(Context context, ViewGroup viewGroup) {
        Intrinsics.checkNotNullParameter(context, "context");
        this.context = context;
        this.host = viewGroup;
        this.windows = (WindowManager) context.getSystemService(WindowManager.class);
        this.signature = "";
        this.language = ManagerLanguage.SIMPLIFIED;
    }

    public /* synthetic */ RecommendationPanelOverlay(Context context, ViewGroup viewGroup, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(context, (i & 2) != 0 ? null : viewGroup);
    }

    public static /* synthetic */ void setLanguageTag$default(RecommendationPanelOverlay recommendationPanelOverlay, String str, boolean z, int i, Object obj) throws JSONException {
        if ((i & 2) != 0) {
            z = false;
        }
        recommendationPanelOverlay.setLanguageTag(str, z);
    }

    public final void setLanguageTag(String tag, boolean host) throws JSONException {
        FrameLayout frameLayout;
        String str;
        ManagerLanguage managerLanguageLanguageOf = GameMenuText.INSTANCE.languageOf(tag, this.languageSeeded ? this.language : seedLanguage());
        if (host && (str = tag) != null && !StringsKt.isBlank(str)) {
            this.hostTagSeen = true;
        }
        if (managerLanguageLanguageOf == this.language && this.languageSeeded) {
            return;
        }
        this.language = managerLanguageLanguageOf;
        this.languageSeeded = true;
        JSONObject jSONObject = this.lastResult;
        if (jSONObject == null || (frameLayout = this.root) == null || frameLayout.getVisibility() != 0) {
            return;
        }
        update(jSONObject, true);
    }

    private final void refreshOverlayLanguage() throws JSONException {
        Object objM3584constructorimpl;
        FrameLayout frameLayout;
        if (this.host != null || this.hostTagSeen) {
            return;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            RecommendationPanelOverlay recommendationPanelOverlay = this;
            objM3584constructorimpl = Result.m3584constructorimpl(ManagerLanguageSettings.INSTANCE.readChoice(this.context).effective(ManagerSystemLanguage.INSTANCE.current()));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = null;
        }
        ManagerLanguage managerLanguage = (ManagerLanguage) objM3584constructorimpl;
        if (managerLanguage == null) {
            return;
        }
        if (managerLanguage == this.language && this.languageSeeded) {
            return;
        }
        this.language = managerLanguage;
        this.languageSeeded = true;
        JSONObject jSONObject = this.lastResult;
        if (jSONObject == null || (frameLayout = this.root) == null || frameLayout.getVisibility() != 0) {
            return;
        }
        FrameLayout frameLayout2 = this.root;
        if ((frameLayout2 != null ? frameLayout2.getParent() : null) != null) {
            update(jSONObject, true);
        }
    }

    private final ManagerLanguage seedLanguage() {
        Object objM3584constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            RecommendationPanelOverlay recommendationPanelOverlay = this;
            objM3584constructorimpl = Result.m3584constructorimpl(ManagerLanguageSettings.INSTANCE.readChoice(this.context).effective(ManagerSystemLanguage.INSTANCE.current()));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        ManagerLanguage managerLanguage = ManagerLanguage.SIMPLIFIED;
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = managerLanguage;
        }
        ManagerLanguage managerLanguage2 = (ManagerLanguage) objM3584constructorimpl;
        this.language = managerLanguage2;
        this.languageSeeded = true;
        return managerLanguage2;
    }

    private final void ensureLanguage() {
        if (this.languageSeeded) {
            return;
        }
        seedLanguage();
    }

    /* JADX WARN: Code duplicated, block: B:23:0x0063  */
    /* JADX WARN: Code duplicated, block: B:25:0x0067  */
    /* JADX WARN: Code duplicated, block: B:28:0x0079  */
    /* JADX WARN: Code duplicated, block: B:30:0x007c A[PHI: r15
  0x007c: PHI (r15v19 java.lang.Integer) = (r15v7 java.lang.Integer), (r15v23 java.lang.Integer) binds: [B:29:0x007a, B:21:0x0060] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:31:0x0081  */
    /* JADX WARN: Code duplicated, block: B:40:0x00a7  */
    /* JADX WARN: Code duplicated, block: B:42:0x00ab  */
    /* JADX WARN: Code duplicated, block: B:45:0x00bd  */
    /* JADX WARN: Code duplicated, block: B:47:0x00c0 A[PHI: r1
  0x00c0: PHI (r1v22 java.lang.Integer) = (r1v11 java.lang.Integer), (r1v26 java.lang.Integer) binds: [B:46:0x00be, B:38:0x00a4] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:48:0x00c5  */
    /* JADX WARN: Type inference failed for: r6v12, types: [com.yefeng.majmax.hookprobe.manager.RecommendationPanelOverlay$update$frame$1] */
    public final void update(JSONObject result, boolean enabled) throws JSONException {
        ViewGroup viewGroup;
        Integer numValueOf;
        int iIntValue;
        ViewGroup viewGroup2;
        Integer numValueOf2;
        int iIntValue2;
        FrameLayout frameLayout;
        refreshOverlayLanguage();
        ensureLanguage();
        boolean zContains = CollectionsKt.contains(CollectionsKt.listOf(new String[]{"live", "demo"}), result != null ? result.optString(NotificationCompat.CATEGORY_STATUS) : null);
        if (!enabled || !zContains) {
            FrameLayout frameLayout2 = this.root;
            if (frameLayout2 != null) {
                frameLayout2.setVisibility(4);
                return;
            }
            return;
        }
        if (result == null) {
            return;
        }
        this.lastResult = result;
        JSONObject jSONObjectOptJSONObject = result.optJSONObject("recommendationPanel");
        if (jSONObjectOptJSONObject == null) {
            jSONObjectOptJSONObject = INSTANCE.dataFor(result);
        }
        List<Companion.DisplayLine> listDisplayLines$MajsoulHookProbe_arm64Release = INSTANCE.displayLines$MajsoulHookProbe_arm64Release(jSONObjectOptJSONObject, this.language);
        FrameLayout frameLayout3 = this.root;
        if (frameLayout3 != null) {
            numValueOf = Integer.valueOf(frameLayout3.getWidth());
            if (numValueOf.intValue() <= 0) {
                numValueOf = null;
            }
            if (numValueOf != null) {
                iIntValue = numValueOf.intValue();
            } else {
                viewGroup = this.host;
                if (viewGroup != null) {
                    numValueOf = Integer.valueOf(viewGroup.getWidth());
                    if (numValueOf.intValue() <= 0) {
                        numValueOf = null;
                    }
                } else {
                    numValueOf = null;
                }
                if (numValueOf != null) {
                    iIntValue = numValueOf.intValue();
                } else {
                    iIntValue = this.context.getResources().getDisplayMetrics().widthPixels;
                }
            }
        } else {
            viewGroup = this.host;
            if (viewGroup != null) {
                numValueOf = Integer.valueOf(viewGroup.getWidth());
                if (numValueOf.intValue() <= 0) {
                    numValueOf = null;
                }
            } else {
                numValueOf = null;
            }
            if (numValueOf != null) {
                iIntValue = numValueOf.intValue();
            } else {
                iIntValue = this.context.getResources().getDisplayMetrics().widthPixels;
            }
        }
        FrameLayout frameLayout4 = this.root;
        if (frameLayout4 != null) {
            numValueOf2 = Integer.valueOf(frameLayout4.getHeight());
            if (numValueOf2.intValue() <= 0) {
                numValueOf2 = null;
            }
            if (numValueOf2 != null) {
                iIntValue2 = numValueOf2.intValue();
            } else {
                viewGroup2 = this.host;
                if (viewGroup2 != null) {
                    numValueOf2 = Integer.valueOf(viewGroup2.getHeight());
                    if (numValueOf2.intValue() <= 0) {
                        numValueOf2 = null;
                    }
                } else {
                    numValueOf2 = null;
                }
                if (numValueOf2 != null) {
                    iIntValue2 = numValueOf2.intValue();
                } else {
                    iIntValue2 = this.context.getResources().getDisplayMetrics().heightPixels;
                }
            }
        } else {
            viewGroup2 = this.host;
            if (viewGroup2 != null) {
                numValueOf2 = Integer.valueOf(viewGroup2.getHeight());
                if (numValueOf2.intValue() <= 0) {
                    numValueOf2 = null;
                }
            } else {
                numValueOf2 = null;
            }
            if (numValueOf2 != null) {
                iIntValue2 = numValueOf2.intValue();
            } else {
                iIntValue2 = this.context.getResources().getDisplayMetrics().heightPixels;
            }
        }
        String str = iIntValue + "x" + iIntValue2 + ":" + this.language.name() + ":" + listDisplayLines$MajsoulHookProbe_arm64Release;
        FrameLayout frameLayout5 = this.root;
        if (frameLayout5 != null) {
            frameLayout5.setVisibility(0);
        }
        if (!Intrinsics.areEqual(str, this.signature) || this.root == null) {
            this.signature = str;
            this.renderedWidth = iIntValue;
            this.renderedHeight = iIntValue2;
            FrameLayout frameLayout6 = this.root;
            if (frameLayout6 == null) {
                final Context context = this.context;
                ?? r6 = new FrameLayout(context) { // from class: com.yefeng.majmax.hookprobe.manager.RecommendationPanelOverlay$update$frame$1
                    @Override // android.view.ViewGroup, android.view.View
                    public boolean dispatchTouchEvent(MotionEvent event) {
                        Intrinsics.checkNotNullParameter(event, NotificationCompat.CATEGORY_EVENT);
                        return false;
                    }

                    @Override // android.widget.FrameLayout, android.view.ViewGroup, android.view.View
                    protected void onLayout(boolean changed, int left, int top, int right, int bottom) {
                        if (this.this$0.host != null) {
                            this.this$0.positionPanel(this);
                        }
                        super.onLayout(changed, left, top, right, bottom);
                    }

                    @Override // android.view.View
                    protected void onSizeChanged(int w, int h, int oldw, int oldh) throws JSONException {
                        super.onSizeChanged(w, h, oldw, oldh);
                        if (this.this$0.root == this && getVisibility() == 0) {
                            if (w == this.this$0.renderedWidth && h == this.this$0.renderedHeight) {
                                return;
                            }
                            this.this$0.signature = "";
                            RecommendationPanelOverlay recommendationPanelOverlay = this.this$0;
                            recommendationPanelOverlay.update(recommendationPanelOverlay.lastResult, true);
                        }
                    }
                };
                r6.setClickable(false);
                r6.setFocusable(false);
                frameLayout = (FrameLayout) r6;
            } else {
                frameLayout = frameLayout6;
            }
            this.root = frameLayout;
            float f = this.context.getResources().getDisplayMetrics().density;
            float f2 = iIntValue2 / 1080.0f;
            float fCoerceAtLeast = RangesKt.coerceAtLeast((26.0f * f2) / this.context.getResources().getDisplayMetrics().scaledDensity, 10.0f);
            View childAt = frameLayout.getChildAt(0);
            LinearLayout linearLayout = childAt instanceof LinearLayout ? (LinearLayout) childAt : null;
            if (linearLayout == null) {
                linearLayout = new LinearLayout(this.context);
                linearLayout.setOrientation(1);
                int i = (int) (10 * f2);
                int i2 = (int) (9 * f2);
                linearLayout.setPadding(i, i2, i, i2);
                GradientDrawable gradientDrawable = new GradientDrawable();
                gradientDrawable.setColor(-568319701);
                gradientDrawable.setCornerRadius(8 * f);
                gradientDrawable.setStroke(1, -2005236846);
                linearLayout.setBackground(gradientDrawable);
                linearLayout.setClickable(false);
                linearLayout.setFocusable(false);
            }
            int i3 = (int) (10 * f2);
            int i4 = (int) (9 * f2);
            linearLayout.setPadding(i3, i4, i3, i4);
            while (linearLayout.getChildCount() > listDisplayLines$MajsoulHookProbe_arm64Release.size()) {
                linearLayout.removeViewAt(linearLayout.getChildCount() - 1);
            }
            int i5 = 0;
            for (Object obj : listDisplayLines$MajsoulHookProbe_arm64Release) {
                int i6 = i5 + 1;
                if (i5 < 0) {
                    CollectionsKt.throwIndexOverflow();
                }
                Companion.DisplayLine displayLine = (Companion.DisplayLine) obj;
                View childAt2 = linearLayout.getChildAt(i5);
                TextView textView = childAt2 instanceof TextView ? (TextView) childAt2 : null;
                if (textView == null) {
                    textView = new TextView(this.context);
                    textView.setClickable(false);
                    textView.setFocusable(false);
                    textView.setFontFeatureSettings("tnum");
                    linearLayout.addView(textView);
                }
                if (!Intrinsics.areEqual(textView.getText().toString(), displayLine.getText())) {
                    textView.setText(displayLine.getText());
                }
                float f3 = displayLine.getSmall() ? 0.77f * fCoerceAtLeast : fCoerceAtLeast;
                if (textView.getTextSize() != this.context.getResources().getDisplayMetrics().scaledDensity * f3) {
                    textView.setTextSize(f3);
                }
                if (textView.getMaxLines() != 2) {
                    textView.setMaxLines(2);
                }
                if (textView.getEllipsize() != null) {
                    textView.setEllipsize(null);
                }
                textView.setTextColor(displayLine.getGold() ? -16051 : -8861441);
                textView.setTypeface(Typeface.create(Typeface.DEFAULT, displayLine.getGold() ? 1 : 0));
                int i7 = (int) (3 * f2);
                textView.setPadding(0, i7, 0, i7);
                i5 = i6;
            }
            if (linearLayout.getParent() == null) {
                frameLayout.addView(linearLayout, new FrameLayout.LayoutParams(-2, -2));
            }
            positionPanel(frameLayout);
            if (frameLayout6 == null) {
                ViewGroup viewGroup3 = this.host;
                if (viewGroup3 != null) {
                    viewGroup3.addView(frameLayout, new FrameLayout.LayoutParams(-1, -1));
                    return;
                }
                WindowManager windowManager = this.windows;
                if (windowManager != null) {
                    WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams(-1, -1, 2038, 280, -3);
                    layoutParams.gravity = 8388659;
                    Unit unit = Unit.INSTANCE;
                    windowManager.addView(frameLayout, layoutParams);
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:13:0x0029 A[PHI: r4
  0x0029: PHI (r4v19 java.lang.Integer) = (r4v3 java.lang.Integer), (r4v6 java.lang.Integer) binds: [B:12:0x0027, B:20:0x0045] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:19:0x0044  */
    /* JADX WARN: Code duplicated, block: B:28:0x0069 A[PHI: r6
  0x0069: PHI (r6v22 java.lang.Integer) = (r6v8 java.lang.Integer), (r6v11 java.lang.Integer) binds: [B:27:0x0067, B:35:0x0085] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:34:0x0084  */
    public final void positionPanel(FrameLayout frame) {
        int iIntValue;
        int iIntValue2;
        int i;
        int iCoerceIn;
        WindowManager windowManager;
        WindowMetrics currentWindowMetrics;
        TextPaint paint;
        View childAt = frame.getChildAt(0);
        LinearLayout linearLayout = childAt instanceof LinearLayout ? (LinearLayout) childAt : null;
        if (linearLayout == null) {
            return;
        }
        Integer numValueOf = Integer.valueOf(frame.getWidth());
        if (numValueOf.intValue() <= 0) {
            numValueOf = null;
        }
        if (numValueOf == null) {
            ViewGroup viewGroup = this.host;
            if (viewGroup != null) {
                numValueOf = Integer.valueOf(viewGroup.getWidth());
                if (numValueOf.intValue() <= 0) {
                    numValueOf = null;
                }
            } else {
                numValueOf = null;
            }
            if (numValueOf != null) {
                iIntValue = numValueOf.intValue();
            } else {
                iIntValue = this.context.getResources().getDisplayMetrics().widthPixels;
            }
        } else {
            iIntValue = numValueOf.intValue();
        }
        Integer numValueOf2 = Integer.valueOf(frame.getHeight());
        if (numValueOf2.intValue() <= 0) {
            numValueOf2 = null;
        }
        if (numValueOf2 == null) {
            ViewGroup viewGroup2 = this.host;
            if (viewGroup2 != null) {
                numValueOf2 = Integer.valueOf(viewGroup2.getHeight());
                if (numValueOf2.intValue() <= 0) {
                    numValueOf2 = null;
                }
            } else {
                numValueOf2 = null;
            }
            if (numValueOf2 != null) {
                iIntValue2 = numValueOf2.intValue();
            } else {
                iIntValue2 = this.context.getResources().getDisplayMetrics().heightPixels;
            }
        } else {
            iIntValue2 = numValueOf2.intValue();
        }
        if (iIntValue <= 0 || iIntValue2 <= 0) {
            return;
        }
        View childAt2 = linearLayout.getChildAt(0);
        TextView textView = childAt2 instanceof TextView ? (TextView) childAt2 : null;
        float fMeasureText = (textView == null || (paint = textView.getPaint()) == null) ? iIntValue * 0.12f : paint.measureText(textView.getText().toString());
        float f = iIntValue2;
        float f2 = iIntValue;
        int iCoerceIn2 = RangesKt.coerceIn((int) (fMeasureText + linearLayout.getPaddingLeft() + linearLayout.getPaddingRight() + (0.008f * f)), RangesKt.coerceAtLeast((int) (0.1f * f2), 1), RangesKt.coerceAtLeast((int) (0.22f * f2), 1));
        int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(iCoerceIn2, Ints.MAX_POWER_OF_TWO);
        int iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(0, 0);
        linearLayout.measure(iMakeMeasureSpec, iMakeMeasureSpec2);
        int[] iArr = new int[2];
        Rect bounds = (this.host == null || Build.VERSION.SDK_INT < 30 || (windowManager = this.windows) == null || (currentWindowMetrics = windowManager.getCurrentWindowMetrics()) == null) ? null : currentWindowMetrics.getBounds();
        int iWidth = bounds != null ? bounds.width() : this.context.getResources().getDisplayMetrics().widthPixels;
        int iHeight = bounds != null ? bounds.height() : this.context.getResources().getDisplayMetrics().heightPixels;
        if (this.host != null) {
            frame.getLocationOnScreen(iArr);
        }
        int i2 = this.host != null ? (((int) (iHeight * 0.645f)) + (bounds != null ? bounds.top : 0)) - iArr[1] : (int) (0.645f * f);
        float f3 = f * 0.62f;
        if (linearLayout.getMeasuredHeight() > f3) {
            float measuredHeight = f3 / linearLayout.getMeasuredHeight();
            int i3 = 0;
            for (int childCount = linearLayout.getChildCount(); i3 < childCount; childCount = childCount) {
                View childAt3 = linearLayout.getChildAt(i3);
                TextView textView2 = childAt3 instanceof TextView ? (TextView) childAt3 : null;
                if (textView2 != null) {
                    textView2.setTextSize((textView2.getTextSize() / this.context.getResources().getDisplayMetrics().scaledDensity) * measuredHeight);
                    textView2.setPadding(0, 0, 0, 0);
                }
                i3++;
            }
            linearLayout.measure(iMakeMeasureSpec, iMakeMeasureSpec2);
        }
        if (this.host != null) {
            i = 0;
            iCoerceIn = RangesKt.coerceIn((((int) (iWidth * 0.21843435f)) + (bounds != null ? bounds.left : 0)) - iArr[0], 0, RangesKt.coerceAtLeast(iIntValue - iCoerceIn2, 0));
        } else {
            i = 0;
            iCoerceIn = (int) (f2 * 0.177f);
        }
        int iCoerceAtLeast = RangesKt.coerceAtLeast(i2 - linearLayout.getMeasuredHeight(), i);
        ViewGroup.LayoutParams layoutParams = linearLayout.getLayoutParams();
        FrameLayout.LayoutParams layoutParams2 = layoutParams instanceof FrameLayout.LayoutParams ? (FrameLayout.LayoutParams) layoutParams : null;
        if (layoutParams2 != null && layoutParams2.width == iCoerceIn2 && layoutParams2.leftMargin == iCoerceIn && layoutParams2.topMargin == iCoerceAtLeast) {
            return;
        }
        FrameLayout.LayoutParams layoutParams3 = new FrameLayout.LayoutParams(iCoerceIn2, -2);
        layoutParams3.leftMargin = iCoerceIn;
        layoutParams3.topMargin = iCoerceAtLeast;
        linearLayout.setLayoutParams(layoutParams3);
    }

    public final void close() {
        Object objM3584constructorimpl;
        Unit unit;
        FrameLayout frameLayout = this.root;
        if (frameLayout != null) {
            if (this.host != null) {
                ViewParent parent = frameLayout.getParent();
                ViewGroup viewGroup = parent instanceof ViewGroup ? (ViewGroup) parent : null;
                if (viewGroup != null) {
                    viewGroup.removeView(frameLayout);
                }
            } else {
                try {
                    Result.Companion companion = Result.INSTANCE;
                    RecommendationPanelOverlay recommendationPanelOverlay = this;
                    WindowManager windowManager = this.windows;
                    if (windowManager != null) {
                        windowManager.removeView(frameLayout);
                        unit = Unit.INSTANCE;
                    } else {
                        unit = null;
                    }
                    objM3584constructorimpl = Result.m3584constructorimpl(unit);
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
                }
                Result.m3583boximpl(objM3584constructorimpl);
            }
        }
        this.root = null;
        this.signature = "";
        this.lastResult = null;
    }

    /* JADX INFO: compiled from: RecommendationPanelOverlay.kt */
    @Metadata(d1 = {"\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\b\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0006\n\u0002\u0010\u0006\n\u0002\b\u0007\b\u0086\u0003\u0018\u00002\u00020\u0001:\u0001\u001cB\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u001b\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\b0\u00072\u0006\u0010\t\u001a\u00020\nH\u0000¢\u0006\u0002\b\u000bJ%\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\b0\u00072\u0006\u0010\t\u001a\u00020\n2\b\u0010\f\u001a\u0004\u0018\u00010\rH\u0000¢\u0006\u0002\b\u000bJ\u0018\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\n2\u0006\u0010\f\u001a\u00020\rH\u0002J\u0018\u0010\u0011\u001a\u00020\u000f2\u0006\u0010\u0012\u001a\u00020\u000f2\u0006\u0010\f\u001a\u00020\rH\u0002J\u000e\u0010\u0013\u001a\u00020\n2\u0006\u0010\u0014\u001a\u00020\nJ\u0019\u0010\u0015\u001a\u0004\u0018\u00010\u00162\u0006\u0010\u0017\u001a\u00020\nH\u0000¢\u0006\u0004\b\u0018\u0010\u0019J\u0010\u0010\u001a\u001a\u00020\u000f2\u0006\u0010\u001b\u001a\u00020\u000fH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000¨\u0006\u001d"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;", "", "<init>", "()V", "WRAP_LINES", "", "displayLines", "", "Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion$DisplayLine;", "data", "Lorg/json/JSONObject;", "displayLines$MajsoulHookProbe_arm64Release", "language", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "scoreValue", "", "v", "scoreLabel", "label", "dataFor", "result", "probabilityPercent", "", "row", "probabilityPercent$MajsoulHookProbe_arm64Release", "(Lorg/json/JSONObject;)Ljava/lang/Double;", "tileName", "tile", "DisplayLine", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final class Companion {

        /* JADX INFO: compiled from: RecommendationPanelOverlay.kt */
        @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
        public /* synthetic */ class WhenMappings {
            public static final /* synthetic */ int[] $EnumSwitchMapping$0;

            static {
                int[] iArr = new int[ManagerLanguage.values().length];
                try {
                    iArr[ManagerLanguage.ENGLISH.ordinal()] = 1;
                } catch (NoSuchFieldError unused) {
                }
                try {
                    iArr[ManagerLanguage.JAPANESE.ordinal()] = 2;
                } catch (NoSuchFieldError unused2) {
                }
                try {
                    iArr[ManagerLanguage.SIMPLIFIED.ordinal()] = 3;
                } catch (NoSuchFieldError unused3) {
                }
                try {
                    iArr[ManagerLanguage.TRADITIONAL.ordinal()] = 4;
                } catch (NoSuchFieldError unused4) {
                }
                $EnumSwitchMapping$0 = iArr;
            }
        }

        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        /* JADX INFO: compiled from: RecommendationPanelOverlay.kt */
        @Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u000f\n\u0002\u0010\b\n\u0002\b\u0002\b\u0081\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0005HÆ\u0003J'\u0010\u0011\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00052\b\u0010\u0013\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0014\u001a\u00020\u0015HÖ\u0001J\t\u0010\u0016\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0006\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\f¨\u0006\u0017"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion$DisplayLine;", "", "text", "", "gold", "", "small", "<init>", "(Ljava/lang/String;ZZ)V", "getText", "()Ljava/lang/String;", "getGold", "()Z", "getSmall", "component1", "component2", "component3", "copy", "equals", "other", "hashCode", "", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
        public static final /* data */ class DisplayLine {
            public static final int $stable = 0;
            private final boolean gold;
            private final boolean small;
            private final String text;

            public static /* synthetic */ DisplayLine copy$default(DisplayLine displayLine, String str, boolean z, boolean z2, int i, Object obj) {
                if ((i & 1) != 0) {
                    str = displayLine.text;
                }
                if ((i & 2) != 0) {
                    z = displayLine.gold;
                }
                if ((i & 4) != 0) {
                    z2 = displayLine.small;
                }
                return displayLine.copy(str, z, z2);
            }

            /* JADX INFO: renamed from: component1, reason: from getter */
            public final String getText() {
                return this.text;
            }

            /* JADX INFO: renamed from: component2, reason: from getter */
            public final boolean getGold() {
                return this.gold;
            }

            /* JADX INFO: renamed from: component3, reason: from getter */
            public final boolean getSmall() {
                return this.small;
            }

            public final DisplayLine copy(String text, boolean gold, boolean small) {
                Intrinsics.checkNotNullParameter(text, "text");
                return new DisplayLine(text, gold, small);
            }

            public boolean equals(Object other) {
                if (this == other) {
                    return true;
                }
                if (!(other instanceof DisplayLine)) {
                    return false;
                }
                DisplayLine displayLine = (DisplayLine) other;
                return Intrinsics.areEqual(this.text, displayLine.text) && this.gold == displayLine.gold && this.small == displayLine.small;
            }

            public int hashCode() {
                return (((this.text.hashCode() * 31) + Boolean.hashCode(this.gold)) * 31) + Boolean.hashCode(this.small);
            }

            public String toString() {
                return "DisplayLine(text=" + this.text + ", gold=" + this.gold + ", small=" + this.small + ")";
            }

            public DisplayLine(String str, boolean z, boolean z2) {
                Intrinsics.checkNotNullParameter(str, "text");
                this.text = str;
                this.gold = z;
                this.small = z2;
            }

            public final boolean getGold() {
                return this.gold;
            }

            public final boolean getSmall() {
                return this.small;
            }

            public final String getText() {
                return this.text;
            }
        }

        private Companion() {
        }

        public final List<DisplayLine> displayLines$MajsoulHookProbe_arm64Release(JSONObject data) {
            Intrinsics.checkNotNullParameter(data, "data");
            return displayLines$MajsoulHookProbe_arm64Release(data, null);
        }

        /* JADX WARN: Code duplicated, block: B:101:0x02dc A[DONT_INVERT] */
        /* JADX WARN: Code duplicated, block: B:102:0x02de  */
        /* JADX WARN: Code duplicated, block: B:105:0x0310  */
        /* JADX WARN: Code duplicated, block: B:106:0x0315  */
        /* JADX WARN: Code duplicated, block: B:107:0x033e  */
        /* JADX WARN: Code duplicated, block: B:126:0x030a A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:92:0x029c  */
        /* JADX WARN: Code duplicated, block: B:94:0x02a8  */
        /* JADX WARN: Code duplicated, block: B:95:0x02cb  */
        /* JADX WARN: Code duplicated, block: B:97:0x02d6  */
        /* JADX WARN: Code duplicated, block: B:99:0x02d9  */
        public final List<DisplayLine> displayLines$MajsoulHookProbe_arm64Release(JSONObject data, ManagerLanguage language) throws JSONException {
            String str;
            String str2;
            String str3;
            JSONObject jSONObject;
            int i;
            int i2;
            JSONObject jSONObject2;
            String strDisplayLines$scoreText;
            String strDisplayLines$scoreText2;
            int i3;
            String str4;
            String str5;
            Intrinsics.checkNotNullParameter(data, "data");
            ManagerLanguage managerLanguage = language == null ? ManagerLanguage.SIMPLIFIED : language;
            boolean z = managerLanguage == ManagerLanguage.SIMPLIFIED;
            ArrayList arrayList = new ArrayList();
            displayLines$line$default(arrayList, z, managerLanguage, "推荐切牌 · 决策概率", true, false, 32, null);
            JSONArray jSONArrayOptJSONArray = data.optJSONArray("rows");
            if (jSONArrayOptJSONArray == null) {
                jSONArrayOptJSONArray = new JSONArray();
            }
            JSONArray jSONArray = jSONArrayOptJSONArray;
            int length = jSONArray.length();
            int i4 = 0;
            while (i4 < length) {
                JSONObject jSONObject3 = jSONArray.getJSONObject(i4);
                double dOptDouble = jSONObject3.optDouble("probabilityPercent", Double.NaN);
                if (Double.isInfinite(dOptDouble) || Double.isNaN(dOptDouble)) {
                    str4 = "—";
                } else {
                    StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
                    str4 = String.format(Locale.ROOT, "%.1f%%", Arrays.copyOf(new Object[]{Double.valueOf(dOptDouble)}, 1));
                    Intrinsics.checkNotNullExpressionValue(str4, "format(...)");
                }
                int i5 = WhenMappings.$EnumSwitchMapping$0[managerLanguage.ordinal()];
                if (i5 == 1) {
                    str5 = "Discard ";
                } else if (i5 == 2) {
                    str5 = "打 ";
                } else {
                    if (i5 != 3 && i5 != 4) {
                        throw new NoWhenBranchMatchedException();
                    }
                    str5 = "切";
                }
                String strOptString = jSONObject3.optString("tile");
                Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
                displayLines$line$default(arrayList, z, managerLanguage, str5 + displayLines$face(z, managerLanguage, strOptString) + "    " + str4, i4 == 0, false, 32, null);
                i4++;
            }
            JSONArray jSONArrayOptJSONArray2 = data.optJSONArray("scores");
            if (jSONArrayOptJSONArray2 == null) {
                jSONArrayOptJSONArray2 = new JSONArray();
            }
            JSONArray jSONArray2 = jSONArrayOptJSONArray2;
            if (jSONArray.length() == 0 && jSONArray2.length() == 0) {
                str = "tile";
                displayLines$line$default(arrayList, z, managerLanguage, "等待出牌机会", false, true, 16, null);
            } else {
                str = "tile";
            }
            if (jSONArray2.length() > 0) {
                String strOptString2 = data.optString("scoreLabel", "和牌番点");
                if (!z) {
                    Intrinsics.checkNotNull(strOptString2);
                    strOptString2 = scoreLabel(strOptString2, managerLanguage);
                }
                String str6 = strOptString2;
                Intrinsics.checkNotNull(str6);
                displayLines$line(arrayList, z, managerLanguage, str6, true, true);
                int length2 = jSONArray2.length();
                int i6 = 0;
                while (i6 < length2) {
                    JSONObject jSONObject4 = jSONArray2.getJSONObject(i6);
                    String strOptString3 = jSONObject4.optString(str);
                    Intrinsics.checkNotNullExpressionValue(strOptString3, "optString(...)");
                    String strDisplayLines$face = displayLines$face(z, managerLanguage, strOptString3);
                    int i7 = WhenMappings.$EnumSwitchMapping$0[managerLanguage.ordinal()];
                    if (i7 == 1) {
                        str3 = "Win " + strDisplayLines$face;
                    } else if (i7 == 2) {
                        str3 = "和了 " + strDisplayLines$face;
                    } else {
                        if (i7 != 3 && i7 != 4) {
                            throw new NoWhenBranchMatchedException();
                        }
                        str3 = "和" + strDisplayLines$face;
                    }
                    displayLines$line(arrayList, z, managerLanguage, str3, true, true);
                    String strDisplayLines$scoreText3 = displayLines$scoreText(jSONObject4, z, managerLanguage, "ron");
                    String strDisplayLines$scoreText4 = displayLines$scoreText(jSONObject4, z, managerLanguage, "tsumo");
                    if (z) {
                        jSONObject = jSONObject4;
                        i = i6;
                        displayLines$line$default(arrayList, z, managerLanguage, "荣和 " + strDisplayLines$scoreText3 + " / 自摸 " + strDisplayLines$scoreText4, false, true, 16, null);
                    } else {
                        jSONObject = jSONObject4;
                        i = i6;
                        int i8 = WhenMappings.$EnumSwitchMapping$0[managerLanguage.ordinal()];
                        if (i8 == 1) {
                            i2 = 4;
                            displayLines$line$default(arrayList, z, managerLanguage, "Ron " + strDisplayLines$scoreText3 + " · Tsumo " + strDisplayLines$scoreText4, false, true, 16, null);
                        } else if (i8 == 2) {
                            i2 = 4;
                            displayLines$line$default(arrayList, z, managerLanguage, "ロン " + strDisplayLines$scoreText3 + " · ツモ " + strDisplayLines$scoreText4, false, true, 16, null);
                        } else if (i8 != 3) {
                            if (i8 == 4) {
                                i2 = 4;
                                displayLines$line$default(arrayList, z, managerLanguage, "榮和 " + strDisplayLines$scoreText3 + " / 自摸 " + strDisplayLines$scoreText4, false, true, 16, null);
                            } else {
                                throw new NoWhenBranchMatchedException();
                            }
                        }
                        jSONObject2 = jSONObject;
                        if (jSONObject2.optJSONObject("riichi_ron") == null || jSONObject2.optJSONObject("riichi_tsumo") != null) {
                            strDisplayLines$scoreText = displayLines$scoreText(jSONObject2, z, managerLanguage, "riichi_ron");
                            strDisplayLines$scoreText2 = displayLines$scoreText(jSONObject2, z, managerLanguage, "riichi_tsumo");
                            if (z) {
                                displayLines$line$default(arrayList, z, managerLanguage, "立直 荣" + strDisplayLines$scoreText + " / 摸" + strDisplayLines$scoreText2, false, true, 16, null);
                            } else {
                                i3 = WhenMappings.$EnumSwitchMapping$0[managerLanguage.ordinal()];
                                if (i3 == 1) {
                                    displayLines$line$default(arrayList, z, managerLanguage, "Riichi · ron " + strDisplayLines$scoreText + " · tsumo " + strDisplayLines$scoreText2, false, true, 16, null);
                                } else if (i3 == 2) {
                                    displayLines$line$default(arrayList, z, managerLanguage, "リーチ ロン" + strDisplayLines$scoreText + " · ツモ" + strDisplayLines$scoreText2, false, true, 16, null);
                                } else if (i3 != 3) {
                                    if (i3 == i2) {
                                        displayLines$line$default(arrayList, z, managerLanguage, "立直 榮" + strDisplayLines$scoreText + " / 摸" + strDisplayLines$scoreText2, false, true, 16, null);
                                    } else {
                                        throw new NoWhenBranchMatchedException();
                                    }
                                }
                            }
                        }
                        i6 = i + 1;
                        str = str;
                    }
                    i2 = 4;
                    jSONObject2 = jSONObject;
                    if (jSONObject2.optJSONObject("riichi_ron") == null) {
                        strDisplayLines$scoreText = displayLines$scoreText(jSONObject2, z, managerLanguage, "riichi_ron");
                        strDisplayLines$scoreText2 = displayLines$scoreText(jSONObject2, z, managerLanguage, "riichi_tsumo");
                        if (z) {
                            displayLines$line$default(arrayList, z, managerLanguage, "立直 荣" + strDisplayLines$scoreText + " / 摸" + strDisplayLines$scoreText2, false, true, 16, null);
                        } else {
                            i3 = WhenMappings.$EnumSwitchMapping$0[managerLanguage.ordinal()];
                            if (i3 == 1) {
                                displayLines$line$default(arrayList, z, managerLanguage, "Riichi · ron " + strDisplayLines$scoreText + " · tsumo " + strDisplayLines$scoreText2, false, true, 16, null);
                            } else if (i3 == 2) {
                                displayLines$line$default(arrayList, z, managerLanguage, "リーチ ロン" + strDisplayLines$scoreText + " · ツモ" + strDisplayLines$scoreText2, false, true, 16, null);
                            } else if (i3 != 3) {
                                if (i3 == i2) {
                                    displayLines$line$default(arrayList, z, managerLanguage, "立直 榮" + strDisplayLines$scoreText + " / 摸" + strDisplayLines$scoreText2, false, true, 16, null);
                                } else {
                                    throw new NoWhenBranchMatchedException();
                                }
                            }
                        }
                    } else {
                        strDisplayLines$scoreText = displayLines$scoreText(jSONObject2, z, managerLanguage, "riichi_ron");
                        strDisplayLines$scoreText2 = displayLines$scoreText(jSONObject2, z, managerLanguage, "riichi_tsumo");
                        if (z) {
                            displayLines$line$default(arrayList, z, managerLanguage, "立直 荣" + strDisplayLines$scoreText + " / 摸" + strDisplayLines$scoreText2, false, true, 16, null);
                        } else {
                            i3 = WhenMappings.$EnumSwitchMapping$0[managerLanguage.ordinal()];
                            if (i3 == 1) {
                                displayLines$line$default(arrayList, z, managerLanguage, "Riichi · ron " + strDisplayLines$scoreText + " · tsumo " + strDisplayLines$scoreText2, false, true, 16, null);
                            } else if (i3 == 2) {
                                displayLines$line$default(arrayList, z, managerLanguage, "リーチ ロン" + strDisplayLines$scoreText + " · ツモ" + strDisplayLines$scoreText2, false, true, 16, null);
                            } else if (i3 != 3) {
                                if (i3 == i2) {
                                    displayLines$line$default(arrayList, z, managerLanguage, "立直 榮" + strDisplayLines$scoreText + " / 摸" + strDisplayLines$scoreText2, false, true, 16, null);
                                } else {
                                    throw new NoWhenBranchMatchedException();
                                }
                            }
                        }
                    }
                    i6 = i + 1;
                    str = str;
                }
                displayLines$line$default(arrayList, z, managerLanguage, "基础估算；不含里宝/一发/本场/供托/和牌赤5", false, true, 16, null);
                if (data.optInt("players") == 3) {
                    displayLines$line$default(arrayList, z, managerLanguage, "拔北 ×" + data.optInt("kitaCount", 0) + "：已计入三麻番数", false, true, 16, null);
                }
            } else {
                int iOptInt = data.optInt("shanten", -99);
                if (iOptInt > 0) {
                    str2 = iOptInt + "向听 · 听牌后显示番点";
                } else {
                    str2 = iOptInt == 0 ? "已听牌 · 暂无可用番点" : "等待手牌分析";
                }
                displayLines$line$default(arrayList, z, managerLanguage, str2, false, true, 16, null);
            }
            return arrayList;
        }

        private static final String displayLines$t(boolean z, ManagerLanguage managerLanguage, String str) {
            return z ? str : GameMenuText.INSTANCE.text(str, managerLanguage);
        }

        private static final String displayLines$face(boolean z, ManagerLanguage managerLanguage, String str) {
            return z ? RecommendationPanelOverlay.INSTANCE.tileName(str) : GameMenuText.INSTANCE.tileName(str, managerLanguage);
        }

        static /* synthetic */ void displayLines$line$default(List list, boolean z, ManagerLanguage managerLanguage, String str, boolean z2, boolean z3, int i, Object obj) {
            displayLines$line(list, z, managerLanguage, str, (i & 16) != 0 ? false : z2, (i & 32) != 0 ? false : z3);
        }

        private static final void displayLines$line(List<DisplayLine> list, boolean z, ManagerLanguage managerLanguage, String str, boolean z2, boolean z3) {
            list.add(new DisplayLine(displayLines$t(z, managerLanguage, str), z2, z3));
        }

        private static final String displayLines$scoreText(JSONObject jSONObject, boolean z, ManagerLanguage managerLanguage, String str) {
            String str2;
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject(str);
            if (jSONObjectOptJSONObject == null) {
                return z ? "无役" : displayLines$t(z, managerLanguage, "无役");
            }
            if (z) {
                if (jSONObjectOptJSONObject.optBoolean("yakuman")) {
                    str2 = "役满";
                } else {
                    str2 = jSONObjectOptJSONObject.optInt("han") + "番" + jSONObjectOptJSONObject.optInt("fu") + "符";
                }
                return str2 + " " + jSONObjectOptJSONObject.optInt("points") + "点";
            }
            return RecommendationPanelOverlay.INSTANCE.scoreValue(jSONObjectOptJSONObject, managerLanguage);
        }

        private final String scoreValue(JSONObject v, ManagerLanguage language) {
            int iOptInt = v.optInt("points");
            if (v.optBoolean("yakuman")) {
                int i = WhenMappings.$EnumSwitchMapping$0[language.ordinal()];
                if (i == 1) {
                    return "yakuman " + iOptInt + " pts";
                }
                if (i == 2) {
                    return "役満 " + iOptInt + "点";
                }
                if (i == 3) {
                    return "役满 " + iOptInt + "点";
                }
                if (i != 4) {
                    throw new NoWhenBranchMatchedException();
                }
                return "役滿 " + iOptInt + "點";
            }
            int iOptInt2 = v.optInt("han");
            int iOptInt3 = v.optInt("fu");
            int i2 = WhenMappings.$EnumSwitchMapping$0[language.ordinal()];
            if (i2 == 1) {
                return iOptInt2 + " han " + iOptInt3 + " fu, " + iOptInt + " pts";
            }
            if (i2 == 2) {
                return iOptInt2 + "翻 " + iOptInt3 + "符 " + iOptInt + "点";
            }
            if (i2 == 3) {
                return iOptInt2 + "番" + iOptInt3 + "符 " + iOptInt + "点";
            }
            if (i2 != 4) {
                throw new NoWhenBranchMatchedException();
            }
            return iOptInt2 + "番" + iOptInt3 + "符 " + iOptInt + "點";
        }

        private final String scoreLabel(String label, ManagerLanguage language) {
            if (Intrinsics.areEqual(label, "和牌番点") || Intrinsics.areEqual(label, "当前听牌番点")) {
                return GameMenuText.INSTANCE.text(label, language);
            }
            if (!StringsKt.endsWith$default(label, "（振听不可荣和）", false, 2, (Object) null)) {
                return label;
            }
            return GameMenuText.INSTANCE.text(StringsKt.removeSuffix(label, "（振听不可荣和）"), language) + GameMenuText.INSTANCE.text("（振听不可荣和）", language);
        }

        /* JADX WARN: Code duplicated, block: B:34:0x00c4  */
        public final JSONObject dataFor(JSONObject result) throws JSONException {
            JSONArray jSONArray;
            Intrinsics.checkNotNullParameter(result, "result");
            JSONArray jSONArrayOptJSONArray = result.optJSONArray("recommendations");
            if (jSONArrayOptJSONArray == null) {
                jSONArrayOptJSONArray = new JSONArray();
            }
            JSONObject jSONObjectOptJSONObject = result.optJSONObject("analysis");
            JSONObject jSONObjectOptJSONObject2 = jSONObjectOptJSONObject != null ? jSONObjectOptJSONObject.optJSONObject("hand13") : null;
            Integer num = (Integer) SequencesKt.firstOrNull(SequencesKt.mapNotNull(SequencesKt.sequenceOf(new JSONObject[]{jSONObjectOptJSONObject2, jSONObjectOptJSONObject != null ? jSONObjectOptJSONObject.optJSONObject("hand14") : null}), new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.RecommendationPanelOverlay$Companion$$ExternalSyntheticLambda0
                public final Object invoke(Object obj) {
                    return RecommendationPanelOverlay.Companion.dataFor$lambda$1((JSONObject) obj);
                }
            }));
            int iIntValue = num != null ? num.intValue() : -99;
            JSONArray jSONArray2 = new JSONArray();
            if (iIntValue != 0) {
                LinkedHashSet linkedHashSet = new LinkedHashSet();
                int length = jSONArrayOptJSONArray.length();
                int i = 0;
                while (i < length && jSONArray2.length() < 3) {
                    JSONObject jSONObjectOptJSONObject3 = jSONArrayOptJSONArray.optJSONObject(i);
                    if (jSONObjectOptJSONObject3 != null && CollectionsKt.listOf(new String[]{"discard", "riichi"}).contains(jSONObjectOptJSONObject3.optString("kind"))) {
                        String strOptString = jSONObjectOptJSONObject3.optString("tile");
                        Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
                        if (linkedHashSet.add(strOptString)) {
                            JSONObject jSONObject = new JSONObject(jSONObjectOptJSONObject3.toString());
                            Double dProbabilityPercent$MajsoulHookProbe_arm64Release = probabilityPercent$MajsoulHookProbe_arm64Release(jSONObjectOptJSONObject3);
                            if (dProbabilityPercent$MajsoulHookProbe_arm64Release != null) {
                                jSONObject.put("probabilityPercent", dProbabilityPercent$MajsoulHookProbe_arm64Release.doubleValue());
                            }
                            jSONArray2.put(jSONObject);
                        } else {
                            jSONObjectOptJSONObject2 = jSONObjectOptJSONObject2;
                        }
                    } else {
                        jSONObjectOptJSONObject2 = jSONObjectOptJSONObject2;
                    }
                    i++;
                    jSONObjectOptJSONObject2 = jSONObjectOptJSONObject2;
                }
            }
            JSONObject jSONObject2 = iIntValue == 0 ? jSONObjectOptJSONObject2 : null;
            JSONObject jSONObjectPut = new JSONObject().put("rows", jSONArray2);
            if (iIntValue != 0 || jSONObject2 == null || (jSONArray = jSONObject2.optJSONArray("win_scores")) == null) {
                jSONArray = new JSONArray();
            }
            JSONObject jSONObjectPut2 = jSONObjectPut.put("scores", jSONArray).put("shanten", iIntValue).put("kitaCount", result.optInt("kitaCount", 0)).put("scoreLabel", "当前听牌番点".concat((jSONObject2 == null || !jSONObject2.optBoolean("is_furiten")) ? "" : "（振听不可荣和）")).put("players", result.optInt("players", 4));
            Intrinsics.checkNotNullExpressionValue(jSONObjectPut2, "put(...)");
            return jSONObjectPut2;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Integer dataFor$lambda$1(JSONObject jSONObject) {
            if (jSONObject == null) {
                return null;
            }
            Integer numValueOf = Integer.valueOf(jSONObject.optInt("shanten", -99));
            if (numValueOf.intValue() == -99) {
                return null;
            }
            return numValueOf;
        }

        public final Double probabilityPercent$MajsoulHookProbe_arm64Release(JSONObject row) {
            Intrinsics.checkNotNullParameter(row, "row");
            double dOptDouble = row.optDouble("weight", Double.NaN);
            if (!Double.isInfinite(dOptDouble) && !Double.isNaN(dOptDouble)) {
                return Double.valueOf(RangesKt.coerceIn(dOptDouble, 0.0d, 100.0d));
            }
            Double dValueOf = Double.valueOf(row.optDouble("policyProbability", Double.NaN));
            double dDoubleValue = dValueOf.doubleValue();
            if (Double.isInfinite(dDoubleValue) || Double.isNaN(dDoubleValue)) {
                dValueOf = null;
            }
            if (dValueOf != null) {
                return Double.valueOf(RangesKt.coerceIn(dValueOf.doubleValue() * 100.0d, 0.0d, 100.0d));
            }
            return null;
        }

        private final String tileName(String tile) {
            String str;
            String str2 = (String) MapsKt.mapOf(new Pair[]{TuplesKt.to("E", "东"), TuplesKt.to("S", "南"), TuplesKt.to("W", "西"), TuplesKt.to("N", "北"), TuplesKt.to("P", "白"), TuplesKt.to("F", "发"), TuplesKt.to("C", "中")}).get(tile);
            if (str2 != null) {
                return str2;
            }
            if (tile.length() < 2) {
                return tile;
            }
            Object objValueOf = tile.charAt(0) == '0' ? "赤5" : Character.valueOf(tile.charAt(0));
            char cCharAt = tile.charAt(1);
            if (cCharAt == 'm') {
                str = "万";
            } else if (cCharAt != 'p') {
                str = cCharAt != 's' ? "" : "索";
            } else {
                str = "筒";
            }
            return objValueOf + str;
        }
    }
}
