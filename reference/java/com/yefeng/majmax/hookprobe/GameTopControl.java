package com.yefeng.majmax.hookprobe;

import android.app.Activity;
import android.app.Application;
import android.content.ActivityNotFoundException;
import android.content.ComponentCallbacks;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Insets;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.Region;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.text.TextUtils;
import android.view.DisplayCutout;
import android.view.MotionEvent;
import android.view.RoundedCorner;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowInsets;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;
import androidx.core.view.GravityCompat;
import com.yefeng.majmax.hookprobe.helper.InGameLocalizer;
import com.yefeng.majmax.hookprobe.manager.AiEndpointProviderKt;
import com.yefeng.majmax.hookprobe.manager.AssistLaunch;
import com.yefeng.majmax.hookprobe.manager.BrandPalette;
import com.yefeng.majmax.hookprobe.manager.FloatingShapeMachine;
import com.yefeng.majmax.hookprobe.manager.HideHandleSettings;
import com.yefeng.majmax.hookprobe.manager.ManagerLanguage;
import com.yefeng.majmax.hookprobe.manager.OpponentNaming;
import com.yefeng.majmax.hookprobe.manager.OpponentNamingMode;
import com.yefeng.majmax.hookprobe.manager.OpponentNamingSettings;
import com.yefeng.majmax.hookprobe.manager.RangeTrackView;
import java.lang.ref.WeakReference;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.Collections;
import java.util.Iterator;
import java.util.Locale;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.function.Consumer;
import kotlin.jvm.functions.Function0;
import org.json.JSONException;

/* JADX INFO: loaded from: classes2.dex (local path removed) */
final class GameTopControl implements Application.ActivityLifecycleCallbacks, ComponentCallbacks {
    private static final long ACTION_HOLD_MS = 2000;
    private static final String HIDE_HANDLE_KEY = "hideHandle";
    private static final long IDLE_CAPSULE_MS = 3000;
    private static final long IDLE_MENU_MS = 6000;
    private static final String MANAGER = "com.yefeng.majmax.hookprobe";
    private static final long POLL_IDLE_MS = 3000;
    private static final long POLL_MENU_MS = 1000;
    private static final long REQUEST_TIMEOUT_MS = 8000;
    private static final int STAGE_CAPSULE = 1;
    private static final int STAGE_HANDLE = 0;
    private static final int STAGE_MENU = 2;
    private static final long START_TIMEOUT_MS = 20000;
    private static final int TAB_CONTROL = 0;
    private static final int TAB_STATUS = 1;
    private static final int TAB_TUNING = 2;
    private static final int TAG_DETAIL = 2113994757;
    private static final int TAG_INFO = 2113994758;
    private static final int TAG_NAMING_SELECTED = 2113994759;
    private static final int TAG_NOTE = 2113994755;
    private static final int TAG_STATE = 2113994754;
    private static final int TAG_SWITCH = 2113994756;
    private static final int TAG_TITLE = 2113994753;
    private static final String TOKEN_EXTRA = "majmax.assist.token";
    private static final String TRAMPOLINE = "com.yefeng.majmax.hookprobe.GameTopControl$AssistLaunchActivity";
    private Application application;
    private boolean available;
    private ScrollView band;
    private LinearLayout body;
    private GameTopUi.Glyph chevron;
    private View decor;
    private boolean delayDirty;
    private boolean delayLoaded;
    private TextView delayMaxValue;
    private TextView delayMinValue;
    private RangeTrackView delayRangeTrack;
    private TextView delayRangeValue;
    private boolean delaySaving;
    private boolean demo;
    private boolean dockChanged;
    private boolean dockReadRequested;
    private GameTopDesign.Motion drawerMotion;
    private boolean enabled;
    private int generation;
    private int gripDragX;
    private boolean gripDragging;
    private boolean handleHidden;
    private GameTopUi.Switch handleSwitch;
    private GameTopUi.HandleView handleTab;
    private LinearLayout headerRow;
    private GameHintLayer hints;
    private SizeWatcher hooks;
    private boolean inGameEnabled;
    private boolean languageStale;
    private long lastTouchAt;
    private boolean managerMissing;
    private LinearLayout manualRow;
    private LinearLayout menu;
    private LinearLayout namingCard;
    private GameTopUi.Glyph namingChevron;
    private LinearLayout namingEditor;
    private GameTopUi.Switch namingForceRefreshSwitch;
    private LinearLayout namingModes;
    private TextView namingNote;
    private boolean namingNoticeFailed;
    private boolean namingOpen;
    private LinearLayout namingRow;
    private TextView namingSave;
    private LinearLayout namingSettings;
    private TextView namingState;
    private TextView namingTitle;
    private TextView namingValue;
    private boolean noticeFailed;
    private Window observedWindow;
    private boolean opacityChanged;
    private SeekBar opacitySlider;
    private TextView opacityValue;
    private LinearLayout pageControl;
    private GameTopDesign.Motion pageMotion;
    private LinearLayout pageStatus;
    private LinearLayout pageTuning;
    private FrameLayout pages;
    private StageRoot panel;
    private LinearLayout panelCard;
    private TextView panelNote;
    private FrameLayout.LayoutParams panelParams;
    private TextView panelState;
    private GameTopUi.Switch panelSwitch;
    private TextView panelTitle;
    private LinearLayout randomnessButtons;
    private boolean randomnessDirty;
    private int randomnessLevel;
    private boolean randomnessLoaded;
    private boolean randomnessSaving;
    private TextView randomnessValue;
    private boolean rematch;
    private boolean rematchActive;
    private LinearLayout rematchCard;
    private TextView rematchDetail;
    private boolean rematchDetailOpen;
    private GameTopUi.Glyph rematchInfo;
    private TextView rematchNote;
    private TextView rematchState;
    private GameTopUi.Switch rematchSwitch;
    private TextView rematchTitle;
    private Window.Callback savedCallback;
    private boolean starting;
    private long startingAt;
    private TextView statePill;
    private TextView statusDetail;
    private GameTopUi.StatusDot statusDot;
    private TextView statusMode;
    private TextView statusPanel;
    private TextView statusRematch;
    private TextView statusService;
    private TextView statusTimedLock;
    private Window.Callback tapCallback;
    private LinearLayout timedLockCard;
    private boolean timedLockDraft;
    private boolean timedLockEnabled;
    private TextView timedLockHoursValue;
    private boolean timedLockLoaded;
    private int timedLockMinutes;
    private TextView timedLockMinutesValue;
    private TextView timedLockNote;
    private boolean timedLockNoticeFailed;
    private boolean timedLockPaintedBusy;
    private long timedLockReceivedAt;
    private long timedLockRemainingMs;
    private long timedLockRevision;
    private boolean timedLockSaving;
    private TextView timedLockState;
    private TextView timedLockSummary;
    private GameTopUi.Switch timedLockSwitch;
    private boolean timedLockTickScheduled;
    private TextView timedLockTitle;
    private TextView title;
    private GameTopUi.StatusDot titleDot;
    private boolean touching;
    private LinearLayout unattendedCard;
    private GameTopUi.Glyph unattendedInfo;
    private TextView unattendedNote;
    private TextView unattendedState;
    private GameTopUi.Switch unattendedSwitch;
    private TextView unattendedTitle;
    private boolean unreachable;
    private static final Uri ENDPOINT = Uri.parse("content://com.yefeng.majmax.hookprobe.ai/capture");
    private static final OpponentNamingMode[] NAMING_MODES = {OpponentNamingMode.NORMAL, OpponentNamingMode.ABC, OpponentNamingMode.CUSTOM};
    private final Handler main = new Handler(Looper.getMainLooper());
    private final ExecutorService worker = Executors.newCachedThreadPool(new ThreadFactory() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda44
        @Override // java.util.concurrent.ThreadFactory
        public final Thread newThread(Runnable runnable) {
            return GameTopControl.lambda$new$0(runnable);
        }
    });
    private final Runnable pollTick = new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameTopControl.1
        @Override // java.lang.Runnable
        public void run() {
            GameTopControl.this.poll();
        }
    };
    private final AtomicBoolean actionBusy = new AtomicBoolean();
    private final AtomicBoolean pollBusy = new AtomicBoolean();
    private WeakReference<Activity> active = new WeakReference<>(null);
    private final TextView[] namingOptions = new TextView[3];
    private final EditText[] namingInputs = new EditText[3];
    private final TextView[] namingLabels = new TextView[3];
    private OpponentNaming naming = OpponentNaming.decode(null);
    private final AtomicBoolean namingBusy = new AtomicBoolean();
    private String namingNoticeKey = "";
    private int delayMinTenths = 20;
    private int delayMaxTenths = 50;
    private final TextView[] timedLockSteps = new TextView[4];
    private int timedLockHours = 1;
    private boolean timedLockPaintDirty = true;
    private String timedLockPhase = "off";
    private String timedLockMessage = "";
    private String timedLockNotice = "";
    private long timedLockPaintedSecond = Long.MIN_VALUE;
    private String timedLockCountdownText = "";
    private final Runnable timedLockTick = new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameTopControl.2
        @Override // java.lang.Runnable
        public void run() {
            GameTopControl.this.timedLockTickScheduled = false;
            if (GameTopControl.this.shouldTickTimedLock()) {
                GameTopControl.this.paintTimedLockStatus();
                GameTopControl.this.updateTimedLockTicker();
            }
        }
    };
    private int stage = 0;
    private int tab = 0;
    private final GameDisplayGate display = GameDisplayGate.forHook(new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda53
        @Override // java.lang.Runnable
        public final void run() {
            this.f$0.onHookModeConfirmed();
        }
    });
    private int edgeSide = 5;
    private float edgeAnchor = 0.35f;
    private int backgroundOpacity = 100;
    private final ExecutorService dockPreferences = Executors.newSingleThreadExecutor(new ThreadFactory() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda54
        @Override // java.util.concurrent.ThreadFactory
        public final Thread newThread(Runnable runnable) {
            return GameTopControl.lambda$new$1(runnable);
        }
    });
    private boolean panelCollapsed = true;
    private final Runnable collapseTick = new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameTopControl.3
        @Override // java.lang.Runnable
        public void run() {
            GameTopControl.this.collapseIfIdle();
        }
    };
    private String remoteMessage = "";
    private String displayError = "";
    private boolean recommendationPanel = true;
    private final InGameLocalizer.State uiLanguage = new InGameLocalizer.State();
    private String noticeKey = "";
    private String notice = "";
    private final TabView controlTab = new TabView(0);
    private final TabView statusTab = new TabView(1);
    private final TabView tuningTab = new TabView(2);
    private boolean staticLabelsDirty = true;

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityCreated(Activity activity, Bundle bundle) {
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivitySaveInstanceState(Activity activity, Bundle bundle) {
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityStarted(Activity activity) {
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityStopped(Activity activity) {
    }

    @Override // android.content.ComponentCallbacks
    public void onLowMemory() {
    }

    GameTopControl() {
    }

    static /* synthetic */ Thread lambda$new$0(Runnable runnable) {
        Thread thread = new Thread(runnable, "majmax-top-control");
        thread.setDaemon(true);
        return thread;
    }

    static /* synthetic */ Thread lambda$new$1(Runnable runnable) {
        Thread thread = new Thread(runnable, "majmax-drawer-position");
        thread.setDaemon(true);
        return thread;
    }

    private final class TabView {
        final int id;
        TextView label;
        Boolean paintedSelection;
        LinearLayout shell;

        TabView(int i) {
            this.id = i;
        }

        void unbind() {
            this.shell = null;
            this.label = null;
            this.paintedSelection = null;
        }

        boolean bound() {
            return (this.shell == null || this.label == null) ? false : true;
        }
    }

    void register(Application application) {
        this.application = application;
        application.registerActivityLifecycleCallbacks(this);
        application.registerComponentCallbacks(this);
        this.display.requestMode(application.getApplicationContext());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onHookModeConfirmed() {
        if (this.inGameEnabled) {
            return;
        }
        this.inGameEnabled = true;
        Activity activity = this.active.get();
        if (activity != null) {
            attach(activity);
        }
    }

    private boolean inGameEnabled() {
        return this.inGameEnabled && this.display.getMode() == GameDisplayGate.Mode.HOOK;
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityResumed(Activity activity) {
        if (!inGameEnabled()) {
            this.active = new WeakReference<>(activity);
            if (this.display.isDecided()) {
                return;
            }
            this.display.requestMode(activity.getApplicationContext());
            return;
        }
        attach(activity);
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityPaused(Activity activity) {
        if (this.active.get() == activity) {
            detach();
        }
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityDestroyed(Activity activity) {
        if (this.active.get() == activity) {
            detach();
        }
    }

    @Override // android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        this.main.post(new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda22
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$onConfigurationChanged$2();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onConfigurationChanged$2() {
        if (this.panel == null) {
            return;
        }
        SizeWatcher sizeWatcher = this.hooks;
        if (sizeWatcher == null || !sizeWatcher.configurationChanged()) {
            onWindowResized();
        } else {
            rebuildStage();
        }
    }

    private void attach(Activity activity) {
        if (!inGameEnabled()) {
            this.active = new WeakReference<>(activity);
            return;
        }
        if (this.panel == null || this.active.get() != activity) {
            detach();
            if (activity.getWindow() == null) {
                return;
            }
            View viewPeekDecorView = activity.getWindow().peekDecorView();
            if (viewPeekDecorView instanceof ViewGroup) {
                this.active = new WeakReference<>(activity);
                this.decor = viewPeekDecorView;
                seedLanguage(activity);
                try {
                    this.panel = build(activity);
                    this.panelParams = new FrameLayout.LayoutParams(-2, -2, 51);
                    attachDrawerViews((ViewGroup) viewPeekDecorView);
                    installOutsideObserver(activity);
                    if (this.stage != 0) {
                        restartIdleTimer();
                    }
                    SizeWatcher sizeWatcher = new SizeWatcher(activity);
                    this.hooks = sizeWatcher;
                    ((ViewGroup) viewPeekDecorView).addOnLayoutChangeListener(sizeWatcher);
                    applyState();
                    readDockPosition(activity.getApplicationContext());
                    attachHintLayer();
                    schedulePoll(0L);
                } catch (LinkageError | RuntimeException e) {
                    recordSurfaceFailure(activity, "ATTACH", e);
                    detach();
                }
            }
        }
    }

    private void recordSurfaceFailure(Activity activity, String str, Throwable th) {
        String name;
        try {
            String name2 = th.getClass().getName();
            String strValueOf = String.valueOf(th.getMessage());
            String str2 = topFrame(th);
            if (activity == null) {
                name = "none";
            } else {
                name = activity.getClass().getName();
            }
            HookDiagnostics.event("ERROR", "hook.topcontrol", str, HookDiagnostics.fields("error", name2, "message", strValueOf, "frame", str2, "activities", name));
        } catch (Throwable unused) {
        }
    }

    private static String topFrame(Throwable th) {
        String name = GameTopControl.class.getName();
        for (StackTraceElement stackTraceElement : th.getStackTrace()) {
            if (stackTraceElement.getClassName().startsWith(name.substring(0, name.lastIndexOf(46)))) {
                return stackTraceElement.getClassName() + "." + stackTraceElement.getMethodName() + ":" + stackTraceElement.getLineNumber();
            }
        }
        return "";
    }

    private void attachHintLayer() throws JSONException {
        Activity activity;
        if (inGameEnabled() && (activity = this.active.get()) != null) {
            if (this.hints == null) {
                this.hints = new GameHintLayer();
            }
            this.hints.setPresentationAllowed(new Function0() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda9
                public final Object invoke() {
                    return Boolean.valueOf(this.f$0.inGameVisible());
                }
            });
            this.hints.attach(activity);
        }
    }

    private void detach() {
        removeOutsideObserver();
        stopIdleTimer();
        this.touching = false;
        cancelDrawerMotion();
        cancelPageMotion();
        GameHintLayer gameHintLayer = this.hints;
        if (gameHintLayer != null) {
            gameHintLayer.detach();
        }
        this.generation++;
        this.main.removeCallbacks(this.pollTick);
        StageRoot stageRoot = this.panel;
        if (stageRoot != null && (stageRoot.getParent() instanceof ViewGroup)) {
            ((ViewGroup) this.panel.getParent()).removeView(this.panel);
        }
        removeGrip(this.handleTab);
        SizeWatcher sizeWatcher = this.hooks;
        if (sizeWatcher != null) {
            View view = this.decor;
            if (view != null) {
                view.removeOnLayoutChangeListener(sizeWatcher);
            }
            this.hooks = null;
        }
        this.panel = null;
        this.panelParams = null;
        this.decor = null;
        this.handleTab = null;
        this.menu = null;
        this.headerRow = null;
        this.body = null;
        this.band = null;
        this.pages = null;
        this.title = null;
        this.titleDot = null;
        this.statePill = null;
        this.chevron = null;
        this.panelCollapsed = true;
        this.controlTab.unbind();
        this.statusTab.unbind();
        this.tuningTab.unbind();
        this.pageTuning = null;
        this.pageStatus = null;
        this.pageControl = null;
        this.opacitySlider = null;
        this.opacityValue = null;
        this.unattendedCard = null;
        this.unattendedNote = null;
        this.unattendedState = null;
        this.unattendedTitle = null;
        this.unattendedSwitch = null;
        this.unattendedInfo = null;
        this.rematchCard = null;
        this.rematchNote = null;
        this.rematchState = null;
        this.rematchTitle = null;
        this.rematchSwitch = null;
        this.rematchInfo = null;
        this.rematchDetail = null;
        this.panelCard = null;
        this.panelNote = null;
        this.panelState = null;
        this.panelTitle = null;
        this.panelSwitch = null;
        this.handleSwitch = null;
        releaseNamingViews();
        releaseTimedLockViews();
        this.statusDot = null;
        this.statusPanel = null;
        this.statusRematch = null;
        this.statusService = null;
        this.statusDetail = null;
        this.statusMode = null;
        this.manualRow = null;
        this.active.clear();
    }

    private void releaseNamingViews() {
        this.namingCard = null;
        this.namingNote = null;
        this.namingState = null;
        this.namingTitle = null;
        this.namingEditor = null;
        this.namingSave = null;
        int i = 0;
        while (true) {
            TextView[] textViewArr = this.namingOptions;
            if (i >= textViewArr.length) {
                return;
            }
            textViewArr[i] = null;
            this.namingInputs[i] = null;
            this.namingLabels[i] = null;
            i++;
        }
    }

    private void releaseTimedLockViews() {
        this.main.removeCallbacks(this.timedLockTick);
        int i = 0;
        this.timedLockTickScheduled = false;
        this.timedLockCard = null;
        this.timedLockSummary = null;
        this.timedLockNote = null;
        this.timedLockState = null;
        this.timedLockTitle = null;
        this.statusTimedLock = null;
        this.timedLockMinutesValue = null;
        this.timedLockHoursValue = null;
        this.timedLockSwitch = null;
        while (true) {
            TextView[] textViewArr = this.timedLockSteps;
            if (i >= textViewArr.length) {
                this.timedLockPaintDirty = true;
                return;
            } else {
                textViewArr[i] = null;
                i++;
            }
        }
    }

    private void removeOutsideObserver() {
        Window window = this.observedWindow;
        if (window != null && window.getCallback() == this.tapCallback) {
            this.observedWindow.setCallback(this.savedCallback);
        }
        this.observedWindow = null;
        this.savedCallback = null;
        this.tapCallback = null;
    }

    private void installOutsideObserver(Activity activity) {
        removeOutsideObserver();
        Window window = activity.getWindow();
        final Window.Callback callback = window.getCallback();
        if (callback == null) {
            return;
        }
        final float[] fArr = new float[2];
        final boolean[] zArr = new boolean[1];
        final int scaledTouchSlop = ViewConfiguration.get(activity).getScaledTouchSlop();
        Window.Callback callback2 = (Window.Callback) Proxy.newProxyInstance(Window.Callback.class.getClassLoader(), new Class[]{Window.Callback.class}, new InvocationHandler() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda8
            @Override // java.lang.reflect.InvocationHandler
            public final Object invoke(Object obj, Method method, Object[] objArr) {
                return this.f$0.lambda$installOutsideObserver$4(fArr, zArr, scaledTouchSlop, callback, obj, method, objArr);
            }
        });
        this.observedWindow = window;
        this.savedCallback = callback;
        this.tapCallback = callback2;
        window.setCallback(callback2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:41:0x00a2  */
    public /* synthetic */ Object lambda$installOutsideObserver$4(float[] fArr, boolean[] zArr, int i, Window.Callback callback, Object obj, Method method, Object[] objArr) throws Throwable {
        if (method.getName().equals("dispatchTouchEvent") && objArr != null) {
            Object obj2 = objArr[0];
            if (obj2 instanceof MotionEvent) {
                MotionEvent motionEvent = (MotionEvent) obj2;
                Rect rect = new Rect();
                StageRoot stageRoot = this.panel;
                boolean z = stageRoot != null && stageRoot.getGlobalVisibleRect(rect) && rect.contains((int) motionEvent.getRawX(), (int) motionEvent.getRawY());
                if (motionEvent.getActionMasked() == 0) {
                    fArr[0] = motionEvent.getRawX();
                    fArr[1] = motionEvent.getRawY();
                    zArr[0] = this.stage == 2 && !z;
                } else if (motionEvent.getPointerCount() > 1 || motionEvent.getActionMasked() == 3) {
                    zArr[0] = false;
                } else {
                    float f = i;
                    if (Math.abs(motionEvent.getRawX() - fArr[0]) > f || Math.abs(motionEvent.getRawY() - fArr[1]) > f) {
                        zArr[0] = false;
                    } else if (motionEvent.getActionMasked() == 1) {
                        if (zArr[0] && !z && this.stage == 2) {
                            this.main.post(new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda39
                                @Override // java.lang.Runnable
                                public final void run() {
                                    this.f$0.lambda$installOutsideObserver$3();
                                }
                            });
                        }
                        zArr[0] = false;
                    }
                }
            }
        }
        try {
            return method.invoke(callback, objArr);
        } catch (InvocationTargetException e) {
            throw e.getCause();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$installOutsideObserver$3() {
        if (this.stage == 2) {
            collapse();
        }
    }

    private static void removeGrip(View view) {
        if (view == null || !(view.getParent() instanceof ViewGroup)) {
            return;
        }
        ((ViewGroup) view.getParent()).removeView(view);
    }

    private void attachDrawerViews(ViewGroup viewGroup) {
        viewGroup.addView(this.panel, this.panelParams);
        viewGroup.addView(this.handleTab, new FrameLayout.LayoutParams(dp(viewGroup.getContext(), 48), dp(viewGroup.getContext(), 80), 51));
        positionDock();
        this.panel.requestApplyInsets();
        this.handleTab.requestApplyInsets();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Rect edgeBounds() {
        StageRoot stageRoot = this.panel;
        Context context = stageRoot != null ? stageRoot.getContext() : this.decor.getContext();
        View view = this.decor;
        int width = (view == null || view.getWidth() <= 0) ? context.getResources().getDisplayMetrics().widthPixels : this.decor.getWidth();
        View view2 = this.decor;
        return new Rect(0, 0, Math.max(1, width), Math.max(1, (view2 == null || view2.getHeight() <= 0) ? context.getResources().getDisplayMetrics().heightPixels : this.decor.getHeight()));
    }

    private Rect dockBounds() {
        StageRoot stageRoot = this.panel;
        Context context = stageRoot != null ? stageRoot.getContext() : this.decor.getContext();
        View view = this.decor;
        int width = (view == null || view.getWidth() <= 0) ? context.getResources().getDisplayMetrics().widthPixels : this.decor.getWidth();
        View view2 = this.decor;
        int height = (view2 == null || view2.getHeight() <= 0) ? context.getResources().getDisplayMetrics().heightPixels : this.decor.getHeight();
        Rect rect = new Rect(0, 0, Math.max(1, width), Math.max(1, height));
        try {
            View view3 = this.decor;
            DisplayCutout displayCutout = null;
            WindowInsets rootWindowInsets = view3 == null ? null : view3.getRootWindowInsets();
            if (rootWindowInsets != null && Build.VERSION.SDK_INT >= 30) {
                Insets insets = rootWindowInsets.getInsets(WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
                rect.left += insets.left;
                rect.top += insets.top;
                rect.right -= insets.right;
                rect.bottom -= insets.bottom;
            } else if (rootWindowInsets != null) {
                rect.left += rootWindowInsets.getSystemWindowInsetLeft();
                rect.top += rootWindowInsets.getSystemWindowInsetTop();
                rect.right -= rootWindowInsets.getSystemWindowInsetRight();
                rect.bottom -= rootWindowInsets.getSystemWindowInsetBottom();
            }
            if (rootWindowInsets != null) {
                displayCutout = rootWindowInsets.getDisplayCutout();
            }
            if (displayCutout != null) {
                rect.left = Math.max(rect.left, displayCutout.getSafeInsetLeft());
                rect.top = Math.max(rect.top, displayCutout.getSafeInsetTop());
                rect.right = Math.min(rect.right, width - displayCutout.getSafeInsetRight());
                rect.bottom = Math.min(rect.bottom, height - displayCutout.getSafeInsetBottom());
            }
        } catch (LinkageError | RuntimeException unused) {
        }
        if (rect.isEmpty()) {
            rect.set(0, 0, Math.max(1, width), Math.max(1, height));
        }
        return rect;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int bounded(int i, int i2, int i3) {
        return Math.max(i2, Math.min(Math.max(i2, i3), i));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static float anchor(float f) {
        if (Float.isNaN(f) || Float.isInfinite(f)) {
            return 0.35f;
        }
        return Math.max(0.0f, Math.min(1.0f, f));
    }

    private Rect[] gripCornerZones(Rect rect) {
        RoundedCorner roundedCorner;
        StageRoot stageRoot = this.panel;
        Context context = stageRoot != null ? stageRoot.getContext() : this.decor.getContext();
        int iDp = dp(context, 32);
        int iDp2 = dp(context, 8);
        View view = this.decor;
        WindowInsets rootWindowInsets = view == null ? null : view.getRootWindowInsets();
        int[] iArr = new int[2];
        View view2 = this.decor;
        if (view2 != null) {
            view2.getLocationInWindow(iArr);
        }
        Rect[] rectArr = new Rect[4];
        int i = 0;
        for (int i2 = 4; i < i2; i2 = 4) {
            boolean z = i == 0 || i == 3;
            boolean z2 = i < 2;
            int i3 = z ? rect.left + iDp : rect.right - iDp;
            int i4 = z2 ? rect.top + iDp : rect.bottom - iDp;
            try {
                if (Build.VERSION.SDK_INT >= 31 && rootWindowInsets != null && (roundedCorner = rootWindowInsets.getRoundedCorner(i)) != null && roundedCorner.getRadius() > 0) {
                    Point center = roundedCorner.getCenter();
                    i3 = center.x - iArr[0];
                    i4 = center.y - iArr[1];
                }
            } catch (LinkageError | RuntimeException unused) {
            }
            rectArr[i] = new Rect(z ? rect.left : i3 - iDp2, z2 ? rect.top : i4 - iDp2, z ? i3 + iDp2 : rect.right, z2 ? i4 + iDp2 : rect.bottom);
            i++;
        }
        return rectArr;
    }

    private static Rect safeGripBoundsForCorners(int i, int i2, int i3, Rect rect, Rect[] rectArr) {
        int iRound = 0;
        int iMax = 0;
        for (int i4 = 0; i4 < rectArr.length; i4++) {
            Rect rect2 = rectArr[i4];
            if (rect2 != null && !rect2.isEmpty() && i < rect2.right && i + i2 > rect2.left) {
                if (i4 < 2) {
                    iRound = Math.max(iRound, Math.max(0, rect2.bottom - rect.top));
                } else {
                    iMax = Math.max(iMax, Math.max(0, rect.bottom - rect2.top));
                }
            }
        }
        int iMax2 = Math.max(0, rect.height() - i3);
        long j = ((long) iRound) + ((long) iMax);
        if (j > iMax2) {
            iRound = Math.round(iMax2 * (iRound / j));
            iMax = iMax2 - iRound;
        }
        return new Rect(rect.left, rect.top + iRound, rect.right, rect.bottom - iMax);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void positionDock() {
        int iBounded;
        StageRoot stageRoot = this.panel;
        if (stageRoot == null || this.panelParams == null) {
            return;
        }
        Context context = stageRoot.getContext();
        Rect rectEdgeBounds = edgeBounds();
        Rect rectDockBounds = dockBounds();
        int iMin = Math.min(rectEdgeBounds.height(), dp(context, 80));
        int iMin2 = Math.min(rectEdgeBounds.width(), dp(context, 48));
        int iRound = rectEdgeBounds.top + Math.round(Math.max(0, rectEdgeBounds.height() - iMin) * this.edgeAnchor);
        if (this.gripDragging) {
            iBounded = bounded(this.gripDragX, rectEdgeBounds.left, rectEdgeBounds.right - iMin2);
        } else {
            iBounded = this.edgeSide == 3 ? rectEdgeBounds.left : rectEdgeBounds.right - iMin2;
        }
        int i = iBounded;
        Rect rectSafeGripBoundsForCorners = safeGripBoundsForCorners(i, iMin2, iMin, rectEdgeBounds, gripCornerZones(rectEdgeBounds));
        int iAvoidCamera = avoidCamera(i, bounded(iRound, rectSafeGripBoundsForCorners.top, rectSafeGripBoundsForCorners.bottom - iMin), iMin2, iMin, rectSafeGripBoundsForCorners);
        this.handleTab.setLeftEdge(this.edgeSide == 3);
        dockView(this.handleTab, iMin2, iMin, i, iAvoidCamera);
        int iMin3 = Math.min(dp(context, 8), Math.min(rectDockBounds.width(), rectDockBounds.height()) / 4);
        int i2 = iMin3 * 2;
        int iPanelWidth = GameTopDesign.panelWidth(context, Math.max(1, rectDockBounds.width() - i2));
        dockView(this.panel, iPanelWidth, Math.max(1, rectDockBounds.height() - i2), this.edgeSide == 3 ? rectDockBounds.left + iMin3 : (rectDockBounds.right - iMin3) - iPanelWidth, rectDockBounds.top + iMin3);
    }

    private int avoidCamera(int i, int i2, int i3, int i4, Rect rect) {
        try {
            View view = this.decor;
            DisplayCutout displayCutout = null;
            WindowInsets rootWindowInsets = view == null ? null : view.getRootWindowInsets();
            if (rootWindowInsets != null) {
                displayCutout = rootWindowInsets.getDisplayCutout();
            }
            if (displayCutout == null) {
                return i2;
            }
            int[] iArr = new int[2];
            this.decor.getLocationInWindow(iArr);
            int iDp = dp(this.decor.getContext(), 8);
            Iterator<Rect> it = displayCutout.getBoundingRects().iterator();
            while (it.hasNext()) {
                Rect rect2 = new Rect(it.next());
                rect2.offset(-iArr[0], -iArr[1]);
                if (i < rect2.right && i + i3 > rect2.left && i2 < rect2.bottom && i2 + i4 > rect2.top) {
                    int i5 = (rect2.top - iDp) - i4;
                    int i6 = rect2.bottom + iDp;
                    if (i5 >= rect.top && (i6 + i4 > rect.bottom || i2 - i5 <= i6 - i2)) {
                        i2 = i5;
                    } else if (i6 + i4 <= rect.bottom) {
                        i2 = i6;
                    }
                }
            }
        } catch (LinkageError | RuntimeException unused) {
        }
        return bounded(i2, rect.top, rect.bottom - i4);
    }

    private static void dockView(View view, int i, int i2, int i3, int i4) {
        FrameLayout.LayoutParams layoutParams;
        if (view == null) {
            return;
        }
        boolean z = view.getLayoutParams() instanceof FrameLayout.LayoutParams;
        if (z) {
            layoutParams = (FrameLayout.LayoutParams) view.getLayoutParams();
        } else {
            layoutParams = new FrameLayout.LayoutParams(i, i2, 51);
        }
        if (z && layoutParams.width == i && layoutParams.height == i2 && layoutParams.leftMargin == i3 && layoutParams.topMargin == i4 && layoutParams.gravity == 51) {
            return;
        }
        boolean z2 = z && layoutParams.width == i && layoutParams.height == i2 && layoutParams.gravity == 51 && !view.isLayoutRequested() && view.getWidth() == i && view.getHeight() == i2;
        int i5 = i3 - layoutParams.leftMargin;
        int i6 = i4 - layoutParams.topMargin;
        layoutParams.width = i;
        layoutParams.height = i2;
        layoutParams.gravity = 51;
        layoutParams.leftMargin = i3;
        layoutParams.topMargin = i4;
        if (z2) {
            view.offsetLeftAndRight(i5);
            view.offsetTopAndBottom(i6);
        } else {
            view.setLayoutParams(layoutParams);
        }
        refreshSurfaceRegion(view);
        if (z2 || !(view instanceof GameTopUi.HandleView)) {
            return;
        }
        view.setSystemGestureExclusionRects(Collections.singletonList(new Rect(0, 0, i, i2)));
    }

    private void readDockPosition(final Context context) {
        if (this.dockReadRequested) {
            return;
        }
        this.dockReadRequested = true;
        this.dockPreferences.execute(new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda37
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$readDockPosition$6(context);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$readDockPosition$6(Context context) {
        try {
            SharedPreferences sharedPreferences = context.getSharedPreferences(HideHandleSettings.PREFS, 0);
            final float fAnchor = anchor(sharedPreferences.getFloat("anchor", 0.35f));
            final int i = sharedPreferences.getInt("side", 5) == 3 ? 3 : 5;
            final int iBounded = bounded(sharedPreferences.getInt("opacity", 100), 25, 100);
            final boolean z = sharedPreferences.getBoolean("hideHandle", false);
            this.main.post(new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda50
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.lambda$readDockPosition$5(fAnchor, i, iBounded, z);
                }
            });
        } catch (LinkageError | RuntimeException unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$readDockPosition$5(float f, int i, int i2, boolean z) {
        if (!this.dockChanged) {
            this.edgeAnchor = f;
            this.edgeSide = i;
        }
        if (!this.opacityChanged) {
            setBackgroundOpacity(i2, false);
        }
        setHandleHidden(z, false);
        positionDock();
    }

    private void saveHandleHidden() {
        StageRoot stageRoot = this.panel;
        if (stageRoot == null) {
            return;
        }
        final Context applicationContext = stageRoot.getContext().getApplicationContext();
        final boolean z = this.handleHidden;
        this.dockPreferences.execute(new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda16
            @Override // java.lang.Runnable
            public final void run() {
                applicationContext.getSharedPreferences(HideHandleSettings.PREFS, 0).edit().putBoolean("hideHandle", z).apply();
            }
        });
    }

    private void setHandleHidden(boolean z, boolean z2) {
        boolean z3 = this.handleHidden != z;
        this.handleHidden = z;
        if (z2) {
            saveHandleHidden();
        }
        applyHandleHidden(z);
        GameTopUi.Switch r2 = this.handleSwitch;
        if (r2 != null) {
            r2.setOn(z, false);
        }
        if (z3 && z2) {
            try {
                HookDiagnostics.event("INFO", "hook.topcontrol", "HANDLE_HIDDEN_CHANGED", HookDiagnostics.fields("hideHandle", z ? "hidden" : "visible"));
            } catch (Throwable unused) {
            }
        }
    }

    private void applyHandleHidden(boolean z) {
        GameTopUi.HandleView handleView = this.handleTab;
        if (handleView != null) {
            handleView.setConcealed(z);
            setDescription(this.handleTab, t("展开雀魂助手"));
        }
        refreshSurfaceRegion(this.handleTab);
    }

    private void refreshHandleHidden() {
        final Context context;
        StageRoot stageRoot = this.panel;
        if (stageRoot != null) {
            context = stageRoot.getContext();
        } else {
            GameTopUi.HandleView handleView = this.handleTab;
            context = handleView != null ? handleView.getContext() : null;
        }
        if (context == null) {
            return;
        }
        this.dockPreferences.execute(new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda52
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$refreshHandleHidden$9(context);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$refreshHandleHidden$9(Context context) {
        try {
            final boolean z = context.getSharedPreferences(HideHandleSettings.PREFS, 0).getBoolean("hideHandle", false);
            if (z == this.handleHidden) {
                return;
            }
            this.main.post(new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda46
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.lambda$refreshHandleHidden$8(z);
                }
            });
        } catch (LinkageError | RuntimeException unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$refreshHandleHidden$8(boolean z) {
        if (z == this.handleHidden) {
            return;
        }
        this.handleHidden = z;
        applyHandleHidden(z);
        GameTopUi.Switch r5 = this.handleSwitch;
        if (r5 != null) {
            r5.setOn(z, false);
        }
        try {
            HookDiagnostics.event("INFO", "hook.topcontrol", "HANDLE_HIDDEN_CHANGED", HookDiagnostics.fields("hideHandle", z ? "hidden" : "visible", "source", "mod_page"));
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void saveDockPosition() {
        StageRoot stageRoot = this.panel;
        if (stageRoot == null) {
            return;
        }
        this.dockChanged = true;
        final Context applicationContext = stageRoot.getContext().getApplicationContext();
        final float f = this.edgeAnchor;
        final int i = this.edgeSide;
        this.dockPreferences.execute(new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                Context context = applicationContext;
                context.getSharedPreferences(HideHandleSettings.PREFS, 0).edit().putFloat("anchor", f).putInt("side", i).apply();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void saveBackgroundOpacity() {
        StageRoot stageRoot = this.panel;
        if (stageRoot == null) {
            return;
        }
        final Context applicationContext = stageRoot.getContext().getApplicationContext();
        final int i = this.backgroundOpacity;
        this.dockPreferences.execute(new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda33
            @Override // java.lang.Runnable
            public final void run() {
                applicationContext.getSharedPreferences(HideHandleSettings.PREFS, 0).edit().putInt("opacity", i).apply();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setBackgroundOpacity(int i, boolean z) {
        this.backgroundOpacity = bounded(i, 25, 100);
        if (z) {
            this.opacityChanged = true;
        }
        setText(this.opacityValue, this.backgroundOpacity + "%");
        SeekBar seekBar = this.opacitySlider;
        if (seekBar != null) {
            int progress = seekBar.getProgress();
            int i2 = this.backgroundOpacity;
            if (progress != i2 - 25) {
                this.opacitySlider.setProgress(i2 - 25);
            }
        }
        applyBackgroundOpacity(this.menu, Math.round((this.backgroundOpacity * 255.0f) / 100.0f));
        refreshSurfaceRegion(this.panel);
    }

    private static void applyBackgroundOpacity(View view, int i) {
        if (view == null) {
            return;
        }
        Drawable background = view.getBackground();
        if (background != null && background.getAlpha() != i) {
            background.setAlpha(i);
        }
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            for (int i2 = 0; i2 < viewGroup.getChildCount(); i2++) {
                applyBackgroundOpacity(viewGroup.getChildAt(i2), i);
            }
        }
    }

    private void openFromEdge(int i) {
        cancelDrawerMotion();
        this.edgeSide = i == 3 ? 3 : 5;
        saveDockPosition();
        openMenu();
        GameTopUi.Glyph glyph = this.chevron;
        if (glyph != null) {
            glyph.setRotation(this.edgeSide == 3 ? 180.0f : 0.0f);
        }
        refreshHandleHidden();
        positionDock();
        animateDrawer(false, null);
    }

    private void cancelDrawerMotion() {
        GameTopDesign.Motion motion = this.drawerMotion;
        if (motion != null) {
            motion.cancel();
        }
        this.drawerMotion = null;
    }

    private void animateDrawer(boolean z, final Runnable runnable) {
        final StageRoot stageRoot = this.panel;
        if (stageRoot == null || !GameTopDesign.canAnimate(stageRoot)) {
            refreshSurfaceRegion(stageRoot);
            if (runnable != null) {
                runnable.run();
                return;
            }
            return;
        }
        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) stageRoot.getLayoutParams();
        final int i = layoutParams.width;
        final int i2 = layoutParams.height;
        final int i3 = layoutParams.topMargin;
        final int i4 = layoutParams.leftMargin;
        int i5 = this.edgeSide == 3 ? -i : edgeBounds().right;
        final int i6 = z ? i4 : i5;
        final int i7 = z ? i5 : i4;
        stageRoot.setTranslationX(0.0f);
        stageRoot.setAlpha(1.0f);
        dockView(stageRoot, i, i2, i6, i3);
        GameTopDesign.Motion motion = new GameTopDesign.Motion(stageRoot);
        this.drawerMotion = motion;
        motion.start(z ? 220L : 280L, z ? GameTopDesign.EASE_COLLAPSE : GameTopDesign.EASE_EXPAND, new GameTopDesign.Motion.Frame() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda28
            @Override // com.yefeng.majmax.hookprobe.GameTopDesign.Motion.Frame
            public final void frame(float f) {
                this.f$0.lambda$animateDrawer$12(stageRoot, i, i2, i6, i7, i3, f);
            }
        }, new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda29
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$animateDrawer$13(stageRoot, i, i2, i4, i3, runnable);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$animateDrawer$12(StageRoot stageRoot, int i, int i2, int i3, int i4, int i5, float f) {
        if (this.panel != stageRoot) {
            return;
        }
        dockView(stageRoot, i, i2, Math.round(i3 + ((i4 - i3) * f)), i5);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$animateDrawer$13(StageRoot stageRoot, int i, int i2, int i3, int i4, Runnable runnable) {
        dockView(stageRoot, i, i2, i3, i4);
        refreshSurfaceRegion(stageRoot);
        this.drawerMotion = null;
        if (this.panel != stageRoot || runnable == null) {
            return;
        }
        runnable.run();
    }

    private static void refreshSurfaceRegion(View view) {
        if (view == null || !(view.getParent() instanceof ViewGroup)) {
            return;
        }
        ((ViewGroup) view.getParent()).requestTransparentRegion(view);
    }

    private final class EdgeGesture implements View.OnTouchListener {
        private boolean cancelled;
        private float downX;
        private float downY;
        private float dragStartAnchor;
        private final boolean grip;
        private boolean moved;
        private float originalAnchor;
        private int originalSide;
        private int originalX;
        private final int slop;

        EdgeGesture(Context context, boolean z) {
            this.grip = z;
            this.slop = ViewConfiguration.get(context).getScaledTouchSlop();
        }

        private void move(MotionEvent motionEvent) {
            float rawX = motionEvent.getRawX() - this.downX;
            float rawY = motionEvent.getRawY() - this.downY;
            if (this.moved || Math.max(Math.abs(rawX), Math.abs(rawY)) > this.slop) {
                this.moved = true;
                if (GameTopControl.this.panel == null) {
                    return;
                }
                Rect rectEdgeBounds = GameTopControl.this.edgeBounds();
                GameTopControl.this.edgeAnchor = GameTopControl.anchor(this.dragStartAnchor + (rawY / Math.max(1, rectEdgeBounds.height() - GameTopControl.dp(GameTopControl.this.panel.getContext(), 80))));
                if (this.grip) {
                    GameTopControl.this.gripDragging = true;
                    int iDp = GameTopControl.dp(GameTopControl.this.panel.getContext(), 48);
                    GameTopControl.this.gripDragX = GameTopControl.bounded(Math.round(this.originalX + rawX), rectEdgeBounds.left, rectEdgeBounds.right - iDp);
                    GameTopControl gameTopControl = GameTopControl.this;
                    gameTopControl.edgeSide = ((float) gameTopControl.gripDragX) + (((float) iDp) / 2.0f) < ((float) rectEdgeBounds.centerX()) ? 3 : 5;
                }
                GameTopControl.this.positionDock();
            }
        }

        private void cancel() {
            this.cancelled = true;
            GameTopControl.this.gripDragging = false;
            GameTopControl.this.edgeAnchor = this.originalAnchor;
            GameTopControl.this.edgeSide = this.originalSide;
            GameTopControl.this.positionDock();
        }

        /* JADX WARN: Code duplicated, block: B:41:0x00eb  */
        @Override // android.view.View.OnTouchListener
        public boolean onTouch(View view, MotionEvent motionEvent) {
            int actionMasked = motionEvent.getActionMasked();
            if (actionMasked == 0) {
                this.downX = motionEvent.getRawX();
                this.downY = motionEvent.getRawY();
                this.originalAnchor = GameTopControl.this.edgeAnchor;
                this.originalSide = GameTopControl.this.edgeSide;
                this.originalX = view.getLeft();
                Rect rectEdgeBounds = GameTopControl.this.edgeBounds();
                this.dragStartAnchor = this.grip ? GameTopControl.anchor((view.getTop() - rectEdgeBounds.top) / Math.max(1, rectEdgeBounds.height() - view.getHeight())) : this.originalAnchor;
                this.moved = false;
                this.cancelled = false;
                GameTopControl.this.touching = true;
                GameTopControl.this.stopIdleTimer();
                return true;
            }
            if (motionEvent.getPointerCount() > 1 || actionMasked == 5 || actionMasked == 3) {
                cancel();
                GameTopControl.this.touching = false;
                GameTopControl.this.restartIdleTimer();
                return true;
            }
            if (this.cancelled) {
                if (actionMasked == 1) {
                    GameTopControl.this.touching = false;
                    GameTopControl.this.restartIdleTimer();
                }
                return true;
            }
            if (actionMasked == 2) {
                move(motionEvent);
                return true;
            }
            if (actionMasked == 1) {
                move(motionEvent);
                GameTopControl.this.touching = false;
                GameTopControl.this.gripDragging = false;
                if (!this.moved) {
                    view.performClick();
                } else if (this.grip || Math.abs(motionEvent.getRawX() - this.downX) <= Math.abs(motionEvent.getRawY() - this.downY)) {
                    GameTopControl.this.saveDockPosition();
                } else {
                    if ((motionEvent.getRawX() - this.downX) * (this.originalSide == 3 ? -1.0f : 1.0f) >= Math.max(this.slop * 2, GameTopControl.dp(view.getContext(), 24))) {
                        GameTopControl.this.collapse();
                    } else {
                        GameTopControl.this.saveDockPosition();
                    }
                }
                GameTopControl.this.positionDock();
                GameTopControl.this.restartIdleTimer();
            }
            return true;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int dp(Context context, int i) {
        return GameTopUi.dp(context, i);
    }

    private static void ripple(View view, GradientDrawable gradientDrawable) {
        GameTopUi.pressable(view, gradientDrawable);
    }

    private static LinearLayout.LayoutParams fixed(Context context, float f) {
        return new LinearLayout.LayoutParams(-1, GameTopDesign.px(context, f));
    }

    private static LinearLayout.LayoutParams fixed(Context context, float f, float f2) {
        LinearLayout.LayoutParams layoutParamsFixed = fixed(context, f);
        layoutParamsFixed.topMargin = GameTopDesign.px(context, f2);
        return layoutParamsFixed;
    }

    private static LinearLayout.LayoutParams rowBox(Context context, float f) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        if (f > 0.0f) {
            layoutParams.topMargin = GameTopDesign.px(context, f);
        }
        return layoutParams;
    }

    private void openMenu() {
        if (this.stage == 2) {
            return;
        }
        this.stage = 2;
        this.tab = 0;
        resetTransientMenuState();
        restartIdleTimer();
        setCollapsed(false, false);
        applyState();
        schedulePoll(0L);
    }

    private void resetTransientMenuState() {
        this.rematchDetailOpen = false;
        this.namingOpen = false;
    }

    private StageRoot build(Activity activity) {
        this.staticLabelsDirty = true;
        StageRoot stageRoot = new StageRoot(activity);
        stageRoot.setClipChildren(true);
        stageRoot.setClipToPadding(true);
        GameTopUi.HandleView handleView = new GameTopUi.HandleView(activity, this.edgeSide == 3);
        this.handleTab = handleView;
        handleView.setContentDescription(t("展开雀魂助手"));
        this.handleTab.setStateColor(stateColor());
        this.handleTab.setConcealed(this.handleHidden);
        this.handleTab.setOnClickListener(new View.OnClickListener() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda17
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$build$14(view);
            }
        });
        this.handleTab.setOnTouchListener(new EdgeGesture(activity, true));
        View.OnApplyWindowInsetsListener onApplyWindowInsetsListener = new View.OnApplyWindowInsetsListener() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda18
            @Override // android.view.View.OnApplyWindowInsetsListener
            public final WindowInsets onApplyWindowInsets(View view, WindowInsets windowInsets) {
                return this.f$0.lambda$build$15(view, windowInsets);
            }
        };
        stageRoot.setOnApplyWindowInsetsListener(onApplyWindowInsetsListener);
        this.handleTab.setOnApplyWindowInsetsListener(onApplyWindowInsetsListener);
        LinearLayout linearLayoutBuildMenu = buildMenu(activity);
        this.menu = linearLayoutBuildMenu;
        stageRoot.addView(linearLayoutBuildMenu, new FrameLayout.LayoutParams(-1, -1, 51));
        setCollapsed(true, false);
        return stageRoot;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$build$14(View view) {
        openFromEdge(this.edgeSide);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ WindowInsets lambda$build$15(View view, WindowInsets windowInsets) {
        view.post(new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.positionDock();
            }
        });
        return windowInsets;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void noteMenuTouch(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            this.touching = true;
            this.lastTouchAt = SystemClock.elapsedRealtime();
            stopIdleTimer();
            return;
        }
        if (actionMasked != 1) {
            if (actionMasked == 2) {
                if (this.stage != 0) {
                    restartIdleTimer();
                    return;
                }
                return;
            } else if (actionMasked != 3) {
                if (actionMasked != 5) {
                    return;
                }
                this.lastTouchAt = SystemClock.elapsedRealtime();
                return;
            }
        }
        this.touching = false;
        restartIdleTimer();
    }

    private long idleWindow() {
        return this.stage == 1 ? FloatingShapeMachine.IDLE_STEP_MS : IDLE_MENU_MS;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void restartIdleTimer() {
        this.main.removeCallbacks(this.collapseTick);
        this.lastTouchAt = SystemClock.elapsedRealtime();
        if (this.stage == 0) {
            return;
        }
        this.main.postDelayed(this.collapseTick, (this.actionBusy.get() || this.starting) ? 2000L : idleWindow());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void stopIdleTimer() {
        this.main.removeCallbacks(this.collapseTick);
    }

    private void deferCollapse() {
        if (this.stage == 0) {
            return;
        }
        this.main.removeCallbacks(this.collapseTick);
        this.main.postDelayed(this.collapseTick, 2000L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void collapseIfIdle() {
        if (this.panel == null || !inGameVisible() || this.stage == 0) {
            return;
        }
        if (this.touching || this.actionBusy.get() || this.starting) {
            this.main.postDelayed(this.collapseTick, 2000L);
            return;
        }
        long jIdleWindow = idleWindow();
        long jElapsedRealtime = SystemClock.elapsedRealtime() - this.lastTouchAt;
        if (jElapsedRealtime < jIdleWindow - 250) {
            this.main.postDelayed(this.collapseTick, Math.max(250L, jIdleWindow - jElapsedRealtime));
        } else {
            collapse();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void collapse() {
        stopIdleTimer();
        if (this.stage == 0) {
            return;
        }
        cancelPageMotion();
        cancelDrawerMotion();
        animateDrawer(true, new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda56
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$collapse$16();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$collapse$16() {
        this.stage = 0;
        setCollapsed(true, false);
        applyState();
    }

    private void togglePanel() {
        int i = this.stage;
        if (i == 0) {
            return;
        }
        if (i == 2) {
            collapse();
        } else {
            openFromEdge(this.edgeSide);
        }
    }

    private void setCollapsed(boolean z, boolean z2) {
        this.panelCollapsed = z;
        show(this.body, !z);
        LinearLayout linearLayout = this.body;
        if (linearLayout != null) {
            linearLayout.setAlpha(1.0f);
            this.body.setTranslationY(0.0f);
        }
        GameTopUi.Glyph glyph = this.chevron;
        if (glyph != null) {
            glyph.setRotation(this.edgeSide == 3 ? 180.0f : 0.0f);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onWindowResized() {
        StageRoot stageRoot = this.panel;
        if (stageRoot == null) {
            return;
        }
        stageRoot.post(new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda35
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$onWindowResized$17();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onWindowResized$17() {
        StageRoot stageRoot = this.panel;
        if (stageRoot == null || stageRoot.getParent() == null) {
            return;
        }
        positionDock();
        applyState();
    }

    private final class SizeWatcher implements View.OnLayoutChangeListener {
        private final Activity activity;
        private boolean armed;
        private float lastDensity;
        private float lastFontScale;
        private int lastHeight;
        private int lastWidth;

        SizeWatcher(Activity activity) {
            this.activity = activity;
            this.lastDensity = GameTopDesign.scale(activity);
            this.lastFontScale = activity.getResources().getDisplayMetrics().scaledDensity;
        }

        boolean configurationChanged() {
            float fScale = GameTopDesign.scale(this.activity);
            float f = this.activity.getResources().getDisplayMetrics().scaledDensity;
            boolean z = (fScale == this.lastDensity && f == this.lastFontScale) ? false : true;
            this.lastDensity = fScale;
            this.lastFontScale = f;
            return z;
        }

        @Override // android.view.View.OnLayoutChangeListener
        public void onLayoutChange(View view, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
            if (GameTopControl.this.active.get() != this.activity) {
                return;
            }
            int i9 = i3 - i;
            int i10 = i4 - i2;
            if (!this.armed) {
                this.armed = true;
                this.lastWidth = i9;
                this.lastHeight = i10;
                GameTopControl.this.positionDock();
                return;
            }
            if (configurationChanged()) {
                this.lastWidth = i9;
                this.lastHeight = i10;
                GameTopControl.this.rebuildStage();
            } else {
                if (i9 == this.lastWidth && i10 == this.lastHeight) {
                    return;
                }
                this.lastWidth = i9;
                this.lastHeight = i10;
                GameTopControl.this.onWindowResized();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    final class StageRoot extends FrameLayout {
        StageRoot(Context context) {
            super(context);
        }

        @Override // android.view.ViewGroup, android.view.View
        public boolean dispatchTouchEvent(MotionEvent motionEvent) {
            GameTopControl.this.noteMenuTouch(motionEvent);
            return super.dispatchTouchEvent(motionEvent);
        }

        @Override // android.view.ViewGroup, android.view.View
        public boolean gatherTransparentRegion(Region region) {
            super.gatherTransparentRegion(region);
            if (region != null && getVisibility() == 0) {
                int[] iArr = new int[2];
                getLocationInWindow(iArr);
                int i = iArr[0];
                region.op(new Rect(i, iArr[1], getWidth() + i, iArr[1] + getHeight()), Region.Op.DIFFERENCE);
            }
            return false;
        }
    }

    private LinearLayout buildMenu(Activity activity) {
        LinearLayout linearLayoutVertical = vertical(activity);
        linearLayoutVertical.setBackground(GameTopUi.panel(activity));
        linearLayoutVertical.setClickable(true);
        linearLayoutVertical.setElevation(GameTopDesign.px(activity, 8.0f));
        int iPx = GameTopDesign.px(activity, 12.0f);
        linearLayoutVertical.setPadding(iPx, GameTopDesign.px(activity, 8.0f), iPx, GameTopDesign.px(activity, 12.0f));
        LinearLayout linearLayoutBuildHeader = buildHeader(activity);
        this.headerRow = linearLayoutBuildHeader;
        linearLayoutVertical.addView(linearLayoutBuildHeader, rowBox(activity, 0.0f));
        LinearLayout linearLayoutVertical2 = vertical(activity);
        this.body = linearLayoutVertical2;
        linearLayoutVertical.addView(linearLayoutVertical2, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        LinearLayout linearLayoutBuildTabs = buildTabs(activity);
        LinearLayout.LayoutParams layoutParamsRowBox = rowBox(activity, 4.0f);
        layoutParamsRowBox.bottomMargin = GameTopDesign.px(activity, 8.0f);
        this.body.addView(linearLayoutBuildTabs, layoutParamsRowBox);
        this.pages = new FrameLayout(activity);
        this.pageControl = buildControlPage(activity);
        this.pageTuning = buildTuningPage(activity);
        LinearLayout linearLayoutBuildStatusPage = buildStatusPage(activity);
        this.pageStatus = linearLayoutBuildStatusPage;
        LinearLayout[] linearLayoutArr = {this.pageControl, this.pageTuning, linearLayoutBuildStatusPage};
        for (int i = 0; i < 3; i++) {
            this.pages.addView(linearLayoutArr[i], new FrameLayout.LayoutParams(-1, -2));
        }
        ScrollView scrollView = new ScrollView(activity);
        this.band = scrollView;
        scrollView.setFillViewport(false);
        this.band.setVerticalScrollBarEnabled(true);
        this.band.setClipToPadding(true);
        this.band.addView(this.pages, new FrameLayout.LayoutParams(-1, -2));
        this.body.addView(this.band, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        return linearLayoutVertical;
    }

    private LinearLayout buildHeader(Activity activity) {
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setMinimumHeight(GameTopDesign.px(activity, 56.0f));
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$buildHeader$18(view);
            }
        });
        linearLayout.setOnTouchListener(new EdgeGesture(activity, false));
        linearLayout.setContentDescription(t("收起面板"));
        this.titleDot = new GameTopUi.StatusDot(activity);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(GameTopDesign.px(activity, 18.0f), GameTopDesign.px(activity, 18.0f));
        layoutParams.rightMargin = GameTopDesign.px(activity, 10.0f);
        linearLayout.addView(this.titleDot, layoutParams);
        LinearLayout linearLayoutVertical = vertical(activity);
        linearLayoutVertical.setPadding(0, dp(activity, 4), 0, dp(activity, 4));
        TextView textViewLabel = GameTopUi.label(activity, 18.0f, BrandPalette.GAME_INK, true);
        this.title = textViewLabel;
        textViewLabel.setText(t("雀魂助手"));
        this.title.setMaxLines(1);
        this.title.setEllipsize(TextUtils.TruncateAt.END);
        linearLayoutVertical.addView(this.title, rowBox(activity, 0.0f));
        TextView textViewLabel2 = GameTopUi.label(activity, 12.0f, BrandPalette.GAME_INK_SECONDARY, false);
        this.statePill = textViewLabel2;
        textViewLabel2.setMaxLines(1);
        this.statePill.setEllipsize(TextUtils.TruncateAt.END);
        linearLayoutVertical.addView(this.statePill, rowBox(activity, 3.0f));
        linearLayout.addView(linearLayoutVertical, new LinearLayout.LayoutParams(0, -2, 1.0f));
        GameTopUi.Glyph glyph = new GameTopUi.Glyph(activity, 4, BrandPalette.GAME_AMBER_TEXT, GameTopDesign.px(activity, 24.0f), GameTopDesign.pxFloat(activity, 1.8f));
        this.chevron = glyph;
        glyph.setContentDescription(t("收起面板"));
        this.chevron.setOnClickListener(new View.OnClickListener() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$buildHeader$19(view);
            }
        });
        ripple(this.chevron, GameTopUi.chip(activity));
        linearLayout.addView(this.chevron, new LinearLayout.LayoutParams(dp(activity, 48), dp(activity, 48)));
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildHeader$18(View view) {
        togglePanel();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildHeader$19(View view) {
        collapse();
    }

    private LinearLayout buildTabs(Activity activity) {
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setBackground(GameTopUi.tabBand(activity));
        int iPx = GameTopDesign.px(activity, 4.0f);
        linearLayout.setPadding(iPx, iPx, iPx, iPx);
        bindTab(activity, this.controlTab, 0);
        bindTab(activity, this.tuningTab, 2);
        bindTab(activity, this.statusTab, 1);
        TabView[] tabViewArr = {this.controlTab, this.tuningTab, this.statusTab};
        for (int i = 0; i < 3; i++) {
            TabView tabView = tabViewArr[i];
            tabView.shell.setMinimumHeight(dp(activity, 48));
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
            if (linearLayout.getChildCount() > 0) {
                layoutParams.leftMargin = dp(activity, 4);
            }
            linearLayout.addView(tabView.shell, layoutParams);
        }
        return linearLayout;
    }

    private void bindTab(Activity activity, TabView tabView, final int i) {
        String str;
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(17);
        linearLayout.setClickable(true);
        TextView textViewLabel = GameTopUi.label(activity, 14.0f, BrandPalette.VIOLET_MUTED, true);
        if (i == 0) {
            str = "控制";
        } else {
            str = i == 2 ? "调节" : "状态";
        }
        textViewLabel.setText(t(str));
        textViewLabel.setGravity(17);
        InGameLocalizer.layout(textViewLabel, 1, 17);
        linearLayout.addView(textViewLabel, new LinearLayout.LayoutParams(-2, -2));
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda24
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$bindTab$20(i, view);
            }
        });
        tabView.shell = linearLayout;
        tabView.label = textViewLabel;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$bindTab$20(int i, View view) {
        selectTab(i);
    }

    private static View spacer(Context context, int i) {
        View view = new View(context);
        view.setLayoutParams(new LinearLayout.LayoutParams(-1, dp(context, i)));
        return view;
    }

    private LinearLayout vertical(Activity activity) {
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(1);
        return linearLayout;
    }

    private LinearLayout buildControlPage(Activity activity) {
        LinearLayout linearLayoutVertical = vertical(activity);
        LinearLayout linearLayoutSwitchCard = switchCard(activity, t("无人值守"), t("助手服务自动分析并出牌"), new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda19
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$buildControlPage$21();
            }
        }, null);
        this.unattendedCard = linearLayoutSwitchCard;
        this.unattendedTitle = (TextView) linearLayoutSwitchCard.getTag(TAG_TITLE);
        this.unattendedState = (TextView) this.unattendedCard.getTag(TAG_STATE);
        this.unattendedNote = (TextView) this.unattendedCard.getTag(TAG_NOTE);
        this.unattendedSwitch = (GameTopUi.Switch) this.unattendedCard.getTag(TAG_SWITCH);
        LinearLayout linearLayoutVertical2 = vertical(activity);
        linearLayoutVertical2.setBackground(GameTopUi.row(activity));
        linearLayoutVertical2.addView(this.unattendedCard, rowBox(activity, 0.0f));
        GameTopUi.Glyph glyph = new GameTopUi.Glyph(activity, 3, BrandPalette.VIOLET_MUTED, GameTopDesign.px(activity, 20.0f), GameTopDesign.pxFloat(activity, 1.6f));
        LinearLayout linearLayoutSwitchCard2 = switchCard(activity, t("自动续打"), t("整场牌局结束后自动继续"), new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda20
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$buildControlPage$22();
            }
        }, glyph);
        this.rematchCard = linearLayoutSwitchCard2;
        this.rematchTitle = (TextView) linearLayoutSwitchCard2.getTag(TAG_TITLE);
        this.rematchState = (TextView) this.rematchCard.getTag(TAG_STATE);
        this.rematchNote = (TextView) this.rematchCard.getTag(TAG_NOTE);
        this.rematchSwitch = (GameTopUi.Switch) this.rematchCard.getTag(TAG_SWITCH);
        if (this.rematchCard.getTag(TAG_INFO) instanceof GameTopUi.Glyph) {
            glyph = (GameTopUi.Glyph) this.rematchCard.getTag(TAG_INFO);
        }
        this.rematchInfo = glyph;
        addRematchDetail(activity);
        this.rematchInfo.setOnClickListener(new View.OnClickListener() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda21
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$buildControlPage$23(view);
            }
        });
        addDivider(activity, linearLayoutVertical2);
        linearLayoutVertical2.addView(this.rematchCard, rowBox(activity, 0.0f));
        LinearLayout linearLayoutSwitchCard3 = switchCard(activity, t("推荐与番点"), t("穿透固定面板上的推荐与番点"), new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda23
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$buildControlPage$24();
            }
        }, null);
        this.panelCard = linearLayoutSwitchCard3;
        this.panelTitle = (TextView) linearLayoutSwitchCard3.getTag(TAG_TITLE);
        this.panelState = (TextView) this.panelCard.getTag(TAG_STATE);
        this.panelNote = (TextView) this.panelCard.getTag(TAG_NOTE);
        this.panelSwitch = (GameTopUi.Switch) this.panelCard.getTag(TAG_SWITCH);
        addDivider(activity, linearLayoutVertical2);
        linearLayoutVertical2.addView(this.panelCard, rowBox(activity, 0.0f));
        linearLayoutVertical.addView(linearLayoutVertical2, rowBox(activity, 0.0f));
        linearLayoutVertical.addView(buildTimedLockCard(activity), rowBox(activity, 8.0f));
        return linearLayoutVertical;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildControlPage$23(View view) {
        this.rematchDetailOpen = !this.rematchDetailOpen;
        applyState();
        restartIdleTimer();
    }

    private void addDivider(Activity activity, LinearLayout linearLayout) {
        View view = new View(activity);
        view.setBackgroundColor(BrandPalette.VIOLET_STROKE);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, Math.max(1, dp(activity, 1)));
        int iDp = dp(activity, 12);
        layoutParams.rightMargin = iDp;
        layoutParams.leftMargin = iDp;
        linearLayout.addView(view, layoutParams);
    }

    private LinearLayout buildTuningPage(Activity activity) {
        LinearLayout linearLayoutVertical = vertical(activity);
        addOpacityControl(activity, linearLayoutVertical);
        addHandleVisibilityControl(activity, linearLayoutVertical);
        LinearLayout linearLayoutBuildNamingCard = buildNamingCard(activity);
        this.namingCard = linearLayoutBuildNamingCard;
        linearLayoutVertical.addView(linearLayoutBuildNamingCard, rowBox(activity, 8.0f));
        addDelayControls(activity, linearLayoutVertical);
        return linearLayoutVertical;
    }

    private void addHandleVisibilityControl(Activity activity, LinearLayout linearLayout) {
        LinearLayout linearLayoutSwitchCard = switchCard(activity, t("隐藏侧边把手"), "", new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda47
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.onHandleHiddenToggle();
            }
        }, null);
        GameTopUi.Switch r1 = (GameTopUi.Switch) linearLayoutSwitchCard.getTag(TAG_SWITCH);
        this.handleSwitch = r1;
        if (r1 != null) {
            r1.setOn(this.handleHidden, false);
        }
        setCardText(linearLayoutSwitchCard, TAG_STATE, (TextView) linearLayoutSwitchCard.getTag(TAG_STATE), t(this.handleHidden ? "已开启" : "已关闭"));
        setText((TextView) linearLayoutSwitchCard.getTag(TAG_NOTE), t("隐藏后仍可点击或滑动边缘打开抽屉"));
        linearLayout.addView(linearLayoutSwitchCard, rowBox(activity, 8.0f));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onHandleHiddenToggle() {
        setHandleHidden(!this.handleHidden, true);
        restartIdleTimer();
    }

    private LinearLayout buildTimedLockCard(Activity activity) {
        LinearLayout linearLayoutSwitchCard = switchCard(activity, t("定时退出"), "", new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.onTimedLockToggle();
            }
        }, null);
        this.timedLockCard = linearLayoutSwitchCard;
        linearLayoutSwitchCard.setBackground(GameTopUi.row(activity));
        this.timedLockTitle = (TextView) this.timedLockCard.getTag(TAG_TITLE);
        this.timedLockState = (TextView) this.timedLockCard.getTag(TAG_STATE);
        this.timedLockNote = (TextView) this.timedLockCard.getTag(TAG_NOTE);
        this.timedLockSwitch = (GameTopUi.Switch) this.timedLockCard.getTag(TAG_SWITCH);
        ((LinearLayout) this.timedLockTitle.getParent()).setOrientation(1);
        this.timedLockTitle.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        this.timedLockState.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        this.timedLockState.setMaxWidth(Integer.MAX_VALUE);
        InGameLocalizer.layout(this.timedLockTitle, Integer.MAX_VALUE);
        InGameLocalizer.layout(this.timedLockState, Integer.MAX_VALUE);
        InGameLocalizer.layout(this.timedLockNote, Integer.MAX_VALUE);
        LinearLayout linearLayoutVertical = vertical(activity);
        int iDp = dp(activity, 12);
        linearLayoutVertical.setPadding(iDp, 0, dp(activity, 12), iDp);
        TextView textViewLabel = GameTopUi.label(activity, 13.0f, BrandPalette.GAME_AMBER_TEXT, true);
        this.timedLockSummary = textViewLabel;
        InGameLocalizer.layout(textViewLabel, Integer.MAX_VALUE);
        linearLayoutVertical.addView(this.timedLockSummary, rowBox(activity, 0.0f));
        linearLayoutVertical.addView(timedLockDurationRow(activity, true), rowBox(activity, 8.0f));
        linearLayoutVertical.addView(timedLockDurationRow(activity, false), rowBox(activity, 8.0f));
        TextView textViewLabel2 = GameTopUi.label(activity, 13.0f, BrandPalette.GAME_INK_SECONDARY, false);
        setText(textViewLabel2, t("到点后等待整场结算，非对局时立即退出") + "\n" + t("释放助手后，按系统设置自然息屏"));
        InGameLocalizer.layout(textViewLabel2, Integer.MAX_VALUE);
        linearLayoutVertical.addView(textViewLabel2, rowBox(activity, 8.0f));
        this.timedLockCard.addView(linearLayoutVertical, rowBox(activity, 0.0f));
        this.timedLockPaintDirty = true;
        paintTimedLock();
        return this.timedLockCard;
    }

    private LinearLayout timedLockDurationRow(Activity activity, final boolean z) {
        String str;
        LinearLayout.LayoutParams layoutParams;
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setGravity(16);
        linearLayout.setMinimumHeight(dp(activity, 48));
        int i = z ? 0 : 2;
        int i2 = 0;
        while (i2 < 3) {
            TextView textViewLabel = GameTopUi.label(activity, i2 == 1 ? 14.0f : 24.0f, BrandPalette.GAME_AMBER_TEXT, true);
            textViewLabel.setGravity(17);
            textViewLabel.setMinimumHeight(dp(activity, 48));
            InGameLocalizer.layout(textViewLabel, Integer.MAX_VALUE, 17);
            if (i2 == 1) {
                if (z) {
                    this.timedLockHoursValue = textViewLabel;
                } else {
                    this.timedLockMinutesValue = textViewLabel;
                }
                textViewLabel.setPadding(dp(activity, 4), 0, dp(activity, 4), 0);
            } else {
                final int i3 = i2 == 0 ? -1 : 1;
                setText(textViewLabel, i3 < 0 ? "−" : "+");
                if (z) {
                    str = i3 < 0 ? "减少小时" : "增加小时";
                } else {
                    str = i3 < 0 ? "减少分钟" : "增加分钟";
                }
                setDescription(textViewLabel, t(str));
                ripple(textViewLabel, GameTopUi.cell(activity, false));
                textViewLabel.setOnClickListener(new View.OnClickListener() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda30
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        this.f$0.lambda$timedLockDurationRow$25(z, i3, view);
                    }
                });
                this.timedLockSteps[(i2 == 0 ? 0 : 1) + i] = textViewLabel;
            }
            if (i2 == 1) {
                layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
            } else {
                layoutParams = new LinearLayout.LayoutParams(dp(activity, 48), dp(activity, 48));
            }
            linearLayout.addView(textViewLabel, layoutParams);
            i2++;
        }
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$timedLockDurationRow$25(boolean z, int i, View view) {
        adjustTimedLock(z, i);
    }

    private void adjustTimedLock(boolean z, int i) {
        if (!this.timedLockLoaded || this.timedLockEnabled || this.timedLockSaving || this.actionBusy.get() || "executing".equals(this.timedLockPhase)) {
            return;
        }
        int iBounded = this.timedLockHours;
        if (z) {
            iBounded = bounded(iBounded + i, 0, 99);
        }
        int iBounded2 = z ? this.timedLockMinutes : bounded(this.timedLockMinutes + i, 0, 59);
        if (iBounded == this.timedLockHours && iBounded2 == this.timedLockMinutes) {
            return;
        }
        this.timedLockHours = iBounded;
        this.timedLockMinutes = iBounded2;
        this.timedLockDraft = true;
        this.timedLockNotice = "";
        this.timedLockNoticeFailed = false;
        this.timedLockPaintDirty = true;
        restartIdleTimer();
        if (iBounded + iBounded2 == 0) {
            this.timedLockNotice = "时长必须大于 0 分钟";
            this.timedLockNoticeFailed = true;
            paintTimedLock();
            return;
        }
        saveTimedLock(false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onTimedLockToggle() {
        if (!this.timedLockLoaded || this.timedLockSaving || this.actionBusy.get() || "executing".equals(this.timedLockPhase)) {
            return;
        }
        restartIdleTimer();
        boolean z = this.timedLockEnabled;
        if (!z && this.timedLockHours + this.timedLockMinutes == 0) {
            this.timedLockNotice = "时长必须大于 0 分钟";
            this.timedLockNoticeFailed = true;
            this.timedLockPaintDirty = true;
            paintTimedLock();
            return;
        }
        saveTimedLock(!z);
    }

    private void saveTimedLock(final boolean z) {
        if (this.actionBusy.compareAndSet(false, true)) {
            final int i = this.timedLockHours;
            final int i2 = this.timedLockMinutes;
            this.timedLockSaving = true;
            this.timedLockRevision++;
            this.timedLockNoticeFailed = false;
            this.timedLockNotice = "正在保存定时设置…";
            this.timedLockPaintDirty = true;
            restartIdleTimer();
            applyState();
            Bundle bundle = new Bundle();
            bundle.putInt("hours", i);
            bundle.putInt("minutes", i2);
            bundle.putBoolean("enabled", z);
            call("timedLockSet", bundle, REQUEST_TIMEOUT_MS, new Consumer() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda2
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    this.f$0.lambda$saveTimedLock$26(z, i, i2, (Bundle) obj);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:26:0x0055  */
    public /* synthetic */ void lambda$saveTimedLock$26(boolean z, int i, int i2, Bundle bundle) {
        this.timedLockSaving = false;
        this.actionBusy.set(false);
        if (bundle != null) {
            if ("unreachable".equals(bundle.getString("state", "")) || !bundle.containsKey("timedLockEnabled")) {
                this.timedLockNotice = "管理应用无响应 · 定时设置可能未保存";
                this.timedLockNoticeFailed = true;
            } else {
                this.timedLockDraft = false;
                applyReply(bundle);
                boolean z2 = (this.timedLockEnabled == z && !"error".equals(this.timedLockPhase) && this.timedLockHours == i && this.timedLockMinutes == i2) ? false : true;
                this.timedLockNoticeFailed = z2;
                String str = z2 ? this.timedLockMessage : "";
                this.timedLockNotice = str;
                if (z2 && str.isEmpty()) {
                    this.timedLockNotice = "定时设置未生效，请检查助手状态";
                }
            }
        } else {
            this.timedLockNotice = "管理应用无响应 · 定时设置可能未保存";
            this.timedLockNoticeFailed = true;
        }
        this.timedLockPaintDirty = true;
        applyState();
        schedulePoll(1000L);
    }

    private long timedLockRemainingNow() {
        if (!this.timedLockEnabled || !"countdown".equals(this.timedLockPhase)) {
            return this.timedLockRemainingMs;
        }
        return Math.max(0L, this.timedLockRemainingMs - Math.max(0L, SystemClock.elapsedRealtime() - this.timedLockReceivedAt));
    }

    private String timedLockStatusText() {
        String str;
        if (!this.timedLockLoaded) {
            return t("正在读取定时设置…");
        }
        if ("waiting".equals(this.timedLockPhase)) {
            return t("时间已到 · 等待本场结算");
        }
        if ("executing".equals(this.timedLockPhase) || "done".equals(this.timedLockPhase) || "error".equals(this.timedLockPhase)) {
            if (!this.timedLockMessage.isEmpty()) {
                return t(this.timedLockMessage);
            }
            if ("executing".equals(this.timedLockPhase)) {
                str = "正在退出雀魂并释放助手…";
            } else {
                str = "done".equals(this.timedLockPhase) ? "已退出雀魂，等待系统自动息屏" : "定时退出执行失败";
            }
            return t(str);
        }
        if (this.timedLockEnabled && "countdown".equals(this.timedLockPhase)) {
            long jTimedLockRemainingNow = timedLockRemainingNow();
            long j = (jTimedLockRemainingNow / 1000) + (jTimedLockRemainingNow % 1000 > 0 ? 1L : 0L);
            if (j != this.timedLockPaintedSecond) {
                this.timedLockPaintedSecond = j;
                this.timedLockCountdownText = String.format(Locale.ROOT, "%02d:%02d:%02d", Long.valueOf(j / 3600), Long.valueOf((j / 60) % 60), Long.valueOf(j % 60));
            }
            return this.timedLockCountdownText;
        }
        return t("已关闭");
    }

    /* JADX WARN: Code duplicated, block: B:47:0x0109  */
    /* JADX WARN: Code duplicated, block: B:48:0x010b  */
    private void paintTimedLock() {
        String strTimedLockStatusText;
        boolean z;
        if (this.timedLockCard != null && (this.timedLockPaintDirty || this.timedLockPaintedBusy != this.actionBusy.get())) {
            boolean z2 = false;
            this.timedLockPaintDirty = false;
            this.timedLockPaintedBusy = this.actionBusy.get();
            setText(this.timedLockTitle, t("定时退出"));
            setText(this.timedLockState, t(this.timedLockEnabled ? "已开启" : "已关闭"));
            timedLockColor(this.timedLockState, this.timedLockEnabled ? BrandPalette.GAME_AMBER_TEXT : BrandPalette.GAME_INK_OFF);
            setText(this.timedLockSummary, t(this.timedLockHours + " 小时 " + this.timedLockMinutes + " 分钟后执行"));
            setText(this.timedLockHoursValue, twoDigits(this.timedLockHours) + " " + t("小时"));
            setText(this.timedLockMinutesValue, twoDigits(this.timedLockMinutes) + " " + t("分钟"));
            boolean z3 = (!this.timedLockLoaded || this.timedLockEnabled || this.timedLockSaving || this.actionBusy.get() || "executing".equals(this.timedLockPhase)) ? false : true;
            int i = 0;
            while (true) {
                TextView[] textViewArr = this.timedLockSteps;
                if (i >= textViewArr.length) {
                    break;
                }
                TextView textView = textViewArr[i];
                if (textView != null) {
                    int i2 = i < 2 ? this.timedLockHours : this.timedLockMinutes;
                    if (!z3) {
                        z = false;
                    } else if (i % 2 != 0) {
                        if (i2 < (i < 2 ? 99 : 59)) {
                            z = true;
                        } else {
                            z = false;
                        }
                    } else if (i2 > 0) {
                        z = true;
                    } else {
                        z = false;
                    }
                    if (textView.isEnabled() != z) {
                        textView.setEnabled(z);
                    }
                    float f = z ? 1.0f : 0.4f;
                    if (textView.getAlpha() != f) {
                        textView.setAlpha(f);
                    }
                }
                i++;
            }
            GameTopUi.Switch r1 = this.timedLockSwitch;
            if (r1 != null) {
                r1.setOn(this.timedLockEnabled, true);
                if (this.timedLockLoaded && !this.timedLockSaving && !this.actionBusy.get() && !"executing".equals(this.timedLockPhase)) {
                    z2 = true;
                }
                this.timedLockSwitch.setBusy(!z2);
                if (this.timedLockSwitch.isEnabled() != z2) {
                    this.timedLockSwitch.setEnabled(z2);
                }
                setDescription(this.timedLockSwitch, t("定时退出开关"));
            }
            if (!this.timedLockNotice.isEmpty()) {
                strTimedLockStatusText = t(this.timedLockNotice);
            } else if ("waiting".equals(this.timedLockPhase) || "executing".equals(this.timedLockPhase) || "done".equals(this.timedLockPhase) || "error".equals(this.timedLockPhase)) {
                strTimedLockStatusText = timedLockStatusText();
            } else if (this.timedLockEnabled) {
                strTimedLockStatusText = t("先关闭定时退出，再修改时长");
            } else if (this.timedLockLoaded) {
                strTimedLockStatusText = t(!this.timedLockMessage.isEmpty() ? this.timedLockMessage : "无需额外权限");
            } else {
                strTimedLockStatusText = t("正在读取定时设置…");
            }
            setText(this.timedLockNote, strTimedLockStatusText);
            timedLockColor(this.timedLockNote, ("error".equals(this.timedLockPhase) || this.timedLockNoticeFailed) ? BrandPalette.GAME_DANGER : BrandPalette.GAME_INK_SECONDARY);
        }
        paintTimedLockStatus();
    }

    private static String twoDigits(int i) {
        return i < 10 ? "0" + i : Integer.toString(i);
    }

    private static void timedLockColor(TextView textView, int i) {
        if (textView == null || textView.getCurrentTextColor() == i) {
            return;
        }
        textView.setTextColor(i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void paintTimedLockStatus() {
        int i;
        TextView textView = this.statusTimedLock;
        if (textView == null) {
            return;
        }
        setText(textView, (!this.timedLockNoticeFailed || this.timedLockEnabled) ? timedLockStatusText() : t(this.timedLockNotice));
        TextView textView2 = this.statusTimedLock;
        if ("error".equals(this.timedLockPhase) || this.timedLockNoticeFailed) {
            i = BrandPalette.GAME_DANGER;
        } else {
            i = this.timedLockEnabled ? BrandPalette.GAME_AMBER_TEXT : BrandPalette.GAME_INK_OFF;
        }
        timedLockColor(textView2, i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean shouldTickTimedLock() {
        return this.panel != null && inGameVisible() && this.stage == 2 && this.tab == 1 && this.statusTimedLock != null && this.timedLockEnabled && "countdown".equals(this.timedLockPhase) && timedLockRemainingNow() > 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateTimedLockTicker() {
        if (shouldTickTimedLock()) {
            if (this.timedLockTickScheduled) {
                return;
            }
            this.timedLockTickScheduled = true;
            this.main.postDelayed(this.timedLockTick, 200L);
            return;
        }
        if (this.timedLockTickScheduled) {
            this.main.removeCallbacks(this.timedLockTick);
            this.timedLockTickScheduled = false;
        }
    }

    private void addOpacityControl(Activity activity, LinearLayout linearLayout) {
        LinearLayout linearLayoutVertical = vertical(activity);
        linearLayoutVertical.setBackground(GameTopUi.row(activity));
        int iDp = dp(activity, 12);
        linearLayoutVertical.setPadding(iDp, iDp, iDp, iDp);
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setGravity(16);
        TextView textViewLabel = GameTopUi.label(activity, 16.0f, BrandPalette.GAME_INK, true);
        textViewLabel.setText(t("背景不透明度"));
        linearLayout2.addView(textViewLabel, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView textViewLabel2 = GameTopUi.label(activity, 14.0f, BrandPalette.GAME_AMBER_TEXT, true);
        this.opacityValue = textViewLabel2;
        textViewLabel2.setText(this.backgroundOpacity + "%");
        linearLayout2.addView(this.opacityValue, new LinearLayout.LayoutParams(-2, -2));
        linearLayoutVertical.addView(linearLayout2, rowBox(activity, 0.0f));
        SeekBar seekBar = new SeekBar(activity);
        this.opacitySlider = seekBar;
        seekBar.setMax(75);
        this.opacitySlider.setProgress(this.backgroundOpacity - 25);
        this.opacitySlider.setContentDescription(t("背景不透明度"));
        this.opacitySlider.setProgressTintList(ColorStateList.valueOf(BrandPalette.VIOLET_ACCENT));
        this.opacitySlider.setProgressBackgroundTintList(ColorStateList.valueOf(BrandPalette.VIOLET_TRACK));
        this.opacitySlider.setThumbTintList(ColorStateList.valueOf(BrandPalette.GAME_AMBER_LIGHT));
        this.opacitySlider.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: com.yefeng.majmax.hookprobe.GameTopControl.4
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar2, int i, boolean z) {
                if (z) {
                    GameTopControl.this.setBackgroundOpacity(i + 25, true);
                }
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar2) {
                GameTopControl.this.stopIdleTimer();
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar2) {
                GameTopControl.this.saveBackgroundOpacity();
                GameTopControl.this.restartIdleTimer();
            }
        });
        linearLayoutVertical.addView(this.opacitySlider, new LinearLayout.LayoutParams(-1, dp(activity, 48)));
        TextView textViewLabel3 = GameTopUi.label(activity, 12.0f, BrandPalette.GAME_INK_SECONDARY, false);
        textViewLabel3.setText(t("25%–100% · 自动保存，文字与把手保持清晰"));
        InGameLocalizer.layout(textViewLabel3, 2);
        linearLayoutVertical.addView(textViewLabel3, rowBox(activity, 0.0f));
        linearLayout.addView(linearLayoutVertical, rowBox(activity, 0.0f));
    }

    private void addDelayControls(Activity activity, LinearLayout linearLayout) {
        LinearLayout linearLayoutVertical = vertical(activity);
        linearLayoutVertical.setBackground(GameTopUi.row(activity));
        int iPx = GameTopDesign.px(activity, 12.0f);
        linearLayoutVertical.setPadding(iPx, iPx, iPx, iPx);
        addDelayRangeControl(activity, linearLayoutVertical);
        TextView textViewLabel = GameTopUi.label(activity, 12.0f, BrandPalette.GAME_INK_SECONDARY, false);
        textViewLabel.setText(t("0–5 秒 · 0.1 秒步进 · 两端相同为固定延迟"));
        InGameLocalizer.layout(textViewLabel, 2);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = GameTopDesign.px(activity, 6.0f);
        linearLayoutVertical.addView(textViewLabel, layoutParams);
        linearLayout.addView(linearLayoutVertical, rowBox(activity, 8.0f));
        addRandomnessControl(activity, linearLayout);
        loadDelayRange();
    }

    private void addRandomnessControl(Activity activity, LinearLayout linearLayout) {
        LinearLayout linearLayoutVertical = vertical(activity);
        linearLayoutVertical.setBackground(GameTopUi.row(activity));
        int iDp = dp(activity, 12);
        linearLayoutVertical.setPadding(iDp, iDp, iDp, iDp);
        TextView textViewLabel = GameTopUi.label(activity, 16.0f, BrandPalette.GAME_INK, true);
        textViewLabel.setText(t("出牌随机性"));
        linearLayoutVertical.addView(textViewLabel, rowBox(activity, 0.0f));
        LinearLayout linearLayout2 = new LinearLayout(activity);
        this.randomnessButtons = linearLayout2;
        linearLayout2.setGravity(16);
        TextView textViewStepButton = stepButton(activity, "−", t("降低出牌随机性"), -1);
        TextView textViewStepButton2 = stepButton(activity, "+", t("增加出牌随机性"), 1);
        this.randomnessButtons.addView(textViewStepButton, new LinearLayout.LayoutParams(dp(activity, 48), dp(activity, 48)));
        TextView textViewLabel2 = GameTopUi.label(activity, 18.0f, BrandPalette.GAME_AMBER_TEXT, true);
        this.randomnessValue = textViewLabel2;
        textViewLabel2.setGravity(17);
        this.randomnessValue.setMinimumHeight(dp(activity, 48));
        this.randomnessButtons.addView(this.randomnessValue, new LinearLayout.LayoutParams(0, -2, 1.0f));
        this.randomnessButtons.addView(textViewStepButton2, new LinearLayout.LayoutParams(dp(activity, 48), dp(activity, 48)));
        linearLayoutVertical.addView(this.randomnessButtons, rowBox(activity, 8.0f));
        linearLayout.addView(linearLayoutVertical, rowBox(activity, 8.0f));
        updateRandomnessView();
        loadRandomnessLevel();
    }

    private TextView stepButton(Activity activity, String str, String str2, final int i) {
        TextView textViewLabel = GameTopUi.label(activity, 24.0f, BrandPalette.GAME_AMBER_TEXT, true);
        textViewLabel.setText(str);
        textViewLabel.setGravity(17);
        textViewLabel.setContentDescription(str2);
        ripple(textViewLabel, GameTopUi.chip(activity));
        textViewLabel.setOnClickListener(new View.OnClickListener() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda14
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$stepButton$27(i, view);
            }
        });
        return textViewLabel;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$stepButton$27(int i, View view) {
        int iBounded = bounded(this.randomnessLevel + i, 0, 10);
        if (iBounded == this.randomnessLevel) {
            return;
        }
        this.randomnessLevel = iBounded;
        this.randomnessDirty = true;
        updateRandomnessView();
        restartIdleTimer();
        saveRandomnessLevel();
    }

    private void updateRandomnessView() {
        TextView textView = this.randomnessValue;
        if (textView != null) {
            textView.setText(this.randomnessLevel + " / 10");
        }
        LinearLayout linearLayout = this.randomnessButtons;
        if (linearLayout == null) {
            return;
        }
        View childAt = linearLayout.getChildAt(0);
        View childAt2 = this.randomnessButtons.getChildAt(2);
        childAt.setEnabled(this.randomnessLevel > 0);
        childAt.setAlpha(this.randomnessLevel > 0 ? 1.0f : 0.4f);
        childAt2.setEnabled(this.randomnessLevel < 10);
        childAt2.setAlpha(this.randomnessLevel >= 10 ? 0.4f : 1.0f);
    }

    private void loadRandomnessLevel() {
        if (this.randomnessLoaded || this.randomnessSaving) {
            return;
        }
        call("randomnessGet", new Bundle(), REQUEST_TIMEOUT_MS, new Consumer() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda10
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                this.f$0.lambda$loadRandomnessLevel$28((Bundle) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$loadRandomnessLevel$28(Bundle bundle) {
        if (bundle == null || this.randomnessDirty) {
            return;
        }
        this.randomnessLevel = Math.max(0, Math.min(10, bundle.getInt("level", 0)));
        this.randomnessLoaded = true;
        updateRandomnessView();
    }

    private void saveRandomnessLevel() {
        if (this.randomnessSaving) {
            return;
        }
        this.randomnessSaving = true;
        this.randomnessDirty = false;
        Bundle bundle = new Bundle();
        bundle.putInt("level", this.randomnessLevel);
        call("randomnessSet", bundle, REQUEST_TIMEOUT_MS, new Consumer() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda15
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                this.f$0.lambda$saveRandomnessLevel$29((Bundle) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$saveRandomnessLevel$29(Bundle bundle) {
        this.randomnessSaving = false;
        if (bundle == null) {
            this.randomnessDirty = true;
        } else {
            if (this.randomnessDirty) {
                saveRandomnessLevel();
                return;
            }
            this.randomnessLevel = Math.max(0, Math.min(10, bundle.getInt("level", this.randomnessLevel)));
            this.randomnessLoaded = true;
            updateRandomnessView();
        }
    }

    private void addDelayRangeControl(Activity activity, LinearLayout linearLayout) {
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setGravity(16);
        TextView textViewLabel = GameTopUi.label(activity, 16.0f, BrandPalette.GAME_INK, true);
        textViewLabel.setText(t("随机延迟"));
        linearLayout2.addView(textViewLabel, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView textViewLabel2 = GameTopUi.label(activity, 14.0f, BrandPalette.GAME_AMBER_TEXT, true);
        textViewLabel2.setPadding(GameTopDesign.px(activity, 8.0f), GameTopDesign.px(activity, 4.0f), GameTopDesign.px(activity, 8.0f), GameTopDesign.px(activity, 4.0f));
        textViewLabel2.setBackground(GameTopUi.statePill(activity));
        this.delayRangeValue = textViewLabel2;
        linearLayout2.addView(textViewLabel2, new LinearLayout.LayoutParams(-2, -2));
        linearLayout.addView(linearLayout2);
        RangeTrackView rangeTrackView = new RangeTrackView(activity, 0, 50, this.delayMinTenths, this.delayMaxTenths, BrandPalette.VIOLET_ACCENT, BrandPalette.VIOLET_TRACK);
        this.delayRangeTrack = rangeTrackView;
        rangeTrackView.setContentDescription(t("随机延迟最小值与最大值"));
        this.delayRangeTrack.setOnRangeChangedListener(new RangeTrackView.OnRangeChanged() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda3
            @Override // com.yefeng.majmax.hookprobe.manager.RangeTrackView.OnRangeChanged
            public final void onChanged(int i, int i2, boolean z) {
                this.f$0.lambda$addDelayRangeControl$30(i, i2, z);
            }
        });
        linearLayout.addView(this.delayRangeTrack, new LinearLayout.LayoutParams(-1, GameTopDesign.px(activity, 48.0f)));
        LinearLayout linearLayout3 = new LinearLayout(activity);
        linearLayout3.setGravity(16);
        TextView textViewText = GameTopUi.text(activity, 12.0f, BrandPalette.GAME_INK_SECONDARY, false);
        this.delayMinValue = textViewText;
        TextView textViewText2 = GameTopUi.text(activity, 12.0f, BrandPalette.GAME_INK_SECONDARY, false);
        this.delayMaxValue = textViewText2;
        textViewText2.setGravity(GravityCompat.END);
        linearLayout3.addView(textViewText, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout3.addView(textViewText2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.addView(linearLayout3);
        updateDelayViews();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$addDelayRangeControl$30(int i, int i2, boolean z) {
        this.delayMinTenths = i;
        this.delayMaxTenths = i2;
        this.delayDirty = true;
        updateDelayViews();
        if (z) {
            saveDelayRange();
        }
    }

    private void updateDelayViews() {
        TextView textView = this.delayRangeValue;
        if (textView != null) {
            textView.setText(delaySeconds(this.delayMinTenths).replace(" s", "") + " – " + delaySeconds(this.delayMaxTenths));
        }
        TextView textView2 = this.delayMinValue;
        if (textView2 != null) {
            textView2.setText(t("最小") + " " + delaySeconds(this.delayMinTenths));
        }
        TextView textView3 = this.delayMaxValue;
        if (textView3 != null) {
            textView3.setText(t("最大") + " " + delaySeconds(this.delayMaxTenths));
        }
        RangeTrackView rangeTrackView = this.delayRangeTrack;
        if (rangeTrackView != null) {
            rangeTrackView.setValues(this.delayMinTenths, this.delayMaxTenths);
        }
    }

    private static String delaySeconds(int i) {
        return String.format(Locale.ROOT, "%.1f s", Double.valueOf(((double) i) / 10.0d));
    }

    private void loadDelayRange() {
        if (this.delayLoaded || this.delaySaving) {
            return;
        }
        call("delayGet", new Bundle(), REQUEST_TIMEOUT_MS, new Consumer() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda13
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                this.f$0.lambda$loadDelayRange$31((Bundle) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$loadDelayRange$31(Bundle bundle) {
        if (bundle == null || this.delayDirty) {
            return;
        }
        int iMax = Math.max(0, Math.min(50, bundle.getInt("minTenths", 20)));
        this.delayMinTenths = iMax;
        this.delayMaxTenths = Math.max(iMax, Math.min(50, bundle.getInt("maxTenths", 50)));
        this.delayLoaded = true;
        updateDelayViews();
    }

    private void saveDelayRange() {
        if (this.delaySaving) {
            return;
        }
        this.delaySaving = true;
        this.delayDirty = false;
        Bundle bundle = new Bundle();
        bundle.putInt("minTenths", this.delayMinTenths);
        bundle.putInt("maxTenths", this.delayMaxTenths);
        call("delaySet", bundle, REQUEST_TIMEOUT_MS, new Consumer() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda55
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                this.f$0.lambda$saveDelayRange$32((Bundle) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$saveDelayRange$32(Bundle bundle) {
        this.delaySaving = false;
        if (bundle == null) {
            this.delayDirty = true;
            return;
        }
        if (!this.delayDirty) {
            this.delayMinTenths = bundle.getInt("minTenths", this.delayMinTenths);
            this.delayMaxTenths = bundle.getInt("maxTenths", this.delayMaxTenths);
            this.delayLoaded = true;
            updateDelayViews();
            return;
        }
        saveDelayRange();
    }

    private LinearLayout buildNamingCard(Activity activity) {
        LinearLayout linearLayoutVertical = vertical(activity);
        this.namingCard = linearLayoutVertical;
        linearLayoutVertical.setMinimumHeight(GameTopDesign.px(activity, 64.0f));
        linearLayoutVertical.setBackground(GameTopUi.row(activity));
        LinearLayout linearLayout = new LinearLayout(activity);
        this.namingRow = linearLayout;
        linearLayout.setOrientation(0);
        this.namingRow.setGravity(16);
        this.namingRow.setMinimumHeight(GameTopDesign.px(activity, 64.0f));
        this.namingRow.setPadding(GameTopDesign.px(activity, 12.0f), 0, GameTopDesign.px(activity, 12.0f), 0);
        this.namingRow.setClickable(true);
        this.namingRow.setContentDescription(t("对手名称"));
        this.namingRow.setOnClickListener(new View.OnClickListener() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda40
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$buildNamingCard$33(view);
            }
        });
        LinearLayout linearLayoutVertical2 = vertical(activity);
        TextView textViewLabel = GameTopUi.label(activity, 16.0f, BrandPalette.GAME_INK, true);
        this.namingTitle = textViewLabel;
        linearLayoutVertical2.addView(textViewLabel);
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        TextView textViewLabel2 = GameTopUi.label(activity, 13.0f, BrandPalette.GAME_INK_OFF, true);
        this.namingState = textViewLabel2;
        linearLayout2.addView(textViewLabel2);
        TextView textViewLabel3 = GameTopUi.label(activity, 13.0f, BrandPalette.GAME_INK_SECONDARY, false);
        this.namingNote = textViewLabel3;
        textViewLabel3.setMaxLines(1);
        this.namingNote.setEllipsize(TextUtils.TruncateAt.END);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams.leftMargin = GameTopDesign.px(activity, 8.0f);
        linearLayout2.addView(this.namingNote, layoutParams);
        linearLayoutVertical2.addView(linearLayout2);
        this.namingRow.addView(linearLayoutVertical2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView textViewLabel4 = GameTopUi.label(activity, 14.0f, BrandPalette.GAME_INK, false);
        this.namingValue = textViewLabel4;
        textViewLabel4.setGravity(17);
        this.namingValue.setMaxWidth(Math.max(dp(activity, 48), GameTopDesign.panelWidth(activity, this.decor == null ? activity.getResources().getDisplayMetrics().widthPixels : dockBounds().width()) / 3));
        this.namingValue.setMaxLines(2);
        this.namingValue.setEllipsize(TextUtils.TruncateAt.END);
        this.namingValue.setPadding(GameTopDesign.px(activity, 8.0f), GameTopDesign.px(activity, 4.0f), GameTopDesign.px(activity, 8.0f), GameTopDesign.px(activity, 4.0f));
        this.namingValue.setBackground(GameTopUi.chip(activity));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams2.leftMargin = GameTopDesign.px(activity, 8.0f);
        this.namingRow.addView(this.namingValue, layoutParams2);
        this.namingChevron = new GameTopUi.Glyph(activity, 4, BrandPalette.GAME_INK_OFF, GameTopDesign.px(activity, 24.0f), GameTopDesign.pxFloat(activity, 1.8f));
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(GameTopDesign.px(activity, 24.0f), GameTopDesign.px(activity, 24.0f));
        layoutParams3.leftMargin = GameTopDesign.px(activity, 4.0f);
        this.namingRow.addView(this.namingChevron, layoutParams3);
        linearLayoutVertical.addView(this.namingRow, new LinearLayout.LayoutParams(-1, -2));
        this.namingSettings = vertical(activity);
        this.namingSettings.setPadding(GameTopDesign.px(activity, 12.0f), 0, GameTopDesign.px(activity, 12.0f), GameTopDesign.px(activity, 8.0f));
        LinearLayout linearLayout3 = new LinearLayout(activity);
        this.namingModes = linearLayout3;
        linearLayout3.setOrientation(0);
        this.namingModes.setGravity(16);
        this.namingModes.setBackground(GameTopUi.tabBand(activity));
        int iPx = GameTopDesign.px(activity, 4.0f);
        this.namingModes.setPadding(iPx, iPx, iPx, iPx);
        int i = 0;
        while (true) {
            OpponentNamingMode[] opponentNamingModeArr = NAMING_MODES;
            if (i >= opponentNamingModeArr.length) {
                break;
            }
            final OpponentNamingMode opponentNamingMode = opponentNamingModeArr[i];
            TextView textViewLabel5 = GameTopUi.label(activity, 13.0f, BrandPalette.VIOLET_MUTED, true);
            textViewLabel5.setGravity(17);
            textViewLabel5.setMinHeight(GameTopDesign.px(activity, 48.0f));
            textViewLabel5.setOnClickListener(new View.OnClickListener() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda41
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.lambda$buildNamingCard$34(opponentNamingMode, view);
                }
            });
            LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(0, -1, 1.0f);
            if (i > 0) {
                layoutParams4.leftMargin = GameTopDesign.px(activity, 4.0f);
            }
            this.namingModes.addView(textViewLabel5, layoutParams4);
            this.namingOptions[i] = textViewLabel5;
            i++;
        }
        this.namingSettings.addView(this.namingModes, fixed(activity, 56.0f));
        LinearLayout linearLayoutVertical3 = vertical(activity);
        this.namingEditor = linearLayoutVertical3;
        linearLayoutVertical3.setPadding(0, GameTopDesign.px(activity, 8.0f), 0, 0);
        for (int i2 = 0; i2 < this.namingInputs.length; i2++) {
            this.namingEditor.addView(namingEditorRow(activity, i2), new LinearLayout.LayoutParams(-1, GameTopDesign.px(activity, 64.0f)));
        }
        this.namingSettings.addView(this.namingEditor);
        this.namingForceRefreshSwitch = new GameTopUi.Switch(activity);
        LinearLayout linearLayout4 = new LinearLayout(activity);
        linearLayout4.setGravity(16);
        linearLayout4.setMinimumHeight(dp(activity, 64));
        linearLayout4.setOnClickListener(new View.OnClickListener() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda42
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$buildNamingCard$35(view);
            }
        });
        this.namingForceRefreshSwitch.setOnClickListener(new View.OnClickListener() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda43
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$buildNamingCard$36(view);
            }
        });
        this.namingForceRefreshSwitch.setOn(this.naming.forceRefreshForJava, false);
        TextView textViewLabel6 = GameTopUi.label(activity, 13.0f, BrandPalette.GAME_INK, true);
        textViewLabel6.setText(t("变更后强制刷新牌桌"));
        textViewLabel6.setMaxLines(3);
        linearLayout4.addView(textViewLabel6, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout4.addView(this.namingForceRefreshSwitch, new LinearLayout.LayoutParams(dp(activity, 68), dp(activity, 48)));
        this.namingSettings.addView(linearLayout4, rowBox(activity, 8.0f));
        TextView textViewLabel7 = GameTopUi.label(activity, 14.0f, BrandPalette.GAME_INK, true);
        this.namingSave = textViewLabel7;
        textViewLabel7.setGravity(17);
        this.namingSave.setBackground(GameTopUi.cell(activity, false));
        this.namingSave.setOnClickListener(new View.OnClickListener() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda45
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$buildNamingCard$37(view);
            }
        });
        this.namingSettings.addView(this.namingSave, fixed(activity, 48.0f, 8.0f));
        linearLayoutVertical.addView(this.namingSettings);
        paintNaming();
        return linearLayoutVertical;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildNamingCard$33(View view) {
        this.namingOpen = !this.namingOpen;
        applyState();
        restartIdleTimer();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildNamingCard$34(OpponentNamingMode opponentNamingMode, View view) {
        onNamingMode(opponentNamingMode);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildNamingCard$35(View view) {
        onNamingForceRefresh();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildNamingCard$36(View view) {
        onNamingForceRefresh();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildNamingCard$37(View view) {
        onNamingSave();
    }

    private LinearLayout namingEditorRow(Activity activity, int i) {
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        TextView textViewLabel = GameTopUi.label(activity, 13.0f, BrandPalette.GAME_INK_KEY, false);
        textViewLabel.setPadding(0, 0, GameTopDesign.px(activity, 8.0f), 0);
        linearLayout.addView(textViewLabel, new LinearLayout.LayoutParams(GameTopDesign.px(activity, 56.0f), -2));
        EditText editText = new EditText(activity);
        editText.setMinimumHeight(GameTopDesign.px(activity, 56.0f));
        editText.setTextSize(GameTopDesign.sp(activity, 13.0f));
        editText.setTextColor(BrandPalette.GAME_INK);
        editText.setSingleLine(true);
        editText.setInputType(1);
        editText.setBackground(GameTopUi.field(activity));
        editText.setPadding(GameTopDesign.px(activity, 8.0f), GameTopDesign.px(activity, 4.0f), GameTopDesign.px(activity, 8.0f), GameTopDesign.px(activity, 4.0f));
        editText.setHint(t("留空保留原名"));
        this.namingLabels[i] = textViewLabel;
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams.topMargin = GameTopDesign.px(activity, 8.0f);
        linearLayout.addView(editText, layoutParams);
        editText.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda12
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                this.f$0.lambda$namingEditorRow$38(view, z);
            }
        });
        this.namingInputs[i] = editText;
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$namingEditorRow$38(View view, boolean z) {
        if (z) {
            return;
        }
        onNamingSave();
    }

    private void addRematchDetail(Activity activity) {
        if (this.rematchCard == null) {
            return;
        }
        TextView textViewLabel = GameTopUi.label(activity, 13.0f, BrandPalette.GAME_INK_SECONDARY, false);
        this.rematchDetail = textViewLabel;
        textViewLabel.setText(t("只调用游戏的“下一局”原按钮，不伪造请求；未开启时不排队"));
        this.rematchDetail.setPadding(GameTopDesign.px(activity, 12.0f), GameTopDesign.px(activity, 8.0f), GameTopDesign.px(activity, 12.0f), GameTopDesign.px(activity, 8.0f));
        InGameLocalizer.layout(this.rematchDetail, 3);
        this.rematchDetail.setVisibility(8);
        this.rematchCard.setTag(TAG_DETAIL, this.rematchDetail);
        this.rematchCard.addView(this.rematchDetail);
    }

    private LinearLayout switchCard(Activity activity, String str, String str2, final Runnable runnable, GameTopUi.Glyph glyph) {
        LinearLayout linearLayoutVertical = vertical(activity);
        linearLayoutVertical.setContentDescription(str);
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setMinimumHeight(dp(activity, 64));
        linearLayout.setPadding(dp(activity, 12), dp(activity, 4), dp(activity, 4), dp(activity, 4));
        LinearLayout linearLayoutVertical2 = vertical(activity);
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setGravity(16);
        TextView textViewLabel = GameTopUi.label(activity, 16.0f, BrandPalette.GAME_INK, true);
        textViewLabel.setText(str);
        textViewLabel.setMaxLines(2);
        linearLayout2.addView(textViewLabel, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView textViewLabel2 = GameTopUi.label(activity, 12.0f, BrandPalette.GAME_INK_OFF, true);
        textViewLabel2.setMaxLines(1);
        textViewLabel2.setMaxWidth(dp(activity, 80));
        textViewLabel2.setEllipsize(TextUtils.TruncateAt.END);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.leftMargin = dp(activity, 6);
        linearLayout2.addView(textViewLabel2, layoutParams);
        linearLayoutVertical2.addView(linearLayout2, rowBox(activity, 0.0f));
        TextView textViewLabel3 = GameTopUi.label(activity, 13.0f, BrandPalette.GAME_INK_SECONDARY, false);
        textViewLabel3.setText(str2);
        textViewLabel3.setMaxLines(2);
        textViewLabel3.setEllipsize(TextUtils.TruncateAt.END);
        linearLayoutVertical2.addView(textViewLabel3, rowBox(activity, 4.0f));
        linearLayout.addView(linearLayoutVertical2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        if (glyph != null) {
            glyph.setContentDescription(str + t("说明"));
            linearLayout.addView(glyph, new LinearLayout.LayoutParams(dp(activity, 48), dp(activity, 48)));
            linearLayoutVertical.setTag(TAG_INFO, glyph);
        }
        GameTopUi.Switch r3 = new GameTopUi.Switch(activity);
        r3.setContentDescription(str + t("开关"));
        r3.setOnClickListener(new View.OnClickListener() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda31
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        });
        linearLayout.addView(r3, new LinearLayout.LayoutParams(dp(activity, 68), dp(activity, 48)));
        linearLayoutVertical.addView(linearLayout, rowBox(activity, 0.0f));
        linearLayoutVertical.setTag(TAG_TITLE, textViewLabel);
        linearLayoutVertical.setTag(TAG_STATE, textViewLabel2);
        linearLayoutVertical.setTag(TAG_NOTE, textViewLabel3);
        linearLayoutVertical.setTag(TAG_SWITCH, r3);
        return linearLayoutVertical;
    }

    private static final class Kv {
        LinearLayout root;
        TextView value;

        private Kv() {
        }
    }

    private Kv kvRow(Activity activity, String str, boolean z) {
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setMinimumHeight(GameTopDesign.px(activity, 56.0f));
        linearLayout.setPadding(GameTopDesign.px(activity, 12.0f), 0, GameTopDesign.px(activity, 12.0f), 0);
        linearLayout.setBackground(GameTopUi.row(activity));
        TextView textViewLabel = GameTopUi.label(activity, 14.0f, BrandPalette.GAME_INK_KEY, false);
        textViewLabel.setText(t(str));
        InGameLocalizer.layout(textViewLabel, 1);
        linearLayout.addView(textViewLabel, new LinearLayout.LayoutParams(0, -2, 1.0f));
        if (z) {
            this.statusDot = new GameTopUi.StatusDot(activity);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(GameTopDesign.px(activity, 18.0f), GameTopDesign.px(activity, 18.0f));
            layoutParams.rightMargin = GameTopDesign.px(activity, 8.0f);
            linearLayout.addView(this.statusDot, layoutParams);
        }
        TextView textViewLabel2 = GameTopUi.label(activity, 14.0f, BrandPalette.GAME_INK, true);
        textViewLabel2.setMaxLines(1);
        textViewLabel2.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout.addView(textViewLabel2, new LinearLayout.LayoutParams(-2, -2));
        Kv kv = new Kv();
        kv.root = linearLayout;
        kv.value = textViewLabel2;
        return kv;
    }

    private LinearLayout buildStatusPage(Activity activity) {
        LinearLayout linearLayoutVertical = vertical(activity);
        Kv kvKvRow = kvRow(activity, "服务状态", true);
        this.statusService = kvKvRow.value;
        linearLayoutVertical.addView(kvKvRow.root, rowBox(activity, 0.0f));
        Kv kvKvRow2 = kvRow(activity, "无人值守", false);
        this.statusMode = kvKvRow2.value;
        linearLayoutVertical.addView(kvKvRow2.root, rowBox(activity, 8.0f));
        Kv kvKvRow3 = kvRow(activity, "自动下一局", false);
        this.statusRematch = kvKvRow3.value;
        linearLayoutVertical.addView(kvKvRow3.root, rowBox(activity, 8.0f));
        Kv kvKvRow4 = kvRow(activity, "推荐与番点", false);
        this.statusPanel = kvKvRow4.value;
        linearLayoutVertical.addView(kvKvRow4.root, rowBox(activity, 8.0f));
        Kv kvKvRow5 = kvRow(activity, "距离退出", false);
        this.statusTimedLock = kvKvRow5.value;
        kvKvRow5.root.setOrientation(1);
        int iDp = dp(activity, 12);
        kvKvRow5.root.setPadding(iDp, dp(activity, 8), iDp, dp(activity, 8));
        TextView textView = (TextView) kvKvRow5.root.getChildAt(0);
        textView.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        InGameLocalizer.layout(textView, Integer.MAX_VALUE);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = dp(activity, 4);
        this.statusTimedLock.setLayoutParams(layoutParams);
        InGameLocalizer.layout(this.statusTimedLock, Integer.MAX_VALUE);
        linearLayoutVertical.addView(kvKvRow5.root, rowBox(activity, 8.0f));
        this.statusDetail = statusLine(activity);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams2.topMargin = GameTopDesign.px(activity, 8.0f);
        linearLayoutVertical.addView(this.statusDetail, layoutParams2);
        LinearLayout linearLayoutActionRow = actionRow(activity, t("打开管理应用"), BrandPalette.GAME_AMBER_TEXT);
        this.manualRow = linearLayoutActionRow;
        linearLayoutActionRow.setOnClickListener(new View.OnClickListener() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda57
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$buildStatusPage$40(view);
            }
        });
        linearLayoutVertical.addView(this.manualRow, fixed(activity, 64.0f, 8.0f));
        return linearLayoutVertical;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildStatusPage$40(View view) {
        openManager();
    }

    private TextView statusLine(Activity activity) {
        TextView textViewLabel = GameTopUi.label(activity, 13.0f, BrandPalette.GAME_INK_SECONDARY, false);
        textViewLabel.setPadding(GameTopDesign.px(activity, 12.0f), 0, GameTopDesign.px(activity, 12.0f), 0);
        return textViewLabel;
    }

    private LinearLayout actionRow(Activity activity, String str, int i) {
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(17);
        linearLayout.setMinimumHeight(GameTopDesign.px(activity, 64.0f));
        linearLayout.setPadding(GameTopDesign.px(activity, 12.0f), 0, GameTopDesign.px(activity, 12.0f), 0);
        TextView textViewLabel = GameTopUi.label(activity, 16.0f, i, true);
        textViewLabel.setText(str);
        textViewLabel.setGravity(17);
        InGameLocalizer.layout(textViewLabel, 2, 17);
        linearLayout.addView(textViewLabel, new LinearLayout.LayoutParams(-2, -2));
        ripple(linearLayout, GameTopUi.row(activity));
        return linearLayout;
    }

    private static void setText(TextView textView, String str) {
        if (textView == null || TextUtils.equals(textView.getText(), str)) {
            return;
        }
        textView.setText(str);
    }

    private void applyState() {
        if (this.panel == null) {
            return;
        }
        if (this.languageStale) {
            this.languageStale = false;
            rebuildStage();
            if (this.panel == null) {
                return;
            }
        }
        if (this.staticLabelsDirty) {
            paintStatic();
            this.staticLabelsDirty = false;
        }
        boolean zInGameVisible = inGameVisible();
        GameHintLayer gameHintLayer = this.hints;
        if (gameHintLayer != null) {
            gameHintLayer.setPresentationEnabled(zInGameVisible);
            if (!zInGameVisible) {
                this.hints.hideNow();
            }
        }
        if (!zInGameVisible) {
            stopIdleTimer();
            this.stage = 0;
            show(this.handleTab, false);
            show(this.panel, false);
            resolveOutsideClick();
            updateTimedLockTicker();
            return;
        }
        boolean z = this.stage != 0;
        show(this.panel, z);
        show(this.handleTab, this.stage == 0);
        if (z) {
            boolean z2 = this.panelCollapsed;
            int i = this.stage;
            if (z2 != (i != 2)) {
                setCollapsed(i != 2, false);
            }
        }
        resolveOutsideClick();
        int iStateColor = stateColor();
        GameTopUi.HandleView handleView = this.handleTab;
        if (handleView != null) {
            handleView.setStateColor(iStateColor);
        }
        GameTopUi.HandleView handleView2 = this.handleTab;
        if (handleView2 != null) {
            boolean zIsConcealed = handleView2.isConcealed();
            boolean z3 = this.handleHidden;
            if (zIsConcealed != z3) {
                applyHandleHidden(z3);
            }
        }
        if (z) {
            paintHeader();
            paintTab();
            paintSwitches();
            paintNaming();
            paintTimedLock();
            paintStatusPage();
            paintActions();
        }
        applyBackgroundOpacity(this.menu, Math.round((this.backgroundOpacity * 255.0f) / 100.0f));
        updateTimedLockTicker();
    }

    private void resolveOutsideClick() {
        StageRoot stageRoot = this.panel;
        if (stageRoot == null) {
            return;
        }
        stageRoot.setClickable(false);
        this.panel.setFocusable(false);
    }

    private static void show(View view, boolean z) {
        if (view == null) {
            return;
        }
        int i = z ? 0 : 8;
        if (view.getVisibility() != i) {
            view.setVisibility(i);
            refreshSurfaceRegion(view);
        }
    }

    private static void setCardText(View view, int i, TextView textView, String str) {
        if (view != null && (view.getTag(i) instanceof TextView)) {
            textView = (TextView) view.getTag(i);
        }
        setText(textView, str);
    }

    private void selectTab(int i) {
        if (this.tab == i) {
            return;
        }
        cancelPageMotion();
        this.tab = i;
        ScrollView scrollView = this.band;
        if (scrollView != null) {
            scrollView.scrollTo(0, 0);
        }
        restartIdleTimer();
        applyState();
        fadeActivePage();
    }

    private void cancelPageMotion() {
        GameTopDesign.Motion motion = this.pageMotion;
        if (motion != null) {
            motion.cancel();
        }
        this.pageMotion = null;
    }

    private void fadeActivePage() {
        cancelPageMotion();
        final LinearLayout linearLayoutActivePage = activePage();
        if (linearLayoutActivePage == null) {
            return;
        }
        if (!GameTopDesign.canAnimate(linearLayoutActivePage)) {
            linearLayoutActivePage.setAlpha(1.0f);
            linearLayoutActivePage.setTranslationY(0.0f);
            return;
        }
        final float fPx = GameTopDesign.px(linearLayoutActivePage.getContext(), 4.0f);
        linearLayoutActivePage.setAlpha(0.0f);
        linearLayoutActivePage.setTranslationY(fPx);
        GameTopDesign.Motion motion = new GameTopDesign.Motion(linearLayoutActivePage);
        this.pageMotion = motion;
        motion.start(160L, GameTopDesign.EASE_STANDARD, new GameTopDesign.Motion.Frame() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda32
            @Override // com.yefeng.majmax.hookprobe.GameTopDesign.Motion.Frame
            public final void frame(float f) {
                GameTopControl.lambda$fadeActivePage$41(linearLayoutActivePage, fPx, f);
            }
        }, new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda34
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$fadeActivePage$42(linearLayoutActivePage);
            }
        });
    }

    static /* synthetic */ void lambda$fadeActivePage$41(LinearLayout linearLayout, float f, float f2) {
        linearLayout.setAlpha(f2);
        linearLayout.setTranslationY((1.0f - f2) * f);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$fadeActivePage$42(LinearLayout linearLayout) {
        linearLayout.setAlpha(1.0f);
        linearLayout.setTranslationY(0.0f);
        this.pageMotion = null;
    }

    private LinearLayout activePage() {
        int i = this.tab;
        if (i == 1) {
            return this.pageStatus;
        }
        return i == 2 ? this.pageTuning : this.pageControl;
    }

    private void paintTab() {
        styleTab(this.controlTab, this.tab == 0);
        styleTab(this.tuningTab, this.tab == 2);
        styleTab(this.statusTab, this.tab == 1);
        show(this.pageControl, this.tab == 0);
        show(this.pageTuning, this.tab == 2);
        show(this.pageStatus, this.tab == 1);
    }

    private static void styleTab(TabView tabView, boolean z) {
        if (tabView.bound()) {
            if (tabView.paintedSelection == null || tabView.paintedSelection.booleanValue() != z) {
                tabView.paintedSelection = Boolean.valueOf(z);
                Context context = tabView.shell.getContext();
                tabView.shell.setBackground(z ? GameTopUi.tabActive(context) : GameTopUi.tabIdle(context));
                int i = z ? BrandPalette.GAME_ON_AMBER : BrandPalette.VIOLET_MUTED;
                if (tabView.label.getCurrentTextColor() != i) {
                    tabView.label.setTextColor(i);
                }
            }
        }
    }

    private int stateColor() {
        if (this.starting) {
            return -1922757;
        }
        if (this.enabled) {
            return -12332932;
        }
        if (this.available || this.demo || !this.unreachable) {
            return -1922757;
        }
        return BrandPalette.GAME_DANGER;
    }

    private int panelStateColor() {
        if (this.starting) {
            return BrandPalette.GAME_AMBER_TEXT;
        }
        if (this.enabled) {
            return BrandPalette.MINT;
        }
        if (this.available || this.demo) {
            return BrandPalette.GAME_AMBER_TEXT;
        }
        return this.unreachable ? BrandPalette.GAME_DANGER : BrandPalette.GAME_INK_OFF;
    }

    private boolean runningNow() {
        return this.enabled || !(!this.available || this.demo || this.starting);
    }

    private void paintHeader() {
        GameTopUi.StatusDot statusDot = this.titleDot;
        if (statusDot != null) {
            statusDot.setColor(panelStateColor());
        }
        setText(this.statePill, statePillText());
        TextView textView = this.statePill;
        if (textView != null) {
            textView.setTextColor(!this.starting && this.enabled ? BrandPalette.MINT : BrandPalette.VIOLET_MUTED);
        }
        InGameLocalizer.layout(this.statePill, 1);
        GameTopUi.Glyph glyph = this.chevron;
        if (glyph != null) {
            glyph.setRotation(this.edgeSide == 3 ? 180.0f : 0.0f);
        }
        setDescription(this.headerRow, t(this.panelCollapsed ? "展开雀魂助手" : "收起面板"));
    }

    private String statePillText() {
        if (this.starting) {
            return t("启动中");
        }
        if (this.enabled) {
            return t("无人值守中");
        }
        if (this.available && !this.demo) {
            return t("待机");
        }
        if (this.demo) {
            return t("自检中");
        }
        return this.unreachable ? t("服务未连接") : t("未开启");
    }

    private void paintSwitches() {
        int i;
        GameTopUi.Switch r0 = this.unattendedSwitch;
        boolean z = false;
        if (r0 != null) {
            r0.setOn(this.enabled, true);
            this.unattendedSwitch.setBusy(this.starting || this.actionBusy.get());
        }
        setCardText(this.unattendedCard, TAG_STATE, this.unattendedState, unattendedStateText());
        setText(this.unattendedNote, unattendedNoteText());
        TextView textView = this.unattendedState;
        int i2 = BrandPalette.GAME_INK_OFF;
        if (textView != null) {
            if (this.starting || this.enabled) {
                i = runningNow() ? BrandPalette.MINT : -1521767;
            } else {
                i = -6384725;
            }
            textView.setTextColor(i);
        }
        boolean z2 = this.noticeFailed;
        int i3 = BrandPalette.GAME_DANGER;
        int i4 = (z2 && noticeRefersToUnattended()) ? -2078648 : -5266244;
        TextView textView2 = this.unattendedNote;
        if (textView2 != null) {
            textView2.setTextColor(i4);
        }
        GameTopUi.Glyph glyph = this.unattendedInfo;
        if (glyph != null) {
            show(glyph, false);
        }
        GameTopUi.Switch r1 = this.rematchSwitch;
        if (r1 != null) {
            r1.setOn(this.rematch, true);
            this.rematchSwitch.setBusy(this.actionBusy.get() && !this.starting);
        }
        setCardText(this.rematchCard, TAG_STATE, this.rematchState, this.rematch ? t("已开启") : t("已关闭"));
        TextView textView3 = this.rematchState;
        if (textView3 != null) {
            textView3.setTextColor(this.rematch ? -1521767 : -6384725);
        }
        setText(this.rematchNote, rematchNoteText());
        TextView textView4 = this.rematchNote;
        if (textView4 != null) {
            textView4.setTextColor(panelNoticeFailed() ? -2078648 : -5266244);
        }
        GameTopUi.Glyph glyph2 = this.rematchInfo;
        if (glyph2 != null) {
            glyph2.setColor(this.rematchDetailOpen ? -1521767 : BrandPalette.VIOLET_MUTED);
        }
        TextView textView5 = this.rematchDetail;
        if (textView5 != null) {
            show(textView5, this.rematchDetailOpen);
        }
        GameTopUi.Switch r2 = this.panelSwitch;
        if (r2 != null) {
            r2.setOn(this.recommendationPanel, true);
            GameTopUi.Switch r3 = this.panelSwitch;
            if (this.actionBusy.get() && !this.starting) {
                z = true;
            }
            r3.setBusy(z);
        }
        setCardText(this.panelCard, TAG_STATE, this.panelState, this.recommendationPanel ? t("已开启") : t("已关闭"));
        TextView textView6 = this.panelState;
        if (textView6 != null) {
            if (this.recommendationPanel) {
                i2 = -1521767;
            }
            textView6.setTextColor(i2);
        }
        setText(this.panelNote, panelNoteText());
        TextView textView7 = this.panelNote;
        if (textView7 != null) {
            if (!panelNoticeFailed()) {
                i3 = -5266244;
            }
            textView7.setTextColor(i3);
        }
    }

    private void paintNaming() {
        int i;
        if (this.namingCard == null) {
            return;
        }
        setText(this.namingTitle, t("对手名称"));
        InGameLocalizer.layout(this.namingTitle, 1);
        setText(this.namingState, namingStateText());
        GameTopUi.Switch r0 = this.namingForceRefreshSwitch;
        if (r0 != null) {
            r0.setOn(this.naming.forceRefreshForJava, false);
        }
        TextView textView = this.namingState;
        int i2 = BrandPalette.GAME_INK_OFF;
        int i3 = BrandPalette.GAME_DANGER;
        if (textView != null) {
            if (this.namingNoticeFailed) {
                i = -2078648;
            } else {
                i = this.namingBusy.get() ? -6384725 : BrandPalette.GAME_AMBER_TEXT;
            }
            textView.setTextColor(i);
            InGameLocalizer.layout(this.namingState, 1);
        }
        setText(this.namingValue, namingValueText());
        TextView textView2 = this.namingValue;
        if (textView2 != null) {
            InGameLocalizer.layout(textView2, 1);
        }
        GameTopUi.Glyph glyph = this.namingChevron;
        if (glyph != null) {
            glyph.setRotation(this.namingOpen ? 90.0f : 0.0f);
        }
        int i4 = 0;
        while (true) {
            TextView[] textViewArr = this.namingOptions;
            if (i4 >= textViewArr.length) {
                break;
            }
            TextView textView3 = textViewArr[i4];
            if (textView3 != null) {
                OpponentNamingMode[] opponentNamingModeArr = NAMING_MODES;
                boolean z = opponentNamingModeArr[i4] == this.naming.getMode();
                String strNamingOptionText = namingOptionText(opponentNamingModeArr[i4]);
                setText(textView3, strNamingOptionText);
                textView3.setTextColor(z ? BrandPalette.GAME_ON_AMBER : BrandPalette.VIOLET_MUTED);
                Object tag = textView3.getTag(TAG_NAMING_SELECTED);
                if (!(tag instanceof Boolean) || ((Boolean) tag).booleanValue() != z) {
                    GameTopUi.pressable(textView3, GameTopUi.cell(textView3.getContext(), z));
                    textView3.setTag(TAG_NAMING_SELECTED, Boolean.valueOf(z));
                }
                setDescription(textView3, strNamingOptionText);
                InGameLocalizer.layout(textView3, 1, 17);
            }
            i4++;
        }
        boolean z2 = this.naming.getMode() == OpponentNamingMode.CUSTOM;
        show(this.namingEditor, z2);
        show(this.namingSave, z2);
        setText(this.namingSave, t("保存名称"));
        TextView textView4 = this.namingSave;
        if (textView4 != null) {
            if (!this.namingBusy.get()) {
                i2 = BrandPalette.GAME_INK;
            }
            textView4.setTextColor(i2);
            setDescription(this.namingSave, t("保存名称"));
            InGameLocalizer.layout(this.namingSave, 1, 17);
        }
        show(this.namingSettings, this.namingOpen);
        LinearLayout linearLayout = this.namingRow;
        if (linearLayout != null) {
            setDescription(linearLayout, t("对手名称") + " · " + t(this.namingOpen ? "收起" : "设置"));
        }
        if (z2 && this.namingOpen) {
            for (int i5 = 0; i5 < this.namingInputs.length; i5++) {
                TextView textView5 = this.namingLabels[i5];
                setText(textView5, namingSlotText(i5));
                if (textView5 != null) {
                    InGameLocalizer.layout(textView5, 1);
                }
                EditText editText = this.namingInputs[i5];
                if (editText != null && !editText.hasFocus()) {
                    String strNameAt = this.naming.nameAt(i5);
                    if (!strNameAt.contentEquals(editText.getText())) {
                        editText.setText(strNameAt);
                    }
                }
            }
        }
        setText(this.namingNote, namingNoteText());
        TextView textView6 = this.namingNote;
        if (textView6 != null) {
            if (!this.namingNoticeFailed) {
                i3 = BrandPalette.GAME_INK_SECONDARY;
            }
            textView6.setTextColor(i3);
            InGameLocalizer.layout(this.namingNote, 1);
        }
        setDescription(this.namingCard, t("对手名称"));
    }

    private String namingStateText() {
        if (this.naming.getMode() == OpponentNamingMode.ABC) {
            return t("预设昵称");
        }
        return this.naming.getMode() == OpponentNamingMode.CUSTOM ? t("自定义") : t("正常显示");
    }

    private String namingValueText() {
        if (this.naming.getMode() == OpponentNamingMode.ABC) {
            return t("预设昵称");
        }
        if (this.naming.getMode() != OpponentNamingMode.CUSTOM) {
            return t("正常");
        }
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < 3; i++) {
            String strNameAt = this.naming.nameAt(i);
            if (strNameAt != null && !strNameAt.isEmpty()) {
                if (sb.length() > 0) {
                    sb.append((char) 183);
                }
                sb.append(strNameAt);
            }
        }
        return sb.length() == 0 ? t("自定义") : clip(sb.toString(), 12);
    }

    private String namingOptionText(OpponentNamingMode opponentNamingMode) {
        if (opponentNamingMode == OpponentNamingMode.ABC) {
            return t("预设昵称");
        }
        return opponentNamingMode == OpponentNamingMode.CUSTOM ? t("自定义") : t("正常");
    }

    private String namingSlotText(int i) {
        if (i == 1) {
            return t("对家");
        }
        if (i == 2) {
            return t("右家");
        }
        return t("左家");
    }

    private String namingNoteText() {
        if (!this.namingNoticeKey.isEmpty()) {
            return t(this.namingNoticeKey);
        }
        if (this.naming.getMode() == OpponentNamingMode.ABC) {
            return t("三位对手显示预设昵称 · 当前牌桌立即生效");
        }
        return this.naming.getMode() == OpponentNamingMode.CUSTOM ? t("留空的一席保留原名 · 当前牌桌立即生效") : t("保留对手原名 · 当前牌桌立即生效");
    }

    private boolean noticeRefersToUnattended() {
        return this.noticeKey.contains("无人值守") || this.noticeKey.contains("启动") || this.noticeKey.contains("管理应用");
    }

    private boolean panelNoticeFailed() {
        return this.noticeFailed && this.noticeKey.contains("面板");
    }

    private void paintStatusPage() {
        if (this.statusService == null) {
            return;
        }
        GameTopUi.StatusDot statusDot = this.statusDot;
        if (statusDot != null) {
            statusDot.setColor(panelStateColor());
            show(this.statusDot, runningNow() || this.starting);
        }
        setText(this.statusService, serviceValueText());
        TextView textView = this.statusService;
        if (textView != null) {
            textView.setTextColor(runningNow() ? BrandPalette.MINT : BrandPalette.GAME_INK);
        }
        setText(this.statusMode, unattendedStateText());
        TextView textView2 = this.statusMode;
        int i = BrandPalette.GAME_AMBER_TEXT;
        if (textView2 != null) {
            textView2.setTextColor(this.enabled ? -1521767 : -6384725);
        }
        setText(this.statusRematch, rematchValueText());
        TextView textView3 = this.statusRematch;
        if (textView3 != null) {
            textView3.setTextColor(this.rematch ? -1521767 : -6384725);
        }
        setText(this.statusPanel, t(this.recommendationPanel ? "已开启" : "已关闭"));
        TextView textView4 = this.statusPanel;
        if (textView4 != null) {
            if (!this.recommendationPanel) {
                i = -6384725;
            }
            textView4.setTextColor(i);
        }
        setText(this.statusDetail, detailText());
        TextView textView5 = this.statusDetail;
        if (textView5 != null) {
            textView5.setTextColor(this.noticeFailed ? BrandPalette.GAME_DANGER : BrandPalette.GAME_INK_SECONDARY);
        }
    }

    private void paintActions() {
        String strManualText = manualText();
        LinearLayout linearLayout = this.manualRow;
        if (linearLayout != null) {
            show(linearLayout, strManualText != null);
            this.manualRow.setContentDescription(strManualText == null ? t("打开管理应用") : strManualText);
            if (this.manualRow.getChildCount() > 0 && (this.manualRow.getChildAt(0) instanceof TextView)) {
                TextView textView = (TextView) this.manualRow.getChildAt(0);
                if (strManualText == null) {
                    strManualText = t("打开管理应用");
                }
                setText(textView, strManualText);
                textView.setTextColor(this.noticeFailed ? BrandPalette.GAME_DANGER : BrandPalette.GAME_AMBER_TEXT);
            }
        }
        LinearLayout linearLayout2 = this.headerRow;
        if (linearLayout2 != null) {
            setDescription(linearLayout2, t(this.panelCollapsed ? "展开雀魂助手" : "收起面板"));
        }
    }

    private String unattendedStateText() {
        if (this.starting) {
            return t("启动中…");
        }
        if (this.enabled) {
            return t("运行中");
        }
        if (this.demo) {
            return t("自检中 · 暂不可开");
        }
        return !this.available ? t("未启动") : t("已关闭");
    }

    private String unattendedNoteText() {
        if (!this.notice.isEmpty() && noticeRefersToUnattended()) {
            return this.notice;
        }
        if (this.starting) {
            return t("正在启动分析与无人值守…");
        }
        if (this.enabled) {
            return t("点按关闭 · 助手服务继续运行");
        }
        if (this.demo) {
            return t("模型自检中，结束后可开启");
        }
        return !this.available ? t("点按开启，自动拉起管理应用服务") : t("点按开启 AI 自动出牌");
    }

    private String rematchNoteText() {
        if (this.demo && this.rematch) {
            return t("自检中不生效");
        }
        boolean z = this.rematch;
        if (z && !this.rematchActive) {
            return t("待条件满足");
        }
        if (z) {
            return t("仅按下一局原按钮");
        }
        return t("牌局结束后自动继续");
    }

    private String panelNoteText() {
        if (panelNoticeFailed()) {
            return this.notice;
        }
        return this.recommendationPanel ? t("固定面板显示建议牌与番点") : t("已隐藏建议牌与番点");
    }

    private String serviceValueText() {
        if (this.unreachable) {
            return t(this.managerMissing ? "管理应用 · 未安装" : "管理应用 · 无响应");
        }
        boolean z = this.available;
        if (!z && this.demo) {
            return t("前台服务 · 自检中");
        }
        if (z) {
            return t("前台服务 · 运行中") + (this.remoteMessage.isEmpty() ? "" : " · " + clip(remoteMessageText(), 14));
        }
        return t("前台服务 · 未运行");
    }

    private String modeText() {
        if (this.starting && !this.available) {
            return t("正在启动助手服务…");
        }
        boolean z = this.available;
        if (!z && this.demo) {
            return t("模型自检中 · 暂不可开启");
        }
        if (z) {
            return t(this.enabled ? "无人值守已开启" : "助手已就绪 · 无人值守关闭") + (this.remoteMessage.isEmpty() ? "" : " · " + clip(remoteMessageText(), 16));
        }
        return t("助手未启动");
    }

    private String overlayErrorText() {
        if (this.display.getMode() == GameDisplayGate.Mode.OVERLAY) {
            return this.displayError.isEmpty() ? t("系统悬浮窗模式") : t("系统悬浮窗不可用 · ") + this.displayError;
        }
        return null;
    }

    private String rematchValueText() {
        String strT;
        String strT2 = t(this.rematch ? "开" : "关");
        if (this.demo && this.rematch) {
            strT = t("自检中不生效");
        } else {
            boolean z = this.rematch;
            if (z && !this.rematchActive) {
                strT = t("待条件满足");
            } else if (z) {
                strT = t("仅按下一局原按钮");
            } else {
                strT = t("点按开启");
            }
        }
        return strT2 + "（" + strT + "）";
    }

    private String detailText() {
        if (!this.notice.isEmpty()) {
            return this.notice;
        }
        if (!this.displayError.isEmpty() && overlayErrorText() != null) {
            return overlayErrorText();
        }
        if (this.available) {
            return this.enabled ? t("可在“控制”页关闭无人值守，助手服务继续运行") : t("可在“控制”页开启无人值守");
        }
        return t("请在“控制”页开启无人值守，自动启动助手服务");
    }

    private String manualText() {
        if (this.starting) {
            return null;
        }
        if (this.unreachable) {
            return t(this.managerMissing ? "未安装管理应用 · 点击打开" : "管理应用无响应 · 点击打开");
        }
        if (this.noticeFailed) {
            return t("点击打开管理应用");
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void rebuildStage() {
        Activity activity = this.active.get();
        View view = this.decor;
        View view2 = this.panel;
        if (view2 == null || activity == null || !(view instanceof ViewGroup) || this.panelParams == null) {
            return;
        }
        ViewGroup viewGroup = (ViewGroup) view;
        if (viewGroup.indexOfChild(view2) < 0) {
            return;
        }
        int i = this.stage;
        int i2 = this.tab;
        cancelDrawerMotion();
        cancelPageMotion();
        this.randomnessButtons = null;
        this.randomnessValue = null;
        this.randomnessLoaded = false;
        this.delayRangeTrack = null;
        this.delayRangeValue = null;
        this.delayMaxValue = null;
        this.delayMinValue = null;
        this.delayLoaded = false;
        viewGroup.removeView(this.panel);
        removeGrip(this.handleTab);
        this.panel = null;
        this.handleTab = null;
        this.menu = null;
        this.headerRow = null;
        this.body = null;
        this.band = null;
        this.pages = null;
        this.title = null;
        this.titleDot = null;
        this.statePill = null;
        this.chevron = null;
        this.controlTab.unbind();
        this.statusTab.unbind();
        this.tuningTab.unbind();
        this.pageTuning = null;
        this.pageStatus = null;
        this.pageControl = null;
        this.opacitySlider = null;
        this.opacityValue = null;
        this.unattendedCard = null;
        this.unattendedNote = null;
        this.unattendedState = null;
        this.unattendedTitle = null;
        this.unattendedSwitch = null;
        this.unattendedInfo = null;
        this.rematchCard = null;
        this.rematchNote = null;
        this.rematchState = null;
        this.rematchTitle = null;
        this.rematchSwitch = null;
        this.rematchInfo = null;
        this.rematchDetail = null;
        this.panelCard = null;
        this.panelNote = null;
        this.panelState = null;
        this.panelTitle = null;
        this.panelSwitch = null;
        releaseNamingViews();
        releaseTimedLockViews();
        this.statusDot = null;
        this.statusPanel = null;
        this.statusRematch = null;
        this.statusService = null;
        this.statusDetail = null;
        this.statusMode = null;
        this.manualRow = null;
        try {
            this.panel = build(activity);
            attachDrawerViews(viewGroup);
            this.stage = i;
            this.tab = i2;
            applyState();
            if (this.hooks == null) {
                SizeWatcher sizeWatcher = new SizeWatcher(activity);
                this.hooks = sizeWatcher;
                viewGroup.addOnLayoutChangeListener(sizeWatcher);
            }
        } catch (LinkageError | RuntimeException e) {
            recordSurfaceFailure(activity, "REBUILD", e);
            detach();
        }
    }

    private ManagerLanguage lang() {
        return this.uiLanguage.language;
    }

    private String t(String str) {
        return InGameLocalizer.t(lang(), str);
    }

    private void seedLanguage(Context context) {
        if (this.uiLanguage.tag.isEmpty()) {
            this.uiLanguage.force(InGameLocalizer.gameLanguage(InGameLocalizer.currentLanguage(context)));
            this.notice = InGameLocalizer.t(lang(), this.noticeKey);
            this.languageStale = true;
        }
    }

    private void setNotice(String str) {
        if (str == null) {
            str = "";
        }
        this.noticeKey = str;
        this.notice = InGameLocalizer.t(lang(), this.noticeKey);
    }

    private String remoteMessageText() {
        return InGameLocalizer.t(lang(), this.remoteMessage);
    }

    private void paintStatic() {
        if (this.controlTab.bound()) {
            setText(this.controlTab.label, t("控制"));
            InGameLocalizer.layout(this.controlTab.label, 1, 17);
            setDescription(this.controlTab.shell, t("控制"));
        }
        if (this.tuningTab.bound()) {
            setText(this.tuningTab.label, t("调节"));
            InGameLocalizer.layout(this.tuningTab.label, 1, 17);
            setDescription(this.tuningTab.shell, t("调节"));
        }
        if (this.statusTab.bound()) {
            setText(this.statusTab.label, t("状态"));
            InGameLocalizer.layout(this.statusTab.label, 1, 17);
            setDescription(this.statusTab.shell, t("状态"));
        }
        setStaticCard(this.unattendedCard, "无人值守", "助手服务自动分析并出牌", true);
        setStaticCard(this.rematchCard, "自动续打", "整场牌局结束后自动继续", false);
        setStaticCard(this.panelCard, "推荐与番点", "穿透固定面板上的推荐与番点", false);
        setText(this.title, t("雀魂助手"));
        InGameLocalizer.layout(this.title, 1);
        LinearLayout linearLayout = this.headerRow;
        if (linearLayout != null) {
            setDescription(linearLayout, t(this.panelCollapsed ? "展开雀魂助手" : "收起面板"));
        }
        GameTopUi.Glyph glyph = this.chevron;
        if (glyph != null) {
            glyph.setColor(BrandPalette.VIOLET_MUTED);
        }
        GameTopUi.Glyph glyph2 = this.namingChevron;
        if (glyph2 != null) {
            glyph2.setColor(BrandPalette.GAME_INK_OFF);
        }
        GameTopUi.StatusDot statusDot = this.titleDot;
        if (statusDot != null) {
            statusDot.setColor(panelStateColor());
        }
        if (this.manualRow == null || manualText() == null) {
            paintActionRow(this.manualRow, "打开管理应用");
        }
        setText(this.rematchDetail, t("只调用游戏的“下一局”原按钮，不伪造请求；未开启时不排队"));
        InGameLocalizer.layout(this.rematchDetail, 4);
        GameTopUi.HandleView handleView = this.handleTab;
        if (handleView != null) {
            setDescription(handleView, t("展开雀魂助手"));
        }
        InGameLocalizer.layout(this.unattendedNote, 2);
        InGameLocalizer.layout(this.rematchNote, 2);
        InGameLocalizer.layout(this.panelNote, 2);
        InGameLocalizer.layout(this.namingNote, 1);
        InGameLocalizer.layout(this.statusMode, 1);
        InGameLocalizer.layout(this.statusService, 1);
        InGameLocalizer.layout(this.statusRematch, 1);
        InGameLocalizer.layout(this.statusPanel, 1);
        InGameLocalizer.layout(this.statusDetail, 3);
        InGameLocalizer.layout(this.statePill, 1);
    }

    private void setStaticCard(View view, String str, String str2, boolean z) {
        if (view == null) {
            return;
        }
        TextView textView = view.getTag(TAG_TITLE) instanceof TextView ? (TextView) view.getTag(TAG_TITLE) : null;
        TextView textView2 = view.getTag(TAG_STATE) instanceof TextView ? (TextView) view.getTag(TAG_STATE) : null;
        TextView textView3 = view.getTag(TAG_NOTE) instanceof TextView ? (TextView) view.getTag(TAG_NOTE) : null;
        setText(textView, t(str));
        if (z && textView2 != null && isStaticSubtitle(textView2, str2)) {
            setText(textView2, t(str2));
        }
        setDescription(view, t(str));
        View view2 = view.getTag(TAG_SWITCH) instanceof View ? (View) view.getTag(TAG_SWITCH) : null;
        if (view2 != null) {
            setDescription(view2, t(str) + t("开关"));
        }
        InGameLocalizer.layout(textView, 2);
        InGameLocalizer.layout(textView2, 1);
        InGameLocalizer.layout(textView3, 2);
    }

    private boolean isStaticSubtitle(TextView textView, String str) {
        CharSequence text = textView.getText();
        if (TextUtils.equals(text, str)) {
            return true;
        }
        for (ManagerLanguage managerLanguage : ManagerLanguage.values()) {
            if (TextUtils.equals(text, InGameLocalizer.t(managerLanguage, str))) {
                return true;
            }
        }
        return false;
    }

    private void paintActionRow(LinearLayout linearLayout, String str) {
        if (linearLayout == null) {
            return;
        }
        String strT = t(str);
        setDescription(linearLayout, strT);
        if (linearLayout.getChildCount() <= 0 || !(linearLayout.getChildAt(0) instanceof TextView)) {
            return;
        }
        TextView textView = (TextView) linearLayout.getChildAt(0);
        setText(textView, strT);
        InGameLocalizer.layout(textView, 2, 17);
    }

    private static void setDescription(View view, String str) {
        if (view == null || TextUtils.equals(view.getContentDescription(), str)) {
            return;
        }
        view.setContentDescription(str);
    }

    private static String clip(String str, int i) {
        return str.length() <= i ? str : str.substring(0, i) + "…";
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: onToggle, reason: merged with bridge method [inline-methods] */
    public void lambda$buildControlPage$21() {
        if (this.starting) {
            return;
        }
        if (this.enabled) {
            disable();
        } else {
            enable();
        }
    }

    private void enable() {
        if (this.actionBusy.compareAndSet(false, true)) {
            this.starting = true;
            this.startingAt = SystemClock.elapsedRealtime();
            setNotice("正在启动分析与无人值守…");
            this.noticeFailed = false;
            applyState();
            call("assistLaunch", null, REQUEST_TIMEOUT_MS, new Consumer() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda26
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    this.f$0.lambda$enable$43((Bundle) obj);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$enable$43(Bundle bundle) {
        boolean z = false;
        this.actionBusy.set(false);
        if (this.starting) {
            String string = bundle == null ? "unreachable" : bundle.getString("state", "");
            String str = string != null ? string : "";
            if ("unreachable".equals(str)) {
                this.starting = false;
                this.noticeFailed = true;
                this.unreachable = true;
                if (bundle != null && !bundle.getBoolean("installed", true)) {
                    z = true;
                }
                this.managerMissing = z;
                setNotice(z ? "未找到管理应用 · 请先安装" : "管理应用无响应 · 点击重试");
            } else {
                applyReply(bundle);
                if (AssistLaunch.RUNNING.equals(str) || AssistLaunch.STARTED.equals(str)) {
                    setNotice("已请求启动 · 等待服务就绪");
                } else if (AssistLaunch.RESTRICTED.equals(str) || AssistLaunch.FORBIDDEN.equals(str)) {
                    if (launchTrampoline(bundle.getString("token"))) {
                        setNotice("正在通过管理应用完成启动…");
                    } else {
                        this.starting = false;
                        this.noticeFailed = true;
                        setNotice("无法打开管理应用 · 请手动开启助手");
                    }
                } else {
                    this.starting = false;
                    this.noticeFailed = true;
                    setNotice(AssistLaunch.UNAVAILABLE.equals(str) ? "无法启动前台服务 · 点击重试" : "启动中断 · 点击重试");
                }
            }
            applyState();
            schedulePoll(1000L);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: onRematchToggle, reason: merged with bridge method [inline-methods] */
    public void lambda$buildControlPage$22() {
        if (this.actionBusy.compareAndSet(false, true)) {
            boolean z = this.rematch;
            final boolean z2 = !z;
            setNotice(!z ? "正在开启整场后续局…" : "正在关闭整场后续局…");
            this.noticeFailed = false;
            applyState();
            Bundle bundle = new Bundle();
            bundle.putBoolean("enabled", z2);
            call("rematchSet", bundle, REQUEST_TIMEOUT_MS, new Consumer() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda51
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    this.f$0.lambda$onRematchToggle$44(z2, (Bundle) obj);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onRematchToggle$44(boolean z, Bundle bundle) {
        String strConcat;
        this.actionBusy.set(false);
        if (bundle == null) {
            this.noticeFailed = true;
            setNotice("管理应用无响应 · 设置可能未保存");
        } else {
            applyReply(bundle);
            boolean z2 = this.rematch;
            this.noticeFailed = z2 != z;
            if (z2 != z) {
                strConcat = "设置未保存 · 当前".concat(this.rematch ? "开" : "关");
            } else {
                strConcat = z ? "整场后续局已开启" : "整场后续局已关闭 · 无人值守未变";
            }
            setNotice(strConcat);
        }
        applyState();
        schedulePoll(1000L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: onPanelToggle, reason: merged with bridge method [inline-methods] */
    public void lambda$buildControlPage$24() {
        if (this.actionBusy.compareAndSet(false, true)) {
            boolean z = this.recommendationPanel;
            final boolean z2 = !z;
            setNotice(!z ? "正在显示推荐与番点面板…" : "正在隐藏推荐与番点面板…");
            this.noticeFailed = false;
            applyState();
            Bundle bundle = new Bundle();
            bundle.putBoolean("enabled", z2);
            call("panelSet", bundle, REQUEST_TIMEOUT_MS, new Consumer() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda38
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    this.f$0.lambda$onPanelToggle$45(z2, (Bundle) obj);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onPanelToggle$45(boolean z, Bundle bundle) {
        String strConcat;
        this.actionBusy.set(false);
        if (bundle == null) {
            this.noticeFailed = true;
            setNotice("管理应用无响应 · 面板设置可能未保存");
        } else {
            applyReply(bundle);
            boolean z2 = this.recommendationPanel;
            this.noticeFailed = z2 != z;
            if (z2 != z) {
                strConcat = "面板设置未保存 · 当前".concat(this.recommendationPanel ? "开" : "关");
            } else {
                strConcat = z ? "推荐与番点面板已开启" : "推荐与番点面板已关闭 · 其他功能未变";
            }
            setNotice(strConcat);
        }
        applyState();
        schedulePoll(1000L);
    }

    private void onNamingForceRefresh() {
        if (this.namingBusy.get() || this.namingForceRefreshSwitch == null) {
            return;
        }
        OpponentNamingSettings.INSTANCE.save(this.active.get(), new OpponentNaming(this.naming.getMode(), this.naming.namesForJava, !this.naming.forceRefreshForJava));
        this.naming = OpponentNaming.decode(OpponentNamingSettings.INSTANCE.read(this.active.get()).toJson().toString());
        paintNaming();
    }

    private void onNamingMode(final OpponentNamingMode opponentNamingMode) {
        if (this.namingBusy.get() || opponentNamingMode == this.naming.getMode()) {
            return;
        }
        this.namingBusy.set(true);
        this.namingNoticeKey = "";
        this.namingNoticeFailed = false;
        applyState();
        restartIdleTimer();
        Bundle bundle = new Bundle();
        bundle.putString("mode", opponentNamingMode.getWire());
        call("namingSet", bundle, REQUEST_TIMEOUT_MS, new Consumer() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda48
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                this.f$0.lambda$onNamingMode$46(opponentNamingMode, (Bundle) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onNamingMode$46(OpponentNamingMode opponentNamingMode, Bundle bundle) {
        this.namingBusy.set(false);
        if (bundle == null) {
            this.namingNoticeFailed = true;
            this.namingNoticeKey = "管理应用无响应 · 名称模式未保存";
        } else {
            applyReply(bundle);
            boolean z = this.naming.getMode() != opponentNamingMode;
            this.namingNoticeFailed = z;
            this.namingNoticeKey = z ? "名称模式未保存" : "";
        }
        applyState();
        schedulePoll(1000L);
    }

    private void onNamingSave() {
        if (this.namingBusy.get() || this.namingCard == null) {
            return;
        }
        int length = this.namingInputs.length;
        String[] strArr = new String[length];
        boolean z = this.naming.getMode() == OpponentNamingMode.CUSTOM;
        int i = 0;
        while (true) {
            String strValueOf = "";
            if (i >= length) {
                break;
            }
            EditText editText = this.namingInputs[i];
            if (editText != null) {
                strValueOf = String.valueOf(editText.getText());
            }
            strArr[i] = strValueOf;
            if (!strValueOf.equals(this.naming.nameAt(i))) {
                z = false;
            }
            i++;
        }
        if (z) {
            return;
        }
        this.namingBusy.set(true);
        this.namingNoticeKey = "";
        this.namingNoticeFailed = false;
        applyState();
        Bundle bundle = new Bundle();
        bundle.putString("mode", OpponentNamingMode.CUSTOM.getWire());
        bundle.putStringArray("names", strArr);
        call("namingSet", bundle, REQUEST_TIMEOUT_MS, new Consumer() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda27
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                this.f$0.lambda$onNamingSave$47((Bundle) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onNamingSave$47(Bundle bundle) {
        this.namingBusy.set(false);
        if (bundle == null) {
            this.namingNoticeFailed = true;
            this.namingNoticeKey = "管理应用无响应 · 自定义名称未保存";
        } else {
            applyReply(bundle);
            this.namingNoticeKey = "自定义名称已保存 · 当前牌桌立即生效";
            this.namingNoticeFailed = false;
        }
        applyState();
        schedulePoll(1000L);
    }

    private void disable() {
        if (this.actionBusy.compareAndSet(false, true)) {
            setNotice("正在关闭无人值守…");
            this.noticeFailed = false;
            this.starting = false;
            applyState();
            Bundle bundle = new Bundle();
            bundle.putBoolean("enabled", false);
            call("autoSet", bundle, REQUEST_TIMEOUT_MS, new Consumer() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda49
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    this.f$0.lambda$disable$48((Bundle) obj);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$disable$48(Bundle bundle) {
        this.actionBusy.set(false);
        if (bundle == null) {
            this.noticeFailed = true;
            setNotice("管理应用无响应 · 模式可能仍在开启");
        } else {
            applyReply(bundle);
            boolean z = this.enabled;
            this.noticeFailed = z;
            setNotice(z ? "未能关闭无人值守 · 点击重试" : "已关闭无人值守 · 助手服务保持运行");
        }
        applyState();
        schedulePoll(1000L);
    }

    private boolean launchTrampoline(String str) {
        Activity activity = this.active.get();
        if (activity != null && str != null && !str.isEmpty()) {
            Intent intent = new Intent();
            intent.setClassName("com.yefeng.majmax.hookprobe", TRAMPOLINE);
            intent.putExtra(TOKEN_EXTRA, str);
            intent.addFlags(65536);
            try {
                activity.startActivity(intent);
                return true;
            } catch (ActivityNotFoundException | SecurityException | RuntimeException unused) {
            }
        }
        return false;
    }

    private void openManager() {
        Activity activity = this.active.get();
        if (activity == null) {
            return;
        }
        Intent launchIntentForPackage = activity.getPackageManager().getLaunchIntentForPackage("com.yefeng.majmax.hookprobe");
        if (launchIntentForPackage == null) {
            setNotice("未安装管理应用");
            this.noticeFailed = true;
            this.managerMissing = true;
            applyState();
            return;
        }
        launchIntentForPackage.addFlags(268435456);
        try {
            activity.startActivity(launchIntentForPackage);
        } catch (RuntimeException unused) {
        }
    }

    private void schedulePoll(long j) {
        this.main.removeCallbacks(this.pollTick);
        if (this.panel != null) {
            this.main.postDelayed(this.pollTick, j);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void poll() {
        if (this.panel == null || this.active.get() == null) {
            return;
        }
        if (this.starting && SystemClock.elapsedRealtime() - this.startingAt > START_TIMEOUT_MS) {
            this.starting = false;
            this.noticeFailed = true;
            setNotice("启动超时 · 点击重试");
            applyState();
        }
        if (!this.actionBusy.get() && this.pollBusy.compareAndSet(false, true)) {
            final long j = this.timedLockRevision;
            call("autoStatus", new Bundle(), REQUEST_TIMEOUT_MS, new Consumer() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda36
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    this.f$0.lambda$poll$49(j, (Bundle) obj);
                }
            });
        }
        schedulePoll((this.stage == 2 || this.starting) ? 1000L : FloatingShapeMachine.IDLE_STEP_MS);
        if (this.starting || this.actionBusy.get()) {
            deferCollapse();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$poll$49(long j, Bundle bundle) {
        this.pollBusy.set(false);
        if (bundle == null || "unreachable".equals(bundle.getString("state", ""))) {
            this.unreachable = true;
            this.managerMissing = (bundle == null || bundle.getBoolean("installed", true)) ? false : true;
            this.available = false;
            this.enabled = false;
            this.demo = false;
            this.remoteMessage = "";
        } else {
            boolean z = !this.timedLockSaving && j == this.timedLockRevision;
            applyReplyState(bundle);
            applyTimedLockReply(bundle, z);
            if (this.starting && this.available && this.enabled) {
                this.starting = false;
                setNotice("");
                this.noticeFailed = false;
            }
        }
        applyState();
    }

    private void applyReply(Bundle bundle) {
        applyReplyState(bundle);
        applyTimedLockReply(bundle, !this.timedLockSaving);
    }

    private void applyReplyState(Bundle bundle) {
        if (this.uiLanguage.apply(InGameLocalizer.replyTag(bundle))) {
            this.notice = t(this.noticeKey);
            this.languageStale = true;
        }
        this.available = bundle.getBoolean("available");
        this.enabled = bundle.getBoolean("enabled");
        this.demo = bundle.getBoolean("demo");
        String str = "";
        String string = bundle.getString("message", "");
        this.remoteMessage = string == null ? "" : string.trim();
        this.display.apply(bundle);
        String string2 = bundle.getString("overlayError", "");
        if (this.display.getMode() == GameDisplayGate.Mode.OVERLAY && string2 != null) {
            str = string2;
        }
        this.displayError = str;
        this.rematch = bundle.getBoolean("rematch", this.rematch);
        this.rematchActive = bundle.getBoolean("rematchActive", false);
        this.recommendationPanel = bundle.getBoolean("recommendationPanel", this.recommendationPanel);
        String string3 = bundle.getString(AiEndpointProviderKt.KEY_NAMING);
        if (string3 != null) {
            this.naming = OpponentNaming.decode(string3);
        }
        this.unreachable = false;
        this.managerMissing = false;
    }

    private void applyTimedLockReply(Bundle bundle, boolean z) {
        if (z && bundle.containsKey("timedLockEnabled")) {
            boolean z2 = bundle.getBoolean("timedLockEnabled", this.timedLockEnabled);
            String string = bundle.getString("timedLockPhase", "off");
            String str = string != null ? string : "off";
            String string2 = bundle.getString("timedLockMessage", "");
            if (string2 == null) {
                string2 = "";
            }
            boolean z3 = (z2 == this.timedLockEnabled && str.equals(this.timedLockPhase)) ? false : true;
            int iBounded = this.timedLockHours;
            int iBounded2 = this.timedLockMinutes;
            if (!this.timedLockDraft || z2) {
                iBounded = bounded(bundle.getInt("timedLockHours", iBounded), 0, 99);
                iBounded2 = bounded(bundle.getInt("timedLockMinutes", this.timedLockMinutes), 0, 59);
                this.timedLockDraft = false;
            }
            boolean z4 = (iBounded == this.timedLockHours && iBounded2 == this.timedLockMinutes) ? false : true;
            if (z3 || z4) {
                this.timedLockNotice = "";
                this.timedLockNoticeFailed = false;
            }
            this.timedLockPaintDirty |= !this.timedLockLoaded || z3 || z4 || !string2.equals(this.timedLockMessage);
            this.timedLockLoaded = true;
            this.timedLockEnabled = z2;
            this.timedLockPhase = str;
            this.timedLockMessage = string2;
            this.timedLockHours = iBounded;
            this.timedLockMinutes = iBounded2;
            this.timedLockRemainingMs = Math.max(0L, bundle.getLong("timedLockRemainingMs", 0L));
            this.timedLockReceivedAt = SystemClock.elapsedRealtime();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean inGameVisible() {
        return inGameEnabled() && this.display.isDecided();
    }

    private void call(final String str, final Bundle bundle, long j, final Consumer<Bundle> consumer) {
        Activity activity = this.active.get();
        if (activity == null) {
            consumer.accept(null);
            return;
        }
        final Context applicationContext = activity.getApplicationContext();
        final int i = this.generation;
        final AtomicBoolean atomicBoolean = new AtomicBoolean();
        this.main.postDelayed(new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                GameTopControl.lambda$call$50(atomicBoolean, consumer);
            }
        }, j);
        this.worker.execute(new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$call$52(applicationContext, str, bundle, atomicBoolean, i, consumer);
            }
        });
    }

    static /* synthetic */ void lambda$call$50(AtomicBoolean atomicBoolean, Consumer consumer) {
        if (atomicBoolean.compareAndSet(false, true)) {
            consumer.accept(null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$call$52(Context context, String str, Bundle bundle, final AtomicBoolean atomicBoolean, final int i, final Consumer consumer) {
        Bundle bundle2 = null;
        try {
            bundle2 = context.getContentResolver().call(ENDPOINT, str, (String) null, bundle);
        } catch (Error | RuntimeException unused) {
        }
        if (bundle2 == null) {
            bundle2 = new Bundle();
            bundle2.putString("state", "unreachable");
            bundle2.putBoolean("installed", managerInstalled(context));
        }
        final Bundle bundle3 = bundle2;
        this.main.post(new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameTopControl$$ExternalSyntheticLambda25
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$call$51(atomicBoolean, i, consumer, bundle3);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$call$51(AtomicBoolean atomicBoolean, int i, Consumer consumer, Bundle bundle) {
        if (atomicBoolean.compareAndSet(false, true) && i == this.generation) {
            consumer.accept(bundle);
        }
    }

    private static boolean managerInstalled(Context context) {
        try {
            context.getPackageManager().getPackageInfo("com.yefeng.majmax.hookprobe", 0);
            return true;
        } catch (Exception unused) {
            return false;
        }
    }

    public static final class AssistLaunchActivity extends Activity {
        private boolean authorized;

        @Override // android.app.Activity
        protected void onCreate(Bundle bundle) {
            super.onCreate(bundle);
            Intent intent = getIntent();
            if (!AssistLaunch.consumeToken(intent == null ? null : intent.getStringExtra(GameTopControl.TOKEN_EXTRA)) || !fromGame()) {
                finish();
            } else {
                this.authorized = true;
            }
        }

        @Override // android.app.Activity
        protected void onResume() throws Throwable {
            super.onResume();
            if (this.authorized) {
                this.authorized = false;
                AssistLaunch.startFromForeground(getApplicationContext());
                final long jElapsedRealtime = SystemClock.elapsedRealtime() + 5000;
                final Handler handler = new Handler(Looper.getMainLooper());
                handler.post(new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameTopControl.AssistLaunchActivity.1
                    @Override // java.lang.Runnable
                    public void run() {
                        if (AssistLaunch.isForegroundReady() || AssistLaunch.isStartBlocked() || SystemClock.elapsedRealtime() >= jElapsedRealtime) {
                            AssistLaunchActivity.this.finish();
                        } else {
                            handler.postDelayed(this, 100L);
                        }
                    }
                });
            }
        }

        private boolean fromGame() {
            try {
                Uri referrer = getReferrer();
                return referrer == null || GameClients.supports(referrer.getAuthority());
            } catch (RuntimeException unused) {
                return true;
            }
        }
    }
}
