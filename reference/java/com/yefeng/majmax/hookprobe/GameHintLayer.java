package com.yefeng.majmax.hookprobe;

import android.app.Activity;
import android.content.Context;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.FrameLayout;
import com.wind.meditor.utils.NodeValue;
import com.yefeng.majmax.hookprobe.helper.GameMenuText;
import com.yefeng.majmax.hookprobe.helper.InGameLocalizer;
import com.yefeng.majmax.hookprobe.manager.ManagerLanguage;
import com.yefeng.majmax.hookprobe.manager.RecommendationPanelOverlay;
import com.yefeng.majmax.hookprobe.manager.TileBadgeOverlay;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.atomic.AtomicBoolean;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;
import org.json.JSONException;

/* JADX INFO: compiled from: GameHintLayer.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000u\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\b\u0006\n\u0002\u0010\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004*\u0001&\b\u0007\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010(\u001a\u00020\u00182\u0006\u0010)\u001a\u00020\u001aH\u0002J\b\u0010*\u001a\u00020\"H\u0002J\u000e\u0010+\u001a\u00020,2\u0006\u0010-\u001a\u00020\u0018J\u0006\u0010.\u001a\u00020,J\b\u0010/\u001a\u00020,H\u0002J\u000e\u00100\u001a\u00020,2\u0006\u00101\u001a\u000202J\u0010\u00103\u001a\u00020\u001a2\u0006\u0010!\u001a\u00020\"H\u0002J\u0014\u00106\u001a\u00020,2\f\u00107\u001a\b\u0012\u0004\u0012\u00020\u001805J\b\u00107\u001a\u00020\u0018H\u0002J\u0006\u00108\u001a\u00020,R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u0018\u0010\u0006\u001a\n \b*\u0004\u0018\u00010\u00070\u0007X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\tR\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u0018\u0010\f\u001a\n \b*\u0004\u0018\u00010\r0\rX\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u000eR\u0010\u0010\u000f\u001a\u0004\u0018\u00010\u0010X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0011\u001a\u0004\u0018\u00010\u0012X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0013\u001a\u0004\u0018\u00010\u0014X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0019\u001a\u0004\u0018\u00010\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u0018X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\"X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020\u0018X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010%\u001a\u00020&X\u0082\u0004¢\u0006\u0004\n\u0002\u0010'R\u0018\u00104\u001a\b\u0012\u0004\u0012\u00020\u0018058\u0006@\u0006X\u0087\u000e¢\u0006\u0002\n\u0000¨\u00069"}, d2 = {"Lcom/yefeng/majmax/hookprobe/GameHintLayer;", "", "<init>", "()V", "main", "Landroid/os/Handler;", "uri", "Landroid/net/Uri;", "kotlin.jvm.PlatformType", "Landroid/net/Uri;", "busy", "Ljava/util/concurrent/atomic/AtomicBoolean;", "io", "Ljava/util/concurrent/ExecutorService;", "Ljava/util/concurrent/ExecutorService;", "host", "Landroid/view/ViewGroup;", "badge", "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;", "panel", "Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;", "generation", "", "presentationEnabled", "", "previousPanelResult", "", "previousPanelEnabled", "previousResult", "previousCoords", "previousButtons", "previousSource", "previousButtonSource", "language", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "languageKnown", "previousLanguageTag", "tick", "com/yefeng/majmax/hookprobe/GameHintLayer$tick$1", "Lcom/yefeng/majmax/hookprobe/GameHintLayer$tick$1;", "syncLanguage", "tag", "ensureLanguage", "setPresentationEnabled", "", "enabled", "hideNow", "clearSurfaces", "attach", NodeValue.Application.Activity.TAG_NAME, "Landroid/app/Activity;", "languageTagOf", "presentationAllowed", "Lkotlin/Function0;", "setPresentationAllowed", "allowed", "detach", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class GameHintLayer {
    public static final int $stable = 8;
    private TileBadgeOverlay badge;
    private int generation;
    private ViewGroup host;
    private boolean languageKnown;
    private RecommendationPanelOverlay panel;
    private String previousPanelResult;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final Uri uri = Uri.parse("content://com.yefeng.majmax.hookprobe.ai/capture");
    private final AtomicBoolean busy = new AtomicBoolean(false);
    private final ExecutorService io = Executors.newSingleThreadExecutor(new ThreadFactory() { // from class: com.yefeng.majmax.hookprobe.GameHintLayer$$ExternalSyntheticLambda0
        @Override // java.util.concurrent.ThreadFactory
        public final Thread newThread(Runnable runnable) {
            return GameHintLayer.io$lambda$1(runnable);
        }
    });
    private boolean presentationEnabled = true;
    private boolean previousPanelEnabled = true;
    private String previousResult = "";
    private String previousCoords = "";
    private String previousButtons = "";
    private String previousSource = "";
    private String previousButtonSource = "";
    private ManagerLanguage language = ManagerLanguage.SIMPLIFIED;
    private String previousLanguageTag = "";
    private final GameHintLayer$tick$1 tick = new GameHintLayer$tick$1(this);
    public Function0<Boolean> presentationAllowed = new Function0() { // from class: com.yefeng.majmax.hookprobe.GameHintLayer$$ExternalSyntheticLambda1
        public final Object invoke() {
            return Boolean.valueOf(GameHintLayer.presentationAllowed$lambda$4());
        }
    };

    /* JADX INFO: compiled from: GameHintLayer.kt */
    @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[ManagerLanguage.values().length];
            try {
                iArr[ManagerLanguage.SIMPLIFIED.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[ManagerLanguage.TRADITIONAL.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[ManagerLanguage.ENGLISH.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[ManagerLanguage.JAPANESE.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean presentationAllowed$lambda$4() {
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Thread io$lambda$1(Runnable runnable) {
        Thread thread = new Thread(runnable, "majmax-game-hints");
        thread.setDaemon(true);
        return thread;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean syncLanguage(String tag) throws JSONException {
        if (Intrinsics.areEqual(tag, this.previousLanguageTag) && this.languageKnown) {
            return false;
        }
        ManagerLanguage managerLanguageLanguageOf = GameMenuText.INSTANCE.languageOf(tag, ensureLanguage());
        this.previousLanguageTag = tag;
        this.languageKnown = true;
        this.language = managerLanguageLanguageOf;
        RecommendationPanelOverlay recommendationPanelOverlay = this.panel;
        if (recommendationPanelOverlay != null) {
            recommendationPanelOverlay.setLanguageTag(tag, true);
        }
        TileBadgeOverlay tileBadgeOverlay = this.badge;
        if (tileBadgeOverlay != null) {
            tileBadgeOverlay.setLanguageTag(tag, true);
        }
        return true;
    }

    private final ManagerLanguage ensureLanguage() {
        Object objM3584constructorimpl;
        Context context;
        if (this.languageKnown) {
            return this.language;
        }
        ViewGroup viewGroup = this.host;
        Context applicationContext = (viewGroup == null || (context = viewGroup.getContext()) == null) ? null : context.getApplicationContext();
        if (applicationContext != null) {
            try {
                Result.Companion companion = Result.INSTANCE;
                GameHintLayer gameHintLayer = this;
                objM3584constructorimpl = Result.m3584constructorimpl(InGameLocalizer.gameLanguage(InGameLocalizer.currentLanguage(applicationContext)));
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
            }
            ManagerLanguage managerLanguage = this.language;
            if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
                objM3584constructorimpl = managerLanguage;
            }
            this.language = (ManagerLanguage) objM3584constructorimpl;
        }
        return this.language;
    }

    public final void setPresentationEnabled(boolean enabled) {
        if (this.presentationEnabled == enabled) {
            return;
        }
        this.presentationEnabled = enabled;
        if (enabled) {
            return;
        }
        clearSurfaces();
    }

    public final void hideNow() {
        clearSurfaces();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void clearSurfaces() {
        RecommendationPanelOverlay recommendationPanelOverlay = this.panel;
        if (recommendationPanelOverlay != null) {
            recommendationPanelOverlay.close();
        }
        TileBadgeOverlay tileBadgeOverlay = this.badge;
        if (tileBadgeOverlay != null) {
            tileBadgeOverlay.close();
        }
        this.previousPanelResult = null;
        this.previousResult = "";
        this.previousCoords = "";
        this.previousButtons = "";
        this.previousSource = "";
        this.previousButtonSource = "";
    }

    public final void attach(Activity activity) throws JSONException {
        Intrinsics.checkNotNullParameter(activity, NodeValue.Application.Activity.TAG_NAME);
        detach();
        Window window = activity.getWindow();
        View decorView = window != null ? window.getDecorView() : null;
        FrameLayout frameLayout = decorView instanceof FrameLayout ? (FrameLayout) decorView : null;
        if (frameLayout == null) {
            return;
        }
        FrameLayout frameLayout2 = frameLayout;
        this.host = frameLayout2;
        ensureLanguage();
        Activity activity2 = activity;
        this.badge = new TileBadgeOverlay(activity2, frameLayout2);
        this.panel = new RecommendationPanelOverlay(activity2, frameLayout2);
        String strLanguageTagOf = this.previousLanguageTag;
        if (strLanguageTagOf.length() == 0) {
            strLanguageTagOf = languageTagOf(this.language);
        }
        String str = strLanguageTagOf;
        RecommendationPanelOverlay recommendationPanelOverlay = this.panel;
        if (recommendationPanelOverlay != null) {
            recommendationPanelOverlay.setLanguageTag(str, true);
        }
        TileBadgeOverlay tileBadgeOverlay = this.badge;
        if (tileBadgeOverlay != null) {
            tileBadgeOverlay.setLanguageTag(str, true);
        }
        this.main.post(this.tick);
    }

    private final String languageTagOf(ManagerLanguage language) {
        int i = WhenMappings.$EnumSwitchMapping$0[language.ordinal()];
        if (i == 1) {
            return "zh-Hans";
        }
        if (i == 2) {
            return "zh-Hant";
        }
        if (i == 3) {
            return "en";
        }
        if (i != 4) {
            throw new NoWhenBranchMatchedException();
        }
        return "ja";
    }

    public final void setPresentationAllowed(Function0<Boolean> allowed) {
        Intrinsics.checkNotNullParameter(allowed, "allowed");
        this.presentationAllowed = allowed;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean allowed() {
        Object objM3584constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            GameHintLayer gameHintLayer = this;
            objM3584constructorimpl = Result.m3584constructorimpl(Boolean.valueOf(((Boolean) this.presentationAllowed.invoke()).booleanValue()));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = false;
        }
        return ((Boolean) objM3584constructorimpl).booleanValue();
    }

    public final void detach() {
        this.generation++;
        this.main.removeCallbacks(this.tick);
        RecommendationPanelOverlay recommendationPanelOverlay = this.panel;
        if (recommendationPanelOverlay != null) {
            recommendationPanelOverlay.close();
        }
        this.panel = null;
        this.previousPanelResult = null;
        TileBadgeOverlay tileBadgeOverlay = this.badge;
        if (tileBadgeOverlay != null) {
            tileBadgeOverlay.close();
        }
        this.badge = null;
        this.host = null;
        this.previousResult = "";
        this.previousCoords = "";
        this.previousButtons = "";
        this.previousSource = "";
        this.previousButtonSource = "";
    }
}
