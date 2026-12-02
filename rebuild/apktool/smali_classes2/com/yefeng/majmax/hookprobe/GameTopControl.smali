.class final Lcom/yefeng/majmax/hookprobe/GameTopControl;
.super Ljava/lang/Object;
.source "GameTopControl.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;
.implements Landroid/content/ComponentCallbacks;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;,
        Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;,
        Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;,
        Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;,
        Lcom/yefeng/majmax/hookprobe/GameTopControl$Kv;,
        Lcom/yefeng/majmax/hookprobe/GameTopControl$AssistLaunchActivity;
    }
.end annotation


# static fields
.field private static final ACTION_HOLD_MS:J = 0x7d0L

.field private static final ENDPOINT:Landroid/net/Uri;

.field private static final HIDE_HANDLE_KEY:Ljava/lang/String; = "hideHandle"

.field private static final IDLE_CAPSULE_MS:J = 0xbb8L

.field private static final IDLE_MENU_MS:J = 0x1770L

.field private static final MANAGER:Ljava/lang/String; = "com.yefeng.majmax.hookprobe"

.field private static final NAMING_MODES:[Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

.field private static final POLL_IDLE_MS:J = 0xbb8L

.field private static final POLL_MENU_MS:J = 0x3e8L

.field private static final REQUEST_TIMEOUT_MS:J = 0x1f40L

.field private static final STAGE_CAPSULE:I = 0x1

.field private static final STAGE_HANDLE:I = 0x0

.field private static final STAGE_MENU:I = 0x2

.field private static final START_TIMEOUT_MS:J = 0x4e20L

.field private static final TAB_CONTROL:I = 0x0

.field private static final TAB_STATUS:I = 0x1

.field private static final TAB_TUNING:I = 0x2

.field private static final TAG_DETAIL:I = 0x7e010005

.field private static final TAG_INFO:I = 0x7e010006

.field private static final TAG_NAMING_SELECTED:I = 0x7e010007

.field private static final TAG_NOTE:I = 0x7e010003

.field private static final TAG_STATE:I = 0x7e010002

.field private static final TAG_SWITCH:I = 0x7e010004

.field private static final TAG_TITLE:I = 0x7e010001

.field private static final TOKEN_EXTRA:Ljava/lang/String; = "majmax.assist.token"

.field private static final TRAMPOLINE:Ljava/lang/String; = "com.yefeng.majmax.hookprobe.GameTopControl$AssistLaunchActivity"


# instance fields
.field private final actionBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private active:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private application:Landroid/app/Application;

.field private available:Z

.field private backgroundOpacity:I

.field private band:Landroid/widget/ScrollView;

.field private body:Landroid/widget/LinearLayout;

.field private chevron:Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;

.field private final collapseTick:Ljava/lang/Runnable;

.field private final controlTab:Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

.field private decor:Landroid/view/View;

.field private delayDirty:Z

.field private delayLoaded:Z

.field private delayMaxTenths:I

.field private delayMaxValue:Landroid/widget/TextView;

.field private delayMinTenths:I

.field private delayMinValue:Landroid/widget/TextView;

.field private delayRangeTrack:Lcom/yefeng/majmax/hookprobe/manager/RangeTrackView;

.field private delayRangeValue:Landroid/widget/TextView;

.field private delaySaving:Z

.field private demo:Z

.field private final display:Lcom/yefeng/majmax/hookprobe/GameDisplayGate;

.field private displayError:Ljava/lang/String;

.field private dockChanged:Z

.field private final dockPreferences:Ljava/util/concurrent/ExecutorService;

.field private dockReadRequested:Z

.field private drawerMotion:Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;

.field private edgeAnchor:F

.field private edgeSide:I

.field private enabled:Z

.field private generation:I

.field private gripDragX:I

.field private gripDragging:Z

.field private handleHidden:Z

.field private handleSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

.field private handleTab:Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;

.field private headerRow:Landroid/widget/LinearLayout;

.field private hints:Lcom/yefeng/majmax/hookprobe/GameHintLayer;

.field private hooks:Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;

.field private inGameEnabled:Z

.field private languageStale:Z

.field private lastTouchAt:J

.field private final main:Landroid/os/Handler;

.field private managerMissing:Z

.field private manualRow:Landroid/widget/LinearLayout;

.field private menu:Landroid/widget/LinearLayout;

.field private naming:Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

.field private final namingBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private namingCard:Landroid/widget/LinearLayout;

.field private namingChevron:Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;

.field private namingEditor:Landroid/widget/LinearLayout;

.field private namingForceRefreshSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

.field private final namingInputs:[Landroid/widget/EditText;

.field private final namingLabels:[Landroid/widget/TextView;

.field private namingModes:Landroid/widget/LinearLayout;

.field private namingNote:Landroid/widget/TextView;

.field private namingNoticeFailed:Z

.field private namingNoticeKey:Ljava/lang/String;

.field private namingOpen:Z

.field private final namingOptions:[Landroid/widget/TextView;

.field private namingRow:Landroid/widget/LinearLayout;

.field private namingSave:Landroid/widget/TextView;

.field private namingSettings:Landroid/widget/LinearLayout;

.field private namingState:Landroid/widget/TextView;

.field private namingTitle:Landroid/widget/TextView;

.field private namingValue:Landroid/widget/TextView;

.field private notice:Ljava/lang/String;

.field private noticeFailed:Z

.field private noticeKey:Ljava/lang/String;

.field private observedWindow:Landroid/view/Window;

.field private opacityChanged:Z

.field private opacitySlider:Landroid/widget/SeekBar;

.field private opacityValue:Landroid/widget/TextView;

.field private pageControl:Landroid/widget/LinearLayout;

.field private pageMotion:Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;

.field private pageStatus:Landroid/widget/LinearLayout;

.field private pageTuning:Landroid/widget/LinearLayout;

.field private pages:Landroid/widget/FrameLayout;

.field private panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

.field private panelCard:Landroid/widget/LinearLayout;

.field private panelCollapsed:Z

.field private panelNote:Landroid/widget/TextView;

.field private panelParams:Landroid/widget/FrameLayout$LayoutParams;

.field private panelState:Landroid/widget/TextView;

.field private panelSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

.field private panelTitle:Landroid/widget/TextView;

.field private final pollBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final pollTick:Ljava/lang/Runnable;

.field private randomnessButtons:Landroid/widget/LinearLayout;

.field private randomnessDirty:Z

.field private randomnessLevel:I

.field private randomnessLoaded:Z

.field private randomnessSaving:Z

.field private randomnessValue:Landroid/widget/TextView;

.field private recommendationPanel:Z

.field private rematch:Z

.field private rematchActive:Z

.field private rematchCard:Landroid/widget/LinearLayout;

.field private rematchDetail:Landroid/widget/TextView;

.field private rematchDetailOpen:Z

.field private rematchInfo:Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;

.field private rematchNote:Landroid/widget/TextView;

.field private rematchState:Landroid/widget/TextView;

.field private rematchSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

.field private rematchTitle:Landroid/widget/TextView;

.field private remoteMessage:Ljava/lang/String;

.field private savedCallback:Landroid/view/Window$Callback;

.field private stage:I

.field private starting:Z

.field private startingAt:J

.field private statePill:Landroid/widget/TextView;

.field private staticLabelsDirty:Z

.field private statusDetail:Landroid/widget/TextView;

.field private statusDot:Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;

.field private statusMode:Landroid/widget/TextView;

.field private statusPanel:Landroid/widget/TextView;

.field private statusRematch:Landroid/widget/TextView;

.field private statusService:Landroid/widget/TextView;

.field private final statusTab:Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

.field private statusTimedLock:Landroid/widget/TextView;

.field private tab:I

.field private tapCallback:Landroid/view/Window$Callback;

.field private timedLockCard:Landroid/widget/LinearLayout;

.field private timedLockCountdownText:Ljava/lang/String;

.field private timedLockDraft:Z

.field private timedLockEnabled:Z

.field private timedLockHours:I

.field private timedLockHoursValue:Landroid/widget/TextView;

.field private timedLockLoaded:Z

.field private timedLockMessage:Ljava/lang/String;

.field private timedLockMinutes:I

.field private timedLockMinutesValue:Landroid/widget/TextView;

.field private timedLockNote:Landroid/widget/TextView;

.field private timedLockNotice:Ljava/lang/String;

.field private timedLockNoticeFailed:Z

.field private timedLockPaintDirty:Z

.field private timedLockPaintedBusy:Z

.field private timedLockPaintedSecond:J

.field private timedLockPhase:Ljava/lang/String;

.field private timedLockReceivedAt:J

.field private timedLockRemainingMs:J

.field private timedLockRevision:J

.field private timedLockSaving:Z

.field private timedLockState:Landroid/widget/TextView;

.field private final timedLockSteps:[Landroid/widget/TextView;

.field private timedLockSummary:Landroid/widget/TextView;

.field private timedLockSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

.field private final timedLockTick:Ljava/lang/Runnable;

.field private timedLockTickScheduled:Z

.field private timedLockTitle:Landroid/widget/TextView;

.field private title:Landroid/widget/TextView;

.field private titleDot:Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;

.field private touching:Z

.field private final tuningTab:Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

.field private final uiLanguage:Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer$State;

.field private unattendedCard:Landroid/widget/LinearLayout;

.field private unattendedInfo:Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;

.field private unattendedNote:Landroid/widget/TextView;

.field private unattendedState:Landroid/widget/TextView;

.field private unattendedSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

.field private unattendedTitle:Landroid/widget/TextView;

.field private unreachable:Z

.field private final worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public static synthetic $r8$lambda$-UR6zAFC11OmOeJgIvnWHUi30YI(Lcom/yefeng/majmax/hookprobe/GameTopControl;Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;IIIIIF)V
    .locals 0

    invoke-direct/range {p0 .. p7}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$animateDrawer$12(Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;IIIIIF)V

    return-void
.end method

.method public static synthetic $r8$lambda$0qfckSFKnCgGMcLnJiqryhhw6wg(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$buildNamingCard$37(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$1IDeErbxaaaEsnZnssLcekWp8aM(Lcom/yefeng/majmax/hookprobe/GameTopControl;ILandroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$stepButton$27(ILandroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$33s66NraTQuBDCB2-HgqL0M5pdQ(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/os/Bundle;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$loadDelayRange$31(Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$658FGr1sopQc89Z3ern8-e8ompA(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/widget/LinearLayout;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$fadeActivePage$42(Landroid/widget/LinearLayout;)V

    return-void
.end method

.method public static synthetic $r8$lambda$7uDcOLLDDlg2d29ZSlMqM_bj_vc(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$buildControlPage$24()V

    return-void
.end method

.method public static synthetic $r8$lambda$88f_YIbO8XMOzp60KTv3aVyagOY(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$refreshHandleHidden$9(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic $r8$lambda$8a8BgfNMSCr7obkBwdQEIJjc9m8(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$buildControlPage$22()V

    return-void
.end method

.method public static synthetic $r8$lambda$APbHbBQlr9O011H_3R-etxPRB04(Lcom/yefeng/majmax/hookprobe/GameTopControl;ZLandroid/os/Bundle;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$onRematchToggle$44(ZLandroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ARXWrLSRcJaEo4CY53VV5R3jsxc(Lcom/yefeng/majmax/hookprobe/GameTopControl;ZLandroid/os/Bundle;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$onPanelToggle$45(ZLandroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$BVFxrGIR0WgHQR0HJ4G6Xmk2RnI(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$onConfigurationChanged$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$CJL0iJ0meCTsHjpSKqrDm578-dk(Lcom/yefeng/majmax/hookprobe/GameTopControl;ILandroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$bindTab$20(ILandroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$DbBNA1zl4TYFi_mQ-aSUguHv43E(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$buildNamingCard$33(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$EyEHlH5z0X6XP2CkmkI3fZszCH4(Lcom/yefeng/majmax/hookprobe/GameTopControl;Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$buildNamingCard$34(Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$G2z5q7WUsrD2_lmH7FbUnDiJElw(Lcom/yefeng/majmax/hookprobe/GameTopControl;)Z
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->inGameVisible()Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$HZp6IZwMO4N-tmDe0ay3V3cChDk(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$buildHeader$18(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$IcAXt6CiguiIZgwYWNpGjBUl38A(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/os/Bundle;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$onNamingSave$47(Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$JZZd5jTp9U4pm205QYztGdyMQBY(Lcom/yefeng/majmax/hookprobe/GameTopControl;[F[ZILandroid/view/Window$Callback;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-direct/range {p0 .. p7}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$installOutsideObserver$4([F[ZILandroid/view/Window$Callback;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$N753Izp8jli20EiTZkMEQ2kMEWU(Lcom/yefeng/majmax/hookprobe/GameTopControl;IIZ)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$addDelayRangeControl$30(IIZ)V

    return-void
.end method

.method public static synthetic $r8$lambda$PPx5TlOEzdF6t-RGOuO0rQ_A67s(Lcom/yefeng/majmax/hookprobe/GameTopControl;ZIILandroid/os/Bundle;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$saveTimedLock$26(ZIILandroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$PZz9w4ai3lDi6PybTbyIlXRqh9k(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$buildNamingCard$35(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Ryd1G0vMIOH-vi9MW8ld3SOmnNA(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/os/Bundle;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$loadRandomnessLevel$28(Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$RzB3qCAmuj-INh1A5PqX3lmmTHU(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->onHandleHiddenToggle()V

    return-void
.end method

.method public static synthetic $r8$lambda$SgxefSV-vqaWQp69yBMylsDDzn8(Lcom/yefeng/majmax/hookprobe/GameTopControl;ZILandroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$timedLockDurationRow$25(ZILandroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$X7a70_eblaMt6ZTXex8U9Bf3GD8(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->positionDock()V

    return-void
.end method

.method public static synthetic $r8$lambda$XlpaIyjXy-NAtvxn2xg-YokStCE(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;Ljava/util/concurrent/atomic/AtomicBoolean;ILjava/util/function/Consumer;)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$call$52(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;Ljava/util/concurrent/atomic/AtomicBoolean;ILjava/util/function/Consumer;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Y2siqnhNb-mDuQfLDtkudKZIB5k(Lcom/yefeng/majmax/hookprobe/GameTopControl;JLandroid/os/Bundle;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$poll$49(JLandroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_O8R3Pg697Dk5I3-awZ57R-d2O4(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/os/Bundle;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$saveRandomnessLevel$29(Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$a1snHsoycw5tULOW7_YEiEMp7FI(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$readDockPosition$6(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic $r8$lambda$alQtqbBkRBDfYfjxG_gDjmoMtQ4(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$buildNamingCard$36(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$av4wZW-dZRS1jF77_odmVH-dwlY(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/os/Bundle;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$enable$43(Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$d6I7Je7lqE6CfUi7C05nm_Xph7k(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$buildHeader$19(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$fZmGyacLp4C-6ntghTvz1oJ3guI(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$build$15(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$fpeqSSQZ4fuR7W3Z1Uv6KMEonHw(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/os/Bundle;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$disable$48(Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$hDPC2Croforvb4GSa9-At-HGIq0(Lcom/yefeng/majmax/hookprobe/GameTopControl;FIIZ)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$readDockPosition$5(FIIZ)V

    return-void
.end method

.method public static synthetic $r8$lambda$jK1j2CaYM37_stT5qOoHmavlSgw(Lcom/yefeng/majmax/hookprobe/GameTopControl;Ljava/util/concurrent/atomic/AtomicBoolean;ILjava/util/function/Consumer;Landroid/os/Bundle;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$call$51(Ljava/util/concurrent/atomic/AtomicBoolean;ILjava/util/function/Consumer;Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$k-H0T5x7sMKAqOA7TUX8aao_5wI(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$collapse$16()V

    return-void
.end method

.method public static synthetic $r8$lambda$lAjeFjPKxuz-gcUJSanqSUZrScY(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/view/View;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$namingEditorRow$38(Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$m0DLWfC9oweOs6ToTJDBx_MoZBY(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$build$14(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$obzl14h-23ZjyvTMEBC8FauVJS4(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->onHookModeConfirmed()V

    return-void
.end method

.method public static synthetic $r8$lambda$p4tbO-YNAvmcab1m0bq0WIdk-6c(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$buildControlPage$21()V

    return-void
.end method

.method public static synthetic $r8$lambda$rOObhfoEdj7M8y8BYVkAa_w3GRI(Lcom/yefeng/majmax/hookprobe/GameTopControl;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$refreshHandleHidden$8(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$sY2cDFmgUyIff3DEsvpdstjVOzc(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->onTimedLockToggle()V

    return-void
.end method

.method public static synthetic $r8$lambda$tB8ISgOOFrEhMwPE53dm2RNmRpc(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$buildControlPage$23(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$twyY60m5kDMEMtuaoTGDP01flNs(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$onWindowResized$17()V

    return-void
.end method

.method public static synthetic $r8$lambda$xllTGHdr1c1Ert_T_Lq4N-o1SqM(Lcom/yefeng/majmax/hookprobe/GameTopControl;Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;IIIILjava/lang/Runnable;)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$animateDrawer$13(Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;IIIILjava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic $r8$lambda$yAOCEtgW9GAo3zvazJju8lDTTUg(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/os/Bundle;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$saveDelayRange$32(Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ybCmfdIxdVWLO7RO67T2de0d1-8(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$buildStatusPage$40(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$yrRNjw9H-Lf2f3IQKyQ29clqDCQ(Lcom/yefeng/majmax/hookprobe/GameTopControl;Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;Landroid/os/Bundle;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$onNamingMode$46(Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$zOwiwibXpH7sOIDwYiW5vUrFEB4(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$installOutsideObserver$3()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetactive(Lcom/yefeng/majmax/hookprobe/GameTopControl;)Ljava/lang/ref/WeakReference;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->active:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetedgeAnchor(Lcom/yefeng/majmax/hookprobe/GameTopControl;)F
    .locals 0

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->edgeAnchor:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetedgeSide(Lcom/yefeng/majmax/hookprobe/GameTopControl;)I
    .locals 0

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->edgeSide:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetgripDragX(Lcom/yefeng/majmax/hookprobe/GameTopControl;)I
    .locals 0

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->gripDragX:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetpanel(Lcom/yefeng/majmax/hookprobe/GameTopControl;)Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputedgeAnchor(Lcom/yefeng/majmax/hookprobe/GameTopControl;F)V
    .locals 0

    iput p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->edgeAnchor:F

    return-void
.end method

.method static bridge synthetic -$$Nest$fputedgeSide(Lcom/yefeng/majmax/hookprobe/GameTopControl;I)V
    .locals 0

    iput p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->edgeSide:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputgripDragX(Lcom/yefeng/majmax/hookprobe/GameTopControl;I)V
    .locals 0

    iput p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->gripDragX:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputgripDragging(Lcom/yefeng/majmax/hookprobe/GameTopControl;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->gripDragging:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputtimedLockTickScheduled(Lcom/yefeng/majmax/hookprobe/GameTopControl;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockTickScheduled:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputtouching(Lcom/yefeng/majmax/hookprobe/GameTopControl;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->touching:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mcollapse(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->collapse()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcollapseIfIdle(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->collapseIfIdle()V

    return-void
.end method

.method static bridge synthetic -$$Nest$medgeBounds(Lcom/yefeng/majmax/hookprobe/GameTopControl;)Landroid/graphics/Rect;
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->edgeBounds()Landroid/graphics/Rect;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mnoteMenuTouch(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/view/MotionEvent;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->noteMenuTouch(Landroid/view/MotionEvent;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monWindowResized(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->onWindowResized()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpaintTimedLockStatus(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->paintTimedLockStatus()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpoll(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->poll()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpositionDock(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->positionDock()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrebuildStage(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rebuildStage()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrestartIdleTimer(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->restartIdleTimer()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msaveBackgroundOpacity(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->saveBackgroundOpacity()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msaveDockPosition(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->saveDockPosition()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetBackgroundOpacity(Lcom/yefeng/majmax/hookprobe/GameTopControl;IZ)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setBackgroundOpacity(IZ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshouldTickTimedLock(Lcom/yefeng/majmax/hookprobe/GameTopControl;)Z
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->shouldTickTimedLock()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mstopIdleTimer(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->stopIdleTimer()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateTimedLockTicker(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->updateTimedLockTicker()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smanchor(F)F
    .locals 0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->anchor(F)F

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smbounded(III)I
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->bounded(III)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smdp(Landroid/content/Context;I)I
    .locals 0

    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 86
    const-string v0, "content://com.yefeng.majmax.hookprobe.ai/capture"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->ENDPOINT:Landroid/net/Uri;

    const/4 v0, 0x3

    .line 209
    new-array v0, v0, [Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    const/4 v1, 0x0

    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->NORMAL:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->ABC:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->CUSTOM:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    aput-object v2, v0, v1

    sput-object v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->NAMING_MODES:[Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    return-void
.end method

.method constructor <init>()V
    .locals 4

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 141
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->main:Landroid/os/Handler;

    .line 142
    new-instance v0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda44;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda44;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newCachedThreadPool(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->worker:Ljava/util/concurrent/ExecutorService;

    .line 147
    new-instance v0, Lcom/yefeng/majmax/hookprobe/GameTopControl$1;

    invoke-direct {v0, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$1;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->pollTick:Ljava/lang/Runnable;

    .line 150
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->actionBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 151
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->pollBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 153
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->active:Ljava/lang/ref/WeakReference;

    const/4 v0, 0x3

    .line 226
    new-array v2, v0, [Landroid/widget/TextView;

    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingOptions:[Landroid/widget/TextView;

    .line 231
    new-array v2, v0, [Landroid/widget/EditText;

    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingInputs:[Landroid/widget/EditText;

    .line 233
    new-array v0, v0, [Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingLabels:[Landroid/widget/TextView;

    .line 237
    invoke-static {v1}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->decode(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    move-result-object v0

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->naming:Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    .line 240
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 242
    const-string v0, ""

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingNoticeKey:Ljava/lang/String;

    const/16 v1, 0x14

    .line 256
    iput v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayMinTenths:I

    const/16 v1, 0x32

    .line 257
    iput v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayMaxTenths:I

    const/4 v1, 0x4

    .line 267
    new-array v1, v1, [Landroid/widget/TextView;

    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockSteps:[Landroid/widget/TextView;

    const/4 v1, 0x1

    .line 268
    iput v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockHours:I

    .line 270
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPaintDirty:Z

    .line 271
    const-string v2, "off"

    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPhase:Ljava/lang/String;

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockMessage:Ljava/lang/String;

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockNotice:Ljava/lang/String;

    const-wide/high16 v2, -0x8000000000000000L

    .line 273
    iput-wide v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPaintedSecond:J

    .line 274
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockCountdownText:Ljava/lang/String;

    .line 277
    new-instance v2, Lcom/yefeng/majmax/hookprobe/GameTopControl$2;

    invoke-direct {v2, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$2;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockTick:Ljava/lang/Runnable;

    const/4 v2, 0x0

    .line 299
    iput v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->stage:I

    .line 300
    iput v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->tab:I

    .line 313
    new-instance v3, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda53;

    invoke-direct {v3, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda53;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    invoke-static {v3}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->forHook(Ljava/lang/Runnable;)Lcom/yefeng/majmax/hookprobe/GameDisplayGate;

    move-result-object v3

    iput-object v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->display:Lcom/yefeng/majmax/hookprobe/GameDisplayGate;

    const/4 v3, 0x5

    .line 321
    iput v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->edgeSide:I

    const v3, 0x3eb33333    # 0.35f

    .line 322
    iput v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->edgeAnchor:F

    const/16 v3, 0x64

    .line 325
    iput v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->backgroundOpacity:I

    .line 343
    new-instance v3, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda54;

    invoke-direct {v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda54;-><init>()V

    invoke-static {v3}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v3

    iput-object v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dockPreferences:Ljava/util/concurrent/ExecutorService;

    .line 354
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelCollapsed:Z

    .line 365
    new-instance v3, Lcom/yefeng/majmax/hookprobe/GameTopControl$3;

    invoke-direct {v3, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$3;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    iput-object v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->collapseTick:Ljava/lang/Runnable;

    .line 378
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->remoteMessage:Ljava/lang/String;

    .line 386
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->displayError:Ljava/lang/String;

    .line 403
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->recommendationPanel:Z

    .line 415
    new-instance v3, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer$State;

    invoke-direct {v3}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer$State;-><init>()V

    iput-object v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->uiLanguage:Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer$State;

    .line 422
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->noticeKey:Ljava/lang/String;

    .line 427
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->notice:Ljava/lang/String;

    .line 438
    new-instance v0, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    invoke-direct {v0, p0, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;I)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->controlTab:Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    .line 439
    new-instance v0, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    invoke-direct {v0, p0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;I)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusTab:Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    .line 440
    new-instance v0, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    const/4 v2, 0x2

    invoke-direct {v0, p0, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;I)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->tuningTab:Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    .line 462
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->staticLabelsDirty:Z

    return-void
.end method

.method private actionRow(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/LinearLayout;
    .locals 4

    .line 2704
    new-instance p0, Landroid/widget/LinearLayout;

    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 2705
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x11

    .line 2706
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x42800000    # 64.0f

    .line 2707
    invoke-static {p1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {p0, v2}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    const/high16 v2, 0x41400000    # 12.0f

    .line 2708
    invoke-static {p1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v3

    .line 2709
    invoke-static {p1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v2

    .line 2708
    invoke-virtual {p0, v3, v0, v2, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v0, 0x41800000    # 16.0f

    const/4 v2, 0x1

    .line 2710
    invoke-static {p1, v0, p3, v2}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->label(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object p3

    .line 2711
    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2712
    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 p2, 0x2

    .line 2713
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p3, p2, v0}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;ILjava/lang/Integer;)V

    .line 2714
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x2

    invoke-direct {p2, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2716
    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->row(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->ripple(Landroid/view/View;Landroid/graphics/drawable/GradientDrawable;)V

    return-object p0
.end method

.method private activePage()Landroid/widget/LinearLayout;
    .locals 2

    .line 2857
    iget v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->tab:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->pageStatus:Landroid/widget/LinearLayout;

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->pageTuning:Landroid/widget/LinearLayout;

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->pageControl:Landroid/widget/LinearLayout;

    :goto_0
    return-object p0
.end method

.method private addDelayControls(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 5

    .line 2115
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->vertical(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 2116
    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->row(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41400000    # 12.0f

    .line 2117
    invoke-static {p1, v1}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v2

    .line 2118
    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2119
    invoke-direct {p0, p1, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->addDelayRangeControl(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    const v2, -0x505b44

    const/4 v3, 0x0

    .line 2120
    invoke-static {p1, v1, v2, v3}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->label(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 2121
    const-string v2, "0\u20135 \u79d2 \u00b7 0.1 \u79d2\u6b65\u8fdb \u00b7 \u4e24\u7aef\u76f8\u540c\u4e3a\u56fa\u5b9a\u5ef6\u8fdf"

    invoke-direct {p0, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x2

    .line 2122
    invoke-static {v1, v2}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;I)V

    .line 2123
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x40c00000    # 6.0f

    .line 2125
    invoke-static {p1, v3}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2126
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v1, 0x41000000    # 8.0f

    .line 2127
    invoke-static {p1, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rowBox(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2128
    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->addRandomnessControl(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    .line 2129
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->loadDelayRange()V

    return-void
.end method

.method private addDelayRangeControl(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    .line 2218
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v11, 0x10

    .line 2219
    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41800000    # 16.0f

    const v3, -0xc1108

    const/4 v4, 0x1

    .line 2220
    invoke-static {v9, v2, v3, v4}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->label(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 2222
    const-string v3, "\u968f\u673a\u5ef6\u8fdf"

    invoke-direct {v0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2223
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, 0x0

    const/4 v13, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v3, v12, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v2, 0x41600000    # 14.0f

    const v3, -0x173867

    .line 2225
    invoke-static {v9, v2, v3, v4}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->label(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v3, 0x41000000    # 8.0f

    .line 2226
    invoke-static {v9, v3}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x40800000    # 4.0f

    invoke-static {v9, v5}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v6

    .line 2227
    invoke-static {v9, v3}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v9, v5}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v5

    .line 2226
    invoke-virtual {v2, v4, v6, v3, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2228
    invoke-static/range {p1 .. p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->statePill(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2229
    iput-object v2, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayRangeValue:Landroid/widget/TextView;

    .line 2230
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2232
    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2233
    new-instance v15, Lcom/yefeng/majmax/hookprobe/manager/RangeTrackView;

    iget v5, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayMinTenths:I

    iget v6, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayMaxTenths:I

    const v7, -0x19396b

    const v8, -0xb5bcac

    const/4 v3, 0x0

    const/16 v4, 0x32

    move-object v1, v15

    move-object/from16 v2, p1

    invoke-direct/range {v1 .. v8}, Lcom/yefeng/majmax/hookprobe/manager/RangeTrackView;-><init>(Landroid/content/Context;IIIIII)V

    iput-object v15, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayRangeTrack:Lcom/yefeng/majmax/hookprobe/manager/RangeTrackView;

    .line 2235
    const-string v1, "\u968f\u673a\u5ef6\u8fdf\u6700\u5c0f\u503c\u4e0e\u6700\u5927\u503c"

    invoke-direct {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Lcom/yefeng/majmax/hookprobe/manager/RangeTrackView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2236
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayRangeTrack:Lcom/yefeng/majmax/hookprobe/manager/RangeTrackView;

    new-instance v2, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda3;

    invoke-direct {v2, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda3;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    invoke-virtual {v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/RangeTrackView;->setOnRangeChangedListener(Lcom/yefeng/majmax/hookprobe/manager/RangeTrackView$OnRangeChanged;)V

    .line 2243
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayRangeTrack:Lcom/yefeng/majmax/hookprobe/manager/RangeTrackView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42400000    # 48.0f

    .line 2244
    invoke-static {v9, v3}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2243
    invoke-virtual {v10, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2245
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2246
    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41400000    # 12.0f

    const v3, -0x505b44

    .line 2247
    invoke-static {v9, v2, v3, v12}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->text(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 2248
    iput-object v4, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayMinValue:Landroid/widget/TextView;

    .line 2249
    invoke-static {v9, v2, v3, v12}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->text(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 2250
    iput-object v2, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayMaxValue:Landroid/widget/TextView;

    const v3, 0x800005

    .line 2251
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 2252
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v12, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2254
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v12, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2256
    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2257
    invoke-direct/range {p0 .. p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->updateDelayViews()V

    return-void
.end method

.method private addDivider(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 3

    .line 1771
    new-instance p0, Landroid/view/View;

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v0, -0xb5c0ab

    .line 1772
    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1773
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x1

    invoke-static {p1, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/4 v2, -0x1

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xc

    .line 1774
    invoke-static {p1, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result p1

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1775
    invoke-virtual {p2, p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private addHandleVisibilityControl(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 7

    .line 1801
    const-string v0, "\u9690\u85cf\u4fa7\u8fb9\u628a\u624b"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda47;

    invoke-direct {v5, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda47;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    const/4 v6, 0x0

    const-string v4, ""

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->switchCard(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;)Landroid/widget/LinearLayout;

    move-result-object v0

    const v1, 0x7e010004

    .line 1802
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    if-eqz v1, :cond_0

    .line 1803
    iget-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleHidden:Z

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->setOn(ZZ)V

    :cond_0
    const v1, 0x7e010002

    .line 1804
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 1805
    iget-boolean v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleHidden:Z

    if-eqz v3, :cond_1

    const-string v3, "\u5df2\u5f00\u542f"

    goto :goto_0

    :cond_1
    const-string v3, "\u5df2\u5173\u95ed"

    :goto_0
    invoke-direct {p0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1804
    invoke-static {v0, v1, v2, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setCardText(Landroid/view/View;ILandroid/widget/TextView;Ljava/lang/String;)V

    const v1, 0x7e010003

    .line 1806
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const-string v2, "\u9690\u85cf\u540e\u4ecd\u53ef\u70b9\u51fb\u6216\u6ed1\u52a8\u8fb9\u7f18\u6253\u5f00\u62bd\u5c49"

    invoke-direct {p0, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    const/high16 p0, 0x41000000    # 8.0f

    .line 1807
    invoke-static {p1, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rowBox(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    invoke-virtual {p2, v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private addOpacityControl(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 9

    .line 2076
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->vertical(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 2077
    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->row(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v1, 0xc

    .line 2078
    invoke-static {p1, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v1

    .line 2079
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2080
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v2, 0x10

    .line 2081
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41800000    # 16.0f

    const v3, -0xc1108

    const/4 v4, 0x1

    .line 2082
    invoke-static {p1, v2, v3, v4}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->label(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 2083
    const-string v3, "\u80cc\u666f\u4e0d\u900f\u660e\u5ea6"

    invoke-direct {p0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2084
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    const/4 v8, -0x2

    invoke-direct {v5, v7, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v2, 0x41600000    # 14.0f

    const v5, -0x173867

    .line 2085
    invoke-static {p1, v2, v5, v4}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->label(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->opacityValue:Landroid/widget/TextView;

    .line 2086
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->backgroundOpacity:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "%"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2087
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->opacityValue:Landroid/widget/TextView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v2, 0x0

    .line 2088
    invoke-static {p1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rowBox(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2089
    new-instance v1, Landroid/widget/SeekBar;

    invoke-direct {v1, p1}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->opacitySlider:Landroid/widget/SeekBar;

    const/16 v4, 0x4b

    .line 2090
    invoke-virtual {v1, v4}, Landroid/widget/SeekBar;->setMax(I)V

    .line 2091
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->opacitySlider:Landroid/widget/SeekBar;

    iget v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->backgroundOpacity:I

    add-int/lit8 v4, v4, -0x19

    invoke-virtual {v1, v4}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 2092
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->opacitySlider:Landroid/widget/SeekBar;

    invoke-direct {p0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/SeekBar;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2093
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->opacitySlider:Landroid/widget/SeekBar;

    const v3, -0x19396b

    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/SeekBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 2094
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->opacitySlider:Landroid/widget/SeekBar;

    const v3, -0xb5bcac

    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/SeekBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 2095
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->opacitySlider:Landroid/widget/SeekBar;

    const v3, -0x132d59

    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/SeekBar;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    .line 2096
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->opacitySlider:Landroid/widget/SeekBar;

    new-instance v3, Lcom/yefeng/majmax/hookprobe/GameTopControl$4;

    invoke-direct {v3, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$4;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    invoke-virtual {v1, v3}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 2106
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->opacitySlider:Landroid/widget/SeekBar;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x30

    invoke-static {p1, v4}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v4

    const/4 v5, -0x1

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v1, 0x41400000    # 12.0f

    const v3, -0x505b44

    .line 2107
    invoke-static {p1, v1, v3, v7}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->label(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 2108
    const-string v3, "25%\u2013100% \u00b7 \u81ea\u52a8\u4fdd\u5b58\uff0c\u6587\u5b57\u4e0e\u628a\u624b\u4fdd\u6301\u6e05\u6670"

    invoke-direct {p0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x2

    .line 2109
    invoke-static {v1, p0}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;I)V

    .line 2110
    invoke-static {p1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rowBox(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2111
    invoke-static {p1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rowBox(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    invoke-virtual {p2, v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private addRandomnessControl(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 9

    .line 2134
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->vertical(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 2135
    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->row(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v1, 0xc

    .line 2136
    invoke-static {p1, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v1

    .line 2137
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v1, 0x41800000    # 16.0f

    const v2, -0xc1108

    const/4 v3, 0x1

    .line 2138
    invoke-static {p1, v1, v2, v3}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->label(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 2139
    const-string v2, "\u51fa\u724c\u968f\u673a\u6027"

    invoke-direct {p0, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x0

    .line 2140
    invoke-static {p1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rowBox(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2141
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessButtons:Landroid/widget/LinearLayout;

    const/16 v2, 0x10

    .line 2142
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2143
    const-string v1, "\u964d\u4f4e\u51fa\u724c\u968f\u673a\u6027"

    invoke-direct {p0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, -0x1

    const-string v4, "\u2212"

    invoke-direct {p0, p1, v4, v1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->stepButton(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 2144
    const-string v2, "\u589e\u52a0\u51fa\u724c\u968f\u673a\u6027"

    invoke-direct {p0, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "+"

    invoke-direct {p0, p1, v4, v2, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->stepButton(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    .line 2145
    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessButtons:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x30

    invoke-static {p1, v6}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {p1, v6}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-direct {v5, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v1, 0x41900000    # 18.0f

    const v4, -0x173867

    .line 2146
    invoke-static {p1, v1, v4, v3}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->label(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessValue:Landroid/widget/TextView;

    const/16 v3, 0x11

    .line 2147
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 2148
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessValue:Landroid/widget/TextView;

    invoke-static {p1, v6}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setMinimumHeight(I)V

    .line 2149
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessButtons:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessValue:Landroid/widget/TextView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    invoke-direct {v4, v8, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2150
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessButtons:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p1, v6}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p1, v6}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2151
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessButtons:Landroid/widget/LinearLayout;

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {p1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rowBox(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2152
    invoke-static {p1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rowBox(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2153
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->updateRandomnessView()V

    .line 2154
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->loadRandomnessLevel()V

    return-void
.end method

.method private addRematchDetail(Landroid/app/Activity;)V
    .locals 5

    .line 2514
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchCard:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const v0, -0x505b44

    const/4 v1, 0x0

    const/high16 v2, 0x41500000    # 13.0f

    .line 2515
    invoke-static {p1, v2, v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->label(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchDetail:Landroid/widget/TextView;

    .line 2517
    const-string v1, "\u53ea\u8c03\u7528\u6e38\u620f\u7684\u201c\u4e0b\u4e00\u5c40\u201d\u539f\u6309\u94ae\uff0c\u4e0d\u4f2a\u9020\u8bf7\u6c42\uff1b\u672a\u5f00\u542f\u65f6\u4e0d\u6392\u961f"

    invoke-direct {p0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2518
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchDetail:Landroid/widget/TextView;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {p1, v1}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    .line 2519
    invoke-static {p1, v3}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v4

    .line 2520
    invoke-static {p1, v1}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v1

    .line 2521
    invoke-static {p1, v3}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result p1

    .line 2518
    invoke-virtual {v0, v2, v4, v1, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2522
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchDetail:Landroid/widget/TextView;

    const/4 v0, 0x3

    invoke-static {p1, v0}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;I)V

    .line 2523
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchDetail:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2524
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchCard:Landroid/widget/LinearLayout;

    const v0, 0x7e010005

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchDetail:Landroid/widget/TextView;

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->setTag(ILjava/lang/Object;)V

    .line 2525
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchCard:Landroid/widget/LinearLayout;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchDetail:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private adjustTimedLock(ZI)V
    .locals 3

    .line 1893
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockLoaded:Z

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockEnabled:Z

    if-nez v0, :cond_5

    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockSaving:Z

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->actionBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "executing"

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPhase:Ljava/lang/String;

    .line 1894
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    .line 1895
    iget v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockHours:I

    if-eqz p1, :cond_1

    add-int/2addr v1, p2

    const/16 v2, 0x63

    invoke-static {v1, v0, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->bounded(III)I

    move-result v1

    :cond_1
    if-eqz p1, :cond_2

    .line 1896
    iget p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockMinutes:I

    goto :goto_0

    :cond_2
    iget p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockMinutes:I

    add-int/2addr p1, p2

    const/16 p2, 0x3b

    invoke-static {p1, v0, p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->bounded(III)I

    move-result p1

    .line 1897
    :goto_0
    iget p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockHours:I

    if-ne v1, p2, :cond_3

    iget p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockMinutes:I

    if-ne p1, p2, :cond_3

    return-void

    .line 1898
    :cond_3
    iput v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockHours:I

    .line 1899
    iput p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockMinutes:I

    const/4 p2, 0x1

    .line 1900
    iput-boolean p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockDraft:Z

    .line 1901
    const-string v2, ""

    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockNotice:Ljava/lang/String;

    .line 1902
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockNoticeFailed:Z

    .line 1903
    iput-boolean p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPaintDirty:Z

    .line 1904
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->restartIdleTimer()V

    add-int/2addr v1, p1

    if-nez v1, :cond_4

    .line 1907
    const-string p1, "\u65f6\u957f\u5fc5\u987b\u5927\u4e8e 0 \u5206\u949f"

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockNotice:Ljava/lang/String;

    .line 1908
    iput-boolean p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockNoticeFailed:Z

    .line 1909
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->paintTimedLock()V

    goto :goto_1

    .line 1911
    :cond_4
    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->saveTimedLock(Z)V

    :cond_5
    :goto_1
    return-void
.end method

.method private static anchor(F)F
    .locals 1

    .line 821
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    goto :goto_1

    :cond_1
    :goto_0
    const p0, 0x3eb33333    # 0.35f

    :goto_1
    return p0
.end method

.method private animateDrawer(ZLjava/lang/Runnable;)V
    .locals 20

    move-object/from16 v8, p0

    .line 1161
    iget-object v9, v8, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    if-eqz v9, :cond_6

    .line 1162
    invoke-static {v9}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->canAnimate(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_5

    .line 1167
    :cond_0
    invoke-virtual {v9}, Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 1168
    iget v10, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iget v11, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    iget v12, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1169
    iget v13, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 1170
    iget v0, v8, Lcom/yefeng/majmax/hookprobe/GameTopControl;->edgeSide:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    neg-int v0, v10

    goto :goto_0

    :cond_1
    invoke-direct/range {p0 .. p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->edgeBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->right:I

    :goto_0
    if-eqz p1, :cond_2

    move v5, v13

    goto :goto_1

    :cond_2
    move v5, v0

    :goto_1
    if-eqz p1, :cond_3

    move v6, v0

    goto :goto_2

    :cond_3
    move v6, v13

    :goto_2
    const/4 v0, 0x0

    .line 1175
    invoke-virtual {v9, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;->setTranslationX(F)V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 1176
    invoke-virtual {v9, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;->setAlpha(F)V

    .line 1177
    invoke-static {v9, v10, v11, v5, v12}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dockView(Landroid/view/View;IIII)V

    .line 1178
    new-instance v14, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;

    invoke-direct {v14, v9}, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;-><init>(Landroid/view/View;)V

    iput-object v14, v8, Lcom/yefeng/majmax/hookprobe/GameTopControl;->drawerMotion:Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;

    if-eqz p1, :cond_4

    const-wide/16 v0, 0xdc

    goto :goto_3

    :cond_4
    const-wide/16 v0, 0x118

    :goto_3
    move-wide v15, v0

    if-eqz p1, :cond_5

    .line 1180
    sget-object v0, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->EASE_COLLAPSE:[F

    goto :goto_4

    :cond_5
    sget-object v0, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->EASE_EXPAND:[F

    :goto_4
    move-object/from16 v17, v0

    new-instance v18, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda28;

    move-object/from16 v0, v18

    move-object/from16 v1, p0

    move-object v2, v9

    move v3, v10

    move v4, v11

    move v7, v12

    invoke-direct/range {v0 .. v7}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda28;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;IIIII)V

    new-instance v19, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda29;

    move-object/from16 v0, v19

    move v5, v13

    move v6, v12

    move-object/from16 v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda29;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;IIIILjava/lang/Runnable;)V

    .line 1179
    invoke-virtual/range {v14 .. v19}, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->start(J[FLcom/yefeng/majmax/hookprobe/GameTopDesign$Motion$Frame;Ljava/lang/Runnable;)V

    return-void

    .line 1163
    :cond_6
    :goto_5
    invoke-static {v9}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->refreshSurfaceRegion(Landroid/view/View;)V

    if-eqz p2, :cond_7

    .line 1164
    invoke-interface/range {p2 .. p2}, Ljava/lang/Runnable;->run()V

    :cond_7
    return-void
.end method

.method private static applyBackgroundOpacity(Landroid/view/View;I)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    .line 1133
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1134
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getAlpha()I

    move-result v1

    if-eq v1, p1, :cond_1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 1135
    :cond_1
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    .line 1136
    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    .line 1137
    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 1138
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyBackgroundOpacity(Landroid/view/View;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private applyHandleHidden(Z)V
    .locals 1

    .line 1050
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleTab:Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;

    if-eqz v0, :cond_0

    .line 1051
    invoke-virtual {v0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->setConcealed(Z)V

    .line 1053
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleTab:Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;

    const-string v0, "\u5c55\u5f00\u96c0\u9b42\u52a9\u624b"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setDescription(Landroid/view/View;Ljava/lang/String;)V

    .line 1057
    :cond_0
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleTab:Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->refreshSurfaceRegion(Landroid/view/View;)V

    return-void
.end method

.method private applyReply(Landroid/os/Bundle;)V
    .locals 1

    .line 3880
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyReplyState(Landroid/os/Bundle;)V

    .line 3881
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockSaving:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyTimedLockReply(Landroid/os/Bundle;Z)V

    return-void
.end method

.method private applyReplyState(Landroid/os/Bundle;)V
    .locals 4

    .line 3888
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->uiLanguage:Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer$State;

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->replyTag(Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer$State;->apply(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3890
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->noticeKey:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->notice:Ljava/lang/String;

    const/4 v0, 0x1

    .line 3891
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->languageStale:Z

    .line 3893
    :cond_0
    const-string v0, "available"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->available:Z

    .line 3894
    const-string v0, "enabled"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->enabled:Z

    .line 3895
    const-string v0, "demo"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->demo:Z

    .line 3896
    const-string v0, "message"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    move-object v0, v1

    goto :goto_0

    .line 3897
    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->remoteMessage:Ljava/lang/String;

    .line 3898
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->display:Lcom/yefeng/majmax/hookprobe/GameDisplayGate;

    invoke-virtual {v0, p1}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->apply(Landroid/os/Bundle;)Z

    .line 3901
    const-string v0, "overlayError"

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3902
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->display:Lcom/yefeng/majmax/hookprobe/GameDisplayGate;

    invoke-virtual {v2}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->getMode()Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    move-result-object v2

    sget-object v3, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;->OVERLAY:Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    if-ne v2, v3, :cond_2

    if-eqz v0, :cond_2

    move-object v1, v0

    .line 3903
    :cond_2
    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->displayError:Ljava/lang/String;

    .line 3904
    const-string v0, "rematch"

    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematch:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematch:Z

    .line 3905
    const-string v0, "rematchActive"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchActive:Z

    .line 3907
    const-string v0, "recommendationPanel"

    iget-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->recommendationPanel:Z

    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->recommendationPanel:Z

    .line 3911
    const-string v0, "naming"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 3912
    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->decode(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    move-result-object p1

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->naming:Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    .line 3913
    :cond_3
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unreachable:Z

    .line 3914
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->managerMissing:Z

    return-void
.end method

.method private applyState()V
    .locals 7

    .line 2726
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    if-nez v0, :cond_0

    return-void

    .line 2727
    :cond_0
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->languageStale:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 2732
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->languageStale:Z

    .line 2733
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rebuildStage()V

    .line 2734
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    if-nez v0, :cond_1

    return-void

    .line 2737
    :cond_1
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->staticLabelsDirty:Z

    if-eqz v0, :cond_2

    .line 2738
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->paintStatic()V

    .line 2739
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->staticLabelsDirty:Z

    .line 2743
    :cond_2
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->inGameVisible()Z

    move-result v0

    .line 2744
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->hints:Lcom/yefeng/majmax/hookprobe/GameHintLayer;

    if-eqz v2, :cond_3

    .line 2745
    invoke-virtual {v2, v0}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->setPresentationEnabled(Z)V

    if-nez v0, :cond_3

    .line 2746
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->hints:Lcom/yefeng/majmax/hookprobe/GameHintLayer;

    invoke-virtual {v2}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->hideNow()V

    :cond_3
    if-nez v0, :cond_4

    .line 2751
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->stopIdleTimer()V

    .line 2752
    iput v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->stage:I

    .line 2753
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleTab:Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->show(Landroid/view/View;Z)V

    .line 2754
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->show(Landroid/view/View;Z)V

    .line 2755
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->resolveOutsideClick()V

    .line 2756
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->updateTimedLockTicker()V

    return-void

    .line 2760
    :cond_4
    iget v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->stage:I

    const/4 v2, 0x1

    if-eqz v0, :cond_5

    move v0, v2

    goto :goto_0

    :cond_5
    move v0, v1

    .line 2761
    :goto_0
    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    invoke-static {v3, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->show(Landroid/view/View;Z)V

    .line 2762
    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleTab:Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;

    iget v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->stage:I

    if-nez v4, :cond_6

    move v4, v2

    goto :goto_1

    :cond_6
    move v4, v1

    :goto_1
    invoke-static {v3, v4}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->show(Landroid/view/View;Z)V

    if-eqz v0, :cond_9

    .line 2763
    iget-boolean v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelCollapsed:Z

    iget v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->stage:I

    const/4 v5, 0x2

    if-eq v4, v5, :cond_7

    move v6, v2

    goto :goto_2

    :cond_7
    move v6, v1

    :goto_2
    if-eq v3, v6, :cond_9

    if-eq v4, v5, :cond_8

    goto :goto_3

    :cond_8
    move v2, v1

    .line 2764
    :goto_3
    invoke-direct {p0, v2, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setCollapsed(ZZ)V

    .line 2767
    :cond_9
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->resolveOutsideClick()V

    .line 2770
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->stateColor()I

    move-result v1

    .line 2771
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleTab:Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;

    if-eqz v2, :cond_a

    invoke-virtual {v2, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->setStateColor(I)V

    .line 2774
    :cond_a
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleTab:Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;

    if-eqz v1, :cond_b

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->isConcealed()Z

    move-result v1

    iget-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleHidden:Z

    if-eq v1, v2, :cond_b

    invoke-direct {p0, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyHandleHidden(Z)V

    :cond_b
    if-eqz v0, :cond_c

    .line 2776
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->paintHeader()V

    .line 2777
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->paintTab()V

    .line 2778
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->paintSwitches()V

    .line 2779
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->paintNaming()V

    .line 2780
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->paintTimedLock()V

    .line 2781
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->paintStatusPage()V

    .line 2782
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->paintActions()V

    .line 2784
    :cond_c
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->menu:Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->backgroundOpacity:I

    int-to-float v1, v1

    const/high16 v2, 0x437f0000    # 255.0f

    mul-float/2addr v1, v2

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyBackgroundOpacity(Landroid/view/View;I)V

    .line 2785
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->updateTimedLockTicker()V

    return-void
.end method

.method private applyTimedLockReply(Landroid/os/Bundle;Z)V
    .locals 10

    if-eqz p2, :cond_d

    .line 3919
    const-string p2, "timedLockEnabled"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_5

    .line 3920
    :cond_0
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockEnabled:Z

    invoke-virtual {p1, p2, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    .line 3921
    const-string v0, "timedLockPhase"

    const-string v1, "off"

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    move-object v1, v0

    .line 3923
    :goto_0
    const-string v0, "timedLockMessage"

    const-string v2, ""

    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    move-object v0, v2

    .line 3925
    :cond_2
    iget-boolean v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockEnabled:Z

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-ne p2, v3, :cond_4

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPhase:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    goto :goto_1

    :cond_3
    move v3, v5

    goto :goto_2

    :cond_4
    :goto_1
    move v3, v4

    .line 3926
    :goto_2
    iget v6, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockHours:I

    iget v7, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockMinutes:I

    .line 3927
    iget-boolean v8, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockDraft:Z

    if-eqz v8, :cond_5

    if-eqz p2, :cond_6

    .line 3928
    :cond_5
    const-string v7, "timedLockHours"

    invoke-virtual {p1, v7, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v6

    const/16 v7, 0x63

    invoke-static {v6, v5, v7}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->bounded(III)I

    move-result v6

    .line 3929
    const-string v7, "timedLockMinutes"

    iget v8, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockMinutes:I

    invoke-virtual {p1, v7, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v7

    const/16 v8, 0x3b

    invoke-static {v7, v5, v8}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->bounded(III)I

    move-result v7

    .line 3930
    iput-boolean v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockDraft:Z

    .line 3932
    :cond_6
    iget v8, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockHours:I

    if-ne v6, v8, :cond_8

    iget v8, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockMinutes:I

    if-eq v7, v8, :cond_7

    goto :goto_3

    :cond_7
    move v8, v5

    goto :goto_4

    :cond_8
    :goto_3
    move v8, v4

    :goto_4
    if-nez v3, :cond_9

    if-eqz v8, :cond_a

    .line 3934
    :cond_9
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockNotice:Ljava/lang/String;

    .line 3935
    iput-boolean v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockNoticeFailed:Z

    .line 3937
    :cond_a
    iget-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPaintDirty:Z

    iget-boolean v9, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockLoaded:Z

    if-eqz v9, :cond_b

    if-nez v3, :cond_b

    if-nez v8, :cond_b

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockMessage:Ljava/lang/String;

    .line 3938
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    :cond_b
    move v5, v4

    :cond_c
    or-int/2addr v2, v5

    iput-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPaintDirty:Z

    .line 3939
    iput-boolean v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockLoaded:Z

    .line 3940
    iput-boolean p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockEnabled:Z

    .line 3941
    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPhase:Ljava/lang/String;

    .line 3942
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockMessage:Ljava/lang/String;

    .line 3943
    iput v6, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockHours:I

    .line 3944
    iput v7, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockMinutes:I

    .line 3945
    const-string p2, "timedLockRemainingMs"

    const-wide/16 v0, 0x0

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide p1

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockRemainingMs:J

    .line 3946
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockReceivedAt:J

    :cond_d
    :goto_5
    return-void
.end method

.method private attach(Landroid/app/Activity;)V
    .locals 4

    .line 538
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->inGameEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 539
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->active:Ljava/lang/ref/WeakReference;

    return-void

    .line 542
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->active:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p1, :cond_1

    return-void

    .line 543
    :cond_1
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->detach()V

    .line 544
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_2

    return-void

    .line 545
    :cond_2
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->peekDecorView()Landroid/view/View;

    move-result-object v0

    .line 546
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-nez v1, :cond_3

    return-void

    .line 547
    :cond_3
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->active:Ljava/lang/ref/WeakReference;

    .line 548
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->decor:Landroid/view/View;

    .line 549
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->seedLanguage(Landroid/content/Context;)V

    .line 555
    :try_start_0
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->build(Landroid/app/Activity;)Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    move-result-object v1

    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    .line 556
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x33

    const/4 v3, -0x2

    invoke-direct {v1, v3, v3, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelParams:Landroid/widget/FrameLayout$LayoutParams;

    .line 559
    move-object v1, v0

    check-cast v1, Landroid/view/ViewGroup;

    invoke-direct {p0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->attachDrawerViews(Landroid/view/ViewGroup;)V

    .line 560
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->installOutsideObserver(Landroid/app/Activity;)V

    .line 563
    iget v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->stage:I

    if-eqz v1, :cond_4

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->restartIdleTimer()V

    .line 567
    :cond_4
    new-instance v1, Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;

    invoke-direct {v1, p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/app/Activity;)V

    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->hooks:Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;

    .line 568
    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 569
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyState()V

    .line 570
    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->readDockPosition(Landroid/content/Context;)V

    .line 571
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->attachHintLayer()V

    const-wide/16 v0, 0x0

    .line 572
    invoke-direct {p0, v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->schedulePoll(J)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 574
    const-string v1, "ATTACH"

    invoke-direct {p0, p1, v1, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->recordSurfaceFailure(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 575
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->detach()V

    :goto_0
    return-void
.end method

.method private attachDrawerViews(Landroid/view/ViewGroup;)V
    .locals 5

    .line 760
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelParams:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 761
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleTab:Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 762
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v2

    const/16 v3, 0x30

    invoke-static {v2, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v2

    .line 763
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v3

    const/16 v4, 0x50

    invoke-static {v3, v4}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v3

    const/16 v4, 0x33

    invoke-direct {v1, v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 761
    invoke-virtual {p1, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 764
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->positionDock()V

    .line 765
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;->requestApplyInsets()V

    .line 766
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleTab:Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->requestApplyInsets()V

    return-void
.end method

.method private attachHintLayer()V
    .locals 3

    .line 614
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->inGameEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 615
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->active:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-nez v0, :cond_1

    return-void

    .line 617
    :cond_1
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->hints:Lcom/yefeng/majmax/hookprobe/GameHintLayer;

    if-nez v1, :cond_2

    new-instance v1, Lcom/yefeng/majmax/hookprobe/GameHintLayer;

    invoke-direct {v1}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;-><init>()V

    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->hints:Lcom/yefeng/majmax/hookprobe/GameHintLayer;

    .line 618
    :cond_2
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->hints:Lcom/yefeng/majmax/hookprobe/GameHintLayer;

    new-instance v2, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda9;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    invoke-virtual {v1, v2}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->setPresentationAllowed(Lkotlin/jvm/functions/Function0;)V

    .line 619
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->hints:Lcom/yefeng/majmax/hookprobe/GameHintLayer;

    invoke-virtual {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->attach(Landroid/app/Activity;)V

    return-void
.end method

.method private avoidCamera(IIIILandroid/graphics/Rect;)I
    .locals 6

    .line 907
    :try_start_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->decor:Landroid/view/View;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0

    :goto_0
    if-nez v0, :cond_1

    goto :goto_1

    .line 908
    :cond_1
    invoke-virtual {v0}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object v1

    :goto_1
    if-nez v1, :cond_2

    return p2

    :cond_2
    const/4 v0, 0x2

    .line 910
    new-array v0, v0, [I

    .line 911
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->decor:Landroid/view/View;

    invoke-virtual {v2, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 912
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->decor:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const/16 v2, 0x8

    invoke-static {p0, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result p0

    .line 913
    invoke-virtual {v1}, Landroid/view/DisplayCutout;->getBoundingRects()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Rect;

    .line 914
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3, v2}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    const/4 v2, 0x0

    .line 915
    aget v2, v0, v2

    neg-int v2, v2

    const/4 v4, 0x1

    aget v4, v0, v4

    neg-int v4, v4

    invoke-virtual {v3, v2, v4}, Landroid/graphics/Rect;->offset(II)V

    .line 916
    iget v2, v3, Landroid/graphics/Rect;->right:I

    if-ge p1, v2, :cond_3

    add-int v2, p1, p3

    iget v4, v3, Landroid/graphics/Rect;->left:I

    if-le v2, v4, :cond_3

    iget v2, v3, Landroid/graphics/Rect;->bottom:I

    if-ge p2, v2, :cond_3

    add-int v2, p2, p4

    iget v4, v3, Landroid/graphics/Rect;->top:I

    if-gt v2, v4, :cond_4

    goto :goto_2

    .line 918
    :cond_4
    iget v2, v3, Landroid/graphics/Rect;->top:I

    sub-int/2addr v2, p0

    sub-int/2addr v2, p4

    .line 919
    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v3, p0

    .line 920
    iget v4, p5, Landroid/graphics/Rect;->top:I

    if-lt v2, v4, :cond_6

    add-int v4, v3, p4

    iget v5, p5, Landroid/graphics/Rect;->bottom:I

    if-gt v4, v5, :cond_5

    sub-int v4, p2, v2

    sub-int v5, v3, p2

    if-gt v4, v5, :cond_6

    :cond_5
    move p2, v2

    goto :goto_2

    :cond_6
    add-int v2, v3, p4

    .line 922
    iget v4, p5, Landroid/graphics/Rect;->bottom:I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    if-gt v2, v4, :cond_3

    move p2, v3

    goto :goto_2

    .line 925
    :catch_0
    :cond_7
    iget p0, p5, Landroid/graphics/Rect;->top:I

    iget p1, p5, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr p1, p4

    invoke-static {p2, p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->bounded(III)I

    move-result p0

    return p0
.end method

.method private bindTab(Landroid/app/Activity;Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;I)V
    .locals 5

    .line 1688
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1689
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x11

    .line 1690
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v2, 0x1

    .line 1691
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    const/high16 v3, 0x41600000    # 14.0f

    const v4, -0x495543

    .line 1692
    invoke-static {p1, v3, v4, v2}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->label(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object p1

    if-nez p3, :cond_0

    .line 1694
    const-string v3, "\u63a7\u5236"

    :goto_0
    invoke-direct {p0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_0
    const/4 v3, 0x2

    if-ne p3, v3, :cond_1

    const-string v3, "\u8c03\u8282"

    goto :goto_0

    :cond_1
    const-string v3, "\u72b6\u6001"

    goto :goto_0

    :goto_1
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1695
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1696
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p1, v2, v1}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;ILjava/lang/Integer;)V

    .line 1697
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1699
    new-instance v1, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda24;

    invoke-direct {v1, p0, p3}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda24;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1700
    iput-object v0, p2, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->shell:Landroid/widget/LinearLayout;

    .line 1701
    iput-object p1, p2, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->label:Landroid/widget/TextView;

    return-void
.end method

.method private static bounded(III)I
    .locals 0

    .line 817
    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-static {p2, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private build(Landroid/app/Activity;)Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;
    .locals 6

    const/4 v0, 0x1

    .line 1349
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->staticLabelsDirty:Z

    .line 1350
    new-instance v1, Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    invoke-direct {v1, p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/content/Context;)V

    .line 1351
    invoke-virtual {v1, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;->setClipChildren(Z)V

    .line 1352
    invoke-virtual {v1, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;->setClipToPadding(Z)V

    .line 1353
    new-instance v2, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;

    iget v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->edgeSide:I

    const/4 v4, 0x3

    const/4 v5, 0x0

    if-ne v3, v4, :cond_0

    move v3, v0

    goto :goto_0

    :cond_0
    move v3, v5

    :goto_0
    invoke-direct {v2, p1, v3}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;-><init>(Landroid/content/Context;Z)V

    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleTab:Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;

    .line 1354
    const-string v3, "\u5c55\u5f00\u96c0\u9b42\u52a9\u624b"

    invoke-direct {p0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1355
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleTab:Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->stateColor()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->setStateColor(I)V

    .line 1358
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleTab:Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;

    iget-boolean v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleHidden:Z

    invoke-virtual {v2, v3}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->setConcealed(Z)V

    .line 1359
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleTab:Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;

    new-instance v3, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda17;

    invoke-direct {v3, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda17;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    invoke-virtual {v2, v3}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1360
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleTab:Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;

    new-instance v3, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;

    invoke-direct {v3, p0, p1, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/content/Context;Z)V

    invoke-virtual {v2, v3}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1361
    new-instance v2, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda18;

    invoke-direct {v2, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda18;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    .line 1365
    invoke-virtual {v1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 1366
    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleTab:Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;

    invoke-virtual {v3, v2}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 1367
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->buildMenu(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object p1

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->menu:Landroid/widget/LinearLayout;

    .line 1368
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x33

    const/4 v4, -0x1

    invoke-direct {v2, v4, v4, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, p1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1371
    invoke-direct {p0, v0, v5}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setCollapsed(ZZ)V

    return-object v1
.end method

.method private buildControlPage(Landroid/app/Activity;)Landroid/widget/LinearLayout;
    .locals 16

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    .line 1719
    invoke-direct/range {p0 .. p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->vertical(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 1721
    const-string v0, "\u65e0\u4eba\u503c\u5b88"

    invoke-direct {v6, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v0, "\u52a9\u624b\u670d\u52a1\u81ea\u52a8\u5206\u6790\u5e76\u51fa\u724c"

    .line 1722
    invoke-direct {v6, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda19;

    invoke-direct {v4, v6}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda19;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1721
    invoke-direct/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->switchCard(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, v6, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedCard:Landroid/widget/LinearLayout;

    const v9, 0x7e010001

    .line 1723
    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v6, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedTitle:Landroid/widget/TextView;

    .line 1724
    iget-object v0, v6, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedCard:Landroid/widget/LinearLayout;

    const v10, 0x7e010002

    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v6, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedState:Landroid/widget/TextView;

    .line 1725
    iget-object v0, v6, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedCard:Landroid/widget/LinearLayout;

    const v11, 0x7e010003

    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v6, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedNote:Landroid/widget/TextView;

    .line 1726
    iget-object v0, v6, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedCard:Landroid/widget/LinearLayout;

    const v12, 0x7e010004

    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    iput-object v0, v6, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    .line 1727
    invoke-direct/range {p0 .. p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->vertical(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v13

    .line 1728
    invoke-static/range {p1 .. p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->row(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1729
    iget-object v0, v6, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedCard:Landroid/widget/LinearLayout;

    const/4 v14, 0x0

    invoke-static {v7, v14}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rowBox(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v13, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1733
    new-instance v15, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;

    const/high16 v0, 0x41a00000    # 20.0f

    .line 1734
    invoke-static {v7, v0}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v4

    const v0, 0x3fcccccd    # 1.6f

    .line 1735
    invoke-static {v7, v0}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->pxFloat(Landroid/content/Context;F)F

    move-result v5

    const/4 v2, 0x3

    const v3, -0x495543

    move-object v0, v15

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;-><init>(Landroid/content/Context;IIIF)V

    .line 1736
    const-string v0, "\u81ea\u52a8\u7eed\u6253"

    invoke-direct {v6, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v0, "\u6574\u573a\u724c\u5c40\u7ed3\u675f\u540e\u81ea\u52a8\u7ee7\u7eed"

    invoke-direct {v6, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda20;

    invoke-direct {v4, v6}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda20;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    move-object/from16 v0, p0

    move-object v5, v15

    invoke-direct/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->switchCard(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, v6, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchCard:Landroid/widget/LinearLayout;

    .line 1738
    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v6, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchTitle:Landroid/widget/TextView;

    .line 1739
    iget-object v0, v6, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchCard:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v6, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchState:Landroid/widget/TextView;

    .line 1740
    iget-object v0, v6, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchCard:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v6, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchNote:Landroid/widget/TextView;

    .line 1741
    iget-object v0, v6, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchCard:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    iput-object v0, v6, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    .line 1742
    iget-object v0, v6, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchCard:Landroid/widget/LinearLayout;

    const v1, 0x7e010006

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;

    if-eqz v0, :cond_0

    .line 1743
    iget-object v0, v6, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchCard:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;

    :cond_0
    iput-object v15, v6, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchInfo:Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;

    .line 1744
    invoke-direct/range {p0 .. p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->addRematchDetail(Landroid/app/Activity;)V

    .line 1747
    iget-object v0, v6, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchInfo:Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;

    new-instance v1, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda21;

    invoke-direct {v1, v6}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda21;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    invoke-virtual {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1752
    invoke-direct {v6, v7, v13}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->addDivider(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    .line 1753
    iget-object v0, v6, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchCard:Landroid/widget/LinearLayout;

    invoke-static {v7, v14}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rowBox(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v13, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1757
    const-string v0, "\u63a8\u8350\u4e0e\u756a\u70b9"

    invoke-direct {v6, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v0, "\u7a7f\u900f\u56fa\u5b9a\u9762\u677f\u4e0a\u7684\u63a8\u8350\u4e0e\u756a\u70b9"

    invoke-direct {v6, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda23;

    invoke-direct {v4, v6}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda23;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->switchCard(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, v6, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelCard:Landroid/widget/LinearLayout;

    .line 1759
    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v6, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelTitle:Landroid/widget/TextView;

    .line 1760
    iget-object v0, v6, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelCard:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v6, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelState:Landroid/widget/TextView;

    .line 1761
    iget-object v0, v6, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelCard:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v6, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelNote:Landroid/widget/TextView;

    .line 1762
    iget-object v0, v6, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelCard:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    iput-object v0, v6, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    .line 1763
    invoke-direct {v6, v7, v13}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->addDivider(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    .line 1764
    iget-object v0, v6, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelCard:Landroid/widget/LinearLayout;

    invoke-static {v7, v14}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rowBox(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v13, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1765
    invoke-static {v7, v14}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rowBox(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v8, v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1766
    invoke-direct/range {p0 .. p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->buildTimedLockCard(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v7, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rowBox(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v8, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v8
.end method

.method private buildHeader(Landroid/app/Activity;)Landroid/widget/LinearLayout;
    .locals 13

    .line 1616
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1617
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 1618
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x42600000    # 56.0f

    .line 1619
    invoke-static {p1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 1620
    new-instance v2, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda4;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1621
    new-instance v2, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;

    invoke-direct {v2, p0, p1, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl$EdgeGesture;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/content/Context;Z)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1622
    const-string v2, "\u6536\u8d77\u9762\u677f"

    invoke-direct {p0, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1623
    new-instance v3, Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;

    invoke-direct {v3, p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->titleDot:Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;

    .line 1624
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x41900000    # 18.0f

    .line 1625
    invoke-static {p1, v4}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v5

    .line 1626
    invoke-static {p1, v4}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v6

    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x41200000    # 10.0f

    .line 1627
    invoke-static {p1, v5}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1628
    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->titleDot:Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;

    invoke-virtual {v0, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1629
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->vertical(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v3

    const/4 v5, 0x4

    .line 1630
    invoke-static {p1, v5}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {p1, v5}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v3, v1, v6, v1, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v5, -0xc1108

    const/4 v6, 0x1

    .line 1631
    invoke-static {p1, v4, v5, v6}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->label(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->title:Landroid/widget/TextView;

    .line 1632
    const-string v5, "\u96c0\u9b42\u52a9\u624b"

    invoke-direct {p0, v5}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1633
    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->title:Landroid/widget/TextView;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1634
    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->title:Landroid/widget/TextView;

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1635
    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->title:Landroid/widget/TextView;

    const/4 v5, 0x0

    invoke-static {p1, v5}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rowBox(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v4, 0x41400000    # 12.0f

    const v5, -0x505b44

    .line 1636
    invoke-static {p1, v4, v5, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->label(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statePill:Landroid/widget/TextView;

    .line 1637
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1638
    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statePill:Landroid/widget/TextView;

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1639
    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statePill:Landroid/widget/TextView;

    const/high16 v5, 0x40400000    # 3.0f

    invoke-static {p1, v5}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rowBox(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1640
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1641
    new-instance v1, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;

    const/high16 v3, 0x41c00000    # 24.0f

    .line 1642
    invoke-static {p1, v3}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v11

    const v3, 0x3fe66666    # 1.8f

    .line 1643
    invoke-static {p1, v3}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->pxFloat(Landroid/content/Context;F)F

    move-result v12

    const/4 v9, 0x4

    const v10, -0x173867

    move-object v7, v1

    move-object v8, p1

    invoke-direct/range {v7 .. v12}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;-><init>(Landroid/content/Context;IIIF)V

    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->chevron:Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;

    .line 1644
    invoke-direct {p0, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1645
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->chevron:Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;

    new-instance v2, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda5;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    invoke-virtual {v1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1646
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->chevron:Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->chip(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->ripple(Landroid/view/View;Landroid/graphics/drawable/GradientDrawable;)V

    .line 1647
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->chevron:Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x30

    .line 1648
    invoke-static {p1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result p1

    invoke-direct {v1, v3, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1647
    invoke-virtual {v0, p0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private buildMenu(Landroid/app/Activity;)Landroid/widget/LinearLayout;
    .locals 12

    .line 1579
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->vertical(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1580
    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->panel(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v1, 0x1

    .line 1581
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    const/high16 v2, 0x41000000    # 8.0f

    .line 1582
    invoke-static {p1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setElevation(F)V

    const/high16 v3, 0x41400000    # 12.0f

    .line 1583
    invoke-static {p1, v3}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v4

    .line 1584
    invoke-static {p1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v5

    .line 1585
    invoke-static {p1, v3}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v3

    .line 1584
    invoke-virtual {v0, v4, v5, v4, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1586
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->buildHeader(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v3

    iput-object v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->headerRow:Landroid/widget/LinearLayout;

    const/4 v4, 0x0

    .line 1587
    invoke-static {p1, v4}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rowBox(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1588
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->vertical(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v3

    iput-object v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->body:Landroid/widget/LinearLayout;

    .line 1589
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1591
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->buildTabs(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v3

    const/high16 v4, 0x40800000    # 4.0f

    .line 1592
    invoke-static {p1, v4}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rowBox(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    .line 1593
    invoke-static {p1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v2

    iput v2, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1594
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1595
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->pages:Landroid/widget/FrameLayout;

    .line 1596
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->buildControlPage(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->pageControl:Landroid/widget/LinearLayout;

    .line 1597
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->buildTuningPage(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->pageTuning:Landroid/widget/LinearLayout;

    .line 1598
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->buildStatusPage(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->pageStatus:Landroid/widget/LinearLayout;

    const/4 v3, 0x3

    .line 1599
    new-array v4, v3, [Landroid/widget/LinearLayout;

    iget-object v8, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->pageControl:Landroid/widget/LinearLayout;

    aput-object v8, v4, v6

    iget-object v8, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->pageTuning:Landroid/widget/LinearLayout;

    aput-object v8, v4, v1

    const/4 v8, 0x2

    aput-object v2, v4, v8

    move v2, v6

    :goto_0
    const/4 v8, -0x2

    if-ge v2, v3, :cond_0

    aget-object v9, v4, v2

    .line 1600
    iget-object v10, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->pages:Landroid/widget/FrameLayout;

    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v11, v5, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v9, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1603
    :cond_0
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->band:Landroid/widget/ScrollView;

    .line 1604
    invoke-virtual {v2, v6}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 1605
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->band:Landroid/widget/ScrollView;

    invoke-virtual {p1, v1}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 1606
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->band:Landroid/widget/ScrollView;

    invoke-virtual {p1, v1}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    .line 1607
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->band:Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->pages:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v5, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1609
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->body:Landroid/widget/LinearLayout;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->band:Landroid/widget/ScrollView;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, p0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private buildNamingCard(Landroid/app/Activity;)Landroid/widget/LinearLayout;
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    .line 2326
    invoke-direct/range {p0 .. p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->vertical(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 2329
    iput-object v8, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingCard:Landroid/widget/LinearLayout;

    const/high16 v9, 0x42800000    # 64.0f

    .line 2330
    invoke-static {v7, v9}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 2331
    invoke-static/range {p1 .. p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->row(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2333
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingRow:Landroid/widget/LinearLayout;

    const/4 v10, 0x0

    .line 2334
    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2335
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingRow:Landroid/widget/LinearLayout;

    const/16 v11, 0x10

    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2336
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingRow:Landroid/widget/LinearLayout;

    invoke-static {v7, v9}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 2337
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingRow:Landroid/widget/LinearLayout;

    const/high16 v12, 0x41400000    # 12.0f

    invoke-static {v7, v12}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v2

    .line 2338
    invoke-static {v7, v12}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v3

    .line 2337
    invoke-virtual {v1, v2, v10, v3, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2339
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingRow:Landroid/widget/LinearLayout;

    const/4 v13, 0x1

    invoke-virtual {v1, v13}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 2340
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingRow:Landroid/widget/LinearLayout;

    const-string v2, "\u5bf9\u624b\u540d\u79f0"

    invoke-direct {v0, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2343
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingRow:Landroid/widget/LinearLayout;

    new-instance v2, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda40;

    invoke-direct {v2, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda40;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2349
    invoke-direct/range {p0 .. p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->vertical(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v1

    const/high16 v2, 0x41800000    # 16.0f

    const v14, -0xc1108

    .line 2350
    invoke-static {v7, v2, v14, v13}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->label(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingTitle:Landroid/widget/TextView;

    .line 2352
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2354
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2355
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2356
    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    const v3, -0x616c55

    const/high16 v15, 0x41500000    # 13.0f

    .line 2357
    invoke-static {v7, v15, v3, v13}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->label(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingState:Landroid/widget/TextView;

    .line 2359
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v3, -0x505b44

    .line 2360
    invoke-static {v7, v15, v3, v10}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->label(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingNote:Landroid/widget/TextView;

    .line 2362
    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 2363
    iget-object v3, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingNote:Landroid/widget/TextView;

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 2364
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v10, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v4, 0x41000000    # 8.0f

    .line 2366
    invoke-static {v7, v4}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v9

    iput v9, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2367
    iget-object v9, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingNote:Landroid/widget/TextView;

    invoke-virtual {v2, v9, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2368
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2369
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingRow:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v10, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v9, 0x41600000    # 14.0f

    .line 2372
    invoke-static {v7, v9, v14, v10}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->label(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingValue:Landroid/widget/TextView;

    const/16 v3, 0x11

    .line 2373
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 2374
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->decor:Landroid/view/View;

    if-nez v1, :cond_0

    invoke-virtual/range {p1 .. p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    goto :goto_0

    :cond_0
    invoke-direct/range {p0 .. p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dockBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    .line 2375
    :goto_0
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingValue:Landroid/widget/TextView;

    const/16 v9, 0x30

    invoke-static {v7, v9}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {v7, v1}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->panelWidth(Landroid/content/Context;I)I

    move-result v1

    const/4 v9, 0x3

    div-int/2addr v1, v9

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 2376
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingValue:Landroid/widget/TextView;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 2377
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingValue:Landroid/widget/TextView;

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 2378
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingValue:Landroid/widget/TextView;

    invoke-static {v7, v4}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x40800000    # 4.0f

    .line 2379
    invoke-static {v7, v3}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v5

    .line 2380
    invoke-static {v7, v4}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v9

    .line 2381
    invoke-static {v7, v3}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v14

    .line 2378
    invoke-virtual {v1, v2, v5, v9, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2382
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingValue:Landroid/widget/TextView;

    invoke-static/range {p1 .. p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->chip(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2383
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2385
    invoke-static {v7, v4}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2386
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingRow:Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingValue:Landroid/widget/TextView;

    invoke-virtual {v2, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2388
    new-instance v9, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;

    const/high16 v14, 0x41c00000    # 24.0f

    .line 2389
    invoke-static {v7, v14}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v5

    const v1, 0x3fe66666    # 1.8f

    .line 2390
    invoke-static {v7, v1}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->pxFloat(Landroid/content/Context;F)F

    move-result v16

    const/16 v17, 0x4

    const v18, -0x616c55

    move-object v1, v9

    move-object/from16 v2, p1

    move v13, v3

    move/from16 v3, v17

    move v15, v4

    move/from16 v4, v18

    move v11, v6

    move/from16 v6, v16

    invoke-direct/range {v1 .. v6}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;-><init>(Landroid/content/Context;IIIF)V

    iput-object v9, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingChevron:Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;

    .line 2391
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 2392
    invoke-static {v7, v14}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v2

    .line 2393
    invoke-static {v7, v14}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2394
    invoke-static {v7, v13}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2395
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingRow:Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingChevron:Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;

    invoke-virtual {v2, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2396
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingRow:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2399
    invoke-direct/range {p0 .. p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->vertical(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingSettings:Landroid/widget/LinearLayout;

    .line 2400
    invoke-static {v7, v12}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v1

    .line 2401
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingSettings:Landroid/widget/LinearLayout;

    invoke-static {v7, v12}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v4

    .line 2402
    invoke-static {v7, v15}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v5

    .line 2401
    invoke-virtual {v2, v1, v10, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2404
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingModes:Landroid/widget/LinearLayout;

    .line 2405
    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2406
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingModes:Landroid/widget/LinearLayout;

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2407
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingModes:Landroid/widget/LinearLayout;

    invoke-static/range {p1 .. p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->tabBand(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2408
    invoke-static {v7, v13}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v1

    .line 2409
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingModes:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    move v1, v10

    .line 2410
    :goto_1
    sget-object v2, Lcom/yefeng/majmax/hookprobe/GameTopControl;->NAMING_MODES:[Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    array-length v4, v2

    const/high16 v5, 0x42400000    # 48.0f

    if-ge v1, v4, :cond_2

    .line 2411
    aget-object v2, v2, v1

    const v4, -0x495543

    const/4 v6, 0x1

    const/high16 v9, 0x41500000    # 13.0f

    .line 2412
    invoke-static {v7, v9, v4, v6}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->label(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object v4

    const/16 v6, 0x11

    .line 2414
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 2415
    invoke-static {v7, v5}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 2418
    new-instance v5, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda41;

    invoke-direct {v5, v0, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda41;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2419
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v2, v10, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-lez v1, :cond_1

    .line 2421
    invoke-static {v7, v13}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v5

    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2422
    :cond_1
    iget-object v5, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingModes:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2423
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingOptions:[Landroid/widget/TextView;

    aput-object v4, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    const/16 v6, 0x11

    const/high16 v9, 0x3f800000    # 1.0f

    .line 2425
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingSettings:Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingModes:Landroid/widget/LinearLayout;

    const/high16 v4, 0x42600000    # 56.0f

    invoke-static {v7, v4}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->fixed(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2428
    invoke-direct/range {p0 .. p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->vertical(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingEditor:Landroid/widget/LinearLayout;

    .line 2429
    invoke-static {v7, v15}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v1, v10, v2, v10, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    move v1, v10

    .line 2430
    :goto_2
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingInputs:[Landroid/widget/EditText;

    array-length v2, v2

    if-ge v1, v2, :cond_3

    .line 2431
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingEditor:Landroid/widget/LinearLayout;

    invoke-direct {v0, v7, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingEditorRow(Landroid/app/Activity;I)Landroid/widget/LinearLayout;

    move-result-object v4

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x42800000    # 64.0f

    .line 2433
    invoke-static {v7, v13}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v14

    invoke-direct {v12, v3, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2431
    invoke-virtual {v2, v4, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 2435
    :cond_3
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingSettings:Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingEditor:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2437
    new-instance v1, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    invoke-direct {v1, v7}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingForceRefreshSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    .line 2438
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v2, 0x10

    .line 2439
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v2, 0x40

    .line 2440
    invoke-static {v7, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 2441
    new-instance v2, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda42;

    invoke-direct {v2, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda42;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2442
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingForceRefreshSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    new-instance v3, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda43;

    invoke-direct {v3, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda43;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    invoke-virtual {v2, v3}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2443
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingForceRefreshSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    iget-object v3, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->naming:Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    iget-boolean v3, v3, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->forceRefreshForJava:Z

    invoke-virtual {v2, v3, v10}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->setOn(ZZ)V

    const/4 v2, 0x1

    const v3, -0xc1108

    const/high16 v4, 0x41500000    # 13.0f

    .line 2444
    invoke-static {v7, v4, v3, v2}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->label(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 2445
    const-string v2, "\u53d8\u66f4\u540e\u5f3a\u5236\u5237\u65b0\u724c\u684c"

    invoke-direct {v0, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x3

    .line 2446
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 2447
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v10, v11, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2448
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingForceRefreshSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x44

    .line 2449
    invoke-static {v7, v4}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v4

    const/16 v9, 0x30

    .line 2450
    invoke-static {v7, v9}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-direct {v3, v4, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2448
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2451
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingSettings:Landroid/widget/LinearLayout;

    invoke-static {v7, v15}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rowBox(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v1, 0x1

    const v2, -0xc1108

    const/high16 v3, 0x41600000    # 14.0f

    .line 2452
    invoke-static {v7, v3, v2, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->label(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingSave:Landroid/widget/TextView;

    .line 2453
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 2454
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingSave:Landroid/widget/TextView;

    invoke-static {v7, v10}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->cell(Landroid/content/Context;Z)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2455
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingSave:Landroid/widget/TextView;

    new-instance v2, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda45;

    invoke-direct {v2, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda45;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2456
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingSettings:Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingSave:Landroid/widget/TextView;

    invoke-static {v7, v5, v15}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->fixed(Landroid/content/Context;FF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2458
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingSettings:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2462
    invoke-direct/range {p0 .. p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->paintNaming()V

    return-object v8
.end method

.method private buildStatusPage(Landroid/app/Activity;)Landroid/widget/LinearLayout;
    .locals 8

    .line 2643
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->vertical(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 2645
    const-string v1, "\u670d\u52a1\u72b6\u6001"

    const/4 v2, 0x1

    invoke-direct {p0, p1, v1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->kvRow(Landroid/app/Activity;Ljava/lang/String;Z)Lcom/yefeng/majmax/hookprobe/GameTopControl$Kv;

    move-result-object v1

    .line 2646
    iget-object v3, v1, Lcom/yefeng/majmax/hookprobe/GameTopControl$Kv;->value:Landroid/widget/TextView;

    iput-object v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusService:Landroid/widget/TextView;

    .line 2647
    iget-object v1, v1, Lcom/yefeng/majmax/hookprobe/GameTopControl$Kv;->root:Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    invoke-static {p1, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rowBox(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2649
    const-string v1, "\u65e0\u4eba\u503c\u5b88"

    const/4 v3, 0x0

    invoke-direct {p0, p1, v1, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->kvRow(Landroid/app/Activity;Ljava/lang/String;Z)Lcom/yefeng/majmax/hookprobe/GameTopControl$Kv;

    move-result-object v1

    .line 2650
    iget-object v4, v1, Lcom/yefeng/majmax/hookprobe/GameTopControl$Kv;->value:Landroid/widget/TextView;

    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusMode:Landroid/widget/TextView;

    .line 2651
    iget-object v1, v1, Lcom/yefeng/majmax/hookprobe/GameTopControl$Kv;->root:Landroid/widget/LinearLayout;

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {p1, v4}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rowBox(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2653
    const-string v1, "\u81ea\u52a8\u4e0b\u4e00\u5c40"

    invoke-direct {p0, p1, v1, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->kvRow(Landroid/app/Activity;Ljava/lang/String;Z)Lcom/yefeng/majmax/hookprobe/GameTopControl$Kv;

    move-result-object v1

    .line 2654
    iget-object v5, v1, Lcom/yefeng/majmax/hookprobe/GameTopControl$Kv;->value:Landroid/widget/TextView;

    iput-object v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusRematch:Landroid/widget/TextView;

    .line 2655
    iget-object v1, v1, Lcom/yefeng/majmax/hookprobe/GameTopControl$Kv;->root:Landroid/widget/LinearLayout;

    .line 2656
    invoke-static {p1, v4}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rowBox(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    .line 2655
    invoke-virtual {v0, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2658
    const-string v1, "\u63a8\u8350\u4e0e\u756a\u70b9"

    invoke-direct {p0, p1, v1, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->kvRow(Landroid/app/Activity;Ljava/lang/String;Z)Lcom/yefeng/majmax/hookprobe/GameTopControl$Kv;

    move-result-object v1

    .line 2659
    iget-object v5, v1, Lcom/yefeng/majmax/hookprobe/GameTopControl$Kv;->value:Landroid/widget/TextView;

    iput-object v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusPanel:Landroid/widget/TextView;

    .line 2660
    iget-object v1, v1, Lcom/yefeng/majmax/hookprobe/GameTopControl$Kv;->root:Landroid/widget/LinearLayout;

    .line 2661
    invoke-static {p1, v4}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rowBox(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    .line 2660
    invoke-virtual {v0, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2663
    const-string v1, "\u8ddd\u79bb\u9000\u51fa"

    invoke-direct {p0, p1, v1, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->kvRow(Landroid/app/Activity;Ljava/lang/String;Z)Lcom/yefeng/majmax/hookprobe/GameTopControl$Kv;

    move-result-object v1

    .line 2664
    iget-object v5, v1, Lcom/yefeng/majmax/hookprobe/GameTopControl$Kv;->value:Landroid/widget/TextView;

    iput-object v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusTimedLock:Landroid/widget/TextView;

    .line 2667
    iget-object v5, v1, Lcom/yefeng/majmax/hookprobe/GameTopControl$Kv;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0xc

    .line 2668
    invoke-static {p1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v2

    .line 2669
    iget-object v5, v1, Lcom/yefeng/majmax/hookprobe/GameTopControl$Kv;->root:Landroid/widget/LinearLayout;

    const/16 v6, 0x8

    invoke-static {p1, v6}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {p1, v6}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v5, v2, v7, v2, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2670
    iget-object v2, v1, Lcom/yefeng/majmax/hookprobe/GameTopControl$Kv;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 2671
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const v3, 0x7fffffff

    .line 2672
    invoke-static {v2, v3}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;I)V

    .line 2673
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v7, 0x4

    .line 2674
    invoke-static {p1, v7}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v7

    iput v7, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2675
    iget-object v7, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusTimedLock:Landroid/widget/TextView;

    invoke-virtual {v7, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2676
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusTimedLock:Landroid/widget/TextView;

    invoke-static {v2, v3}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;I)V

    .line 2677
    iget-object v1, v1, Lcom/yefeng/majmax/hookprobe/GameTopControl$Kv;->root:Landroid/widget/LinearLayout;

    invoke-static {p1, v4}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rowBox(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2681
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusLine(Landroid/app/Activity;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusDetail:Landroid/widget/TextView;

    .line 2682
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2684
    invoke-static {p1, v4}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2685
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusDetail:Landroid/widget/TextView;

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2687
    const-string v1, "\u6253\u5f00\u7ba1\u7406\u5e94\u7528"

    invoke-direct {p0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v2, -0x173867

    invoke-direct {p0, p1, v1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->actionRow(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->manualRow:Landroid/widget/LinearLayout;

    .line 2688
    new-instance v2, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda57;

    invoke-direct {v2, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda57;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2689
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->manualRow:Landroid/widget/LinearLayout;

    const/high16 v1, 0x42800000    # 64.0f

    invoke-static {p1, v1, v4}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->fixed(Landroid/content/Context;FF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private buildTabs(Landroid/app/Activity;)Landroid/widget/LinearLayout;
    .locals 8

    .line 1659
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1660
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 1661
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1662
    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->tabBand(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x40800000    # 4.0f

    .line 1663
    invoke-static {p1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v2

    .line 1664
    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1665
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->controlTab:Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    invoke-direct {p0, p1, v2, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->bindTab(Landroid/app/Activity;Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;I)V

    .line 1666
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->tuningTab:Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    const/4 v3, 0x2

    invoke-direct {p0, p1, v2, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->bindTab(Landroid/app/Activity;Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;I)V

    .line 1667
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusTab:Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    const/4 v4, 0x1

    invoke-direct {p0, p1, v2, v4}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->bindTab(Landroid/app/Activity;Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;I)V

    const/4 v2, 0x3

    .line 1668
    new-array v5, v2, [Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    iget-object v6, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->controlTab:Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    aput-object v6, v5, v1

    iget-object v6, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->tuningTab:Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    aput-object v6, v5, v4

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusTab:Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    aput-object p0, v5, v3

    move p0, v1

    :goto_0
    if-ge p0, v2, :cond_1

    aget-object v3, v5, p0

    .line 1669
    iget-object v4, v3, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->shell:Landroid/widget/LinearLayout;

    const/16 v6, 0x30

    invoke-static {p1, v6}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 1670
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v4, v1, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1672
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v6

    if-lez v6, :cond_0

    const/4 v6, 0x4

    invoke-static {p1, v6}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1673
    :cond_0
    iget-object v3, v3, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->shell:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private buildTimedLockCard(Landroid/app/Activity;)Landroid/widget/LinearLayout;
    .locals 9

    .line 1820
    const-string v0, "\u5b9a\u65f6\u9000\u51fa"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda6;

    invoke-direct {v5, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda6;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    const/4 v6, 0x0

    const-string v4, ""

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->switchCard(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockCard:Landroid/widget/LinearLayout;

    .line 1821
    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->row(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1822
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockCard:Landroid/widget/LinearLayout;

    const v1, 0x7e010001

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockTitle:Landroid/widget/TextView;

    .line 1823
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockCard:Landroid/widget/LinearLayout;

    const v1, 0x7e010002

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockState:Landroid/widget/TextView;

    .line 1824
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockCard:Landroid/widget/LinearLayout;

    const v1, 0x7e010003

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockNote:Landroid/widget/TextView;

    .line 1825
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockCard:Landroid/widget/LinearLayout;

    const v1, 0x7e010004

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    .line 1828
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockTitle:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    .line 1829
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1830
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockTitle:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1831
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockState:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1832
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockState:Landroid/widget/TextView;

    const v2, 0x7fffffff

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 1833
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockTitle:Landroid/widget/TextView;

    invoke-static {v0, v2}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;I)V

    .line 1834
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockState:Landroid/widget/TextView;

    invoke-static {v0, v2}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;I)V

    .line 1835
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockNote:Landroid/widget/TextView;

    invoke-static {v0, v2}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;I)V

    .line 1837
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->vertical(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v3, 0xc

    .line 1838
    invoke-static {p1, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v4

    .line 1839
    invoke-static {p1, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v3

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v3, -0x173867

    const/high16 v4, 0x41500000    # 13.0f

    .line 1840
    invoke-static {p1, v4, v3, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->label(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockSummary:Landroid/widget/TextView;

    .line 1842
    invoke-static {v3, v2}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;I)V

    .line 1843
    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockSummary:Landroid/widget/TextView;

    const/4 v6, 0x0

    invoke-static {p1, v6}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rowBox(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v0, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1844
    invoke-direct {p0, p1, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockDurationRow(Landroid/app/Activity;Z)Landroid/widget/LinearLayout;

    move-result-object v3

    const/high16 v7, 0x41000000    # 8.0f

    invoke-static {p1, v7}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rowBox(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v0, v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1845
    invoke-direct {p0, p1, v5}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockDurationRow(Landroid/app/Activity;Z)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-static {p1, v7}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rowBox(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v0, v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v3, -0x505b44

    .line 1846
    invoke-static {p1, v4, v3, v5}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->label(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 1848
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u5230\u70b9\u540e\u7b49\u5f85\u6574\u573a\u7ed3\u7b97\uff0c\u975e\u5bf9\u5c40\u65f6\u7acb\u5373\u9000\u51fa"

    .line 1849
    invoke-direct {p0, v5}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\u91ca\u653e\u52a9\u624b\u540e\uff0c\u6309\u7cfb\u7edf\u8bbe\u7f6e\u81ea\u7136\u606f\u5c4f"

    .line 1850
    invoke-direct {p0, v5}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1848
    invoke-static {v3, v4}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 1851
    invoke-static {v3, v2}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;I)V

    .line 1852
    invoke-static {p1, v7}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rowBox(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1853
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockCard:Landroid/widget/LinearLayout;

    invoke-static {p1, v6}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rowBox(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    invoke-virtual {v2, v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1854
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPaintDirty:Z

    .line 1855
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->paintTimedLock()V

    .line 1856
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockCard:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method private buildTuningPage(Landroid/app/Activity;)Landroid/widget/LinearLayout;
    .locals 3

    .line 1779
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->vertical(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1780
    invoke-direct {p0, p1, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->addOpacityControl(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    .line 1781
    invoke-direct {p0, p1, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->addHandleVisibilityControl(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    .line 1786
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->buildNamingCard(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingCard:Landroid/widget/LinearLayout;

    const/high16 v2, 0x41000000    # 8.0f

    .line 1787
    invoke-static {p1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rowBox(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1788
    invoke-direct {p0, p1, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->addDelayControls(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    return-object v0
.end method

.method private call(Ljava/lang/String;Landroid/os/Bundle;JLjava/util/function/Consumer;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/os/Bundle;",
            "J",
            "Ljava/util/function/Consumer<",
            "Landroid/os/Bundle;",
            ">;)V"
        }
    .end annotation

    .line 3964
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->active:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    .line 3966
    invoke-interface {p5, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void

    .line 3969
    :cond_0
    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 3970
    iget v6, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->generation:I

    .line 3971
    new-instance v5, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v5}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    .line 3972
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->main:Landroid/os/Handler;

    new-instance v1, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda0;

    invoke-direct {v1, v5, p5}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda0;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/util/function/Consumer;)V

    invoke-virtual {v0, v1, p3, p4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 3975
    iget-object p3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance p4, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda11;

    move-object v0, p4

    move-object v1, p0

    move-object v3, p1

    move-object v4, p2

    move-object v7, p5

    invoke-direct/range {v0 .. v7}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda11;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;Ljava/util/concurrent/atomic/AtomicBoolean;ILjava/util/function/Consumer;)V

    invoke-interface {p3, p4}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private cancelDrawerMotion()V
    .locals 1

    .line 1156
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->drawerMotion:Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->cancel()V

    :cond_0
    const/4 v0, 0x0

    .line 1157
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->drawerMotion:Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;

    return-void
.end method

.method private cancelPageMotion()V
    .locals 1

    .line 2829
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->pageMotion:Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->cancel()V

    :cond_0
    const/4 v0, 0x0

    .line 2830
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->pageMotion:Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;

    return-void
.end method

.method private static clip(Ljava/lang/String;I)Ljava/lang/String;
    .locals 2

    .line 3555
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v0, p1, :cond_0

    return-object p0

    .line 3556
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {p0, v1, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\u2026"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private collapse()V
    .locals 2

    .line 1460
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->stopIdleTimer()V

    .line 1461
    iget v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->stage:I

    if-nez v0, :cond_0

    return-void

    .line 1462
    :cond_0
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->cancelPageMotion()V

    .line 1463
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->cancelDrawerMotion()V

    .line 1464
    new-instance v0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda56;

    invoke-direct {v0, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda56;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    const/4 v1, 0x1

    invoke-direct {p0, v1, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->animateDrawer(ZLjava/lang/Runnable;)V

    return-void
.end method

.method private collapseIfIdle()V
    .locals 8

    .line 1441
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    if-eqz v0, :cond_4

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->inGameVisible()Z

    move-result v0

    if-eqz v0, :cond_4

    iget v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->stage:I

    if-nez v0, :cond_0

    goto :goto_1

    .line 1442
    :cond_0
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->touching:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->actionBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->starting:Z

    if-eqz v0, :cond_1

    goto :goto_0

    .line 1446
    :cond_1
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->idleWindow()J

    move-result-wide v0

    .line 1447
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lastTouchAt:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0xfa

    sub-long v6, v0, v4

    cmp-long v6, v2, v6

    if-gez v6, :cond_2

    .line 1449
    iget-object v6, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->main:Landroid/os/Handler;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->collapseTick:Ljava/lang/Runnable;

    sub-long/2addr v0, v2

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-virtual {v6, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 1452
    :cond_2
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->collapse()V

    return-void

    .line 1443
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->main:Landroid/os/Handler;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->collapseTick:Ljava/lang/Runnable;

    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_4
    :goto_1
    return-void
.end method

.method private deferCollapse()V
    .locals 3

    .line 1430
    iget v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->stage:I

    if-nez v0, :cond_0

    return-void

    .line 1431
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->collapseTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1432
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->main:Landroid/os/Handler;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->collapseTick:Ljava/lang/Runnable;

    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static delaySeconds(I)Ljava/lang/String;
    .locals 5

    .line 2270
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    int-to-double v1, p0

    const-wide/high16 v3, 0x4024000000000000L    # 10.0

    div-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "%.1f s"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private detach()V
    .locals 4

    .line 623
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->removeOutsideObserver()V

    .line 624
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->stopIdleTimer()V

    const/4 v0, 0x0

    .line 625
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->touching:Z

    .line 626
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->cancelDrawerMotion()V

    .line 627
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->cancelPageMotion()V

    .line 628
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->hints:Lcom/yefeng/majmax/hookprobe/GameHintLayer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->detach()V

    .line 629
    :cond_0
    iget v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->generation:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->generation:I

    .line 630
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->pollTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 631
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    .line 632
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 634
    :cond_1
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleTab:Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->removeGrip(Landroid/view/View;)V

    .line 635
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->hooks:Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    .line 638
    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->decor:Landroid/view/View;

    if-eqz v3, :cond_2

    invoke-virtual {v3, v0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 639
    :cond_2
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->hooks:Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;

    .line 641
    :cond_3
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    .line 642
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelParams:Landroid/widget/FrameLayout$LayoutParams;

    .line 643
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->decor:Landroid/view/View;

    .line 644
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleTab:Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;

    .line 645
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->menu:Landroid/widget/LinearLayout;

    .line 646
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->headerRow:Landroid/widget/LinearLayout;

    .line 647
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->body:Landroid/widget/LinearLayout;

    .line 648
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->band:Landroid/widget/ScrollView;

    .line 649
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->pages:Landroid/widget/FrameLayout;

    .line 650
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->title:Landroid/widget/TextView;

    .line 651
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->titleDot:Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;

    .line 652
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statePill:Landroid/widget/TextView;

    .line 653
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->chevron:Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;

    .line 654
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelCollapsed:Z

    .line 655
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->controlTab:Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->unbind()V

    .line 656
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusTab:Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->unbind()V

    .line 657
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->tuningTab:Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->unbind()V

    .line 658
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->pageTuning:Landroid/widget/LinearLayout;

    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->pageStatus:Landroid/widget/LinearLayout;

    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->pageControl:Landroid/widget/LinearLayout;

    .line 659
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->opacitySlider:Landroid/widget/SeekBar;

    .line 660
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->opacityValue:Landroid/widget/TextView;

    .line 661
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedCard:Landroid/widget/LinearLayout;

    .line 662
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedNote:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedState:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedTitle:Landroid/widget/TextView;

    .line 663
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    .line 664
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedInfo:Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;

    .line 665
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchCard:Landroid/widget/LinearLayout;

    .line 666
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchNote:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchState:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchTitle:Landroid/widget/TextView;

    .line 667
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    .line 668
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchInfo:Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;

    .line 669
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchDetail:Landroid/widget/TextView;

    .line 670
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelCard:Landroid/widget/LinearLayout;

    .line 671
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelNote:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelState:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelTitle:Landroid/widget/TextView;

    .line 672
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    .line 673
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    .line 674
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->releaseNamingViews()V

    .line 675
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->releaseTimedLockViews()V

    .line 676
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusDot:Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;

    .line 677
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusPanel:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusRematch:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusService:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusDetail:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusMode:Landroid/widget/TextView;

    .line 678
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->manualRow:Landroid/widget/LinearLayout;

    .line 679
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->active:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->clear()V

    return-void
.end method

.method private detailText()Ljava/lang/String;
    .locals 1

    .line 3283
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->notice:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->notice:Ljava/lang/String;

    return-object p0

    .line 3284
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->displayError:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->overlayErrorText()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->overlayErrorText()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3285
    :cond_1
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->available:Z

    if-nez v0, :cond_2

    const-string v0, "\u8bf7\u5728\u201c\u63a7\u5236\u201d\u9875\u5f00\u542f\u65e0\u4eba\u503c\u5b88\uff0c\u81ea\u52a8\u542f\u52a8\u52a9\u624b\u670d\u52a1"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3286
    :cond_2
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->enabled:Z

    if-eqz v0, :cond_3

    const-string v0, "\u53ef\u5728\u201c\u63a7\u5236\u201d\u9875\u5173\u95ed\u65e0\u4eba\u503c\u5b88\uff0c\u52a9\u624b\u670d\u52a1\u7ee7\u7eed\u8fd0\u884c"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 3287
    :cond_3
    const-string v0, "\u53ef\u5728\u201c\u63a7\u5236\u201d\u9875\u5f00\u542f\u65e0\u4eba\u503c\u5b88"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private disable()V
    .locals 9

    .line 3754
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->actionBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 3755
    :cond_0
    const-string v0, "\u6b63\u5728\u5173\u95ed\u65e0\u4eba\u503c\u5b88\u2026"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setNotice(Ljava/lang/String;)V

    .line 3756
    iput-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->noticeFailed:Z

    .line 3757
    iput-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->starting:Z

    .line 3758
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyState()V

    .line 3759
    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    .line 3760
    const-string v0, "enabled"

    invoke-virtual {v5, v0, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 3761
    new-instance v8, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda49;

    invoke-direct {v8, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda49;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    const-string v4, "autoSet"

    const-wide/16 v6, 0x1f40

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->call(Ljava/lang/String;Landroid/os/Bundle;JLjava/util/function/Consumer;)V

    return-void
.end method

.method private dockBounds()Landroid/graphics/Rect;
    .locals 9

    .line 781
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;->getContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->decor:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 782
    :goto_0
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->decor:Landroid/view/View;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    if-lez v1, :cond_1

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->decor:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    goto :goto_1

    .line 783
    :cond_1
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 784
    :goto_1
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->decor:Landroid/view/View;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    if-lez v2, :cond_2

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->decor:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    goto :goto_2

    .line 785
    :cond_2
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 786
    :goto_2
    new-instance v2, Landroid/graphics/Rect;

    const/4 v3, 0x1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v5

    const/4 v6, 0x0

    invoke-direct {v2, v6, v6, v4, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 788
    :try_start_0
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->decor:Landroid/view/View;

    const/4 v4, 0x0

    if-nez p0, :cond_3

    move-object p0, v4

    goto :goto_3

    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object p0

    :goto_3
    if-eqz p0, :cond_4

    .line 789
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1e

    if-lt v5, v7, :cond_4

    .line 791
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v5

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v7

    or-int/2addr v5, v7

    .line 790
    invoke-virtual {p0, v5}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v5

    .line 792
    iget v7, v2, Landroid/graphics/Rect;->left:I

    iget v8, v5, Landroid/graphics/Insets;->left:I

    add-int/2addr v7, v8

    iput v7, v2, Landroid/graphics/Rect;->left:I

    .line 793
    iget v7, v2, Landroid/graphics/Rect;->top:I

    iget v8, v5, Landroid/graphics/Insets;->top:I

    add-int/2addr v7, v8

    iput v7, v2, Landroid/graphics/Rect;->top:I

    .line 794
    iget v7, v2, Landroid/graphics/Rect;->right:I

    iget v8, v5, Landroid/graphics/Insets;->right:I

    sub-int/2addr v7, v8

    iput v7, v2, Landroid/graphics/Rect;->right:I

    .line 795
    iget v7, v2, Landroid/graphics/Rect;->bottom:I

    iget v5, v5, Landroid/graphics/Insets;->bottom:I

    sub-int/2addr v7, v5

    iput v7, v2, Landroid/graphics/Rect;->bottom:I

    goto :goto_4

    :cond_4
    if-eqz p0, :cond_5

    .line 797
    iget v5, v2, Landroid/graphics/Rect;->left:I

    invoke-virtual {p0}, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I

    move-result v7

    add-int/2addr v5, v7

    iput v5, v2, Landroid/graphics/Rect;->left:I

    .line 798
    iget v5, v2, Landroid/graphics/Rect;->top:I

    invoke-virtual {p0}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v7

    add-int/2addr v5, v7

    iput v5, v2, Landroid/graphics/Rect;->top:I

    .line 799
    iget v5, v2, Landroid/graphics/Rect;->right:I

    invoke-virtual {p0}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I

    move-result v7

    sub-int/2addr v5, v7

    iput v5, v2, Landroid/graphics/Rect;->right:I

    .line 800
    iget v5, v2, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p0}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v7

    sub-int/2addr v5, v7

    iput v5, v2, Landroid/graphics/Rect;->bottom:I

    :cond_5
    :goto_4
    if-nez p0, :cond_6

    goto :goto_5

    .line 804
    :cond_6
    invoke-virtual {p0}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object v4

    :goto_5
    if-eqz v4, :cond_7

    .line 806
    iget p0, v2, Landroid/graphics/Rect;->left:I

    invoke-virtual {v4}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    move-result v5

    invoke-static {p0, v5}, Ljava/lang/Math;->max(II)I

    move-result p0

    iput p0, v2, Landroid/graphics/Rect;->left:I

    .line 807
    iget p0, v2, Landroid/graphics/Rect;->top:I

    invoke-virtual {v4}, Landroid/view/DisplayCutout;->getSafeInsetTop()I

    move-result v5

    invoke-static {p0, v5}, Ljava/lang/Math;->max(II)I

    move-result p0

    iput p0, v2, Landroid/graphics/Rect;->top:I

    .line 808
    iget p0, v2, Landroid/graphics/Rect;->right:I

    invoke-virtual {v4}, Landroid/view/DisplayCutout;->getSafeInsetRight()I

    move-result v5

    sub-int v5, v1, v5

    invoke-static {p0, v5}, Ljava/lang/Math;->min(II)I

    move-result p0

    iput p0, v2, Landroid/graphics/Rect;->right:I

    .line 809
    iget p0, v2, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v4}, Landroid/view/DisplayCutout;->getSafeInsetBottom()I

    move-result v4

    sub-int v4, v0, v4

    invoke-static {p0, v4}, Ljava/lang/Math;->min(II)I

    move-result p0

    iput p0, v2, Landroid/graphics/Rect;->bottom:I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    .line 812
    :catch_0
    :cond_7
    invoke-virtual {v2}, Landroid/graphics/Rect;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_8

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {v2, v6, v6, p0, v0}, Landroid/graphics/Rect;->set(IIII)V

    :cond_8
    return-object v2
.end method

.method private static dockView(Landroid/view/View;IIII)V
    .locals 6

    if-nez p0, :cond_0

    return-void

    .line 930
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v0, v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v1, 0x33

    if-eqz v0, :cond_1

    .line 932
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    goto :goto_0

    .line 933
    :cond_1
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, p1, p2, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    :goto_0
    if-eqz v0, :cond_2

    .line 934
    iget v3, v2, Landroid/widget/FrameLayout$LayoutParams;->width:I

    if-ne v3, p1, :cond_2

    iget v3, v2, Landroid/widget/FrameLayout$LayoutParams;->height:I

    if-ne v3, p2, :cond_2

    iget v3, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    if-ne v3, p3, :cond_2

    iget v3, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    if-ne v3, p4, :cond_2

    iget v3, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    if-ne v3, v1, :cond_2

    return-void

    :cond_2
    const/4 v3, 0x0

    if-eqz v0, :cond_3

    .line 936
    iget v0, v2, Landroid/widget/FrameLayout$LayoutParams;->width:I

    if-ne v0, p1, :cond_3

    iget v0, v2, Landroid/widget/FrameLayout$LayoutParams;->height:I

    if-ne v0, p2, :cond_3

    iget v0, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    if-ne v0, v1, :cond_3

    .line 937
    invoke-virtual {p0}, Landroid/view/View;->isLayoutRequested()Z

    move-result v0

    if-nez v0, :cond_3

    .line 938
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    if-ne v0, p1, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    if-ne v0, p2, :cond_3

    const/4 v0, 0x1

    goto :goto_1

    :cond_3
    move v0, v3

    .line 939
    :goto_1
    iget v4, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    sub-int v4, p3, v4

    iget v5, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    sub-int v5, p4, v5

    .line 940
    iput p1, v2, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 941
    iput p2, v2, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 942
    iput v1, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 943
    iput p3, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 944
    iput p4, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    if-eqz v0, :cond_4

    .line 949
    invoke-virtual {p0, v4}, Landroid/view/View;->offsetLeftAndRight(I)V

    .line 950
    invoke-virtual {p0, v5}, Landroid/view/View;->offsetTopAndBottom(I)V

    goto :goto_2

    .line 952
    :cond_4
    invoke-virtual {p0, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 954
    :goto_2
    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->refreshSurfaceRegion(Landroid/view/View;)V

    if-nez v0, :cond_5

    .line 955
    instance-of p3, p0, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;

    if-eqz p3, :cond_5

    .line 956
    new-instance p3, Landroid/graphics/Rect;

    invoke-direct {p3, v3, v3, p1, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-static {p3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setSystemGestureExclusionRects(Ljava/util/List;)V

    :cond_5
    return-void
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    int-to-float p1, p1

    .line 1287
    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method private edgeBounds()Landroid/graphics/Rect;
    .locals 3

    .line 771
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;->getContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->decor:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 772
    :goto_0
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->decor:Landroid/view/View;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    if-lez v1, :cond_1

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->decor:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    goto :goto_1

    .line 773
    :cond_1
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 774
    :goto_1
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->decor:Landroid/view/View;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    if-lez v2, :cond_2

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->decor:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    goto :goto_2

    .line 775
    :cond_2
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 776
    :goto_2
    new-instance v0, Landroid/graphics/Rect;

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const/4 v2, 0x0

    invoke-direct {v0, v2, v2, v1, p0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v0
.end method

.method private enable()V
    .locals 8

    .line 3568
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->actionBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 3569
    :cond_0
    iput-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->starting:Z

    .line 3570
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->startingAt:J

    .line 3571
    const-string v0, "\u6b63\u5728\u542f\u52a8\u5206\u6790\u4e0e\u65e0\u4eba\u503c\u5b88\u2026"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setNotice(Ljava/lang/String;)V

    .line 3572
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->noticeFailed:Z

    .line 3573
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyState()V

    .line 3574
    new-instance v7, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda26;

    invoke-direct {v7, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda26;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    const-string v3, "assistLaunch"

    const/4 v4, 0x0

    const-wide/16 v5, 0x1f40

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->call(Ljava/lang/String;Landroid/os/Bundle;JLjava/util/function/Consumer;)V

    return-void
.end method

.method private fadeActivePage()V
    .locals 9

    .line 2834
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->cancelPageMotion()V

    .line 2835
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->activePage()Landroid/widget/LinearLayout;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 2837
    :cond_0
    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->canAnimate(Landroid/view/View;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    const/high16 p0, 0x3f800000    # 1.0f

    .line 2838
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 2839
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    return-void

    .line 2842
    :cond_1
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {v1, v3}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    .line 2843
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 2844
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 2845
    new-instance v3, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;

    invoke-direct {v3, v0}, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;-><init>(Landroid/view/View;)V

    iput-object v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->pageMotion:Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;

    .line 2846
    sget-object v6, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->EASE_STANDARD:[F

    new-instance v7, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda32;

    invoke-direct {v7, v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda32;-><init>(Landroid/widget/LinearLayout;F)V

    new-instance v8, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda34;

    invoke-direct {v8, p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda34;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/widget/LinearLayout;)V

    const-wide/16 v4, 0xa0

    invoke-virtual/range {v3 .. v8}, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->start(J[FLcom/yefeng/majmax/hookprobe/GameTopDesign$Motion$Frame;Ljava/lang/Runnable;)V

    return-void
.end method

.method private static fixed(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;
    .locals 2

    .line 1299
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    .line 1300
    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result p0

    invoke-direct {v0, v1, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private static fixed(Landroid/content/Context;FF)Landroid/widget/LinearLayout$LayoutParams;
    .locals 0

    .line 1306
    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->fixed(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    .line 1307
    invoke-static {p0, p2}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    return-object p1
.end method

.method private gripCornerZones(Landroid/graphics/Rect;)[Landroid/graphics/Rect;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 826
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;->getContext()Landroid/content/Context;

    move-result-object v2

    goto :goto_0

    :cond_0
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->decor:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    :goto_0
    const/16 v3, 0x20

    .line 827
    invoke-static {v2, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v3

    const/16 v4, 0x8

    .line 828
    invoke-static {v2, v4}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v2

    .line 829
    iget-object v4, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->decor:Landroid/view/View;

    if-nez v4, :cond_1

    const/4 v4, 0x0

    goto :goto_1

    :cond_1
    invoke-virtual {v4}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v4

    :goto_1
    const/4 v5, 0x2

    .line 830
    new-array v6, v5, [I

    .line 831
    iget-object v0, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->decor:Landroid/view/View;

    if-eqz v0, :cond_2

    invoke-virtual {v0, v6}, Landroid/view/View;->getLocationInWindow([I)V

    :cond_2
    const/4 v0, 0x4

    .line 832
    new-array v7, v0, [Landroid/graphics/Rect;

    const/4 v8, 0x0

    move v9, v8

    :goto_2
    if-ge v9, v0, :cond_d

    const/4 v10, 0x1

    if-eqz v9, :cond_4

    const/4 v11, 0x3

    if-ne v9, v11, :cond_3

    goto :goto_3

    :cond_3
    move v11, v8

    goto :goto_4

    :cond_4
    :goto_3
    move v11, v10

    :goto_4
    if-ge v9, v5, :cond_5

    move v12, v10

    goto :goto_5

    :cond_5
    move v12, v8

    :goto_5
    if-eqz v11, :cond_6

    .line 837
    iget v13, v1, Landroid/graphics/Rect;->left:I

    add-int/2addr v13, v3

    goto :goto_6

    :cond_6
    iget v13, v1, Landroid/graphics/Rect;->right:I

    sub-int/2addr v13, v3

    :goto_6
    if-eqz v12, :cond_7

    .line 838
    iget v14, v1, Landroid/graphics/Rect;->top:I

    add-int/2addr v14, v3

    goto :goto_7

    :cond_7
    iget v14, v1, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v14, v3

    .line 840
    :goto_7
    :try_start_0
    sget v15, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1f

    if-lt v15, v0, :cond_8

    if-eqz v4, :cond_8

    .line 841
    invoke-virtual {v4, v9}, Landroid/view/WindowInsets;->getRoundedCorner(I)Landroid/view/RoundedCorner;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 842
    invoke-virtual {v0}, Landroid/view/RoundedCorner;->getRadius()I

    move-result v15

    if-lez v15, :cond_8

    .line 843
    invoke-virtual {v0}, Landroid/view/RoundedCorner;->getCenter()Landroid/graphics/Point;

    move-result-object v0

    .line 844
    iget v15, v0, Landroid/graphics/Point;->x:I

    aget v13, v6, v8

    sub-int v13, v15, v13

    .line 845
    iget v0, v0, Landroid/graphics/Point;->y:I

    aget v10, v6, v10
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    sub-int/2addr v0, v10

    move v14, v0

    .line 849
    :catch_0
    :cond_8
    new-instance v0, Landroid/graphics/Rect;

    if-eqz v11, :cond_9

    .line 850
    iget v10, v1, Landroid/graphics/Rect;->left:I

    goto :goto_8

    :cond_9
    sub-int v10, v13, v2

    :goto_8
    if-eqz v12, :cond_a

    iget v15, v1, Landroid/graphics/Rect;->top:I

    goto :goto_9

    :cond_a
    sub-int v15, v14, v2

    :goto_9
    if-eqz v11, :cond_b

    add-int/2addr v13, v2

    goto :goto_a

    .line 851
    :cond_b
    iget v13, v1, Landroid/graphics/Rect;->right:I

    :goto_a
    if-eqz v12, :cond_c

    add-int/2addr v14, v2

    goto :goto_b

    :cond_c
    iget v14, v1, Landroid/graphics/Rect;->bottom:I

    :goto_b
    invoke-direct {v0, v10, v15, v13, v14}, Landroid/graphics/Rect;-><init>(IIII)V

    aput-object v0, v7, v9

    add-int/lit8 v9, v9, 0x1

    const/4 v0, 0x4

    goto :goto_2

    :cond_d
    return-object v7
.end method

.method private idleWindow()J
    .locals 2

    .line 1407
    iget p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->stage:I

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    const-wide/16 v0, 0xbb8

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x1770

    :goto_0
    return-wide v0
.end method

.method private inGameEnabled()Z
    .locals 1

    .line 489
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->inGameEnabled:Z

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->display:Lcom/yefeng/majmax/hookprobe/GameDisplayGate;

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->getMode()Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    move-result-object p0

    sget-object v0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;->HOOK:Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private inGameVisible()Z
    .locals 1

    .line 3955
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->inGameEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->display:Lcom/yefeng/majmax/hookprobe/GameDisplayGate;

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->isDecided()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private installOutsideObserver(Landroid/app/Activity;)V
    .locals 10

    .line 719
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->removeOutsideObserver()V

    .line 720
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 721
    invoke-virtual {v0}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object v7

    if-nez v7, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x2

    .line 723
    new-array v3, v1, [F

    const/4 v1, 0x1

    .line 724
    new-array v4, v1, [Z

    .line 725
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v5

    .line 726
    const-class p1, Landroid/view/Window$Callback;

    .line 727
    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    new-array v8, v1, [Ljava/lang/Class;

    const/4 v1, 0x0

    const-class v2, Landroid/view/Window$Callback;

    aput-object v2, v8, v1

    new-instance v9, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda8;

    move-object v1, v9

    move-object v2, p0

    move-object v6, v7

    invoke-direct/range {v1 .. v6}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda8;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;[F[ZILandroid/view/Window$Callback;)V

    invoke-static {p1, v8, v9}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/Window$Callback;

    .line 748
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->observedWindow:Landroid/view/Window;

    iput-object v7, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->savedCallback:Landroid/view/Window$Callback;

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->tapCallback:Landroid/view/Window$Callback;

    .line 749
    invoke-virtual {v0, p1}, Landroid/view/Window;->setCallback(Landroid/view/Window$Callback;)V

    return-void
.end method

.method private isStaticSubtitle(Landroid/widget/TextView;Ljava/lang/String;)Z
    .locals 5

    .line 3527
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p0

    .line 3528
    invoke-static {p0, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    return v0

    .line 3530
    :cond_0
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->values()[Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object p1

    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, p1, v3

    .line 3531
    invoke-static {v4, p2}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->t(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    return v0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return v2
.end method

.method private kvRow(Landroid/app/Activity;Ljava/lang/String;Z)Lcom/yefeng/majmax/hookprobe/GameTopControl$Kv;
    .locals 7

    .line 2595
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 2596
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 2597
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x42600000    # 56.0f

    .line 2598
    invoke-static {p1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    const/high16 v2, 0x41400000    # 12.0f

    .line 2599
    invoke-static {p1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v3

    .line 2600
    invoke-static {p1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v2

    .line 2599
    invoke-virtual {v0, v3, v1, v2, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2601
    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->row(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const v2, -0x323a26

    const/high16 v3, 0x41600000    # 14.0f

    .line 2603
    invoke-static {p1, v3, v2, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->label(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 2605
    invoke-direct {p0, p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p2, 0x1

    .line 2606
    invoke-static {v2, p2}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;I)V

    .line 2607
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, -0x2

    invoke-direct {v4, v1, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p3, :cond_0

    .line 2611
    new-instance p3, Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;

    invoke-direct {p3, p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusDot:Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;

    .line 2612
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x41900000    # 18.0f

    .line 2613
    invoke-static {p1, v1}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v2

    .line 2614
    invoke-static {p1, v1}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v1

    invoke-direct {p3, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x41000000    # 8.0f

    .line 2615
    invoke-static {p1, v1}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v1

    iput v1, p3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 2616
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusDot:Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;

    invoke-virtual {v0, p0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    const p0, -0xc1108

    .line 2619
    invoke-static {p1, v3, p0, p2}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->label(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object p0

    .line 2621
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 2622
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 2623
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2626
    new-instance p1, Lcom/yefeng/majmax/hookprobe/GameTopControl$Kv;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl$Kv;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl-IA;)V

    .line 2627
    iput-object v0, p1, Lcom/yefeng/majmax/hookprobe/GameTopControl$Kv;->root:Landroid/widget/LinearLayout;

    .line 2628
    iput-object p0, p1, Lcom/yefeng/majmax/hookprobe/GameTopControl$Kv;->value:Landroid/widget/TextView;

    return-object p1
.end method

.method private synthetic lambda$addDelayRangeControl$30(IIZ)V
    .locals 0

    .line 2237
    iput p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayMinTenths:I

    .line 2238
    iput p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayMaxTenths:I

    const/4 p1, 0x1

    .line 2239
    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayDirty:Z

    .line 2240
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->updateDelayViews()V

    if-eqz p3, :cond_0

    .line 2241
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->saveDelayRange()V

    :cond_0
    return-void
.end method

.method private synthetic lambda$animateDrawer$12(Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;IIIIIF)V
    .locals 0

    .line 1181
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    if-eq p0, p1, :cond_0

    return-void

    :cond_0
    int-to-float p0, p4

    sub-int/2addr p5, p4

    int-to-float p4, p5

    mul-float/2addr p4, p7

    add-float/2addr p0, p4

    .line 1182
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {p1, p2, p3, p0, p6}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dockView(Landroid/view/View;IIII)V

    return-void
.end method

.method private synthetic lambda$animateDrawer$13(Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;IIIILjava/lang/Runnable;)V
    .locals 0

    .line 1184
    invoke-static {p1, p2, p3, p4, p5}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dockView(Landroid/view/View;IIII)V

    .line 1185
    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->refreshSurfaceRegion(Landroid/view/View;)V

    const/4 p2, 0x0

    .line 1186
    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->drawerMotion:Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;

    .line 1187
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    if-ne p0, p1, :cond_0

    if-eqz p6, :cond_0

    invoke-interface {p6}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method private synthetic lambda$bindTab$20(ILandroid/view/View;)V
    .locals 0

    .line 1699
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->selectTab(I)V

    return-void
.end method

.method private synthetic lambda$build$14(Landroid/view/View;)V
    .locals 0

    .line 1359
    iget p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->edgeSide:I

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->openFromEdge(I)V

    return-void
.end method

.method private synthetic lambda$build$15(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 1

    .line 1362
    new-instance v0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda1;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-object p2
.end method

.method private synthetic lambda$buildControlPage$21()V
    .locals 0

    .line 1722
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->onToggle()V

    return-void
.end method

.method private synthetic lambda$buildControlPage$22()V
    .locals 0

    .line 1737
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->onRematchToggle()V

    return-void
.end method

.method private synthetic lambda$buildControlPage$23(Landroid/view/View;)V
    .locals 0

    .line 1748
    iget-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchDetailOpen:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchDetailOpen:Z

    .line 1749
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyState()V

    .line 1750
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->restartIdleTimer()V

    return-void
.end method

.method private synthetic lambda$buildControlPage$24()V
    .locals 0

    .line 1758
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->onPanelToggle()V

    return-void
.end method

.method private synthetic lambda$buildHeader$18(Landroid/view/View;)V
    .locals 0

    .line 1620
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->togglePanel()V

    return-void
.end method

.method private synthetic lambda$buildHeader$19(Landroid/view/View;)V
    .locals 0

    .line 1645
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->collapse()V

    return-void
.end method

.method private synthetic lambda$buildNamingCard$33(Landroid/view/View;)V
    .locals 0

    .line 2344
    iget-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingOpen:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingOpen:Z

    .line 2345
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyState()V

    .line 2346
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->restartIdleTimer()V

    return-void
.end method

.method private synthetic lambda$buildNamingCard$34(Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;Landroid/view/View;)V
    .locals 0

    .line 2418
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->onNamingMode(Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;)V

    return-void
.end method

.method private synthetic lambda$buildNamingCard$35(Landroid/view/View;)V
    .locals 0

    .line 2441
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->onNamingForceRefresh()V

    return-void
.end method

.method private synthetic lambda$buildNamingCard$36(Landroid/view/View;)V
    .locals 0

    .line 2442
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->onNamingForceRefresh()V

    return-void
.end method

.method private synthetic lambda$buildNamingCard$37(Landroid/view/View;)V
    .locals 0

    .line 2455
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->onNamingSave()V

    return-void
.end method

.method private synthetic lambda$buildStatusPage$40(Landroid/view/View;)V
    .locals 0

    .line 2688
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->openManager()V

    return-void
.end method

.method static synthetic lambda$call$50(Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/util/function/Consumer;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 3973
    invoke-virtual {p0, v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    invoke-interface {p1, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private synthetic lambda$call$51(Ljava/util/concurrent/atomic/AtomicBoolean;ILjava/util/function/Consumer;Landroid/os/Bundle;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 3990
    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 3991
    :cond_0
    iget p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->generation:I

    if-eq p2, p0, :cond_1

    return-void

    .line 3992
    :cond_1
    invoke-interface {p3, p4}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method private synthetic lambda$call$52(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;Ljava/util/concurrent/atomic/AtomicBoolean;ILjava/util/function/Consumer;)V
    .locals 7

    const/4 v0, 0x0

    .line 3978
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lcom/yefeng/majmax/hookprobe/GameTopControl;->ENDPOINT:Landroid/net/Uri;

    invoke-virtual {v1, v2, p2, v0, p3}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    if-nez v0, :cond_0

    .line 3983
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 3984
    const-string p2, "state"

    const-string p3, "unreachable"

    invoke-virtual {v0, p2, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 3985
    const-string p2, "installed"

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->managerInstalled(Landroid/content/Context;)Z

    move-result p1

    invoke-virtual {v0, p2, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    :cond_0
    move-object v6, v0

    .line 3989
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->main:Landroid/os/Handler;

    new-instance p2, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda25;

    move-object v1, p2

    move-object v2, p0

    move-object v3, p4

    move v4, p5

    move-object v5, p6

    invoke-direct/range {v1 .. v6}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda25;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;Ljava/util/concurrent/atomic/AtomicBoolean;ILjava/util/function/Consumer;Landroid/os/Bundle;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private synthetic lambda$collapse$16()V
    .locals 2

    const/4 v0, 0x0

    .line 1465
    iput v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->stage:I

    const/4 v1, 0x1

    .line 1466
    invoke-direct {p0, v1, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setCollapsed(ZZ)V

    .line 1467
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyState()V

    return-void
.end method

.method private synthetic lambda$disable$48(Landroid/os/Bundle;)V
    .locals 2

    .line 3762
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->actionBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    if-nez p1, :cond_0

    const/4 p1, 0x1

    .line 3764
    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->noticeFailed:Z

    .line 3765
    const-string p1, "\u7ba1\u7406\u5e94\u7528\u65e0\u54cd\u5e94 \u00b7 \u6a21\u5f0f\u53ef\u80fd\u4ecd\u5728\u5f00\u542f"

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setNotice(Ljava/lang/String;)V

    goto :goto_1

    .line 3767
    :cond_0
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyReply(Landroid/os/Bundle;)V

    .line 3768
    iget-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->enabled:Z

    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->noticeFailed:Z

    if-eqz p1, :cond_1

    .line 3769
    const-string p1, "\u672a\u80fd\u5173\u95ed\u65e0\u4eba\u503c\u5b88 \u00b7 \u70b9\u51fb\u91cd\u8bd5"

    goto :goto_0

    :cond_1
    const-string p1, "\u5df2\u5173\u95ed\u65e0\u4eba\u503c\u5b88 \u00b7 \u52a9\u624b\u670d\u52a1\u4fdd\u6301\u8fd0\u884c"

    :goto_0
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setNotice(Ljava/lang/String;)V

    .line 3771
    :goto_1
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyState()V

    const-wide/16 v0, 0x3e8

    .line 3772
    invoke-direct {p0, v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->schedulePoll(J)V

    return-void
.end method

.method private synthetic lambda$enable$43(Landroid/os/Bundle;)V
    .locals 4

    .line 3575
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->actionBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 3576
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->starting:Z

    if-nez v0, :cond_0

    return-void

    .line 3577
    :cond_0
    const-string v0, "unreachable"

    const-string v2, ""

    if-nez p1, :cond_1

    move-object v3, v0

    goto :goto_0

    :cond_1
    const-string v3, "state"

    invoke-virtual {p1, v3, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_0
    if-nez v3, :cond_2

    goto :goto_1

    :cond_2
    move-object v2, v3

    .line 3579
    :goto_1
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v3, 0x1

    if-eqz v0, :cond_5

    .line 3580
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->starting:Z

    .line 3581
    iput-boolean v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->noticeFailed:Z

    .line 3582
    iput-boolean v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unreachable:Z

    if-eqz p1, :cond_3

    .line 3583
    const-string v0, "installed"

    invoke-virtual {p1, v0, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_3

    move v1, v3

    :cond_3
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->managerMissing:Z

    if-eqz v1, :cond_4

    .line 3584
    const-string p1, "\u672a\u627e\u5230\u7ba1\u7406\u5e94\u7528 \u00b7 \u8bf7\u5148\u5b89\u88c5"

    goto :goto_2

    :cond_4
    const-string p1, "\u7ba1\u7406\u5e94\u7528\u65e0\u54cd\u5e94 \u00b7 \u70b9\u51fb\u91cd\u8bd5"

    :goto_2
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setNotice(Ljava/lang/String;)V

    goto :goto_6

    .line 3586
    :cond_5
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyReply(Landroid/os/Bundle;)V

    .line 3587
    const-string v0, "running"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    const-string v0, "started"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_5

    .line 3589
    :cond_6
    const-string v0, "restricted"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "forbidden"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_4

    .line 3599
    :cond_7
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->starting:Z

    .line 3600
    iput-boolean v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->noticeFailed:Z

    .line 3601
    const-string p1, "unavailable"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 3602
    const-string p1, "\u65e0\u6cd5\u542f\u52a8\u524d\u53f0\u670d\u52a1 \u00b7 \u70b9\u51fb\u91cd\u8bd5"

    goto :goto_3

    :cond_8
    const-string p1, "\u542f\u52a8\u4e2d\u65ad \u00b7 \u70b9\u51fb\u91cd\u8bd5"

    .line 3601
    :goto_3
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setNotice(Ljava/lang/String;)V

    goto :goto_6

    .line 3590
    :cond_9
    :goto_4
    const-string v0, "token"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 3591
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->launchTrampoline(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_a

    .line 3592
    const-string p1, "\u6b63\u5728\u901a\u8fc7\u7ba1\u7406\u5e94\u7528\u5b8c\u6210\u542f\u52a8\u2026"

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setNotice(Ljava/lang/String;)V

    goto :goto_6

    .line 3594
    :cond_a
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->starting:Z

    .line 3595
    iput-boolean v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->noticeFailed:Z

    .line 3596
    const-string p1, "\u65e0\u6cd5\u6253\u5f00\u7ba1\u7406\u5e94\u7528 \u00b7 \u8bf7\u624b\u52a8\u5f00\u542f\u52a9\u624b"

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setNotice(Ljava/lang/String;)V

    goto :goto_6

    .line 3588
    :cond_b
    :goto_5
    const-string p1, "\u5df2\u8bf7\u6c42\u542f\u52a8 \u00b7 \u7b49\u5f85\u670d\u52a1\u5c31\u7eea"

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setNotice(Ljava/lang/String;)V

    .line 3605
    :goto_6
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyState()V

    const-wide/16 v0, 0x3e8

    .line 3606
    invoke-direct {p0, v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->schedulePoll(J)V

    return-void
.end method

.method static synthetic lambda$fadeActivePage$41(Landroid/widget/LinearLayout;FF)V
    .locals 1

    .line 2847
    invoke-virtual {p0, p2}, Landroid/widget/LinearLayout;->setAlpha(F)V

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p2

    mul-float/2addr v0, p1

    .line 2848
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    return-void
.end method

.method private synthetic lambda$fadeActivePage$42(Landroid/widget/LinearLayout;)V
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    .line 2850
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    const/4 v0, 0x0

    .line 2851
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    const/4 p1, 0x0

    .line 2852
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->pageMotion:Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;

    return-void
.end method

.method private synthetic lambda$installOutsideObserver$3()V
    .locals 2

    .line 741
    iget v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->stage:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->collapse()V

    :cond_0
    return-void
.end method

.method private synthetic lambda$installOutsideObserver$4([F[ZILandroid/view/Window$Callback;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 729
    invoke-virtual {p6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p5

    const-string v0, "dispatchTouchEvent"

    invoke-virtual {p5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-eqz p5, :cond_6

    if-eqz p7, :cond_6

    const/4 p5, 0x0

    aget-object v0, p7, p5

    instance-of v1, v0, Landroid/view/MotionEvent;

    if-eqz v1, :cond_6

    .line 730
    check-cast v0, Landroid/view/MotionEvent;

    .line 731
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 732
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    invoke-virtual {v2, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 733
    invoke-virtual {v0}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {v0}, Landroid/view/MotionEvent;->getRawY()F

    move-result v4

    float-to-int v4, v4

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Rect;->contains(II)Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, p5

    .line 734
    :goto_0
    invoke-virtual {v0}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    const/4 v4, 0x2

    if-nez v2, :cond_2

    .line 735
    invoke-virtual {v0}, Landroid/view/MotionEvent;->getRawX()F

    move-result p3

    aput p3, p1, p5

    invoke-virtual {v0}, Landroid/view/MotionEvent;->getRawY()F

    move-result p3

    aput p3, p1, v3

    .line 736
    iget p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->stage:I

    if-ne p0, v4, :cond_1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    move v3, p5

    :goto_1
    aput-boolean v3, p2, p5

    goto :goto_3

    .line 737
    :cond_2
    invoke-virtual {v0}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v2

    if-gt v2, v3, :cond_5

    invoke-virtual {v0}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    const/4 v5, 0x3

    if-eq v2, v5, :cond_5

    .line 738
    invoke-virtual {v0}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    aget v5, p1, p5

    sub-float/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    int-to-float p3, p3

    cmpl-float v2, v2, p3

    if-gtz v2, :cond_5

    invoke-virtual {v0}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    aget p1, p1, v3

    sub-float/2addr v2, p1

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, p1, p3

    if-lez p1, :cond_3

    goto :goto_2

    .line 740
    :cond_3
    invoke-virtual {v0}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne p1, v3, :cond_6

    .line 741
    aget-boolean p1, p2, p5

    if-eqz p1, :cond_4

    if-nez v1, :cond_4

    iget p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->stage:I

    if-ne p1, v4, :cond_4

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->main:Landroid/os/Handler;

    new-instance p3, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda39;

    invoke-direct {p3, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda39;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    invoke-virtual {p1, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 742
    :cond_4
    aput-boolean p5, p2, p5

    goto :goto_3

    .line 739
    :cond_5
    :goto_2
    aput-boolean p5, p2, p5

    .line 745
    :cond_6
    :goto_3
    :try_start_0
    invoke-virtual {p6, p4, p7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 746
    invoke-virtual {p0}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    throw p0
.end method

.method private synthetic lambda$loadDelayRange$31(Landroid/os/Bundle;)V
    .locals 3

    if-eqz p1, :cond_1

    .line 2276
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayDirty:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2277
    :cond_0
    const-string v0, "minTenths"

    const/16 v1, 0x14

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/16 v1, 0x32

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayMinTenths:I

    .line 2278
    const-string v2, "maxTenths"

    invoke-virtual {p1, v2, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayMaxTenths:I

    const/4 p1, 0x1

    .line 2279
    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayLoaded:Z

    .line 2280
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->updateDelayViews()V

    :cond_1
    :goto_0
    return-void
.end method

.method private synthetic lambda$loadRandomnessLevel$28(Landroid/os/Bundle;)V
    .locals 2

    if-eqz p1, :cond_1

    .line 2188
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessDirty:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2189
    :cond_0
    const-string v0, "level"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    const/16 v0, 0xa

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessLevel:I

    const/4 p1, 0x1

    .line 2190
    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessLoaded:Z

    .line 2191
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->updateRandomnessView()V

    :cond_1
    :goto_0
    return-void
.end method

.method private synthetic lambda$namingEditorRow$38(Landroid/view/View;Z)V
    .locals 0

    if-nez p2, :cond_0

    .line 2501
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->onNamingSave()V

    :cond_0
    return-void
.end method

.method static synthetic lambda$new$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 143
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "majmax-top-control"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    .line 144
    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    return-object v0
.end method

.method static synthetic lambda$new$1(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 344
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "majmax-drawer-position"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    .line 345
    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    return-object v0
.end method

.method private synthetic lambda$onConfigurationChanged$2()V
    .locals 1

    .line 526
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    if-nez v0, :cond_0

    return-void

    .line 527
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->hooks:Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;->configurationChanged()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rebuildStage()V

    goto :goto_0

    .line 528
    :cond_1
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->onWindowResized()V

    :goto_0
    return-void
.end method

.method private synthetic lambda$onNamingMode$46(Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;Landroid/os/Bundle;)V
    .locals 2

    .line 3700
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const/4 v0, 0x1

    if-nez p2, :cond_0

    .line 3702
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingNoticeFailed:Z

    .line 3703
    const-string p1, "\u7ba1\u7406\u5e94\u7528\u65e0\u54cd\u5e94 \u00b7 \u540d\u79f0\u6a21\u5f0f\u672a\u4fdd\u5b58"

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingNoticeKey:Ljava/lang/String;

    goto :goto_1

    .line 3705
    :cond_0
    invoke-direct {p0, p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyReply(Landroid/os/Bundle;)V

    .line 3706
    iget-object p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->naming:Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->getMode()Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    move-result-object p2

    if-eq p2, p1, :cond_1

    move v1, v0

    :cond_1
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingNoticeFailed:Z

    if-eqz v1, :cond_2

    .line 3707
    const-string p1, "\u540d\u79f0\u6a21\u5f0f\u672a\u4fdd\u5b58"

    goto :goto_0

    :cond_2
    const-string p1, ""

    :goto_0
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingNoticeKey:Ljava/lang/String;

    .line 3709
    :goto_1
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyState()V

    const-wide/16 p1, 0x3e8

    .line 3710
    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->schedulePoll(J)V

    return-void
.end method

.method private synthetic lambda$onNamingSave$47(Landroid/os/Bundle;)V
    .locals 2

    .line 3739
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    if-nez p1, :cond_0

    const/4 p1, 0x1

    .line 3741
    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingNoticeFailed:Z

    .line 3742
    const-string p1, "\u7ba1\u7406\u5e94\u7528\u65e0\u54cd\u5e94 \u00b7 \u81ea\u5b9a\u4e49\u540d\u79f0\u672a\u4fdd\u5b58"

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingNoticeKey:Ljava/lang/String;

    goto :goto_0

    .line 3744
    :cond_0
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyReply(Landroid/os/Bundle;)V

    .line 3745
    const-string p1, "\u81ea\u5b9a\u4e49\u540d\u79f0\u5df2\u4fdd\u5b58 \u00b7 \u5f53\u524d\u724c\u684c\u7acb\u5373\u751f\u6548"

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingNoticeKey:Ljava/lang/String;

    .line 3746
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingNoticeFailed:Z

    .line 3748
    :goto_0
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyState()V

    const-wide/16 v0, 0x3e8

    .line 3749
    invoke-direct {p0, v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->schedulePoll(J)V

    return-void
.end method

.method private synthetic lambda$onPanelToggle$45(ZLandroid/os/Bundle;)V
    .locals 2

    .line 3658
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->actionBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const/4 v0, 0x1

    if-nez p2, :cond_0

    .line 3660
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->noticeFailed:Z

    .line 3661
    const-string p1, "\u7ba1\u7406\u5e94\u7528\u65e0\u54cd\u5e94 \u00b7 \u9762\u677f\u8bbe\u7f6e\u53ef\u80fd\u672a\u4fdd\u5b58"

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setNotice(Ljava/lang/String;)V

    goto :goto_2

    .line 3663
    :cond_0
    invoke-direct {p0, p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyReply(Landroid/os/Bundle;)V

    .line 3664
    iget-boolean p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->recommendationPanel:Z

    if-eq p2, p1, :cond_1

    move v1, v0

    :cond_1
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->noticeFailed:Z

    if-eq p2, p1, :cond_3

    .line 3666
    iget-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->recommendationPanel:Z

    if-eqz p1, :cond_2

    const-string p1, "\u5f00"

    goto :goto_0

    :cond_2
    const-string p1, "\u5173"

    :goto_0
    const-string p2, "\u9762\u677f\u8bbe\u7f6e\u672a\u4fdd\u5b58 \u00b7 \u5f53\u524d"

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_3
    if-eqz p1, :cond_4

    .line 3667
    const-string p1, "\u63a8\u8350\u4e0e\u756a\u70b9\u9762\u677f\u5df2\u5f00\u542f"

    goto :goto_1

    :cond_4
    const-string p1, "\u63a8\u8350\u4e0e\u756a\u70b9\u9762\u677f\u5df2\u5173\u95ed \u00b7 \u5176\u4ed6\u529f\u80fd\u672a\u53d8"

    .line 3665
    :goto_1
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setNotice(Ljava/lang/String;)V

    .line 3669
    :goto_2
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyState()V

    const-wide/16 p1, 0x3e8

    .line 3670
    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->schedulePoll(J)V

    return-void
.end method

.method private synthetic lambda$onRematchToggle$44(ZLandroid/os/Bundle;)V
    .locals 2

    .line 3626
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->actionBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const/4 v0, 0x1

    if-nez p2, :cond_0

    .line 3628
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->noticeFailed:Z

    .line 3629
    const-string p1, "\u7ba1\u7406\u5e94\u7528\u65e0\u54cd\u5e94 \u00b7 \u8bbe\u7f6e\u53ef\u80fd\u672a\u4fdd\u5b58"

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setNotice(Ljava/lang/String;)V

    goto :goto_2

    .line 3631
    :cond_0
    invoke-direct {p0, p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyReply(Landroid/os/Bundle;)V

    .line 3634
    iget-boolean p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematch:Z

    if-eq p2, p1, :cond_1

    move v1, v0

    :cond_1
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->noticeFailed:Z

    if-eq p2, p1, :cond_3

    .line 3635
    iget-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematch:Z

    if-eqz p1, :cond_2

    const-string p1, "\u5f00"

    goto :goto_0

    :cond_2
    const-string p1, "\u5173"

    :goto_0
    const-string p2, "\u8bbe\u7f6e\u672a\u4fdd\u5b58 \u00b7 \u5f53\u524d"

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_3
    if-eqz p1, :cond_4

    .line 3636
    const-string p1, "\u6574\u573a\u540e\u7eed\u5c40\u5df2\u5f00\u542f"

    goto :goto_1

    :cond_4
    const-string p1, "\u6574\u573a\u540e\u7eed\u5c40\u5df2\u5173\u95ed \u00b7 \u65e0\u4eba\u503c\u5b88\u672a\u53d8"

    .line 3635
    :goto_1
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setNotice(Ljava/lang/String;)V

    .line 3638
    :goto_2
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyState()V

    const-wide/16 p1, 0x3e8

    .line 3639
    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->schedulePoll(J)V

    return-void
.end method

.method private synthetic lambda$onWindowResized$17()V
    .locals 1

    .line 1500
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1501
    :cond_0
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->positionDock()V

    .line 1502
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyState()V

    :cond_1
    :goto_0
    return-void
.end method

.method private synthetic lambda$poll$49(JLandroid/os/Bundle;)V
    .locals 5

    .line 3835
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->pollBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 3836
    const-string v0, ""

    const/4 v2, 0x1

    if-eqz p3, :cond_2

    const-string v3, "state"

    invoke-virtual {p3, v3, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "unreachable"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    .line 3850
    :cond_0
    iget-boolean v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockSaving:Z

    if-nez v3, :cond_1

    iget-wide v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockRevision:J

    cmp-long p1, p1, v3

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    move v2, v1

    .line 3851
    :goto_0
    invoke-direct {p0, p3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyReplyState(Landroid/os/Bundle;)V

    .line 3852
    invoke-direct {p0, p3, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyTimedLockReply(Landroid/os/Bundle;Z)V

    .line 3853
    iget-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->starting:Z

    if-eqz p1, :cond_4

    iget-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->available:Z

    if-eqz p1, :cond_4

    iget-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->enabled:Z

    if-eqz p1, :cond_4

    .line 3854
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->starting:Z

    .line 3855
    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setNotice(Ljava/lang/String;)V

    .line 3856
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->noticeFailed:Z

    goto :goto_3

    .line 3837
    :cond_2
    :goto_1
    iput-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unreachable:Z

    if-eqz p3, :cond_3

    .line 3838
    const-string p1, "installed"

    invoke-virtual {p3, p1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_2

    :cond_3
    move v2, v1

    :goto_2
    iput-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->managerMissing:Z

    .line 3839
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->available:Z

    .line 3840
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->enabled:Z

    .line 3841
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->demo:Z

    .line 3842
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->remoteMessage:Ljava/lang/String;

    .line 3859
    :cond_4
    :goto_3
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyState()V

    return-void
.end method

.method private synthetic lambda$readDockPosition$5(FIIZ)V
    .locals 1

    .line 982
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dockChanged:Z

    if-nez v0, :cond_0

    .line 983
    iput p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->edgeAnchor:F

    .line 984
    iput p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->edgeSide:I

    .line 986
    :cond_0
    iget-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->opacityChanged:Z

    const/4 p2, 0x0

    if-nez p1, :cond_1

    invoke-direct {p0, p3, p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setBackgroundOpacity(IZ)V

    .line 989
    :cond_1
    invoke-direct {p0, p4, p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setHandleHidden(ZZ)V

    .line 990
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->positionDock()V

    return-void
.end method

.method private synthetic lambda$readDockPosition$6(Landroid/content/Context;)V
    .locals 8

    .line 974
    :try_start_0
    const-string v0, "majmax-game-drawer"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 975
    const-string v0, "anchor"

    const v2, 0x3eb33333    # 0.35f

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->anchor(F)F

    move-result v4

    .line 976
    const-string v0, "side"

    const/4 v2, 0x5

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v3, 0x3

    if-ne v0, v3, :cond_0

    move v5, v3

    goto :goto_0

    :cond_0
    move v5, v2

    .line 977
    :goto_0
    const-string v0, "opacity"

    const/16 v2, 0x64

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/16 v3, 0x19

    invoke-static {v0, v3, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->bounded(III)I

    move-result v6

    .line 980
    const-string v0, "hideHandle"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    .line 981
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->main:Landroid/os/Handler;

    new-instance v0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda50;

    move-object v2, v0

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda50;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;FIIZ)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private synthetic lambda$refreshHandleHidden$8(Z)V
    .locals 5

    .line 1081
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleHidden:Z

    if-ne p1, v0, :cond_0

    return-void

    .line 1082
    :cond_0
    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleHidden:Z

    .line 1083
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyHandleHidden(Z)V

    .line 1084
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    if-eqz p0, :cond_1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->setOn(ZZ)V

    .line 1086
    :cond_1
    :try_start_0
    const-string p0, "INFO"

    const-string v0, "hook.topcontrol"

    const-string v1, "HANDLE_HIDDEN_CHANGED"

    const-string v2, "hideHandle"

    if-eqz p1, :cond_2

    .line 1087
    const-string p1, "hidden"

    goto :goto_0

    :cond_2
    const-string p1, "visible"

    :goto_0
    const-string v3, "source"

    const-string v4, "mod_page"

    filled-new-array {v2, p1, v3, v4}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->fields([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 1086
    invoke-static {p0, v0, v1, p1}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->event(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private synthetic lambda$refreshHandleHidden$9(Landroid/content/Context;)V
    .locals 2

    .line 1074
    :try_start_0
    const-string v0, "majmax-game-drawer"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "hideHandle"

    .line 1075
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    .line 1079
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleHidden:Z

    if-ne p1, v0, :cond_0

    return-void

    .line 1080
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->main:Landroid/os/Handler;

    new-instance v1, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda46;

    invoke-direct {v1, p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda46;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :catch_0
    return-void
.end method

.method static synthetic lambda$saveBackgroundOpacity$11(Landroid/content/Context;I)V
    .locals 2

    .line 1114
    :try_start_0
    const-string v0, "majmax-game-drawer"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "opacity"

    .line 1115
    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private synthetic lambda$saveDelayRange$32(Landroid/os/Bundle;)V
    .locals 3

    const/4 v0, 0x0

    .line 2292
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delaySaving:Z

    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 2294
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayDirty:Z

    return-void

    .line 2297
    :cond_0
    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayDirty:Z

    if-nez v1, :cond_1

    .line 2298
    const-string v1, "minTenths"

    iget v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayMinTenths:I

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayMinTenths:I

    .line 2299
    const-string v1, "maxTenths"

    iget v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayMaxTenths:I

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayMaxTenths:I

    .line 2300
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayLoaded:Z

    .line 2301
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->updateDelayViews()V

    goto :goto_0

    .line 2303
    :cond_1
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->saveDelayRange()V

    :goto_0
    return-void
.end method

.method static synthetic lambda$saveDockPosition$10(Landroid/content/Context;FI)V
    .locals 2

    .line 1102
    :try_start_0
    const-string v0, "majmax-game-drawer"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "anchor"

    .line 1103
    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "side"

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method static synthetic lambda$saveHandleHidden$7(Landroid/content/Context;Z)V
    .locals 2

    .line 1009
    :try_start_0
    const-string v0, "majmax-game-drawer"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "hideHandle"

    .line 1010
    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private synthetic lambda$saveRandomnessLevel$29(Landroid/os/Bundle;)V
    .locals 4

    const/4 v0, 0x0

    .line 2202
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessSaving:Z

    const/4 v1, 0x1

    if-nez p1, :cond_0

    .line 2204
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessDirty:Z

    return-void

    .line 2207
    :cond_0
    iget-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessDirty:Z

    if-eqz v2, :cond_1

    .line 2208
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->saveRandomnessLevel()V

    return-void

    .line 2211
    :cond_1
    const-string v2, "level"

    iget v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessLevel:I

    invoke-virtual {p1, v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    const/16 v2, 0xa

    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessLevel:I

    .line 2212
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessLoaded:Z

    .line 2213
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->updateRandomnessView()V

    return-void
.end method

.method private synthetic lambda$saveTimedLock$26(ZIILandroid/os/Bundle;)V
    .locals 5

    const/4 v0, 0x0

    .line 1945
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockSaving:Z

    .line 1946
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->actionBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const/4 v1, 0x1

    if-eqz p4, :cond_4

    .line 1947
    const-string v2, "state"

    const-string v3, ""

    invoke-virtual {p4, v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "unreachable"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "timedLockEnabled"

    .line 1948
    invoke-virtual {p4, v2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 1952
    :cond_0
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockDraft:Z

    .line 1953
    invoke-direct {p0, p4}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyReply(Landroid/os/Bundle;)V

    .line 1954
    iget-boolean p4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockEnabled:Z

    if-ne p4, p1, :cond_1

    const-string p1, "error"

    iget-object p4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPhase:Ljava/lang/String;

    invoke-virtual {p1, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    iget p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockHours:I

    if-ne p1, p2, :cond_1

    iget p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockMinutes:I

    if-eq p1, p3, :cond_2

    :cond_1
    move v0, v1

    :cond_2
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockNoticeFailed:Z

    if-eqz v0, :cond_3

    .line 1956
    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockMessage:Ljava/lang/String;

    :cond_3
    iput-object v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockNotice:Ljava/lang/String;

    if-eqz v0, :cond_5

    .line 1957
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 1958
    const-string p1, "\u5b9a\u65f6\u8bbe\u7f6e\u672a\u751f\u6548\uff0c\u8bf7\u68c0\u67e5\u52a9\u624b\u72b6\u6001"

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockNotice:Ljava/lang/String;

    goto :goto_1

    .line 1949
    :cond_4
    :goto_0
    const-string p1, "\u7ba1\u7406\u5e94\u7528\u65e0\u54cd\u5e94 \u00b7 \u5b9a\u65f6\u8bbe\u7f6e\u53ef\u80fd\u672a\u4fdd\u5b58"

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockNotice:Ljava/lang/String;

    .line 1950
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockNoticeFailed:Z

    .line 1960
    :cond_5
    :goto_1
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPaintDirty:Z

    .line 1961
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyState()V

    const-wide/16 p1, 0x3e8

    .line 1962
    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->schedulePoll(J)V

    return-void
.end method

.method private synthetic lambda$stepButton$27(ILandroid/view/View;)V
    .locals 1

    .line 2164
    iget p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessLevel:I

    add-int/2addr p2, p1

    const/4 p1, 0x0

    const/16 v0, 0xa

    invoke-static {p2, p1, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->bounded(III)I

    move-result p1

    .line 2165
    iget p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessLevel:I

    if-ne p1, p2, :cond_0

    return-void

    .line 2166
    :cond_0
    iput p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessLevel:I

    const/4 p1, 0x1

    .line 2167
    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessDirty:Z

    .line 2168
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->updateRandomnessView()V

    .line 2169
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->restartIdleTimer()V

    .line 2170
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->saveRandomnessLevel()V

    return-void
.end method

.method static synthetic lambda$switchCard$39(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 2575
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private synthetic lambda$timedLockDurationRow$25(ZILandroid/view/View;)V
    .locals 0

    .line 1882
    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->adjustTimedLock(ZI)V

    return-void
.end method

.method private lang()Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;
    .locals 0

    .line 3387
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->uiLanguage:Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer$State;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer$State;->language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    return-object p0
.end method

.method private launchTrampoline(Ljava/lang/String;)Z
    .locals 4

    .line 3782
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->active:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/Activity;

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    .line 3783
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 3784
    :cond_0
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 3785
    const-string v2, "com.yefeng.majmax.hookprobe"

    const-string v3, "com.yefeng.majmax.hookprobe.GameTopControl$AssistLaunchActivity"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3786
    const-string v2, "majmax.assist.token"

    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 p1, 0x10000

    .line 3787
    invoke-virtual {v1, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 3789
    :try_start_0
    invoke-virtual {p0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    :catch_0
    :cond_1
    :goto_0
    return v0
.end method

.method private loadDelayRange()V
    .locals 7

    .line 2274
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayLoaded:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delaySaving:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2275
    :cond_0
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    new-instance v6, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda13;

    invoke-direct {v6, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda13;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    const-string v2, "delayGet"

    const-wide/16 v4, 0x1f40

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->call(Ljava/lang/String;Landroid/os/Bundle;JLjava/util/function/Consumer;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private loadRandomnessLevel()V
    .locals 7

    .line 2186
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessLoaded:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessSaving:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2187
    :cond_0
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    new-instance v6, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda10;

    invoke-direct {v6, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda10;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    const-string v2, "randomnessGet"

    const-wide/16 v4, 0x1f40

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->call(Ljava/lang/String;Landroid/os/Bundle;JLjava/util/function/Consumer;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private static managerInstalled(Landroid/content/Context;)Z
    .locals 2

    const/4 v0, 0x0

    .line 3999
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v1, "com.yefeng.majmax.hookprobe"

    invoke-virtual {p0, v1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    :catch_0
    return v0
.end method

.method private manualText()Ljava/lang/String;
    .locals 2

    .line 3292
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->starting:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 3293
    :cond_0
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unreachable:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->managerMissing:Z

    if-eqz v0, :cond_1

    const-string v0, "\u672a\u5b89\u88c5\u7ba1\u7406\u5e94\u7528 \u00b7 \u70b9\u51fb\u6253\u5f00"

    goto :goto_0

    :cond_1
    const-string v0, "\u7ba1\u7406\u5e94\u7528\u65e0\u54cd\u5e94 \u00b7 \u70b9\u51fb\u6253\u5f00"

    :goto_0
    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3294
    :cond_2
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->noticeFailed:Z

    if-eqz v0, :cond_3

    const-string v0, "\u70b9\u51fb\u6253\u5f00\u7ba1\u7406\u5e94\u7528"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    return-object v1
.end method

.method private modeText()Ljava/lang/String;
    .locals 3

    .line 3245
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->starting:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->available:Z

    if-nez v0, :cond_0

    const-string v0, "\u6b63\u5728\u542f\u52a8\u52a9\u624b\u670d\u52a1\u2026"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3246
    :cond_0
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->available:Z

    if-nez v0, :cond_1

    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->demo:Z

    if-eqz v1, :cond_1

    const-string v0, "\u6a21\u578b\u81ea\u68c0\u4e2d \u00b7 \u6682\u4e0d\u53ef\u5f00\u542f"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    if-nez v0, :cond_2

    .line 3247
    const-string v0, "\u52a9\u624b\u672a\u542f\u52a8"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3248
    :cond_2
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->remoteMessage:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, ""

    goto :goto_0

    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->remoteMessageText()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x10

    invoke-static {v1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->clip(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3249
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->enabled:Z

    if-eqz v2, :cond_4

    const-string v2, "\u65e0\u4eba\u503c\u5b88\u5df2\u5f00\u542f"

    goto :goto_1

    :cond_4
    const-string v2, "\u52a9\u624b\u5df2\u5c31\u7eea \u00b7 \u65e0\u4eba\u503c\u5b88\u5173\u95ed"

    :goto_1
    invoke-direct {p0, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private namingEditorRow(Landroid/app/Activity;I)Landroid/widget/LinearLayout;
    .locals 10

    .line 2473
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 2474
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 2475
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const v2, -0x323a26

    const/high16 v3, 0x41500000    # 13.0f

    .line 2476
    invoke-static {p1, v3, v2, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->label(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v4, 0x41000000    # 8.0f

    .line 2478
    invoke-static {p1, v4}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v2, v1, v1, v5, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2479
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42600000    # 56.0f

    .line 2480
    invoke-static {p1, v6}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v7

    const/4 v8, -0x2

    invoke-direct {v5, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2479
    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2481
    new-instance v5, Landroid/widget/EditText;

    invoke-direct {v5, p1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 2482
    invoke-static {p1, v6}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setMinimumHeight(I)V

    .line 2483
    invoke-static {p1, v3}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->sp(Landroid/content/Context;F)F

    move-result v3

    invoke-virtual {v5, v3}, Landroid/widget/EditText;->setTextSize(F)V

    const v3, -0xc1108

    .line 2484
    invoke-virtual {v5, v3}, Landroid/widget/EditText;->setTextColor(I)V

    const/4 v3, 0x1

    .line 2485
    invoke-virtual {v5, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 2486
    invoke-virtual {v5, v3}, Landroid/widget/EditText;->setInputType(I)V

    .line 2487
    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->field(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v5, v3}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2488
    invoke-static {p1, v4}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v3

    const/high16 v6, 0x40800000    # 4.0f

    .line 2489
    invoke-static {p1, v6}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v7

    .line 2490
    invoke-static {p1, v4}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v9

    .line 2491
    invoke-static {p1, v6}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v6

    .line 2488
    invoke-virtual {v5, v3, v7, v9, v6}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 2492
    const-string v3, "\u7559\u7a7a\u4fdd\u7559\u539f\u540d"

    invoke-direct {p0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 2493
    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingLabels:[Landroid/widget/TextView;

    aput-object v2, v3, p2

    .line 2494
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v2, v1, v8, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 2496
    invoke-static {p1, v4}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result p1

    iput p1, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2497
    invoke-virtual {v0, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2500
    new-instance p1, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda12;

    invoke-direct {p1, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda12;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    invoke-virtual {v5, p1}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 2503
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingInputs:[Landroid/widget/EditText;

    aput-object v5, p0, p2

    return-object v0
.end method

.method private namingNoteText()Ljava/lang/String;
    .locals 2

    .line 3130
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingNoticeKey:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingNoticeKey:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3131
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->naming:Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->getMode()Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    move-result-object v0

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->ABC:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    if-ne v0, v1, :cond_1

    const-string v0, "\u4e09\u4f4d\u5bf9\u624b\u663e\u793a\u9884\u8bbe\u6635\u79f0 \u00b7 \u5f53\u524d\u724c\u684c\u7acb\u5373\u751f\u6548"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3132
    :cond_1
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->naming:Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->getMode()Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    move-result-object v0

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->CUSTOM:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    if-ne v0, v1, :cond_2

    const-string v0, "\u7559\u7a7a\u7684\u4e00\u5e2d\u4fdd\u7559\u539f\u540d \u00b7 \u5f53\u524d\u724c\u684c\u7acb\u5373\u751f\u6548"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3133
    :cond_2
    const-string v0, "\u4fdd\u7559\u5bf9\u624b\u539f\u540d \u00b7 \u5f53\u524d\u724c\u684c\u7acb\u5373\u751f\u6548"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private namingOptionText(Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;)Ljava/lang/String;
    .locals 1

    .line 3111
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->ABC:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    if-ne p1, v0, :cond_0

    const-string p1, "\u9884\u8bbe\u6635\u79f0"

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3112
    :cond_0
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->CUSTOM:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    if-ne p1, v0, :cond_1

    const-string p1, "\u81ea\u5b9a\u4e49"

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3113
    :cond_1
    const-string p1, "\u6b63\u5e38"

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private namingSlotText(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 3118
    const-string p1, "\u5bf9\u5bb6"

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 3119
    const-string p1, "\u53f3\u5bb6"

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3120
    :cond_1
    const-string p1, "\u5de6\u5bb6"

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private namingStateText()Ljava/lang/String;
    .locals 2

    .line 3086
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->naming:Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->getMode()Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    move-result-object v0

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->ABC:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    if-ne v0, v1, :cond_0

    const-string v0, "\u9884\u8bbe\u6635\u79f0"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3087
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->naming:Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->getMode()Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    move-result-object v0

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->CUSTOM:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    if-ne v0, v1, :cond_1

    const-string v0, "\u81ea\u5b9a\u4e49"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3088
    :cond_1
    const-string v0, "\u6b63\u5e38\u663e\u793a"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private namingValueText()Ljava/lang/String;
    .locals 4

    .line 3097
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->naming:Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->getMode()Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    move-result-object v0

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->ABC:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    if-ne v0, v1, :cond_0

    const-string v0, "\u9884\u8bbe\u6635\u79f0"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3098
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->naming:Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->getMode()Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    move-result-object v0

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->CUSTOM:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    if-eq v0, v1, :cond_1

    const-string v0, "\u6b63\u5e38"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3099
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x3

    if-ge v1, v2, :cond_5

    .line 3101
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->naming:Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    invoke-virtual {v2, v1}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->nameAt(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 3102
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_1

    .line 3103
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_3

    const/16 v3, 0xb7

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 3104
    :cond_3
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 3106
    :cond_5
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-nez v1, :cond_6

    const-string v0, "\u81ea\u5b9a\u4e49"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    :cond_6
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0xc

    invoke-static {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->clip(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    :goto_2
    return-object p0
.end method

.method private noteMenuTouch(Landroid/view/MotionEvent;)V
    .locals 2

    .line 1381
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_3

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    const/4 v0, 0x5

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 1388
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lastTouchAt:J

    goto :goto_0

    .line 1391
    :cond_1
    iget p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->stage:I

    if-eqz p1, :cond_4

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->restartIdleTimer()V

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    .line 1395
    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->touching:Z

    .line 1396
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->restartIdleTimer()V

    goto :goto_0

    .line 1383
    :cond_3
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->touching:Z

    .line 1384
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lastTouchAt:J

    .line 1385
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->stopIdleTimer()V

    :cond_4
    :goto_0
    return-void
.end method

.method private noticeRefersToUnattended()Z
    .locals 2

    .line 3138
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->noticeKey:Ljava/lang/String;

    const-string v1, "\u65e0\u4eba\u503c\u5b88"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->noticeKey:Ljava/lang/String;

    const-string v1, "\u542f\u52a8"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->noticeKey:Ljava/lang/String;

    const-string v0, "\u7ba1\u7406\u5e94\u7528"

    .line 3139
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private onHandleHiddenToggle()V
    .locals 2

    .line 1814
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleHidden:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-direct {p0, v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setHandleHidden(ZZ)V

    .line 1815
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->restartIdleTimer()V

    return-void
.end method

.method private onHookModeConfirmed()V
    .locals 1

    .line 481
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->inGameEnabled:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 482
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->inGameEnabled:Z

    .line 483
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->active:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-eqz v0, :cond_1

    .line 484
    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->attach(Landroid/app/Activity;)V

    :cond_1
    return-void
.end method

.method private onNamingForceRefresh()V
    .locals 6

    .line 3683
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingForceRefreshSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    if-nez v0, :cond_0

    goto :goto_0

    .line 3684
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->naming:Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    iget-boolean v0, v0, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->forceRefreshForJava:Z

    xor-int/lit8 v0, v0, 0x1

    .line 3685
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingSettings;

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->active:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    new-instance v3, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->naming:Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    invoke-virtual {v4}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->getMode()Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    move-result-object v4

    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->naming:Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    iget-object v5, v5, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->namesForJava:Ljava/util/List;

    invoke-direct {v3, v4, v5, v0}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;-><init>(Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;Ljava/util/List;Z)V

    invoke-virtual {v1, v2, v3}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingSettings;->save(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;)Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    .line 3686
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingSettings;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->active:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingSettings;->read(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->toJson()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->decode(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    move-result-object v0

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->naming:Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    .line 3687
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->paintNaming()V

    :cond_1
    :goto_0
    return-void
.end method

.method private onNamingMode(Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;)V
    .locals 7

    .line 3691
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->naming:Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->getMode()Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    move-result-object v0

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 3692
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 3693
    const-string v0, ""

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingNoticeKey:Ljava/lang/String;

    const/4 v0, 0x0

    .line 3694
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingNoticeFailed:Z

    .line 3695
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyState()V

    .line 3696
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->restartIdleTimer()V

    .line 3697
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 3698
    const-string v0, "mode"

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->getWire()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 3699
    new-instance v6, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda48;

    invoke-direct {v6, p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda48;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;)V

    const-string v2, "namingSet"

    const-wide/16 v4, 0x1f40

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->call(Ljava/lang/String;Landroid/os/Bundle;JLjava/util/function/Consumer;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private onNamingSave()V
    .locals 13

    .line 3722
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingCard:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 3723
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingInputs:[Landroid/widget/EditText;

    array-length v0, v0

    new-array v1, v0, [Ljava/lang/String;

    .line 3724
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->naming:Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    invoke-virtual {v2}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->getMode()Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    move-result-object v2

    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->CUSTOM:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-ne v2, v3, :cond_1

    move v2, v4

    goto :goto_0

    :cond_1
    move v2, v5

    :goto_0
    move v3, v5

    .line 3725
    :goto_1
    const-string v6, ""

    if-ge v3, v0, :cond_4

    .line 3726
    iget-object v7, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingInputs:[Landroid/widget/EditText;

    aget-object v7, v7, v3

    if-nez v7, :cond_2

    goto :goto_2

    .line 3727
    :cond_2
    invoke-virtual {v7}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    :goto_2
    aput-object v6, v1, v3

    .line 3728
    iget-object v7, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->naming:Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    invoke-virtual {v7, v3}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->nameAt(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    move v2, v5

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_4
    if-eqz v2, :cond_5

    return-void

    .line 3731
    :cond_5
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 3732
    iput-object v6, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingNoticeKey:Ljava/lang/String;

    .line 3733
    iput-boolean v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingNoticeFailed:Z

    .line 3734
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyState()V

    .line 3735
    new-instance v9, Landroid/os/Bundle;

    invoke-direct {v9}, Landroid/os/Bundle;-><init>()V

    .line 3736
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->CUSTOM:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->getWire()Ljava/lang/String;

    move-result-object v0

    const-string v2, "mode"

    invoke-virtual {v9, v2, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 3737
    const-string v0, "names"

    invoke-virtual {v9, v0, v1}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 3738
    new-instance v12, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda27;

    invoke-direct {v12, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda27;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    const-string v8, "namingSet"

    const-wide/16 v10, 0x1f40

    move-object v7, p0

    invoke-direct/range {v7 .. v12}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->call(Ljava/lang/String;Landroid/os/Bundle;JLjava/util/function/Consumer;)V

    :cond_6
    :goto_3
    return-void
.end method

.method private onPanelToggle()V
    .locals 9

    .line 3650
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->actionBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 3651
    :cond_0
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->recommendationPanel:Z

    xor-int/lit8 v1, v0, 0x1

    if-nez v0, :cond_1

    .line 3652
    const-string v0, "\u6b63\u5728\u663e\u793a\u63a8\u8350\u4e0e\u756a\u70b9\u9762\u677f\u2026"

    goto :goto_0

    :cond_1
    const-string v0, "\u6b63\u5728\u9690\u85cf\u63a8\u8350\u4e0e\u756a\u70b9\u9762\u677f\u2026"

    :goto_0
    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setNotice(Ljava/lang/String;)V

    .line 3653
    iput-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->noticeFailed:Z

    .line 3654
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyState()V

    .line 3655
    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    .line 3656
    const-string v0, "enabled"

    invoke-virtual {v5, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 3657
    new-instance v8, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda38;

    invoke-direct {v8, p0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda38;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;Z)V

    const-string v4, "panelSet"

    const-wide/16 v6, 0x1f40

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->call(Ljava/lang/String;Landroid/os/Bundle;JLjava/util/function/Consumer;)V

    return-void
.end method

.method private onRematchToggle()V
    .locals 9

    .line 3618
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->actionBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 3619
    :cond_0
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematch:Z

    xor-int/lit8 v1, v0, 0x1

    if-nez v0, :cond_1

    .line 3620
    const-string v0, "\u6b63\u5728\u5f00\u542f\u6574\u573a\u540e\u7eed\u5c40\u2026"

    goto :goto_0

    :cond_1
    const-string v0, "\u6b63\u5728\u5173\u95ed\u6574\u573a\u540e\u7eed\u5c40\u2026"

    :goto_0
    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setNotice(Ljava/lang/String;)V

    .line 3621
    iput-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->noticeFailed:Z

    .line 3622
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyState()V

    .line 3623
    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    .line 3624
    const-string v0, "enabled"

    invoke-virtual {v5, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 3625
    new-instance v8, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda51;

    invoke-direct {v8, p0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda51;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;Z)V

    const-string v4, "rematchSet"

    const-wide/16 v6, 0x1f40

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->call(Ljava/lang/String;Landroid/os/Bundle;JLjava/util/function/Consumer;)V

    return-void
.end method

.method private onTimedLockToggle()V
    .locals 4

    .line 1916
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockLoaded:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockSaving:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->actionBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "executing"

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPhase:Ljava/lang/String;

    .line 1917
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1918
    :cond_0
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->restartIdleTimer()V

    .line 1919
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockEnabled:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1

    iget v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockHours:I

    iget v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockMinutes:I

    add-int/2addr v2, v3

    if-nez v2, :cond_1

    .line 1920
    const-string v0, "\u65f6\u957f\u5fc5\u987b\u5927\u4e8e 0 \u5206\u949f"

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockNotice:Ljava/lang/String;

    .line 1921
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockNoticeFailed:Z

    .line 1922
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPaintDirty:Z

    .line 1923
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->paintTimedLock()V

    return-void

    :cond_1
    xor-int/2addr v0, v1

    .line 1927
    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->saveTimedLock(Z)V

    :cond_2
    :goto_0
    return-void
.end method

.method private onToggle()V
    .locals 1

    .line 3562
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->starting:Z

    if-eqz v0, :cond_0

    return-void

    .line 3563
    :cond_0
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->enabled:Z

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->disable()V

    goto :goto_0

    .line 3564
    :cond_1
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->enable()V

    :goto_0
    return-void
.end method

.method private onWindowResized()V
    .locals 2

    .line 1498
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    if-nez v0, :cond_0

    return-void

    .line 1499
    :cond_0
    new-instance v1, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda35;

    invoke-direct {v1, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda35;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    invoke-virtual {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private openFromEdge(I)V
    .locals 2

    .line 1143
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->cancelDrawerMotion()V

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    move p1, v0

    goto :goto_0

    :cond_0
    const/4 p1, 0x5

    .line 1144
    :goto_0
    iput p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->edgeSide:I

    .line 1145
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->saveDockPosition()V

    .line 1146
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->openMenu()V

    .line 1147
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->chevron:Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;

    if-eqz p1, :cond_2

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->edgeSide:I

    if-ne v1, v0, :cond_1

    const/high16 v0, 0x43340000    # 180.0f

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p1, v0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->setRotation(F)V

    .line 1150
    :cond_2
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->refreshHandleHidden()V

    .line 1151
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->positionDock()V

    const/4 p1, 0x0

    const/4 v0, 0x0

    .line 1152
    invoke-direct {p0, p1, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->animateDrawer(ZLjava/lang/Runnable;)V

    return-void
.end method

.method private openManager()V
    .locals 3

    .line 3799
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->active:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-nez v0, :cond_0

    return-void

    .line 3801
    :cond_0
    invoke-virtual {v0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v2, "com.yefeng.majmax.hookprobe"

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    if-nez v1, :cond_1

    .line 3803
    const-string v0, "\u672a\u5b89\u88c5\u7ba1\u7406\u5e94\u7528"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setNotice(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 3804
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->noticeFailed:Z

    .line 3805
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->managerMissing:Z

    .line 3806
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyState()V

    return-void

    :cond_1
    const/high16 p0, 0x10000000

    .line 3809
    invoke-virtual {v1, p0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 3811
    :try_start_0
    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private openMenu()V
    .locals 2

    .line 1329
    iget v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->stage:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    return-void

    .line 1330
    :cond_0
    iput v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->stage:I

    const/4 v0, 0x0

    .line 1331
    iput v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->tab:I

    .line 1332
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->resetTransientMenuState()V

    .line 1333
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->restartIdleTimer()V

    .line 1334
    invoke-direct {p0, v0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setCollapsed(ZZ)V

    .line 1335
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyState()V

    const-wide/16 v0, 0x0

    .line 1336
    invoke-direct {p0, v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->schedulePoll(J)V

    return-void
.end method

.method private overlayErrorText()Ljava/lang/String;
    .locals 2

    .line 3261
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->display:Lcom/yefeng/majmax/hookprobe/GameDisplayGate;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->getMode()Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    move-result-object v0

    sget-object v1, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;->OVERLAY:Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    if-ne v0, v1, :cond_1

    .line 3262
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->displayError:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u7cfb\u7edf\u60ac\u6d6e\u7a97\u6a21\u5f0f"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u7cfb\u7edf\u60ac\u6d6e\u7a97\u4e0d\u53ef\u7528 \u00b7 "

    invoke-direct {p0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->displayError:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private paintActionRow(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 3540
    :cond_0
    invoke-direct {p0, p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 3541
    invoke-static {p1, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setDescription(Landroid/view/View;Ljava/lang/String;)V

    .line 3542
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p2

    if-lez p2, :cond_1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    instance-of v0, v0, Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 3543
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 3544
    invoke-static {p1, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    const/16 p0, 0x11

    .line 3545
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 p2, 0x2

    invoke-static {p1, p2, p0}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;ILjava/lang/Integer;)V

    :cond_1
    return-void
.end method

.method private paintActions()V
    .locals 5

    .line 3182
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->manualText()Ljava/lang/String;

    move-result-object v0

    .line 3183
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->manualRow:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_4

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    move v3, v2

    .line 3184
    :goto_0
    invoke-static {v1, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->show(Landroid/view/View;Z)V

    .line 3185
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->manualRow:Landroid/widget/LinearLayout;

    const-string v3, "\u6253\u5f00\u7ba1\u7406\u5e94\u7528"

    if-nez v0, :cond_1

    invoke-direct {p0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_1
    move-object v4, v0

    :goto_1
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 3186
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->manualRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-lez v1, :cond_4

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->manualRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    instance-of v1, v1, Landroid/widget/TextView;

    if-eqz v1, :cond_4

    .line 3187
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->manualRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-nez v0, :cond_2

    .line 3188
    invoke-direct {p0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_2
    invoke-static {v1, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 3189
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->noticeFailed:Z

    if-eqz v0, :cond_3

    const v0, -0x1fb7b8

    goto :goto_2

    :cond_3
    const v0, -0x173867

    :goto_2
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3193
    :cond_4
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->headerRow:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_6

    .line 3194
    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelCollapsed:Z

    if-eqz v1, :cond_5

    const-string v1, "\u5c55\u5f00\u96c0\u9b42\u52a9\u624b"

    goto :goto_3

    :cond_5
    const-string v1, "\u6536\u8d77\u9762\u677f"

    :goto_3
    invoke-direct {p0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 3193
    invoke-static {v0, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setDescription(Landroid/view/View;Ljava/lang/String;)V

    :cond_6
    return-void
.end method

.method private paintHeader()V
    .locals 3

    .line 2922
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->titleDot:Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelStateColor()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;->setColor(I)V

    .line 2923
    :cond_0
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statePillText()Ljava/lang/String;

    move-result-object v0

    .line 2924
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statePill:Landroid/widget/TextView;

    invoke-static {v1, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 2925
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statePill:Landroid/widget/TextView;

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    .line 2926
    iget-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->starting:Z

    if-nez v2, :cond_1

    iget-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->enabled:Z

    if-eqz v2, :cond_1

    move v2, v1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_2

    const v2, -0x87274e

    goto :goto_1

    :cond_2
    const v2, -0x495543

    .line 2927
    :goto_1
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2929
    :cond_3
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statePill:Landroid/widget/TextView;

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;I)V

    .line 2930
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->chevron:Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;

    if-eqz v0, :cond_5

    .line 2931
    iget v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->edgeSide:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_4

    const/high16 v1, 0x43340000    # 180.0f

    goto :goto_2

    :cond_4
    const/4 v1, 0x0

    :goto_2
    invoke-virtual {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->setRotation(F)V

    .line 2933
    :cond_5
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->headerRow:Landroid/widget/LinearLayout;

    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelCollapsed:Z

    if-eqz v1, :cond_6

    const-string v1, "\u5c55\u5f00\u96c0\u9b42\u52a9\u624b"

    goto :goto_3

    :cond_6
    const-string v1, "\u6536\u8d77\u9762\u677f"

    :goto_3
    invoke-direct {p0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setDescription(Landroid/view/View;Ljava/lang/String;)V

    return-void
.end method

.method private paintNaming()V
    .locals 13

    .line 3018
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingCard:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 3019
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingTitle:Landroid/widget/TextView;

    const-string v1, "\u5bf9\u624b\u540d\u79f0"

    invoke-direct {p0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 3020
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingTitle:Landroid/widget/TextView;

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;I)V

    .line 3021
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingState:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingStateText()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 3022
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingForceRefreshSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->naming:Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    iget-boolean v4, v4, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->forceRefreshForJava:Z

    invoke-virtual {v0, v4, v3}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->setOn(ZZ)V

    .line 3023
    :cond_1
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingState:Landroid/widget/TextView;

    const v4, -0x616c55

    const v5, -0x1fb7b8

    if-eqz v0, :cond_4

    .line 3024
    iget-boolean v6, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingNoticeFailed:Z

    if-eqz v6, :cond_2

    move v6, v5

    goto :goto_0

    .line 3025
    :cond_2
    iget-object v6, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v6

    if-eqz v6, :cond_3

    move v6, v4

    goto :goto_0

    :cond_3
    const v6, -0x173867

    .line 3024
    :goto_0
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3026
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingState:Landroid/widget/TextView;

    invoke-static {v0, v2}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;I)V

    .line 3028
    :cond_4
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingValue:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingValueText()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 3029
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingValue:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    invoke-static {v0, v2}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;I)V

    .line 3030
    :cond_5
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingChevron:Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;

    if-eqz v0, :cond_7

    iget-boolean v6, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingOpen:Z

    if-eqz v6, :cond_6

    const/high16 v6, 0x42b40000    # 90.0f

    goto :goto_1

    :cond_6
    const/4 v6, 0x0

    :goto_1
    invoke-virtual {v0, v6}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->setRotation(F)V

    :cond_7
    move v0, v3

    .line 3031
    :goto_2
    iget-object v6, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingOptions:[Landroid/widget/TextView;

    array-length v7, v6

    const/16 v8, 0x11

    if-ge v0, v7, :cond_d

    .line 3032
    aget-object v6, v6, v0

    if-nez v6, :cond_8

    goto :goto_5

    .line 3034
    :cond_8
    sget-object v7, Lcom/yefeng/majmax/hookprobe/GameTopControl;->NAMING_MODES:[Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    aget-object v9, v7, v0

    iget-object v10, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->naming:Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    invoke-virtual {v10}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->getMode()Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    move-result-object v10

    if-ne v9, v10, :cond_9

    move v9, v2

    goto :goto_3

    :cond_9
    move v9, v3

    .line 3035
    :goto_3
    aget-object v7, v7, v0

    invoke-direct {p0, v7}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingOptionText(Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;)Ljava/lang/String;

    move-result-object v7

    .line 3036
    invoke-static {v6, v7}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    if-eqz v9, :cond_a

    const v10, -0xcbd3d0

    goto :goto_4

    :cond_a
    const v10, -0x495543

    .line 3037
    :goto_4
    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setTextColor(I)V

    const v10, 0x7e010007

    .line 3040
    invoke-virtual {v6, v10}, Landroid/widget/TextView;->getTag(I)Ljava/lang/Object;

    move-result-object v11

    .line 3041
    instance-of v12, v11, Ljava/lang/Boolean;

    if-eqz v12, :cond_b

    check-cast v11, Ljava/lang/Boolean;

    invoke-virtual {v11}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v11

    if-eq v11, v9, :cond_c

    .line 3042
    :cond_b
    invoke-virtual {v6}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-static {v11, v9}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->cell(Landroid/content/Context;Z)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-static {v6, v11}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->pressable(Landroid/view/View;Landroid/graphics/drawable/GradientDrawable;)V

    .line 3043
    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    invoke-virtual {v6, v10, v9}, Landroid/widget/TextView;->setTag(ILjava/lang/Object;)V

    .line 3045
    :cond_c
    invoke-static {v6, v7}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setDescription(Landroid/view/View;Ljava/lang/String;)V

    .line 3046
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v6, v2, v7}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;ILjava/lang/Integer;)V

    :goto_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 3048
    :cond_d
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->naming:Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->getMode()Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    move-result-object v0

    sget-object v6, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->CUSTOM:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    if-ne v0, v6, :cond_e

    move v0, v2

    goto :goto_6

    :cond_e
    move v0, v3

    .line 3049
    :goto_6
    iget-object v6, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingEditor:Landroid/widget/LinearLayout;

    invoke-static {v6, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->show(Landroid/view/View;Z)V

    .line 3050
    iget-object v6, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingSave:Landroid/widget/TextView;

    invoke-static {v6, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->show(Landroid/view/View;Z)V

    .line 3051
    iget-object v6, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingSave:Landroid/widget/TextView;

    const-string v7, "\u4fdd\u5b58\u540d\u79f0"

    invoke-direct {p0, v7}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v6, v9}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 3052
    iget-object v6, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingSave:Landroid/widget/TextView;

    if-eqz v6, :cond_10

    .line 3053
    iget-object v9, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v9

    if-eqz v9, :cond_f

    goto :goto_7

    :cond_f
    const v4, -0xc1108

    :goto_7
    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3054
    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingSave:Landroid/widget/TextView;

    invoke-direct {p0, v7}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setDescription(Landroid/view/View;Ljava/lang/String;)V

    .line 3055
    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingSave:Landroid/widget/TextView;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v4, v2, v6}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;ILjava/lang/Integer;)V

    .line 3057
    :cond_10
    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingSettings:Landroid/widget/LinearLayout;

    iget-boolean v6, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingOpen:Z

    invoke-static {v4, v6}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->show(Landroid/view/View;Z)V

    .line 3058
    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingRow:Landroid/widget/LinearLayout;

    if-eqz v4, :cond_12

    .line 3061
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " \u00b7 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-boolean v7, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingOpen:Z

    if-eqz v7, :cond_11

    const-string v7, "\u6536\u8d77"

    goto :goto_8

    :cond_11
    const-string v7, "\u8bbe\u7f6e"

    :goto_8
    invoke-direct {p0, v7}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setDescription(Landroid/view/View;Ljava/lang/String;)V

    :cond_12
    if-eqz v0, :cond_17

    .line 3063
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingOpen:Z

    if-eqz v0, :cond_17

    .line 3064
    :goto_9
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingInputs:[Landroid/widget/EditText;

    array-length v0, v0

    if-ge v3, v0, :cond_17

    .line 3065
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingLabels:[Landroid/widget/TextView;

    aget-object v0, v0, v3

    .line 3066
    invoke-direct {p0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingSlotText(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    if-eqz v0, :cond_13

    .line 3067
    invoke-static {v0, v2}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;I)V

    .line 3068
    :cond_13
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingInputs:[Landroid/widget/EditText;

    aget-object v0, v0, v3

    if-nez v0, :cond_14

    goto :goto_a

    .line 3070
    :cond_14
    invoke-virtual {v0}, Landroid/widget/EditText;->hasFocus()Z

    move-result v4

    if-eqz v4, :cond_15

    goto :goto_a

    .line 3071
    :cond_15
    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->naming:Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    invoke-virtual {v4, v3}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->nameAt(I)Ljava/lang/String;

    move-result-object v4

    .line 3072
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_16

    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_16
    :goto_a
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 3075
    :cond_17
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingNote:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingNoteText()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 3076
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingNote:Landroid/widget/TextView;

    if-eqz v0, :cond_19

    .line 3077
    iget-boolean v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingNoticeFailed:Z

    if-eqz v3, :cond_18

    goto :goto_b

    :cond_18
    const v5, -0x505b44

    :goto_b
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3079
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingNote:Landroid/widget/TextView;

    invoke-static {v0, v2}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;I)V

    .line 3081
    :cond_19
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingCard:Landroid/widget/LinearLayout;

    invoke-direct {p0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setDescription(Landroid/view/View;Ljava/lang/String;)V

    return-void
.end method

.method private paintStatic()V
    .locals 5

    .line 3446
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->controlTab:Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->bound()Z

    move-result v0

    const/16 v1, 0x11

    .line 3448
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 3447
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->controlTab:Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    iget-object v0, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->label:Landroid/widget/TextView;

    const-string v3, "\u63a7\u5236"

    invoke-direct {p0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 3448
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->controlTab:Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    iget-object v0, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->label:Landroid/widget/TextView;

    invoke-static {v0, v2, v1}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;ILjava/lang/Integer;)V

    .line 3449
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->controlTab:Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    iget-object v0, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->shell:Landroid/widget/LinearLayout;

    invoke-direct {p0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setDescription(Landroid/view/View;Ljava/lang/String;)V

    .line 3451
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->tuningTab:Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->bound()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3452
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->tuningTab:Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    iget-object v0, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->label:Landroid/widget/TextView;

    const-string v3, "\u8c03\u8282"

    invoke-direct {p0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 3453
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->tuningTab:Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    iget-object v0, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->label:Landroid/widget/TextView;

    invoke-static {v0, v2, v1}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;ILjava/lang/Integer;)V

    .line 3454
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->tuningTab:Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    iget-object v0, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->shell:Landroid/widget/LinearLayout;

    invoke-direct {p0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setDescription(Landroid/view/View;Ljava/lang/String;)V

    .line 3456
    :cond_1
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusTab:Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->bound()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 3457
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusTab:Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    iget-object v0, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->label:Landroid/widget/TextView;

    const-string v3, "\u72b6\u6001"

    invoke-direct {p0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 3458
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusTab:Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    iget-object v0, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->label:Landroid/widget/TextView;

    invoke-static {v0, v2, v1}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;ILjava/lang/Integer;)V

    .line 3459
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusTab:Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    iget-object v0, v0, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->shell:Landroid/widget/LinearLayout;

    invoke-direct {p0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setDescription(Landroid/view/View;Ljava/lang/String;)V

    .line 3462
    :cond_2
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedCard:Landroid/widget/LinearLayout;

    const-string v1, "\u65e0\u4eba\u503c\u5b88"

    const-string v3, "\u52a9\u624b\u670d\u52a1\u81ea\u52a8\u5206\u6790\u5e76\u51fa\u724c"

    invoke-direct {p0, v0, v1, v3, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setStaticCard(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 3463
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchCard:Landroid/widget/LinearLayout;

    const-string v1, "\u81ea\u52a8\u7eed\u6253"

    const-string v3, "\u6574\u573a\u724c\u5c40\u7ed3\u675f\u540e\u81ea\u52a8\u7ee7\u7eed"

    const/4 v4, 0x0

    invoke-direct {p0, v0, v1, v3, v4}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setStaticCard(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 3464
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelCard:Landroid/widget/LinearLayout;

    const-string v1, "\u63a8\u8350\u4e0e\u756a\u70b9"

    const-string v3, "\u7a7f\u900f\u56fa\u5b9a\u9762\u677f\u4e0a\u7684\u63a8\u8350\u4e0e\u756a\u70b9"

    invoke-direct {p0, v0, v1, v3, v4}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setStaticCard(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 3466
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->title:Landroid/widget/TextView;

    const-string v1, "\u96c0\u9b42\u52a9\u624b"

    invoke-direct {p0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 3467
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->title:Landroid/widget/TextView;

    invoke-static {v0, v2}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;I)V

    .line 3468
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->headerRow:Landroid/widget/LinearLayout;

    const-string v1, "\u5c55\u5f00\u96c0\u9b42\u52a9\u624b"

    if-eqz v0, :cond_4

    .line 3469
    iget-boolean v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelCollapsed:Z

    if-eqz v3, :cond_3

    move-object v3, v1

    goto :goto_0

    :cond_3
    const-string v3, "\u6536\u8d77\u9762\u677f"

    :goto_0
    invoke-direct {p0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setDescription(Landroid/view/View;Ljava/lang/String;)V

    .line 3471
    :cond_4
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->chevron:Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;

    if-eqz v0, :cond_5

    const v3, -0x495543

    invoke-virtual {v0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->setColor(I)V

    .line 3472
    :cond_5
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingChevron:Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;

    if-eqz v0, :cond_6

    const v3, -0x616c55

    invoke-virtual {v0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->setColor(I)V

    .line 3473
    :cond_6
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->titleDot:Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;

    if-eqz v0, :cond_7

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelStateColor()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;->setColor(I)V

    .line 3477
    :cond_7
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->manualRow:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_8

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->manualText()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_9

    :cond_8
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->manualRow:Landroid/widget/LinearLayout;

    const-string v3, "\u6253\u5f00\u7ba1\u7406\u5e94\u7528"

    invoke-direct {p0, v0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->paintActionRow(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 3479
    :cond_9
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchDetail:Landroid/widget/TextView;

    const-string v3, "\u53ea\u8c03\u7528\u6e38\u620f\u7684\u201c\u4e0b\u4e00\u5c40\u201d\u539f\u6309\u94ae\uff0c\u4e0d\u4f2a\u9020\u8bf7\u6c42\uff1b\u672a\u5f00\u542f\u65f6\u4e0d\u6392\u961f"

    invoke-direct {p0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 3480
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchDetail:Landroid/widget/TextView;

    const/4 v3, 0x4

    invoke-static {v0, v3}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;I)V

    .line 3482
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleTab:Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;

    if-eqz v0, :cond_a

    invoke-direct {p0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setDescription(Landroid/view/View;Ljava/lang/String;)V

    .line 3484
    :cond_a
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedNote:Landroid/widget/TextView;

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;I)V

    .line 3485
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchNote:Landroid/widget/TextView;

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;I)V

    .line 3486
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelNote:Landroid/widget/TextView;

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;I)V

    .line 3487
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingNote:Landroid/widget/TextView;

    invoke-static {v0, v2}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;I)V

    .line 3488
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusMode:Landroid/widget/TextView;

    invoke-static {v0, v2}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;I)V

    .line 3489
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusService:Landroid/widget/TextView;

    invoke-static {v0, v2}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;I)V

    .line 3490
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusRematch:Landroid/widget/TextView;

    invoke-static {v0, v2}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;I)V

    .line 3491
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusPanel:Landroid/widget/TextView;

    invoke-static {v0, v2}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;I)V

    .line 3492
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusDetail:Landroid/widget/TextView;

    const/4 v1, 0x3

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;I)V

    .line 3493
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statePill:Landroid/widget/TextView;

    invoke-static {p0, v2}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;I)V

    return-void
.end method

.method private paintStatusPage()V
    .locals 4

    .line 3152
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusService:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 3153
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusDot:Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;

    if-eqz v0, :cond_3

    .line 3154
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelStateColor()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;->setColor(I)V

    .line 3155
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusDot:Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->runningNow()Z

    move-result v1

    if-nez v1, :cond_2

    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->starting:Z

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v1, 0x1

    :goto_1
    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->show(Landroid/view/View;Z)V

    .line 3157
    :cond_3
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusService:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->serviceValueText()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 3158
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusService:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    .line 3159
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->runningNow()Z

    move-result v1

    if-eqz v1, :cond_4

    const v1, -0x87274e

    goto :goto_2

    :cond_4
    const v1, -0xc1108

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3161
    :cond_5
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusMode:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedStateText()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 3162
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusMode:Landroid/widget/TextView;

    const v1, -0x173867

    const v2, -0x616c55

    if-eqz v0, :cond_7

    .line 3163
    iget-boolean v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->enabled:Z

    if-eqz v3, :cond_6

    move v3, v1

    goto :goto_3

    :cond_6
    move v3, v2

    :goto_3
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3165
    :cond_7
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusRematch:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchValueText()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 3166
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusRematch:Landroid/widget/TextView;

    if-eqz v0, :cond_9

    .line 3167
    iget-boolean v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematch:Z

    if-eqz v3, :cond_8

    move v3, v1

    goto :goto_4

    :cond_8
    move v3, v2

    :goto_4
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3169
    :cond_9
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusPanel:Landroid/widget/TextView;

    iget-boolean v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->recommendationPanel:Z

    if-eqz v3, :cond_a

    const-string v3, "\u5df2\u5f00\u542f"

    goto :goto_5

    :cond_a
    const-string v3, "\u5df2\u5173\u95ed"

    :goto_5
    invoke-direct {p0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 3170
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusPanel:Landroid/widget/TextView;

    if-eqz v0, :cond_c

    .line 3171
    iget-boolean v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->recommendationPanel:Z

    if-eqz v3, :cond_b

    goto :goto_6

    :cond_b
    move v1, v2

    :goto_6
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3174
    :cond_c
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusDetail:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->detailText()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 3175
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusDetail:Landroid/widget/TextView;

    if-eqz v0, :cond_e

    .line 3176
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->noticeFailed:Z

    if-eqz p0, :cond_d

    const p0, -0x1fb7b8

    goto :goto_7

    :cond_d
    const p0, -0x505b44

    :goto_7
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_e
    return-void
.end method

.method private paintSwitches()V
    .locals 12

    .line 2950
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    .line 2951
    iget-boolean v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->enabled:Z

    invoke-virtual {v0, v3, v2}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->setOn(ZZ)V

    .line 2952
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    iget-boolean v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->starting:Z

    if-nez v3, :cond_1

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->actionBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    move v3, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v3, v2

    :goto_1
    invoke-virtual {v0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->setBusy(Z)V

    .line 2954
    :cond_2
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedCard:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedState:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedStateText()Ljava/lang/String;

    move-result-object v4

    const v5, 0x7e010002

    invoke-static {v0, v5, v3, v4}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setCardText(Landroid/view/View;ILandroid/widget/TextView;Ljava/lang/String;)V

    .line 2955
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedNote:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedNoteText()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 2956
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedState:Landroid/widget/TextView;

    const v3, -0x616c55

    const v4, -0x173867

    if-eqz v0, :cond_6

    .line 2957
    iget-boolean v6, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->starting:Z

    if-nez v6, :cond_4

    iget-boolean v6, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->enabled:Z

    if-eqz v6, :cond_3

    goto :goto_2

    :cond_3
    move v6, v3

    goto :goto_3

    :cond_4
    :goto_2
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->runningNow()Z

    move-result v6

    if-eqz v6, :cond_5

    const v6, -0x87274e

    goto :goto_3

    :cond_5
    move v6, v4

    :goto_3
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2960
    :cond_6
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->noticeFailed:Z

    const v6, -0x1fb7b8

    const v7, -0x505b44

    if-eqz v0, :cond_7

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->noticeRefersToUnattended()Z

    move-result v0

    if-eqz v0, :cond_7

    move v0, v6

    goto :goto_4

    :cond_7
    move v0, v7

    .line 2962
    :goto_4
    iget-object v8, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedNote:Landroid/widget/TextView;

    if-eqz v8, :cond_8

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2963
    :cond_8
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedInfo:Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;

    if-eqz v0, :cond_9

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->show(Landroid/view/View;Z)V

    .line 2967
    :cond_9
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    if-eqz v0, :cond_b

    .line 2968
    iget-boolean v8, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematch:Z

    invoke-virtual {v0, v8, v2}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->setOn(ZZ)V

    .line 2969
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    iget-object v8, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->actionBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v8}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v8

    if-eqz v8, :cond_a

    iget-boolean v8, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->starting:Z

    if-nez v8, :cond_a

    move v8, v2

    goto :goto_5

    :cond_a
    move v8, v1

    :goto_5
    invoke-virtual {v0, v8}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->setBusy(Z)V

    .line 2971
    :cond_b
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchCard:Landroid/widget/LinearLayout;

    iget-object v8, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchState:Landroid/widget/TextView;

    iget-boolean v9, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematch:Z

    const-string v10, "\u5df2\u5f00\u542f"

    const-string v11, "\u5df2\u5173\u95ed"

    if-eqz v9, :cond_c

    invoke-direct {p0, v10}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    goto :goto_6

    :cond_c
    invoke-direct {p0, v11}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    :goto_6
    invoke-static {v0, v5, v8, v9}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setCardText(Landroid/view/View;ILandroid/widget/TextView;Ljava/lang/String;)V

    .line 2972
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchState:Landroid/widget/TextView;

    if-eqz v0, :cond_e

    .line 2973
    iget-boolean v8, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematch:Z

    if-eqz v8, :cond_d

    move v8, v4

    goto :goto_7

    :cond_d
    move v8, v3

    :goto_7
    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2975
    :cond_e
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchNote:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchNoteText()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 2976
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchNote:Landroid/widget/TextView;

    if-eqz v0, :cond_10

    .line 2977
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelNoticeFailed()Z

    move-result v8

    if-eqz v8, :cond_f

    move v8, v6

    goto :goto_8

    :cond_f
    move v8, v7

    :goto_8
    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2980
    :cond_10
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchInfo:Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;

    if-eqz v0, :cond_12

    .line 2981
    iget-boolean v8, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchDetailOpen:Z

    if-eqz v8, :cond_11

    move v8, v4

    goto :goto_9

    :cond_11
    const v8, -0x495543

    :goto_9
    invoke-virtual {v0, v8}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->setColor(I)V

    .line 2984
    :cond_12
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchDetail:Landroid/widget/TextView;

    if-eqz v0, :cond_13

    iget-boolean v8, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchDetailOpen:Z

    invoke-static {v0, v8}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->show(Landroid/view/View;Z)V

    .line 2989
    :cond_13
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    if-eqz v0, :cond_15

    .line 2990
    iget-boolean v8, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->recommendationPanel:Z

    invoke-virtual {v0, v8, v2}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->setOn(ZZ)V

    .line 2991
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    iget-object v8, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->actionBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v8}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v8

    if-eqz v8, :cond_14

    iget-boolean v8, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->starting:Z

    if-nez v8, :cond_14

    move v1, v2

    :cond_14
    invoke-virtual {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->setBusy(Z)V

    .line 2993
    :cond_15
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelCard:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelState:Landroid/widget/TextView;

    .line 2994
    iget-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->recommendationPanel:Z

    if-eqz v2, :cond_16

    invoke-direct {p0, v10}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_a

    :cond_16
    invoke-direct {p0, v11}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2993
    :goto_a
    invoke-static {v0, v5, v1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setCardText(Landroid/view/View;ILandroid/widget/TextView;Ljava/lang/String;)V

    .line 2995
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelState:Landroid/widget/TextView;

    if-eqz v0, :cond_18

    .line 2996
    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->recommendationPanel:Z

    if-eqz v1, :cond_17

    move v3, v4

    :cond_17
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2999
    :cond_18
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelNote:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelNoteText()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 3000
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelNote:Landroid/widget/TextView;

    if-eqz v0, :cond_1a

    .line 3001
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelNoticeFailed()Z

    move-result p0

    if-eqz p0, :cond_19

    goto :goto_b

    :cond_19
    move v6, v7

    :goto_b
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_1a
    return-void
.end method

.method private paintTab()V
    .locals 5

    .line 2862
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->controlTab:Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->tab:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->styleTab(Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;Z)V

    .line 2863
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->tuningTab:Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->tab:I

    const/4 v4, 0x2

    if-ne v1, v4, :cond_1

    move v1, v3

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->styleTab(Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;Z)V

    .line 2864
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusTab:Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->tab:I

    if-ne v1, v3, :cond_2

    move v1, v3

    goto :goto_2

    :cond_2
    move v1, v2

    :goto_2
    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->styleTab(Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;Z)V

    .line 2865
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->pageControl:Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->tab:I

    if-nez v1, :cond_3

    move v1, v3

    goto :goto_3

    :cond_3
    move v1, v2

    :goto_3
    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->show(Landroid/view/View;Z)V

    .line 2866
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->pageTuning:Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->tab:I

    if-ne v1, v4, :cond_4

    move v1, v3

    goto :goto_4

    :cond_4
    move v1, v2

    :goto_4
    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->show(Landroid/view/View;Z)V

    .line 2867
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->pageStatus:Landroid/widget/LinearLayout;

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->tab:I

    if-ne p0, v3, :cond_5

    move v2, v3

    :cond_5
    invoke-static {v0, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->show(Landroid/view/View;Z)V

    return-void
.end method

.method private paintTimedLock()V
    .locals 9

    .line 1996
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockCard:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_18

    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPaintDirty:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPaintedBusy:Z

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->actionBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1997
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eq v0, v1, :cond_18

    :cond_0
    const/4 v0, 0x0

    .line 1998
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPaintDirty:Z

    .line 1999
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->actionBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPaintedBusy:Z

    .line 2000
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockTitle:Landroid/widget/TextView;

    const-string v2, "\u5b9a\u65f6\u9000\u51fa"

    invoke-direct {p0, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 2001
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockState:Landroid/widget/TextView;

    iget-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockEnabled:Z

    if-eqz v2, :cond_1

    const-string v2, "\u5df2\u5f00\u542f"

    goto :goto_0

    :cond_1
    const-string v2, "\u5df2\u5173\u95ed"

    :goto_0
    invoke-direct {p0, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 2002
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockState:Landroid/widget/TextView;

    .line 2003
    iget-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockEnabled:Z

    if-eqz v2, :cond_2

    const v2, -0x173867

    goto :goto_1

    :cond_2
    const v2, -0x616c55

    .line 2002
    :goto_1
    invoke-static {v1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockColor(Landroid/widget/TextView;I)V

    .line 2004
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockSummary:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockHours:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u5c0f\u65f6 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockMinutes:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u5206\u949f\u540e\u6267\u884c"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2005
    invoke-direct {p0, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2004
    invoke-static {v1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 2006
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockHoursValue:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockHours:I

    invoke-static {v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->twoDigits(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\u5c0f\u65f6"

    invoke-direct {p0, v4}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 2007
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockMinutesValue:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockMinutes:I

    invoke-static {v4}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->twoDigits(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\u5206\u949f"

    invoke-direct {p0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 2008
    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockLoaded:Z

    const-string v2, "executing"

    const/4 v3, 0x1

    if-eqz v1, :cond_3

    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockEnabled:Z

    if-nez v1, :cond_3

    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockSaving:Z

    if-nez v1, :cond_3

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->actionBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 2009
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPhase:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    move v1, v3

    goto :goto_2

    :cond_3
    move v1, v0

    :goto_2
    move v4, v0

    .line 2010
    :goto_3
    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockSteps:[Landroid/widget/TextView;

    array-length v6, v5

    if-ge v4, v6, :cond_c

    .line 2011
    aget-object v5, v5, v4

    if-nez v5, :cond_4

    goto :goto_9

    :cond_4
    const/4 v6, 0x2

    if-ge v4, v6, :cond_5

    .line 2013
    iget v7, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockHours:I

    goto :goto_4

    :cond_5
    iget v7, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockMinutes:I

    :goto_4
    if-eqz v1, :cond_8

    .line 2014
    rem-int/lit8 v8, v4, 0x2

    if-nez v8, :cond_6

    if-lez v7, :cond_8

    goto :goto_6

    :cond_6
    if-ge v4, v6, :cond_7

    const/16 v6, 0x63

    goto :goto_5

    :cond_7
    const/16 v6, 0x3b

    :goto_5
    if-ge v7, v6, :cond_8

    :goto_6
    move v6, v3

    goto :goto_7

    :cond_8
    move v6, v0

    .line 2015
    :goto_7
    invoke-virtual {v5}, Landroid/widget/TextView;->isEnabled()Z

    move-result v7

    if-eq v7, v6, :cond_9

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setEnabled(Z)V

    :cond_9
    if-eqz v6, :cond_a

    const/high16 v6, 0x3f800000    # 1.0f

    goto :goto_8

    :cond_a
    const v6, 0x3ecccccd    # 0.4f

    .line 2017
    :goto_8
    invoke-virtual {v5}, Landroid/widget/TextView;->getAlpha()F

    move-result v7

    cmpl-float v7, v7, v6

    if-eqz v7, :cond_b

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setAlpha(F)V

    :cond_b
    :goto_9
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 2019
    :cond_c
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    if-eqz v1, :cond_f

    .line 2020
    iget-boolean v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockEnabled:Z

    invoke-virtual {v1, v4, v3}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->setOn(ZZ)V

    .line 2021
    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockLoaded:Z

    if-eqz v1, :cond_d

    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockSaving:Z

    if-nez v1, :cond_d

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->actionBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_d

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPhase:Ljava/lang/String;

    .line 2022
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    move v0, v3

    .line 2023
    :cond_d
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    xor-int/lit8 v3, v0, 0x1

    invoke-virtual {v1, v3}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->setBusy(Z)V

    .line 2024
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->isEnabled()Z

    move-result v1

    if-eq v1, v0, :cond_e

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    invoke-virtual {v1, v0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->setEnabled(Z)V

    .line 2025
    :cond_e
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    const-string v1, "\u5b9a\u65f6\u9000\u51fa\u5f00\u5173"

    invoke-direct {p0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setDescription(Landroid/view/View;Ljava/lang/String;)V

    .line 2027
    :cond_f
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockNotice:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v1, "error"

    if-nez v0, :cond_10

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockNotice:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 2029
    :cond_10
    const-string v0, "waiting"

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPhase:Ljava/lang/String;

    .line 2028
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPhase:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    const-string v0, "done"

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPhase:Ljava/lang/String;

    .line 2029
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPhase:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_b

    .line 2030
    :cond_11
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockEnabled:Z

    if-eqz v0, :cond_12

    const-string v0, "\u5148\u5173\u95ed\u5b9a\u65f6\u9000\u51fa\uff0c\u518d\u4fee\u6539\u65f6\u957f"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 2031
    :cond_12
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockLoaded:Z

    if-nez v0, :cond_13

    const-string v0, "\u6b63\u5728\u8bfb\u53d6\u5b9a\u65f6\u8bbe\u7f6e\u2026"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 2032
    :cond_13
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockMessage:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_14

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockMessage:Ljava/lang/String;

    goto :goto_a

    :cond_14
    const-string v0, "\u65e0\u9700\u989d\u5916\u6743\u9650"

    :goto_a
    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 2029
    :cond_15
    :goto_b
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockStatusText()Ljava/lang/String;

    move-result-object v0

    .line 2033
    :goto_c
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockNote:Landroid/widget/TextView;

    invoke-static {v2, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 2034
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockNote:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPhase:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockNoticeFailed:Z

    if-eqz v1, :cond_16

    goto :goto_d

    :cond_16
    const v1, -0x505b44

    goto :goto_e

    :cond_17
    :goto_d
    const v1, -0x1fb7b8

    :goto_e
    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockColor(Landroid/widget/TextView;I)V

    .line 2037
    :cond_18
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->paintTimedLockStatus()V

    return-void
.end method

.method private paintTimedLockStatus()V
    .locals 3

    .line 2050
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusTimedLock:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 2051
    :cond_0
    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockNoticeFailed:Z

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockEnabled:Z

    if-nez v1, :cond_1

    .line 2052
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockNotice:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockStatusText()Ljava/lang/String;

    move-result-object v1

    .line 2051
    :goto_0
    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 2053
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusTimedLock:Landroid/widget/TextView;

    const-string v1, "error"

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPhase:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockNoticeFailed:Z

    if-eqz v1, :cond_2

    goto :goto_1

    .line 2054
    :cond_2
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockEnabled:Z

    if-eqz p0, :cond_3

    const p0, -0x173867

    goto :goto_2

    :cond_3
    const p0, -0x616c55

    goto :goto_2

    :cond_4
    :goto_1
    const p0, -0x1fb7b8

    .line 2053
    :goto_2
    invoke-static {v0, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockColor(Landroid/widget/TextView;I)V

    return-void
.end method

.method private panelNoteText()Ljava/lang/String;
    .locals 1

    .line 3227
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelNoticeFailed()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->notice:Ljava/lang/String;

    return-object p0

    .line 3228
    :cond_0
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->recommendationPanel:Z

    if-eqz v0, :cond_1

    const-string v0, "\u56fa\u5b9a\u9762\u677f\u663e\u793a\u5efa\u8bae\u724c\u4e0e\u756a\u70b9"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3229
    :cond_1
    const-string v0, "\u5df2\u9690\u85cf\u5efa\u8bae\u724c\u4e0e\u756a\u70b9"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private panelNoticeFailed()Z
    .locals 1

    .line 3144
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->noticeFailed:Z

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->noticeKey:Ljava/lang/String;

    const-string v0, "\u9762\u677f"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private panelStateColor()I
    .locals 2

    .line 2897
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->starting:Z

    const v1, -0x173867

    if-eqz v0, :cond_0

    return v1

    .line 2898
    :cond_0
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->enabled:Z

    if-eqz v0, :cond_1

    const p0, -0x87274e

    return p0

    .line 2899
    :cond_1
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->available:Z

    if-eqz v0, :cond_2

    return v1

    .line 2900
    :cond_2
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->demo:Z

    if-eqz v0, :cond_3

    return v1

    .line 2901
    :cond_3
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unreachable:Z

    if-eqz p0, :cond_4

    const p0, -0x1fb7b8

    return p0

    :cond_4
    const p0, -0x616c55

    return p0
.end method

.method private poll()V
    .locals 8

    .line 3825
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->active:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 3826
    :cond_0
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->starting:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->startingAt:J

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x4e20

    cmp-long v0, v3, v5

    if-lez v0, :cond_1

    .line 3827
    iput-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->starting:Z

    .line 3828
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->noticeFailed:Z

    .line 3829
    const-string v0, "\u542f\u52a8\u8d85\u65f6 \u00b7 \u70b9\u51fb\u91cd\u8bd5"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setNotice(Ljava/lang/String;)V

    .line 3830
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyState()V

    .line 3832
    :cond_1
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->actionBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->pollBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 3833
    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockRevision:J

    .line 3834
    new-instance v4, Landroid/os/Bundle;

    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    new-instance v7, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda36;

    invoke-direct {v7, p0, v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda36;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;J)V

    const-string v3, "autoStatus"

    const-wide/16 v5, 0x1f40

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->call(Ljava/lang/String;Landroid/os/Bundle;JLjava/util/function/Consumer;)V

    .line 3862
    :cond_2
    iget v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->stage:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_4

    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->starting:Z

    if-eqz v0, :cond_3

    goto :goto_0

    :cond_3
    const-wide/16 v0, 0xbb8

    goto :goto_1

    :cond_4
    :goto_0
    const-wide/16 v0, 0x3e8

    :goto_1
    invoke-direct {p0, v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->schedulePoll(J)V

    .line 3863
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->starting:Z

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->actionBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 3867
    :cond_5
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->deferCollapse()V

    :cond_6
    :goto_2
    return-void
.end method

.method private positionDock()V
    .locals 14

    .line 879
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    if-eqz v0, :cond_5

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelParams:Landroid/widget/FrameLayout$LayoutParams;

    if-nez v1, :cond_0

    goto/16 :goto_3

    .line 880
    :cond_0
    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 881
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->edgeBounds()Landroid/graphics/Rect;

    move-result-object v1

    .line 882
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dockBounds()Landroid/graphics/Rect;

    move-result-object v2

    .line 883
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v3

    const/16 v4, 0x50

    invoke-static {v0, v4}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 884
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v4

    const/16 v5, 0x30

    invoke-static {v0, v5}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 885
    iget v5, v1, Landroid/graphics/Rect;->top:I

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v6

    sub-int/2addr v6, v3

    const/4 v11, 0x0

    invoke-static {v11, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    int-to-float v6, v6

    iget v7, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->edgeAnchor:F

    mul-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    add-int/2addr v5, v6

    .line 886
    iget-boolean v6, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->gripDragging:Z

    const/4 v12, 0x3

    if-eqz v6, :cond_1

    iget v6, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->gripDragX:I

    iget v7, v1, Landroid/graphics/Rect;->left:I

    iget v8, v1, Landroid/graphics/Rect;->right:I

    sub-int/2addr v8, v4

    invoke-static {v6, v7, v8}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->bounded(III)I

    move-result v6

    :goto_0
    move v13, v6

    goto :goto_1

    .line 887
    :cond_1
    iget v6, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->edgeSide:I

    if-ne v6, v12, :cond_2

    iget v6, v1, Landroid/graphics/Rect;->left:I

    goto :goto_0

    :cond_2
    iget v6, v1, Landroid/graphics/Rect;->right:I

    sub-int/2addr v6, v4

    goto :goto_0

    .line 889
    :goto_1
    invoke-direct {p0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->gripCornerZones(Landroid/graphics/Rect;)[Landroid/graphics/Rect;

    move-result-object v6

    .line 888
    invoke-static {v13, v4, v3, v1, v6}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->safeGripBoundsForCorners(IIILandroid/graphics/Rect;[Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object v10

    .line 890
    iget v1, v10, Landroid/graphics/Rect;->top:I

    iget v6, v10, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v6, v3

    invoke-static {v5, v1, v6}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->bounded(III)I

    move-result v7

    move-object v5, p0

    move v6, v13

    move v8, v4

    move v9, v3

    .line 891
    invoke-direct/range {v5 .. v10}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->avoidCamera(IIIILandroid/graphics/Rect;)I

    move-result v1

    .line 892
    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleTab:Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;

    iget v6, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->edgeSide:I

    const/4 v7, 0x1

    if-ne v6, v12, :cond_3

    move v11, v7

    :cond_3
    invoke-virtual {v5, v11}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->setLeftEdge(Z)V

    .line 893
    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleTab:Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;

    invoke-static {v5, v4, v3, v13, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dockView(Landroid/view/View;IIII)V

    const/16 v1, 0x8

    .line 895
    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v3

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    div-int/lit8 v3, v3, 0x4

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 896
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v3

    mul-int/lit8 v4, v1, 0x2

    sub-int/2addr v3, v4

    invoke-static {v7, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->panelWidth(Landroid/content/Context;I)I

    move-result v0

    .line 897
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v3

    sub-int/2addr v3, v4

    invoke-static {v7, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 898
    iget v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->edgeSide:I

    if-ne v4, v12, :cond_4

    iget v4, v2, Landroid/graphics/Rect;->left:I

    add-int/2addr v4, v1

    goto :goto_2

    :cond_4
    iget v4, v2, Landroid/graphics/Rect;->right:I

    sub-int/2addr v4, v1

    sub-int/2addr v4, v0

    .line 901
    :goto_2
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    add-int/2addr v2, v1

    invoke-static {p0, v0, v3, v4, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dockView(Landroid/view/View;IIII)V

    :cond_5
    :goto_3
    return-void
.end method

.method private readDockPosition(Landroid/content/Context;)V
    .locals 2

    .line 970
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dockReadRequested:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 971
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dockReadRequested:Z

    .line 972
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dockPreferences:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda37;

    invoke-direct {v1, p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda37;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/content/Context;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private rebuildStage()V
    .locals 6

    .line 3309
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->active:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 3310
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->decor:Landroid/view/View;

    .line 3311
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    if-eqz v2, :cond_2

    if-eqz v0, :cond_2

    instance-of v3, v1, Landroid/view/ViewGroup;

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelParams:Landroid/widget/FrameLayout$LayoutParams;

    if-nez v3, :cond_0

    goto/16 :goto_0

    .line 3312
    :cond_0
    check-cast v1, Landroid/view/ViewGroup;

    .line 3313
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v2

    if-gez v2, :cond_1

    return-void

    .line 3314
    :cond_1
    iget v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->stage:I

    .line 3315
    iget v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->tab:I

    .line 3316
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->cancelDrawerMotion()V

    .line 3317
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->cancelPageMotion()V

    const/4 v4, 0x0

    .line 3318
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessButtons:Landroid/widget/LinearLayout;

    .line 3319
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessValue:Landroid/widget/TextView;

    const/4 v5, 0x0

    .line 3320
    iput-boolean v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessLoaded:Z

    .line 3321
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayRangeTrack:Lcom/yefeng/majmax/hookprobe/manager/RangeTrackView;

    .line 3322
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayRangeValue:Landroid/widget/TextView;

    .line 3323
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayMaxValue:Landroid/widget/TextView;

    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayMinValue:Landroid/widget/TextView;

    .line 3324
    iput-boolean v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayLoaded:Z

    .line 3327
    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    invoke-virtual {v1, v5}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 3328
    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleTab:Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;

    invoke-static {v5}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->removeGrip(Landroid/view/View;)V

    .line 3329
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    .line 3330
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleTab:Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;

    .line 3331
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->menu:Landroid/widget/LinearLayout;

    .line 3332
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->headerRow:Landroid/widget/LinearLayout;

    .line 3333
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->body:Landroid/widget/LinearLayout;

    .line 3334
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->band:Landroid/widget/ScrollView;

    .line 3335
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->pages:Landroid/widget/FrameLayout;

    .line 3336
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->title:Landroid/widget/TextView;

    .line 3337
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->titleDot:Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;

    .line 3338
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statePill:Landroid/widget/TextView;

    .line 3339
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->chevron:Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;

    .line 3340
    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->controlTab:Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    invoke-virtual {v5}, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->unbind()V

    .line 3341
    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusTab:Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    invoke-virtual {v5}, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->unbind()V

    .line 3342
    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->tuningTab:Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;

    invoke-virtual {v5}, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->unbind()V

    .line 3343
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->pageTuning:Landroid/widget/LinearLayout;

    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->pageStatus:Landroid/widget/LinearLayout;

    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->pageControl:Landroid/widget/LinearLayout;

    .line 3344
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->opacitySlider:Landroid/widget/SeekBar;

    .line 3345
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->opacityValue:Landroid/widget/TextView;

    .line 3346
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedCard:Landroid/widget/LinearLayout;

    .line 3347
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedNote:Landroid/widget/TextView;

    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedState:Landroid/widget/TextView;

    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedTitle:Landroid/widget/TextView;

    .line 3348
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    .line 3349
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unattendedInfo:Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;

    .line 3350
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchCard:Landroid/widget/LinearLayout;

    .line 3351
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchNote:Landroid/widget/TextView;

    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchState:Landroid/widget/TextView;

    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchTitle:Landroid/widget/TextView;

    .line 3352
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    .line 3353
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchInfo:Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;

    .line 3354
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchDetail:Landroid/widget/TextView;

    .line 3355
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelCard:Landroid/widget/LinearLayout;

    .line 3356
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelNote:Landroid/widget/TextView;

    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelState:Landroid/widget/TextView;

    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelTitle:Landroid/widget/TextView;

    .line 3357
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    .line 3358
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->releaseNamingViews()V

    .line 3359
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->releaseTimedLockViews()V

    .line 3360
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusDot:Lcom/yefeng/majmax/hookprobe/GameTopUi$StatusDot;

    .line 3361
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusPanel:Landroid/widget/TextView;

    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusRematch:Landroid/widget/TextView;

    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusService:Landroid/widget/TextView;

    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusDetail:Landroid/widget/TextView;

    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusMode:Landroid/widget/TextView;

    .line 3362
    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->manualRow:Landroid/widget/LinearLayout;

    .line 3368
    :try_start_0
    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->build(Landroid/app/Activity;)Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    move-result-object v4

    iput-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    .line 3369
    invoke-direct {p0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->attachDrawerViews(Landroid/view/ViewGroup;)V

    .line 3370
    iput v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->stage:I

    .line 3371
    iput v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->tab:I

    .line 3372
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyState()V

    .line 3373
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->hooks:Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;

    if-nez v2, :cond_2

    .line 3374
    new-instance v2, Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;

    invoke-direct {v2, p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/app/Activity;)V

    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->hooks:Lcom/yefeng/majmax/hookprobe/GameTopControl$SizeWatcher;

    .line 3375
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 3378
    const-string v2, "REBUILD"

    invoke-direct {p0, v0, v2, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->recordSurfaceFailure(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 3379
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->detach()V

    :cond_2
    :goto_0
    return-void
.end method

.method private recordSurfaceFailure(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 9

    .line 586
    :try_start_0
    const-string p0, "ERROR"

    const-string v0, "hook.topcontrol"

    const-string v1, "error"

    .line 588
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "message"

    .line 589
    invoke-virtual {p3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "frame"

    .line 590
    invoke-static {p3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->topFrame(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "activities"

    if-nez p1, :cond_0

    .line 591
    const-string p1, "none"

    goto :goto_0

    .line 592
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    :goto_0
    move-object v8, p1

    filled-new-array/range {v1 .. v8}, [Ljava/lang/Object;

    move-result-object p1

    .line 587
    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->fields([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 586
    invoke-static {p0, v0, p2, p1}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->event(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private refreshHandleHidden()V
    .locals 3

    .line 1068
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;->getContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleTab:Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;

    if-eqz v0, :cond_1

    .line 1069
    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$HandleView;->getContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    return-void

    .line 1071
    :cond_2
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dockPreferences:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda52;

    invoke-direct {v2, p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda52;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;Landroid/content/Context;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static refreshSurfaceRegion(Landroid/view/View;)V
    .locals 1

    if-eqz p0, :cond_0

    .line 1193
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    .line 1194
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->requestTransparentRegion(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method private releaseNamingViews()V
    .locals 4

    const/4 v0, 0x0

    .line 688
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingCard:Landroid/widget/LinearLayout;

    .line 689
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingNote:Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingState:Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingTitle:Landroid/widget/TextView;

    .line 690
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingEditor:Landroid/widget/LinearLayout;

    .line 691
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingSave:Landroid/widget/TextView;

    const/4 v1, 0x0

    .line 692
    :goto_0
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingOptions:[Landroid/widget/TextView;

    array-length v3, v2

    if-ge v1, v3, :cond_0

    .line 693
    aput-object v0, v2, v1

    .line 694
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingInputs:[Landroid/widget/EditText;

    aput-object v0, v2, v1

    .line 695
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingLabels:[Landroid/widget/TextView;

    aput-object v0, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private releaseTimedLockViews()V
    .locals 4

    .line 701
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 702
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockTickScheduled:Z

    const/4 v1, 0x0

    .line 703
    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockCard:Landroid/widget/LinearLayout;

    .line 704
    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockSummary:Landroid/widget/TextView;

    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockNote:Landroid/widget/TextView;

    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockState:Landroid/widget/TextView;

    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockTitle:Landroid/widget/TextView;

    .line 705
    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusTimedLock:Landroid/widget/TextView;

    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockMinutesValue:Landroid/widget/TextView;

    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockHoursValue:Landroid/widget/TextView;

    .line 706
    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    .line 707
    :goto_0
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockSteps:[Landroid/widget/TextView;

    array-length v3, v2

    if-ge v0, v3, :cond_0

    aput-object v1, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 708
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPaintDirty:Z

    return-void
.end method

.method private rematchNoteText()Ljava/lang/String;
    .locals 2

    .line 3219
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->demo:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematch:Z

    if-eqz v0, :cond_0

    const-string v0, "\u81ea\u68c0\u4e2d\u4e0d\u751f\u6548"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3220
    :cond_0
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematch:Z

    if-eqz v0, :cond_1

    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchActive:Z

    if-nez v1, :cond_1

    const-string v0, "\u5f85\u6761\u4ef6\u6ee1\u8db3"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    if-eqz v0, :cond_2

    .line 3221
    const-string v0, "\u4ec5\u6309\u4e0b\u4e00\u5c40\u539f\u6309\u94ae"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3222
    :cond_2
    const-string v0, "\u724c\u5c40\u7ed3\u675f\u540e\u81ea\u52a8\u7ee7\u7eed"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private rematchValueText()Ljava/lang/String;
    .locals 3

    .line 3273
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematch:Z

    if-eqz v0, :cond_0

    const-string v0, "\u5f00"

    goto :goto_0

    :cond_0
    const-string v0, "\u5173"

    :goto_0
    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3275
    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->demo:Z

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematch:Z

    if-eqz v1, :cond_1

    const-string v1, "\u81ea\u68c0\u4e2d\u4e0d\u751f\u6548"

    invoke-direct {p0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 3276
    :cond_1
    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematch:Z

    if-eqz v1, :cond_2

    iget-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchActive:Z

    if-nez v2, :cond_2

    const-string v1, "\u5f85\u6761\u4ef6\u6ee1\u8db3"

    invoke-direct {p0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_2
    if-eqz v1, :cond_3

    .line 3277
    const-string v1, "\u4ec5\u6309\u4e0b\u4e00\u5c40\u539f\u6309\u94ae"

    invoke-direct {p0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 3278
    :cond_3
    const-string v1, "\u70b9\u6309\u5f00\u542f"

    invoke-direct {p0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 3279
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff08"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\uff09"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private remoteMessageText()Ljava/lang/String;
    .locals 1

    .line 3432
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lang()Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object v0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->remoteMessage:Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->t(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static removeGrip(Landroid/view/View;)V
    .locals 1

    if-eqz p0, :cond_0

    .line 755
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    .line 756
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method private removeOutsideObserver()V
    .locals 2

    .line 714
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->observedWindow:Landroid/view/Window;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object v0

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->tapCallback:Landroid/view/Window$Callback;

    if-ne v0, v1, :cond_0

    .line 715
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->observedWindow:Landroid/view/Window;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->savedCallback:Landroid/view/Window$Callback;

    invoke-virtual {v0, v1}, Landroid/view/Window;->setCallback(Landroid/view/Window$Callback;)V

    :cond_0
    const/4 v0, 0x0

    .line 716
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->observedWindow:Landroid/view/Window;

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->savedCallback:Landroid/view/Window$Callback;

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->tapCallback:Landroid/view/Window$Callback;

    return-void
.end method

.method private resetTransientMenuState()V
    .locals 1

    const/4 v0, 0x0

    .line 1344
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rematchDetailOpen:Z

    .line 1345
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->namingOpen:Z

    return-void
.end method

.method private resolveOutsideClick()V
    .locals 2

    .line 2793
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 2794
    invoke-virtual {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;->setClickable(Z)V

    .line 2795
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    invoke-virtual {p0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;->setFocusable(Z)V

    return-void
.end method

.method private restartIdleTimer()V
    .locals 3

    .line 1412
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->collapseTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1413
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lastTouchAt:J

    .line 1414
    iget v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->stage:I

    if-nez v0, :cond_0

    return-void

    .line 1417
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->actionBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->starting:Z

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->idleWindow()J

    move-result-wide v0

    goto :goto_1

    :cond_2
    :goto_0
    const-wide/16 v0, 0x7d0

    .line 1418
    :goto_1
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->main:Landroid/os/Handler;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->collapseTick:Ljava/lang/Runnable;

    invoke-virtual {v2, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static ripple(Landroid/view/View;Landroid/graphics/drawable/GradientDrawable;)V
    .locals 0

    .line 1292
    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->pressable(Landroid/view/View;Landroid/graphics/drawable/GradientDrawable;)V

    return-void
.end method

.method private static rowBox(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 1317
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v1, 0x0

    cmpl-float v1, p1, v1

    if-lez v1, :cond_0

    .line 1319
    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result p0

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    :cond_0
    return-object v0
.end method

.method private runningNow()Z
    .locals 1

    .line 2913
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->enabled:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->available:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->demo:Z

    if-nez v0, :cond_0

    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->starting:Z

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private static safeGripBoundsForCorners(IIILandroid/graphics/Rect;[Landroid/graphics/Rect;)Landroid/graphics/Rect;
    .locals 7

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    move v3, v2

    .line 860
    :goto_0
    array-length v4, p4

    if-ge v1, v4, :cond_3

    .line 861
    aget-object v4, p4, v1

    if-eqz v4, :cond_2

    .line 862
    invoke-virtual {v4}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2

    iget v5, v4, Landroid/graphics/Rect;->right:I

    if-ge p0, v5, :cond_2

    add-int v5, p0, p1

    iget v6, v4, Landroid/graphics/Rect;->left:I

    if-gt v5, v6, :cond_0

    goto :goto_1

    :cond_0
    const/4 v5, 0x2

    if-ge v1, v5, :cond_1

    .line 863
    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    iget v5, p3, Landroid/graphics/Rect;->top:I

    sub-int/2addr v4, v5

    invoke-static {v0, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    goto :goto_1

    .line 864
    :cond_1
    iget v5, p3, Landroid/graphics/Rect;->bottom:I

    iget v4, v4, Landroid/graphics/Rect;->top:I

    sub-int/2addr v5, v4

    invoke-static {v0, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 868
    :cond_3
    invoke-virtual {p3}, Landroid/graphics/Rect;->height()I

    move-result p0

    sub-int/2addr p0, p2

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    int-to-long p1, v2

    int-to-long v0, v3

    add-long/2addr p1, v0

    int-to-long v0, p0

    cmp-long p4, p1, v0

    if-lez p4, :cond_4

    int-to-float p4, p0

    int-to-float v0, v2

    long-to-float p1, p1

    div-float/2addr v0, p1

    mul-float/2addr p4, v0

    .line 871
    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result v2

    sub-int v3, p0, v2

    .line 874
    :cond_4
    new-instance p0, Landroid/graphics/Rect;

    iget p1, p3, Landroid/graphics/Rect;->left:I

    iget p2, p3, Landroid/graphics/Rect;->top:I

    add-int/2addr p2, v2

    iget p4, p3, Landroid/graphics/Rect;->right:I

    iget p3, p3, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr p3, v3

    invoke-direct {p0, p1, p2, p4, p3}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p0
.end method

.method private saveBackgroundOpacity()V
    .locals 3

    .line 1109
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    if-nez v0, :cond_0

    return-void

    .line 1110
    :cond_0
    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 1111
    iget v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->backgroundOpacity:I

    .line 1112
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dockPreferences:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda33;

    invoke-direct {v2, v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda33;-><init>(Landroid/content/Context;I)V

    invoke-interface {p0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private saveDelayRange()V
    .locals 7

    .line 2285
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delaySaving:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 2286
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delaySaving:Z

    const/4 v0, 0x0

    .line 2287
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayDirty:Z

    .line 2288
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 2289
    const-string v0, "minTenths"

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayMinTenths:I

    invoke-virtual {v3, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2290
    const-string v0, "maxTenths"

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayMaxTenths:I

    invoke-virtual {v3, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2291
    new-instance v6, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda55;

    invoke-direct {v6, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda55;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    const-string v2, "delaySet"

    const-wide/16 v4, 0x1f40

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->call(Ljava/lang/String;Landroid/os/Bundle;JLjava/util/function/Consumer;)V

    return-void
.end method

.method private saveDockPosition()V
    .locals 4

    .line 1095
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x1

    .line 1096
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dockChanged:Z

    .line 1097
    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 1098
    iget v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->edgeAnchor:F

    .line 1099
    iget v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->edgeSide:I

    .line 1100
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dockPreferences:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda7;

    invoke-direct {v3, v0, v1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda7;-><init>(Landroid/content/Context;FI)V

    invoke-interface {p0, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private saveHandleHidden()V
    .locals 3

    .line 1002
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    if-nez v0, :cond_0

    return-void

    .line 1003
    :cond_0
    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 1004
    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleHidden:Z

    .line 1007
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dockPreferences:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda16;

    invoke-direct {v2, v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda16;-><init>(Landroid/content/Context;Z)V

    invoke-interface {p0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private saveRandomnessLevel()V
    .locals 7

    .line 2196
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessSaving:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 2197
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessSaving:Z

    const/4 v0, 0x0

    .line 2198
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessDirty:Z

    .line 2199
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 2200
    const-string v0, "level"

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessLevel:I

    invoke-virtual {v3, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2201
    new-instance v6, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda15;

    invoke-direct {v6, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda15;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    const-string v2, "randomnessSet"

    const-wide/16 v4, 0x1f40

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->call(Ljava/lang/String;Landroid/os/Bundle;JLjava/util/function/Consumer;)V

    return-void
.end method

.method private saveTimedLock(Z)V
    .locals 10

    .line 1931
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->actionBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1932
    :cond_0
    iget v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockHours:I

    iget v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockMinutes:I

    .line 1933
    iput-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockSaving:Z

    .line 1934
    iget-wide v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockRevision:J

    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    iput-wide v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockRevision:J

    .line 1935
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockNoticeFailed:Z

    .line 1936
    const-string v1, "\u6b63\u5728\u4fdd\u5b58\u5b9a\u65f6\u8bbe\u7f6e\u2026"

    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockNotice:Ljava/lang/String;

    .line 1937
    iput-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPaintDirty:Z

    .line 1938
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->restartIdleTimer()V

    .line 1939
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyState()V

    .line 1940
    new-instance v6, Landroid/os/Bundle;

    invoke-direct {v6}, Landroid/os/Bundle;-><init>()V

    .line 1941
    const-string v1, "hours"

    invoke-virtual {v6, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1942
    const-string v1, "minutes"

    invoke-virtual {v6, v1, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1943
    const-string v1, "enabled"

    invoke-virtual {v6, v1, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1944
    new-instance v9, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda2;

    invoke-direct {v9, p0, p1, v0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda2;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;ZII)V

    const-string v5, "timedLockSet"

    const-wide/16 v7, 0x1f40

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->call(Ljava/lang/String;Landroid/os/Bundle;JLjava/util/function/Consumer;)V

    return-void
.end method

.method private schedulePoll(J)V
    .locals 2

    .line 3820
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->pollTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 3821
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->main:Landroid/os/Handler;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->pollTick:Ljava/lang/Runnable;

    invoke-virtual {v0, p0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method private seedLanguage(Landroid/content/Context;)V
    .locals 1

    .line 3404
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->uiLanguage:Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer$State;

    iget-object v0, v0, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer$State;->tag:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 3408
    :cond_0
    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->currentLanguage(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object p1

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->gameLanguage(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object p1

    .line 3411
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->uiLanguage:Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer$State;

    invoke-virtual {v0, p1}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer$State;->force(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V

    .line 3412
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lang()Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object p1

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->noticeKey:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->t(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->notice:Ljava/lang/String;

    const/4 p1, 0x1

    .line 3413
    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->languageStale:Z

    return-void
.end method

.method private selectTab(I)V
    .locals 1

    .line 2815
    iget v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->tab:I

    if-ne v0, p1, :cond_0

    return-void

    .line 2816
    :cond_0
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->cancelPageMotion()V

    .line 2817
    iput p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->tab:I

    .line 2818
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->band:Landroid/widget/ScrollView;

    if-eqz p1, :cond_1

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 2819
    :cond_1
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->restartIdleTimer()V

    .line 2820
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyState()V

    .line 2821
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->fadeActivePage()V

    return-void
.end method

.method private serviceValueText()Ljava/lang/String;
    .locals 3

    .line 3238
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unreachable:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->managerMissing:Z

    if-eqz v0, :cond_0

    const-string v0, "\u7ba1\u7406\u5e94\u7528 \u00b7 \u672a\u5b89\u88c5"

    goto :goto_0

    :cond_0
    const-string v0, "\u7ba1\u7406\u5e94\u7528 \u00b7 \u65e0\u54cd\u5e94"

    :goto_0
    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3239
    :cond_1
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->available:Z

    if-nez v0, :cond_2

    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->demo:Z

    if-eqz v1, :cond_2

    const-string v0, "\u524d\u53f0\u670d\u52a1 \u00b7 \u81ea\u68c0\u4e2d"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    if-nez v0, :cond_3

    .line 3240
    const-string v0, "\u524d\u53f0\u670d\u52a1 \u00b7 \u672a\u8fd0\u884c"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3241
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u524d\u53f0\u670d\u52a1 \u00b7 \u8fd0\u884c\u4e2d"

    invoke-direct {p0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->remoteMessage:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    const-string p0, ""

    goto :goto_1

    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " \u00b7 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->remoteMessageText()Ljava/lang/String;

    move-result-object p0

    const/16 v2, 0xe

    invoke-static {p0, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->clip(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_1
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private setBackgroundOpacity(IZ)V
    .locals 2

    const/16 v0, 0x64

    const/16 v1, 0x19

    .line 1121
    invoke-static {p1, v1, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->bounded(III)I

    move-result p1

    iput p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->backgroundOpacity:I

    if-eqz p2, :cond_0

    const/4 p1, 0x1

    .line 1122
    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->opacityChanged:Z

    .line 1123
    :cond_0
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->opacityValue:Landroid/widget/TextView;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->backgroundOpacity:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "%"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 1124
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->opacitySlider:Landroid/widget/SeekBar;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    iget p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->backgroundOpacity:I

    add-int/lit8 v0, p2, -0x19

    if-eq p1, v0, :cond_1

    .line 1125
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->opacitySlider:Landroid/widget/SeekBar;

    sub-int/2addr p2, v1

    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 1126
    :cond_1
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->menu:Landroid/widget/LinearLayout;

    iget p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->backgroundOpacity:I

    int-to-float p2, p2

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float/2addr p2, v0

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-static {p1, p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyBackgroundOpacity(Landroid/view/View;I)V

    .line 1127
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->refreshSurfaceRegion(Landroid/view/View;)V

    return-void
.end method

.method private static setCardText(Landroid/view/View;ILandroid/widget/TextView;Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_0

    .line 2810
    invoke-virtual {p0, p1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Landroid/widget/TextView;

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p0

    move-object p2, p0

    check-cast p2, Landroid/widget/TextView;

    .line 2811
    :cond_0
    invoke-static {p2, p3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    return-void
.end method

.method private setCollapsed(ZZ)V
    .locals 1

    .line 1487
    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panelCollapsed:Z

    .line 1488
    iget-object p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->body:Landroid/widget/LinearLayout;

    xor-int/lit8 p1, p1, 0x1

    invoke-static {p2, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->show(Landroid/view/View;Z)V

    .line 1489
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->body:Landroid/widget/LinearLayout;

    const/4 p2, 0x0

    if-eqz p1, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    .line 1490
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 1491
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 1493
    :cond_0
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->chevron:Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;

    if-eqz p1, :cond_2

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->edgeSide:I

    const/4 v0, 0x3

    if-ne p0, v0, :cond_1

    const/high16 p2, 0x43340000    # 180.0f

    :cond_1
    invoke-virtual {p1, p2}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->setRotation(F)V

    :cond_2
    return-void
.end method

.method private static setDescription(Landroid/view/View;Ljava/lang/String;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    .line 3551
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0, p1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method private setHandleHidden(ZZ)V
    .locals 2

    .line 1028
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleHidden:Z

    const/4 v1, 0x0

    if-eq v0, p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    .line 1029
    :goto_0
    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleHidden:Z

    if-eqz p2, :cond_1

    .line 1030
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->saveHandleHidden()V

    .line 1031
    :cond_1
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->applyHandleHidden(Z)V

    .line 1032
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->handleSwitch:Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    if-eqz p0, :cond_2

    invoke-virtual {p0, p1, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->setOn(ZZ)V

    :cond_2
    if-eqz v0, :cond_4

    if-eqz p2, :cond_4

    .line 1035
    :try_start_0
    const-string p0, "INFO"

    const-string p2, "hook.topcontrol"

    const-string v0, "HANDLE_HIDDEN_CHANGED"

    const-string v1, "hideHandle"

    if-eqz p1, :cond_3

    .line 1036
    const-string p1, "hidden"

    goto :goto_1

    :cond_3
    const-string p1, "visible"

    :goto_1
    filled-new-array {v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->fields([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 1035
    invoke-static {p0, p2, v0, p1}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->event(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_4
    return-void
.end method

.method private setNotice(Ljava/lang/String;)V
    .locals 1

    if-nez p1, :cond_0

    .line 3423
    const-string p1, ""

    :cond_0
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->noticeKey:Ljava/lang/String;

    .line 3424
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lang()Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object p1

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->noticeKey:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->t(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->notice:Ljava/lang/String;

    return-void
.end method

.method private setStaticCard(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 5

    if-nez p1, :cond_0

    return-void

    :cond_0
    const v0, 0x7e010001

    .line 3506
    invoke-virtual {p1, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Landroid/widget/TextView;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 3507
    invoke-virtual {p1, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    goto :goto_0

    :cond_1
    move-object v0, v2

    :goto_0
    const v1, 0x7e010002

    .line 3508
    invoke-virtual {p1, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Landroid/widget/TextView;

    if-eqz v3, :cond_2

    .line 3509
    invoke-virtual {p1, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    goto :goto_1

    :cond_2
    move-object v1, v2

    :goto_1
    const v3, 0x7e010003

    .line 3510
    invoke-virtual {p1, v3}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v4

    instance-of v4, v4, Landroid/widget/TextView;

    if-eqz v4, :cond_3

    .line 3511
    invoke-virtual {p1, v3}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    goto :goto_2

    :cond_3
    move-object v3, v2

    .line 3512
    :goto_2
    invoke-direct {p0, p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    if-eqz p4, :cond_4

    if-eqz v1, :cond_4

    .line 3513
    invoke-direct {p0, v1, p3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->isStaticSubtitle(Landroid/widget/TextView;Ljava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_4

    .line 3514
    invoke-direct {p0, p3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-static {v1, p3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 3516
    :cond_4
    invoke-direct {p0, p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setDescription(Landroid/view/View;Ljava/lang/String;)V

    const p3, 0x7e010004

    .line 3517
    invoke-virtual {p1, p3}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p4

    instance-of p4, p4, Landroid/view/View;

    if-eqz p4, :cond_5

    invoke-virtual {p1, p3}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Landroid/view/View;

    :cond_5
    if-eqz v2, :cond_6

    .line 3518
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\u5f00\u5173"

    invoke-direct {p0, p2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setDescription(Landroid/view/View;Ljava/lang/String;)V

    :cond_6
    const/4 p0, 0x2

    .line 3520
    invoke-static {v0, p0}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;I)V

    const/4 p1, 0x1

    .line 3521
    invoke-static {v1, p1}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;I)V

    .line 3522
    invoke-static {v3, p0}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;I)V

    return-void
.end method

.method private static setText(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    .line 2722
    :cond_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method private shouldTickTimedLock()Z
    .locals 6

    .line 2058
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->panel:Lcom/yefeng/majmax/hookprobe/GameTopControl$StageRoot;

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->inGameVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->stage:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->tab:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->statusTimedLock:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockEnabled:Z

    if-eqz v0, :cond_0

    const-string v0, "countdown"

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPhase:Ljava/lang/String;

    .line 2059
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2060
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockRemainingNow()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long p0, v2, v4

    if-lez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private static show(Landroid/view/View;Z)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    const/16 p1, 0x8

    .line 2801
    :goto_0
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eq v0, p1, :cond_2

    .line 2802
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 2803
    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->refreshSurfaceRegion(Landroid/view/View;)V

    :cond_2
    return-void
.end method

.method private static spacer(Landroid/content/Context;I)Landroid/view/View;
    .locals 3

    .line 1705
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1706
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    .line 1707
    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-direct {v1, v2, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1706
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private stateColor()I
    .locals 2

    .line 2883
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->starting:Z

    const v1, -0x1d56c5

    if-eqz v0, :cond_0

    return v1

    .line 2884
    :cond_0
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->enabled:Z

    if-eqz v0, :cond_1

    const p0, -0xbc2f84

    return p0

    .line 2885
    :cond_1
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->available:Z

    if-eqz v0, :cond_2

    return v1

    .line 2886
    :cond_2
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->demo:Z

    if-eqz v0, :cond_3

    return v1

    .line 2887
    :cond_3
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unreachable:Z

    if-eqz p0, :cond_4

    const p0, -0x1fb7b8

    return p0

    :cond_4
    return v1
.end method

.method private statePillText()Ljava/lang/String;
    .locals 1

    .line 2938
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->starting:Z

    if-eqz v0, :cond_0

    const-string v0, "\u542f\u52a8\u4e2d"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2939
    :cond_0
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->enabled:Z

    if-eqz v0, :cond_1

    const-string v0, "\u65e0\u4eba\u503c\u5b88\u4e2d"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2940
    :cond_1
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->available:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->demo:Z

    if-nez v0, :cond_2

    const-string v0, "\u5f85\u673a"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2941
    :cond_2
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->demo:Z

    if-eqz v0, :cond_3

    const-string v0, "\u81ea\u68c0\u4e2d"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2942
    :cond_3
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->unreachable:Z

    if-eqz v0, :cond_4

    const-string v0, "\u670d\u52a1\u672a\u8fde\u63a5"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2943
    :cond_4
    const-string v0, "\u672a\u5f00\u542f"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private statusLine(Landroid/app/Activity;)Landroid/widget/TextView;
    .locals 3

    const/high16 p0, 0x41500000    # 13.0f

    const v0, -0x505b44

    const/4 v1, 0x0

    .line 2695
    invoke-static {p1, p0, v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->label(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object p0

    const/high16 v0, 0x41400000    # 12.0f

    .line 2697
    invoke-static {p1, v0}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result v2

    .line 2698
    invoke-static {p1, v0}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->px(Landroid/content/Context;F)I

    move-result p1

    .line 2697
    invoke-virtual {p0, v2, v1, p1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p0
.end method

.method private stepButton(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/TextView;
    .locals 3

    const v0, -0x173867

    const/4 v1, 0x1

    const/high16 v2, 0x41c00000    # 24.0f

    .line 2158
    invoke-static {p1, v2, v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->label(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 2159
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 p2, 0x11

    .line 2160
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 2161
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2162
    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->chip(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->ripple(Landroid/view/View;Landroid/graphics/drawable/GradientDrawable;)V

    .line 2163
    new-instance p1, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda14;

    invoke-direct {p1, p0, p4}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda14;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;I)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private stopIdleTimer()V
    .locals 1

    .line 1422
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->main:Landroid/os/Handler;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->collapseTick:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static styleTab(Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;Z)V
    .locals 2

    .line 2871
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->bound()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 2872
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->paintedSelection:Ljava/lang/Boolean;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->paintedSelection:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-ne v0, p1, :cond_1

    return-void

    .line 2873
    :cond_1
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->paintedSelection:Ljava/lang/Boolean;

    .line 2874
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->shell:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 2875
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->shell:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_2

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->tabActive(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    goto :goto_0

    .line 2876
    :cond_2
    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->tabIdle(Landroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    .line 2875
    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz p1, :cond_3

    const p1, -0xcbd3d0

    goto :goto_1

    :cond_3
    const p1, -0x495543

    .line 2878
    :goto_1
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->label:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v0

    if-eq v0, p1, :cond_4

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->label:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_4
    return-void
.end method

.method private switchCard(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;)Landroid/widget/LinearLayout;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p5

    .line 2539
    invoke-direct/range {p0 .. p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->vertical(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 2540
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2541
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x0

    .line 2542
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v7, 0x10

    .line 2543
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v8, 0x40

    .line 2544
    invoke-static {v1, v8}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    const/16 v8, 0xc

    .line 2545
    invoke-static {v1, v8}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v8

    const/4 v9, 0x4

    invoke-static {v1, v9}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-static {v1, v9}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-static {v1, v9}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-virtual {v5, v8, v10, v11, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2546
    invoke-direct/range {p0 .. p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->vertical(Landroid/app/Activity;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 2547
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2548
    invoke-virtual {v9, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v7, 0x41800000    # 16.0f

    const v10, -0xc1108

    const/4 v11, 0x1

    .line 2549
    invoke-static {v1, v7, v10, v11}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->label(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object v7

    .line 2550
    invoke-virtual {v7, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v10, 0x2

    .line 2551
    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 2552
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v12, v6, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v7, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v12, 0x41400000    # 12.0f

    const v15, -0x616c55

    .line 2553
    invoke-static {v1, v12, v15, v11}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->label(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object v12

    .line 2554
    invoke-virtual {v12, v11}, Landroid/widget/TextView;->setMaxLines(I)V

    const/16 v11, 0x50

    .line 2555
    invoke-static {v1, v11}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-virtual {v12, v11}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 2556
    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v12, v11}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 2557
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v15, 0x6

    .line 2558
    invoke-static {v1, v15}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v15

    iput v15, v11, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2559
    invoke-virtual {v9, v12, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v11, 0x0

    .line 2560
    invoke-static {v1, v11}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rowBox(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v15

    invoke-virtual {v8, v9, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v9, 0x41500000    # 13.0f

    const v15, -0x505b44

    .line 2561
    invoke-static {v1, v9, v15, v6}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->label(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object v9

    move-object/from16 v15, p3

    .line 2562
    invoke-virtual {v9, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2563
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 2564
    sget-object v10, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/high16 v10, 0x40800000    # 4.0f

    .line 2565
    invoke-static {v1, v10}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rowBox(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2566
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v6, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v6, 0x30

    if-eqz v3, :cond_0

    .line 2568
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, "\u8bf4\u660e"

    invoke-direct {v0, v10}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Glyph;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2569
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    .line 2570
    invoke-static {v1, v6}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-static {v1, v6}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v13

    invoke-direct {v8, v10, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2569
    invoke-virtual {v5, v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v8, 0x7e010006

    .line 2571
    invoke-virtual {v4, v8, v3}, Landroid/widget/LinearLayout;->setTag(ILjava/lang/Object;)V

    .line 2573
    :cond_0
    new-instance v3, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;

    invoke-direct {v3, v1}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;-><init>(Landroid/content/Context;)V

    .line 2574
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v8, "\u5f00\u5173"

    invoke-direct {v0, v8}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2575
    new-instance v0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda31;

    move-object/from16 v2, p4

    invoke-direct {v0, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda31;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v3, v0}, Lcom/yefeng/majmax/hookprobe/GameTopUi$Switch;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2576
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x44

    .line 2577
    invoke-static {v1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v2

    .line 2578
    invoke-static {v1, v6}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-direct {v0, v2, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2576
    invoke-virtual {v5, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2579
    invoke-static {v1, v11}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->rowBox(Landroid/content/Context;F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v4, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v0, 0x7e010001

    .line 2580
    invoke-virtual {v4, v0, v7}, Landroid/widget/LinearLayout;->setTag(ILjava/lang/Object;)V

    const v0, 0x7e010002

    .line 2581
    invoke-virtual {v4, v0, v12}, Landroid/widget/LinearLayout;->setTag(ILjava/lang/Object;)V

    const v0, 0x7e010003

    .line 2582
    invoke-virtual {v4, v0, v9}, Landroid/widget/LinearLayout;->setTag(ILjava/lang/Object;)V

    const v0, 0x7e010004

    .line 2583
    invoke-virtual {v4, v0, v3}, Landroid/widget/LinearLayout;->setTag(ILjava/lang/Object;)V

    return-object v4
.end method

.method private t(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 3392
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lang()Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->t(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static timedLockColor(Landroid/widget/TextView;I)V
    .locals 1

    if-eqz p0, :cond_0

    .line 2045
    invoke-virtual {p0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v0

    if-eq v0, p1, :cond_0

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_0
    return-void
.end method

.method private timedLockDurationRow(Landroid/app/Activity;Z)Landroid/widget/LinearLayout;
    .locals 9

    .line 1861
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    .line 1862
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v1, 0x30

    .line 1863
    invoke-static {p1, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    const/4 v2, 0x0

    if-eqz p2, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    const/4 v3, 0x2

    :goto_0
    move v4, v2

    :goto_1
    const/4 v5, 0x3

    if-ge v4, v5, :cond_b

    const/4 v5, 0x1

    if-ne v4, v5, :cond_1

    const/high16 v6, 0x41600000    # 14.0f

    goto :goto_2

    :cond_1
    const/high16 v6, 0x41c00000    # 24.0f

    :goto_2
    const v7, -0x173867

    .line 1866
    invoke-static {p1, v6, v7, v5}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->label(Landroid/content/Context;FIZ)Landroid/widget/TextView;

    move-result-object v6

    const/16 v7, 0x11

    .line 1869
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 1870
    invoke-static {p1, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setMinimumHeight(I)V

    const v8, 0x7fffffff

    .line 1871
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v6, v8, v7}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;ILjava/lang/Integer;)V

    if-ne v4, v5, :cond_3

    if-eqz p2, :cond_2

    .line 1873
    iput-object v6, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockHoursValue:Landroid/widget/TextView;

    goto :goto_3

    .line 1874
    :cond_2
    iput-object v6, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockMinutesValue:Landroid/widget/TextView;

    :goto_3
    const/4 v7, 0x4

    .line 1875
    invoke-static {p1, v7}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {p1, v7}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-virtual {v6, v8, v2, v7, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    goto :goto_8

    :cond_3
    if-nez v4, :cond_4

    const/4 v7, -0x1

    goto :goto_4

    :cond_4
    move v7, v5

    :goto_4
    if-gez v7, :cond_5

    .line 1878
    const-string v8, "\u2212"

    goto :goto_5

    :cond_5
    const-string v8, "+"

    :goto_5
    invoke-static {v6, v8}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setText(Landroid/widget/TextView;Ljava/lang/String;)V

    if-eqz p2, :cond_7

    if-gez v7, :cond_6

    .line 1879
    const-string v8, "\u51cf\u5c11\u5c0f\u65f6"

    goto :goto_6

    :cond_6
    const-string v8, "\u589e\u52a0\u5c0f\u65f6"

    goto :goto_6

    :cond_7
    if-gez v7, :cond_8

    .line 1880
    const-string v8, "\u51cf\u5c11\u5206\u949f"

    goto :goto_6

    :cond_8
    const-string v8, "\u589e\u52a0\u5206\u949f"

    .line 1879
    :goto_6
    invoke-direct {p0, v8}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->setDescription(Landroid/view/View;Ljava/lang/String;)V

    .line 1881
    invoke-static {p1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopUi;->cell(Landroid/content/Context;Z)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-static {v6, v8}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->ripple(Landroid/view/View;Landroid/graphics/drawable/GradientDrawable;)V

    .line 1882
    new-instance v8, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda30;

    invoke-direct {v8, p0, p2, v7}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda30;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;ZI)V

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1883
    iget-object v7, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockSteps:[Landroid/widget/TextView;

    if-nez v4, :cond_9

    move v8, v2

    goto :goto_7

    :cond_9
    move v8, v5

    :goto_7
    add-int/2addr v8, v3

    aput-object v6, v7, v8

    :goto_8
    if-ne v4, v5, :cond_a

    .line 1885
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v5, v2, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    goto :goto_9

    .line 1886
    :cond_a
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p1, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v7

    .line 1887
    invoke-static {p1, v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-direct {v5, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1885
    :goto_9
    invoke-virtual {v0, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_1

    :cond_b
    return-object v0
.end method

.method private timedLockRemainingNow()J
    .locals 6

    .line 1967
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockEnabled:Z

    if-eqz v0, :cond_1

    const-string v0, "countdown"

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPhase:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1968
    :cond_0
    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockRemainingMs:J

    .line 1969
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockReceivedAt:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 1968
    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    return-wide v0

    .line 1967
    :cond_1
    :goto_0
    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockRemainingMs:J

    return-wide v0
.end method

.method private timedLockStatusText()Ljava/lang/String;
    .locals 8

    .line 1973
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockLoaded:Z

    if-nez v0, :cond_0

    const-string v0, "\u6b63\u5728\u8bfb\u53d6\u5b9a\u65f6\u8bbe\u7f6e\u2026"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1974
    :cond_0
    const-string v0, "waiting"

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPhase:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "\u65f6\u95f4\u5df2\u5230 \u00b7 \u7b49\u5f85\u672c\u573a\u7ed3\u7b97"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1975
    :cond_1
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPhase:Ljava/lang/String;

    const-string v1, "executing"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "done"

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPhase:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "error"

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPhase:Ljava/lang/String;

    .line 1976
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 1981
    :cond_2
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockEnabled:Z

    if-eqz v0, :cond_5

    const-string v0, "countdown"

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPhase:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1982
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockRemainingNow()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    .line 1983
    div-long v4, v0, v2

    rem-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_3

    const-wide/16 v2, 0x1

    :cond_3
    add-long/2addr v4, v2

    .line 1984
    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPaintedSecond:J

    cmp-long v0, v4, v0

    if-eqz v0, :cond_4

    .line 1985
    iput-wide v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPaintedSecond:J

    .line 1986
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-wide/16 v1, 0xe10

    div-long v1, v4, v1

    .line 1987
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-wide/16 v2, 0x3c

    div-long v6, v4, v2

    rem-long/2addr v6, v2

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    rem-long/2addr v4, v2

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {v1, v6, v2}, [Ljava/lang/Object;

    move-result-object v1

    .line 1986
    const-string v2, "%02d:%02d:%02d"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockCountdownText:Ljava/lang/String;

    .line 1989
    :cond_4
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockCountdownText:Ljava/lang/String;

    return-object p0

    .line 1991
    :cond_5
    const-string v0, "\u5df2\u5173\u95ed"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1977
    :cond_6
    :goto_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockMessage:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockMessage:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1978
    :cond_7
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPhase:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const-string v0, "\u6b63\u5728\u9000\u51fa\u96c0\u9b42\u5e76\u91ca\u653e\u52a9\u624b\u2026"

    goto :goto_1

    .line 1979
    :cond_8
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockPhase:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string v0, "\u5df2\u9000\u51fa\u96c0\u9b42\uff0c\u7b49\u5f85\u7cfb\u7edf\u81ea\u52a8\u606f\u5c4f"

    goto :goto_1

    :cond_9
    const-string v0, "\u5b9a\u65f6\u9000\u51fa\u6267\u884c\u5931\u8d25"

    .line 1978
    :goto_1
    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private togglePanel()V
    .locals 2

    .line 1477
    iget v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->stage:I

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 1479
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->collapse()V

    goto :goto_0

    .line 1481
    :cond_1
    iget v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->edgeSide:I

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->openFromEdge(I)V

    :goto_0
    return-void
.end method

.method private static topFrame(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 7

    .line 598
    const-class v0, Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 599
    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, p0, v3

    .line 600
    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x2e

    invoke-virtual {v0, v6}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v6

    invoke-virtual {v0, v2, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 601
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 602
    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 605
    :cond_1
    const-string p0, ""

    return-object p0
.end method

.method private static twoDigits(I)Ljava/lang/String;
    .locals 2

    const/16 v0, 0xa

    if-ge p0, v0, :cond_0

    .line 2041
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "0"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private unattendedNoteText()Ljava/lang/String;
    .locals 1

    .line 3210
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->notice:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->noticeRefersToUnattended()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->notice:Ljava/lang/String;

    return-object p0

    .line 3211
    :cond_0
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->starting:Z

    if-eqz v0, :cond_1

    const-string v0, "\u6b63\u5728\u542f\u52a8\u5206\u6790\u4e0e\u65e0\u4eba\u503c\u5b88\u2026"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3212
    :cond_1
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->enabled:Z

    if-eqz v0, :cond_2

    const-string v0, "\u70b9\u6309\u5173\u95ed \u00b7 \u52a9\u624b\u670d\u52a1\u7ee7\u7eed\u8fd0\u884c"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3213
    :cond_2
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->demo:Z

    if-eqz v0, :cond_3

    const-string v0, "\u6a21\u578b\u81ea\u68c0\u4e2d\uff0c\u7ed3\u675f\u540e\u53ef\u5f00\u542f"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3214
    :cond_3
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->available:Z

    if-nez v0, :cond_4

    const-string v0, "\u70b9\u6309\u5f00\u542f\uff0c\u81ea\u52a8\u62c9\u8d77\u7ba1\u7406\u5e94\u7528\u670d\u52a1"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3215
    :cond_4
    const-string v0, "\u70b9\u6309\u5f00\u542f AI \u81ea\u52a8\u51fa\u724c"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private unattendedStateText()Ljava/lang/String;
    .locals 1

    .line 3197
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->starting:Z

    if-eqz v0, :cond_0

    const-string v0, "\u542f\u52a8\u4e2d\u2026"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3198
    :cond_0
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->enabled:Z

    if-eqz v0, :cond_1

    const-string v0, "\u8fd0\u884c\u4e2d"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3199
    :cond_1
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->demo:Z

    if-eqz v0, :cond_2

    const-string v0, "\u81ea\u68c0\u4e2d \u00b7 \u6682\u4e0d\u53ef\u5f00"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3200
    :cond_2
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->available:Z

    if-nez v0, :cond_3

    const-string v0, "\u672a\u542f\u52a8"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3201
    :cond_3
    const-string v0, "\u5df2\u5173\u95ed"

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private updateDelayViews()V
    .locals 5

    .line 2261
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayRangeValue:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayMinTenths:I

    .line 2262
    invoke-static {v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delaySeconds(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, " s"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u2013 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayMaxTenths:I

    invoke-static {v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delaySeconds(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2261
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2263
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayMinValue:Landroid/widget/TextView;

    const-string v1, " "

    if-eqz v0, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u6700\u5c0f"

    invoke-direct {p0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayMinTenths:I

    invoke-static {v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delaySeconds(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2264
    :cond_1
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayMaxValue:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u6700\u5927"

    invoke-direct {p0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayMaxTenths:I

    invoke-static {v2}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delaySeconds(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2265
    :cond_2
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayRangeTrack:Lcom/yefeng/majmax/hookprobe/manager/RangeTrackView;

    if-eqz v0, :cond_3

    .line 2266
    iget v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayMinTenths:I

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->delayMaxTenths:I

    invoke-virtual {v0, v1, p0}, Lcom/yefeng/majmax/hookprobe/manager/RangeTrackView;->setValues(II)V

    :cond_3
    return-void
.end method

.method private updateRandomnessView()V
    .locals 7

    .line 2176
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessValue:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessLevel:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " / 10"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2177
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessButtons:Landroid/widget/LinearLayout;

    if-nez v0, :cond_1

    return-void

    :cond_1
    const/4 v1, 0x0

    .line 2178
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessButtons:Landroid/widget/LinearLayout;

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 2179
    iget v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessLevel:I

    const/4 v4, 0x1

    if-lez v3, :cond_2

    move v3, v4

    goto :goto_0

    :cond_2
    move v3, v1

    :goto_0
    invoke-virtual {v0, v3}, Landroid/view/View;->setEnabled(Z)V

    .line 2180
    iget v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessLevel:I

    const/high16 v5, 0x3f800000    # 1.0f

    const v6, 0x3ecccccd    # 0.4f

    if-lez v3, :cond_3

    move v3, v5

    goto :goto_1

    :cond_3
    move v3, v6

    :goto_1
    invoke-virtual {v0, v3}, Landroid/view/View;->setAlpha(F)V

    .line 2181
    iget v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessLevel:I

    const/16 v3, 0xa

    if-ge v0, v3, :cond_4

    move v1, v4

    :cond_4
    invoke-virtual {v2, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 2182
    iget p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->randomnessLevel:I

    if-ge p0, v3, :cond_5

    goto :goto_2

    :cond_5
    move v5, v6

    :goto_2
    invoke-virtual {v2, v5}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method

.method private updateTimedLockTicker()V
    .locals 3

    .line 2064
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->shouldTickTimedLock()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2065
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockTickScheduled:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    .line 2066
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockTickScheduled:Z

    .line 2067
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->main:Landroid/os/Handler;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockTick:Ljava/lang/Runnable;

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 2069
    :cond_0
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockTickScheduled:Z

    if-eqz v0, :cond_1

    .line 2070
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 2071
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->timedLockTickScheduled:Z

    :cond_1
    :goto_0
    return-void
.end method

.method private vertical(Landroid/app/Activity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 1712
    new-instance p0, Landroid/widget/LinearLayout;

    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    .line 1713
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object p0
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 1

    .line 513
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->active:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p1, :cond_0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->detach()V

    :cond_0
    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 1

    .line 509
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->active:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p1, :cond_0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->detach()V

    :cond_0
    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 1

    .line 495
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->inGameEnabled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 501
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->active:Ljava/lang/ref/WeakReference;

    .line 502
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->display:Lcom/yefeng/majmax/hookprobe/GameDisplayGate;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->isDecided()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->display:Lcom/yefeng/majmax/hookprobe/GameDisplayGate;

    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->requestMode(Landroid/content/Context;)V

    :cond_0
    return-void

    .line 505
    :cond_1
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->attach(Landroid/app/Activity;)V

    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    .line 525
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->main:Landroid/os/Handler;

    new-instance v0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda22;

    invoke-direct {v0, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda22;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onLowMemory()V
    .locals 0

    return-void
.end method

.method register(Landroid/app/Application;)V
    .locals 0

    .line 465
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->application:Landroid/app/Application;

    .line 466
    invoke-virtual {p1, p0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 467
    invoke-virtual {p1, p0}, Landroid/app/Application;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    .line 472
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl;->display:Lcom/yefeng/majmax/hookprobe/GameDisplayGate;

    invoke-virtual {p1}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->requestMode(Landroid/content/Context;)V

    return-void
.end method
