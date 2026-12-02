.class public final Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;
.super Ljava/lang/Object;
.source "TileBadgeOverlay.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;,
        Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;,
        Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$DiscardHint;,
        Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$FilteredCoords;,
        Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedButton;,
        Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;,
        Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTileBadgeOverlay.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TileBadgeOverlay.kt\ncom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1632:1\n1#2:1633\n1#2:1654\n1#2:1676\n1544#3:1634\n1544#3:1635\n1628#3,3:1636\n774#3:1639\n865#3,2:1640\n1611#3,9:1642\n1863#3:1651\n295#3,2:1652\n1864#3:1655\n1620#3:1656\n1053#3:1657\n1782#3,4:1658\n1782#3,4:1662\n1611#3,9:1666\n1863#3:1675\n1864#3:1677\n1620#3:1678\n1782#3,4:1679\n295#3,2:1683\n295#3,2:1685\n295#3,2:1687\n*S KotlinDebug\n*F\n+ 1 TileBadgeOverlay.kt\ncom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay\n*L\n788#1:1654\n1118#1:1676\n760#1:1634\n761#1:1635\n783#1:1636,3\n787#1:1639\n787#1:1640,2\n788#1:1642,9\n788#1:1651\n789#1:1652,2\n788#1:1655\n788#1:1656\n950#1:1657\n1003#1:1658,4\n1004#1:1662,4\n1118#1:1666,9\n1118#1:1675\n1118#1:1677\n1118#1:1678\n1453#1:1679,4\n1468#1:1683,2\n1470#1:1685,2\n1472#1:1687,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00c8\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u000f\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0010\u0007\n\u0002\u0008\t\u0008\u0001\u0018\u0000 l2\u00020\u0001:\u0007lmnopqrB\u001b\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\u001c\u0010\r\u001a\u00020\u000e2\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u00102\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u000bH\u0007J\u0008\u0010\u0011\u001a\u00020\tH\u0002J\u0008\u0010\u0012\u001a\u00020\u000eH\u0002J\u0006\u00107\u001a\u00020\u000eJ\u000e\u00108\u001a\u00020\u000e2\u0006\u00109\u001a\u00020\u001fJ\u0008\u0010:\u001a\u00020\u000eH\u0002J\u0016\u0010;\u001a\u0008\u0012\u0004\u0012\u00020.0\u001d2\u0006\u0010<\u001a\u00020=H\u0002J\u000e\u0010>\u001a\u00020\u000e2\u0006\u0010?\u001a\u00020=J\u001e\u0010>\u001a\u00020\u000e2\u0006\u0010?\u001a\u00020=2\u0006\u0010%\u001a\u00020&2\u0006\u0010\'\u001a\u00020&J\u001e\u0010@\u001a\u00020\u000e2\u0006\u0010A\u001a\u00020=2\u0006\u0010%\u001a\u00020&2\u0006\u0010\'\u001a\u00020&J\u001e\u0010B\u001a\n\u0012\u0004\u0012\u00020!\u0018\u00010\u001d2\u000c\u0010C\u001a\u0008\u0012\u0004\u0012\u00020!0\u001dH\u0002J\u0006\u0010D\u001a\u00020\u000eJ\u0006\u0010E\u001a\u00020\u000eJ\u0012\u0010F\u001a\u000e\u0012\u0004\u0012\u00020&\u0012\u0004\u0012\u00020&0GJ\u0008\u0010H\u001a\u00020\u000eH\u0002J\u0016\u0010I\u001a\u0008\u0012\u0004\u0012\u00020,0\u001d2\u0006\u0010<\u001a\u00020=H\u0002J\u0010\u0010J\u001a\u00020K2\u0006\u0010L\u001a\u00020\u001bH\u0002J\u0016\u0010M\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u001d2\u0006\u00109\u001a\u00020\u001fH\u0002J\u0018\u0010N\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u001d2\u0008\u0010O\u001a\u0004\u0018\u00010=H\u0002J\u0016\u0010P\u001a\u00020\u000e2\u000c\u0010Q\u001a\u0008\u0012\u0004\u0012\u00020,0\u001dH\u0002J$\u0010P\u001a\u00020\u000e2\u000c\u0010Q\u001a\u0008\u0012\u0004\u0012\u00020,0\u001d2\u000c\u0010R\u001a\u0008\u0012\u0004\u0012\u00020.0\u001dH\u0002J,\u0010S\u001a\u00020\u000e2\u0006\u0010L\u001a\u00020\u001b2\u000c\u0010Q\u001a\u0008\u0012\u0004\u0012\u00020,0\u001d2\u000c\u0010R\u001a\u0008\u0012\u0004\u0012\u00020.0\u001dH\u0002J\u0010\u0010T\u001a\u00020\u000b2\u0006\u0010L\u001a\u00020\u001bH\u0002J\u0010\u0010U\u001a\u00020\u000e2\u0006\u0010L\u001a\u00020\u001bH\u0002J\u0008\u0010V\u001a\u00020\u000eH\u0002J4\u0010W\u001a\u00020\u000b2\u0006\u0010L\u001a\u00020\u001b2\u000c\u0010Q\u001a\u0008\u0012\u0004\u0012\u00020,0\u001d2\u000c\u0010R\u001a\u0008\u0012\u0004\u0012\u00020.0\u001d2\u0006\u0010X\u001a\u00020*H\u0002J6\u0010Y\u001a\u00020\u000e2\u0006\u0010L\u001a\u00020\u001b2\u000c\u0010R\u001a\u0008\u0012\u0004\u0012\u00020.0\u001d2\u0006\u0010Z\u001a\u00020[2\u0006\u0010\\\u001a\u00020&2\u0006\u0010]\u001a\u00020&H\u0002J\u0010\u0010^\u001a\u00020_2\u0006\u0010`\u001a\u00020,H\u0002J(\u0010^\u001a\u00020_2\u0006\u0010a\u001a\u00020\u00102\u0006\u0010b\u001a\u00020\u00102\u0006\u0010c\u001a\u00020&2\u0006\u0010d\u001a\u00020\u000bH\u0002J\u0010\u0010e\u001a\u00020\u00102\u0006\u0010f\u001a\u00020\u0010H\u0002J\u0010\u0010g\u001a\u00020&2\u0006\u00109\u001a\u00020&H\u0002J\u0018\u0010h\u001a\u00020&2\u0006\u0010i\u001a\u00020j2\u0006\u0010]\u001a\u00020&H\u0002J\u0008\u0010k\u001a\u00020\u000eH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0018\u0010\u0013\u001a\n \u0015*\u0004\u0018\u00010\u00140\u0014X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0016R\u0018\u0010\u0017\u001a\n \u0015*\u0004\u0018\u00010\u00180\u0018X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0019R\u0010\u0010\u001a\u001a\u0004\u0018\u00010\u001bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u001c\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u001dX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001e\u001a\u0004\u0018\u00010\u001fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010 \u001a\u0008\u0012\u0004\u0012\u00020!0\u001dX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\"\u001a\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020$0#X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020&X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\'\u001a\u00020&X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020*X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010+\u001a\u0008\u0012\u0004\u0012\u00020,0\u001dX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010-\u001a\u0008\u0012\u0004\u0012\u00020.0\u001dX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010/\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00100\u001a\u0004\u0018\u000101X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00102\u001a\u0004\u0018\u000103X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00104\u001a\u00020\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00105\u001a\u000206X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006s"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;",
        "",
        "context",
        "Landroid/content/Context;",
        "host",
        "Landroid/view/ViewGroup;",
        "<init>",
        "(Landroid/content/Context;Landroid/view/ViewGroup;)V",
        "language",
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
        "languageSeeded",
        "",
        "hostTagSeen",
        "setLanguageTag",
        "",
        "tag",
        "",
        "seedLanguage",
        "refreshLanguage",
        "windows",
        "Landroid/view/WindowManager;",
        "kotlin.jvm.PlatformType",
        "Landroid/view/WindowManager;",
        "display",
        "Landroid/util/DisplayMetrics;",
        "Landroid/util/DisplayMetrics;",
        "root",
        "Landroid/widget/FrameLayout;",
        "hand",
        "",
        "result",
        "Lorg/json/JSONObject;",
        "hookedTiles",
        "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;",
        "hookedButtons",
        "",
        "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedButton;",
        "sourceW",
        "",
        "sourceH",
        "lastOrderSignature",
        "renderGeneration",
        "",
        "pendingHints",
        "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$DiscardHint;",
        "pendingButtonHints",
        "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;",
        "pendingAwaitingLayout",
        "preDrawListener",
        "Landroid/view/ViewTreeObserver$OnPreDrawListener;",
        "globalLayoutListener",
        "Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;",
        "lastSourceNote",
        "layout",
        "Landroid/view/WindowManager$LayoutParams;",
        "show",
        "update",
        "value",
        "renderHints",
        "parseButtonHints",
        "rows",
        "Lorg/json/JSONArray;",
        "updateHookedCoords",
        "coords",
        "updateHookedButtons",
        "buttons",
        "sortAndValidate",
        "list",
        "close",
        "configurationChanged",
        "describeGeometry",
        "Lkotlin/Pair;",
        "traceOrders",
        "parseHints",
        "measureMapping",
        "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;",
        "frame",
        "extractHand",
        "parseTiles",
        "array",
        "render",
        "hints",
        "buttonHints",
        "schedulePlacement",
        "isMeasured",
        "awaitLayout",
        "cancelAwait",
        "placeBadges",
        "gen",
        "placeButtonBadges",
        "mapping",
        "Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;",
        "frameWidth",
        "frameHeight",
        "createBadgeCard",
        "Lcom/yefeng/majmax/hookprobe/manager/CatHintView;",
        "hint",
        "action",
        "percent",
        "rank",
        "hasWeight",
        "tileDisplayName",
        "tile",
        "dp",
        "pxFromReference",
        "referencePx",
        "",
        "detach",
        "Companion",
        "MappingResult",
        "FilteredCoords",
        "HookedTile",
        "DiscardHint",
        "HookedButton",
        "ButtonHint",
        "MajsoulHookProbe_arm64Release"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I

.field private static final BADGE_ACTION_TEXT_SP:F = 10.0f

.field private static final BADGE_GAP_DP:I = 0x1

.field private static final BADGE_HEIGHT_MAX_OF_FRAME:F = 0.065f

.field private static final BADGE_HEIGHT_MIN_OF_FRAME:F = 0.03f

.field private static final BADGE_WEIGHT_TEXT_SP:F = 9.0f

.field private static final BADGE_WIDTH_TO_TILE_PITCH:F = 0.94f

.field private static final BUTTON_KINDS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final BUTTON_NEUTRAL_NAME:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final CARD_HEIGHT_MAX_OF_FRAME:F = 0.16f

.field private static final CARD_HEIGHT_MIN_OF_FRAME:F = 0.045f

.field public static final Companion:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;

.field private static final DISCARD_KINDS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final EDGE_INSET_REF:F = 2.0f

.field private static final EPS:D = 0.005

.field private static final HAND_CARD_ASPECT:F = 1.36f

.field private static final HONOR_TO_Z:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final KIND_DISPLAY_NAME:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final KIND_TO_BUTTON_KEY:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAX_TILE_PITCH_OF_FRAME_WIDTH:F = 0.055f

.field private static final MIN_BADGE_HEIGHT_REF:F = 20.0f

.field private static final MIN_TILE_PITCH_OF_FRAME_WIDTH:F = 0.03f

.field private static final REFERENCE_FRAME_HEIGHT:F = 1080.0f

.field private static final TILE_FACE_HEIGHT_OF_FRAME:F = 0.065f

.field private static final TILE_PITCH_OF_FRAME_WIDTH:F = 0.04f

.field private static final TILE_PITCH_TOLERANCE:D = 0.15

.field private static final TILE_TOP_OFFSET_OF_FRAME_HEIGHT:F = 0.0694f


# instance fields
.field private final context:Landroid/content/Context;

.field private final display:Landroid/util/DisplayMetrics;

.field private globalLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

.field private hand:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private hookedButtons:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedButton;",
            ">;"
        }
    .end annotation
.end field

.field private hookedTiles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;",
            ">;"
        }
    .end annotation
.end field

.field private final host:Landroid/view/ViewGroup;

.field private hostTagSeen:Z

.field private language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

.field private languageSeeded:Z

.field private lastOrderSignature:Ljava/lang/String;

.field private lastSourceNote:Ljava/lang/String;

.field private final layout:Landroid/view/WindowManager$LayoutParams;

.field private pendingAwaitingLayout:Z

.field private pendingButtonHints:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;",
            ">;"
        }
    .end annotation
.end field

.field private pendingHints:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$DiscardHint;",
            ">;"
        }
    .end annotation
.end field

.field private preDrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

.field private renderGeneration:J

.field private result:Lorg/json/JSONObject;

.field private root:Landroid/widget/FrameLayout;

.field private sourceH:I

.field private sourceW:I

.field private final windows:Landroid/view/WindowManager;


# direct methods
.method public static synthetic $r8$lambda$FusfPhaN5tfZuRhXVZwXDUydJ34(Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;)Ljava/lang/CharSequence;
    .locals 0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->traceOrders$lambda$15(Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$y_KGc1U87-KQhhtYItOTqoZKoss(Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;)Ljava/lang/CharSequence;
    .locals 0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->traceOrders$lambda$14(Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 24

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->Companion:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->$stable:I

    const/4 v1, 0x2

    .line 43
    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "discard"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const/4 v3, 0x1

    const-string v5, "riichi"

    aput-object v5, v2, v3

    invoke-static {v2}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v2

    sput-object v2, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->DISCARD_KINDS:Ljava/util/Set;

    .line 55
    new-array v2, v0, [Ljava/lang/String;

    const-string v6, "chi"

    aput-object v6, v2, v4

    const-string v7, "pon"

    aput-object v7, v2, v3

    const-string v8, "kan"

    aput-object v8, v2, v1

    const/4 v9, 0x3

    aput-object v5, v2, v9

    const/4 v10, 0x4

    const-string v11, "hora"

    aput-object v11, v2, v10

    const/4 v12, 0x5

    const-string v13, "abort"

    aput-object v13, v2, v12

    const/4 v14, 0x6

    const-string v15, "kita"

    aput-object v15, v2, v14

    const/4 v14, 0x7

    const-string v12, "pass"

    aput-object v12, v2, v14

    .line 54
    invoke-static {v2}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v2

    sput-object v2, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->BUTTON_KINDS:Ljava/util/Set;

    .line 60
    new-array v2, v0, [Lkotlin/Pair;

    invoke-static {v6, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v18

    aput-object v18, v2, v4

    .line 61
    invoke-static {v7, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v18

    aput-object v18, v2, v3

    .line 62
    invoke-static {v8, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v18

    aput-object v18, v2, v1

    .line 63
    invoke-static {v5, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v18

    aput-object v18, v2, v9

    .line 64
    invoke-static {v11, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v18

    aput-object v18, v2, v10

    .line 65
    invoke-static {v13, v13}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v18

    const/16 v17, 0x5

    aput-object v18, v2, v17

    .line 66
    invoke-static {v15, v15}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v18

    const/16 v16, 0x6

    aput-object v18, v2, v16

    .line 67
    invoke-static {v12, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v18

    aput-object v18, v2, v14

    .line 59
    invoke-static {v2}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v2

    sput-object v2, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->KIND_TO_BUTTON_KEY:Ljava/util/Map;

    .line 72
    new-array v2, v0, [Lkotlin/Pair;

    const-string v0, "\u5403"

    invoke-static {v6, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v19

    aput-object v19, v2, v4

    .line 73
    const-string v4, "\u78b0"

    invoke-static {v7, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v20

    aput-object v20, v2, v3

    .line 74
    const-string v3, "\u6760"

    invoke-static {v8, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v21

    aput-object v21, v2, v1

    .line 75
    const-string v1, "\u7acb"

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    aput-object v1, v2, v9

    .line 76
    const-string v1, "\u548c"

    invoke-static {v11, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    aput-object v1, v2, v10

    .line 77
    const-string v1, "\u6d41\u5c40"

    invoke-static {v13, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v22

    const/16 v17, 0x5

    aput-object v22, v2, v17

    .line 78
    const-string v10, "\u62d4\u5317"

    invoke-static {v15, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v23

    const/16 v16, 0x6

    aput-object v23, v2, v16

    .line 79
    const-string v9, "\u8df3\u8fc7"

    invoke-static {v12, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    aput-object v9, v2, v14

    .line 71
    invoke-static {v2}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v2

    sput-object v2, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->KIND_DISPLAY_NAME:Ljava/util/Map;

    const/16 v2, 0x8

    .line 83
    new-array v2, v2, [Lkotlin/Pair;

    invoke-static {v6, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v6, 0x0

    aput-object v0, v2, v6

    invoke-static {v7, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v4, 0x1

    aput-object v0, v2, v4

    invoke-static {v8, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v3, 0x2

    aput-object v0, v2, v3

    const-string v0, "\u7acb\u76f4"

    invoke-static {v5, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v3, 0x3

    aput-object v0, v2, v3

    .line 84
    const-string v0, "\u548c\u4e86"

    invoke-static {v11, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v3, 0x4

    aput-object v0, v2, v3

    invoke-static {v13, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v1, 0x5

    aput-object v0, v2, v1

    invoke-static {v15, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v1, 0x6

    aput-object v0, v2, v1

    const-string v0, "\u8df3\u8fc7"

    invoke-static {v12, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v2, v14

    .line 82
    invoke-static {v2}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->BUTTON_NEUTRAL_NAME:Ljava/util/Map;

    .line 115
    new-array v0, v14, [Lkotlin/Pair;

    const-string v1, "E"

    const-string v2, "1z"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "S"

    const-string v2, "2z"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "W"

    const-string v2, "3z"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const-string v1, "N"

    const-string v2, "4z"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    .line 116
    const-string v1, "P"

    const-string v2, "5z"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    const-string v1, "F"

    const-string v2, "6z"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    const-string v1, "C"

    const-string v2, "7z"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x6

    aput-object v1, v0, v2

    .line 114
    invoke-static {v0}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->HONOR_TO_Z:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 6

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->host:Landroid/view/ViewGroup;

    .line 661
    sget-object p2, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->SIMPLIFIED:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    .line 691
    const-class p2, Landroid/view/WindowManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/WindowManager;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->windows:Landroid/view/WindowManager;

    .line 692
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->display:Landroid/util/DisplayMetrics;

    .line 698
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hand:Ljava/util/List;

    .line 700
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hookedTiles:Ljava/util/List;

    .line 701
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hookedButtons:Ljava/util/Map;

    .line 708
    const-string p1, ""

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->lastOrderSignature:Ljava/lang/String;

    .line 717
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p2

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->pendingHints:Ljava/util/List;

    .line 720
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p2

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->pendingButtonHints:Ljava/util/List;

    .line 728
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->lastSourceNote:Ljava/lang/String;

    .line 730
    new-instance p1, Landroid/view/WindowManager$LayoutParams;

    const/16 v4, 0x318

    const/4 v5, -0x3

    const/4 v1, -0x1

    const/4 v2, -0x1

    const/16 v3, 0x7f6

    move-object v0, p1

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const p2, 0x800033

    .line 739
    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/4 p2, 0x0

    .line 740
    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 741
    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 738
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->layout:Landroid/view/WindowManager$LayoutParams;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroid/view/ViewGroup;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 37
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;)V

    return-void
.end method

.method public static final synthetic access$cancelAwait(Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->cancelAwait()V

    return-void
.end method

.method public static final synthetic access$getBUTTON_KINDS$cp()Ljava/util/Set;
    .locals 1

    .line 37
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->BUTTON_KINDS:Ljava/util/Set;

    return-object v0
.end method

.method public static final synthetic access$getBUTTON_NEUTRAL_NAME$cp()Ljava/util/Map;
    .locals 1

    .line 37
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->BUTTON_NEUTRAL_NAME:Ljava/util/Map;

    return-object v0
.end method

.method public static final synthetic access$getHONOR_TO_Z$cp()Ljava/util/Map;
    .locals 1

    .line 37
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->HONOR_TO_Z:Ljava/util/Map;

    return-object v0
.end method

.method public static final synthetic access$getKIND_DISPLAY_NAME$cp()Ljava/util/Map;
    .locals 1

    .line 37
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->KIND_DISPLAY_NAME:Ljava/util/Map;

    return-object v0
.end method

.method public static final synthetic access$getKIND_TO_BUTTON_KEY$cp()Ljava/util/Map;
    .locals 1

    .line 37
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->KIND_TO_BUTTON_KEY:Ljava/util/Map;

    return-object v0
.end method

.method public static final synthetic access$getPendingButtonHints$p(Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;)Ljava/util/List;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->pendingButtonHints:Ljava/util/List;

    return-object p0
.end method

.method public static final synthetic access$getPendingHints$p(Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;)Ljava/util/List;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->pendingHints:Ljava/util/List;

    return-object p0
.end method

.method public static final synthetic access$getRenderGeneration$p(Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;)J
    .locals 2

    .line 37
    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->renderGeneration:J

    return-wide v0
.end method

.method public static final synthetic access$getRoot$p(Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;)Landroid/widget/FrameLayout;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->root:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method public static final synthetic access$isMeasured(Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;Landroid/widget/FrameLayout;)Z
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->isMeasured(Landroid/widget/FrameLayout;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$placeBadges(Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;Landroid/widget/FrameLayout;Ljava/util/List;Ljava/util/List;J)Z
    .locals 0

    .line 37
    invoke-direct/range {p0 .. p5}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->placeBadges(Landroid/widget/FrameLayout;Ljava/util/List;Ljava/util/List;J)Z

    move-result p0

    return p0
.end method

.method private final awaitLayout(Landroid/widget/FrameLayout;)V
    .locals 3

    .line 1210
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->pendingAwaitingLayout:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 1211
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->pendingAwaitingLayout:Z

    .line 1212
    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->renderGeneration:J

    .line 1214
    new-instance v2, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$awaitLayout$1;

    invoke-direct {v2, p0, p1, v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$awaitLayout$1;-><init>(Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;Landroid/widget/FrameLayout;J)V

    check-cast v2, Landroid/view/ViewTreeObserver$OnPreDrawListener;

    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->preDrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    .line 1226
    new-instance v2, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$awaitLayout$2;

    invoke-direct {v2, p0, p1, v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$awaitLayout$2;-><init>(Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;Landroid/widget/FrameLayout;J)V

    check-cast v2, Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->globalLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    .line 1233
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    .line 1234
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->preDrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 1235
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->globalLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {p1, p0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method private final cancelAwait()V
    .locals 4

    .line 1240
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->root:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 1241
    :goto_0
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->preDrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    if-eqz v2, :cond_1

    if-eqz v0, :cond_1

    .line 1242
    :try_start_0
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v3, p0

    check-cast v3, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    invoke-virtual {v0, v2}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v2

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1244
    :cond_1
    :goto_1
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->globalLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    if-eqz v2, :cond_2

    if-eqz v0, :cond_2

    .line 1247
    :try_start_1
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v3, p0

    check-cast v3, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    invoke-virtual {v0, v2}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1250
    :cond_2
    :goto_2
    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->preDrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    .line 1251
    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->globalLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    const/4 v0, 0x0

    .line 1252
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->pendingAwaitingLayout:Z

    return-void
.end method

.method private final createBadgeCard(Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$DiscardHint;)Lcom/yefeng/majmax/hookprobe/manager/CatHintView;
    .locals 8

    .line 1573
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->Companion:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    const/4 v4, 0x4

    const/4 v5, 0x0

    const-string v1, "discard"

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;->actionLabel$MajsoulHookProbe_arm64Release$default(Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1575
    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$DiscardHint;->getWeight()D

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmpl-double v1, v1, v3

    const/4 v2, 0x1

    if-lez v1, :cond_0

    sget-object v1, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$DiscardHint;->getWeight()D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v5

    const-string v6, "%.0f"

    invoke-static {v1, v6, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v5, "format(...)"

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const-string v1, "\u2014"

    .line 1579
    :goto_0
    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$DiscardHint;->getRank()I

    move-result v5

    .line 1580
    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$DiscardHint;->getWeight()D

    move-result-wide v6

    cmpl-double p1, v6, v3

    if-lez p1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    .line 1576
    :goto_1
    invoke-direct {p0, v0, v1, v5, v2}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->createBadgeCard(Ljava/lang/String;Ljava/lang/String;IZ)Lcom/yefeng/majmax/hookprobe/manager/CatHintView;

    move-result-object p0

    return-object p0
.end method

.method private final createBadgeCard(Ljava/lang/String;Ljava/lang/String;IZ)Lcom/yefeng/majmax/hookprobe/manager/CatHintView;
    .locals 1

    .line 1590
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->context:Landroid/content/Context;

    invoke-direct {v0, p0}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;-><init>(Landroid/content/Context;)V

    .line 1591
    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->bind(Ljava/lang/String;Ljava/lang/String;IZ)Lcom/yefeng/majmax/hookprobe/manager/CatHintView;

    return-object v0
.end method

.method private final detach()V
    .locals 6

    .line 1618
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->root:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    move-object v0, p0

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    .line 1619
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->cancelAwait()V

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 1622
    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->root:Landroid/widget/FrameLayout;

    .line 1623
    iget-wide v2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->renderGeneration:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->renderGeneration:J

    .line 1624
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->pendingHints:Ljava/util/List;

    .line 1627
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->cancelAwait()V

    .line 1628
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->host:Landroid/view/ViewGroup;

    if-eqz v2, :cond_3

    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of v2, p0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_1

    check-cast p0, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_1
    move-object p0, v1

    :goto_0
    if-eqz p0, :cond_2

    check-cast v0, Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_2
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 1629
    :cond_3
    :try_start_1
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    check-cast v2, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->windows:Landroid/view/WindowManager;

    if-eqz p0, :cond_4

    check-cast v0, Landroid/view/View;

    invoke-interface {p0, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_4
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1
    return-void
.end method

.method private final dp(I)I
    .locals 0

    int-to-float p1, p1

    .line 1608
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->display:Landroid/util/DisplayMetrics;

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result p0

    return p0
.end method

.method private final extractHand(Lorg/json/JSONObject;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1110
    const-string v0, "hand"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->parseTiles(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_1

    return-object v0

    .line 1111
    :cond_1
    const-string v0, "analysis"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_2

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 1112
    :cond_2
    const-string v0, "hand14"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->parseTiles(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3

    move-object v1, v0

    :cond_3
    if-eqz v1, :cond_4

    return-object v1

    .line 1113
    :cond_4
    const-string v0, "hand13"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->parseTiles(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private final isMeasured(Landroid/widget/FrameLayout;)Z
    .locals 0

    .line 1201
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result p0

    if-lez p0, :cond_0

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final measureMapping(Landroid/widget/FrameLayout;)Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;
    .locals 13

    const/4 v0, 0x2

    .line 1080
    new-array v0, v0, [I

    .line 1081
    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->getLocationOnScreen([I)V

    const/4 v1, 0x0

    .line 1082
    aget v7, v0, v1

    const/4 v2, 0x1

    .line 1083
    aget v8, v0, v2

    .line 1089
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->host:Landroid/view/ViewGroup;

    const/4 v2, 0x0

    if-nez v0, :cond_2

    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->windows:Landroid/view/WindowManager;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_1
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_2

    :cond_1
    move-object v2, v0

    :goto_2
    check-cast v2, Landroid/graphics/Rect;

    .line 1090
    :cond_2
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->host:Landroid/view/ViewGroup;

    if-eqz v0, :cond_3

    move v9, v7

    goto :goto_3

    :cond_3
    if-eqz v2, :cond_4

    iget v0, v2, Landroid/graphics/Rect;->left:I

    move v9, v0

    goto :goto_3

    :cond_4
    move v9, v1

    .line 1091
    :goto_3
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->host:Landroid/view/ViewGroup;

    if-eqz v0, :cond_5

    move v10, v8

    goto :goto_4

    :cond_5
    if-eqz v2, :cond_6

    iget v1, v2, Landroid/graphics/Rect;->top:I

    :cond_6
    move v10, v1

    .line 1092
    :goto_4
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->host:Landroid/view/ViewGroup;

    if-eqz v0, :cond_7

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    :goto_5
    move v11, v0

    goto :goto_6

    :cond_7
    if-eqz v2, :cond_8

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v0

    goto :goto_5

    :cond_8
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    add-int/2addr v0, v7

    goto :goto_5

    .line 1093
    :goto_6
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->host:Landroid/view/ViewGroup;

    if-eqz v0, :cond_9

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v0

    :goto_7
    move v12, v0

    goto :goto_8

    :cond_9
    if-eqz v2, :cond_a

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v0

    goto :goto_7

    :cond_a
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v0

    add-int/2addr v0, v8

    goto :goto_7

    .line 1095
    :goto_8
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->Companion:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;

    .line 1096
    iget v3, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->sourceW:I

    .line 1097
    iget v4, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->sourceH:I

    .line 1098
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v5

    .line 1099
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v6

    .line 1095
    invoke-virtual/range {v2 .. v12}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;->buildMapping$MajsoulHookProbe_arm64Release(IIIIIIIIII)Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;

    move-result-object p0

    return-object p0
.end method

.method private final parseButtonHints(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;",
            ">;"
        }
    .end annotation

    .line 805
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->Companion:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hookedButtons:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;->resolveButtonHints$MajsoulHookProbe_arm64Release(Lorg/json/JSONArray;Ljava/util/Set;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private final parseHints(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$DiscardHint;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 1013
    new-instance v1, Ljava/util/ArrayList;

    const/4 v2, 0x4

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 1014
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 1016
    invoke-virtual/range {p1 .. p1}, Lorg/json/JSONArray;->length()I

    move-result v4

    const/4 v5, 0x0

    move v14, v5

    :goto_0
    if-ge v14, v4, :cond_a

    .line 1017
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v6, v2, :cond_a

    move-object/from16 v15, p1

    .line 1018
    invoke-virtual {v15, v14}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v6, :cond_0

    goto/16 :goto_8

    .line 1019
    :cond_0
    const-string v7, "kind"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1020
    const-string v8, "tile"

    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1021
    sget-object v9, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->DISCARD_KINDS:Ljava/util/Set;

    invoke-interface {v9, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_9

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v9, v8

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_9

    const-string v9, "null"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    goto/16 :goto_8

    .line 1027
    :cond_1
    sget-object v9, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->Companion:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;

    invoke-virtual {v9, v8}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;->canonicalTile$MajsoulHookProbe_arm64Release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1035
    iget-object v9, v0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hand:Ljava/util/List;

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->size()I

    move-result v9

    move v10, v5

    :goto_1
    if-ge v10, v9, :cond_3

    .line 1036
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v3, v11}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_2

    sget-object v11, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->Companion:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;

    iget-object v12, v0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hand:Ljava/util/List;

    invoke-interface {v12, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v11, v12}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;->canonicalTile$MajsoulHookProbe_arm64Release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_2

    .line 1038
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move v11, v10

    goto :goto_2

    :cond_2
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_3
    const/4 v9, -0x1

    move v11, v9

    :goto_2
    if-ltz v11, :cond_9

    .line 1044
    const-string v9, "weight"

    const-wide/high16 v12, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {v6, v9, v12, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v10

    const/16 v16, 0x0

    if-nez v10, :cond_4

    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    move-result v10

    if-nez v10, :cond_4

    goto :goto_3

    :cond_4
    move-object/from16 v9, v16

    :goto_3
    if-eqz v9, :cond_5

    invoke-virtual {v9}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v9

    :goto_4
    move-wide/from16 v17, v9

    goto :goto_6

    .line 1045
    :cond_5
    const-string v9, "policyProbability"

    const-wide/16 v12, 0x0

    invoke-virtual {v6, v9, v12, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v9

    const/16 v2, 0x64

    int-to-double v12, v2

    mul-double/2addr v9, v12

    invoke-static {v9, v10}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v12

    if-nez v12, :cond_6

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    move-result v9

    if-nez v9, :cond_6

    goto :goto_5

    :cond_6
    move-object/from16 v2, v16

    :goto_5
    if-eqz v2, :cond_7

    .line 1044
    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v9

    goto :goto_4

    :cond_7
    const-wide/16 v17, 0x0

    .line 1047
    :goto_6
    const-string v2, "discard"

    invoke-static {v7, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    const-string v2, "tsumogiri"

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_8

    .line 1048
    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    move-object v13, v2

    goto :goto_7

    :cond_8
    move-object/from16 v13, v16

    .line 1050
    :goto_7
    new-instance v2, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$DiscardHint;

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-wide/16 v19, 0x0

    const-wide/high16 v21, 0x4059000000000000L    # 100.0

    invoke-static/range {v17 .. v22}, Lkotlin/ranges/RangesKt;->coerceIn(DDD)D

    move-result-wide v9

    move-object v6, v2

    move v12, v14

    invoke-direct/range {v6 .. v13}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$DiscardHint;-><init>(Ljava/lang/String;Ljava/lang/String;DIILjava/lang/Boolean;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_9
    :goto_8
    add-int/lit8 v14, v14, 0x1

    const/4 v2, 0x4

    goto/16 :goto_0

    .line 1052
    :cond_a
    check-cast v1, Ljava/util/List;

    return-object v1
.end method

.method private final parseTiles(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 1117
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    .line 1118
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    invoke-static {p0, v0}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    .line 1666
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 1675
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    move-object v1, p0

    check-cast v1, Lkotlin/collections/IntIterator;

    invoke-virtual {v1}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v1

    .line 1119
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "null"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "?"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    if-eqz v1, :cond_1

    .line 1674
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1678
    :cond_3
    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method private final placeBadges(Landroid/widget/FrameLayout;Ljava/util/List;Ljava/util/List;J)Z
    .locals 43
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/FrameLayout;",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$DiscardHint;",
            ">;",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;",
            ">;J)Z"
        }
    .end annotation

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    .line 1265
    iget-object v0, v6, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->root:Landroid/widget/FrameLayout;

    if-ne v0, v7, :cond_43

    iget-wide v0, v6, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->renderGeneration:J

    cmp-long v0, p4, v0

    if-eqz v0, :cond_0

    goto/16 :goto_28

    .line 1266
    :cond_0
    invoke-direct/range {p0 .. p1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->measureMapping(Landroid/widget/FrameLayout;)Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;

    move-result-object v0

    .line 1267
    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;->getMapping()Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;

    move-result-object v9

    .line 1268
    const-string v10, "@"

    const-string v11, ";viewport="

    const-string v12, ";frame="

    const-string v13, "BADGE_HIDDEN"

    const-string v14, ";frameOrigin="

    const-string v15, ";sourceH="

    const-string v5, ";sourceW="

    const-string v4, ";views="

    const/16 v16, -0x1

    const-string v3, ","

    const-string v2, "x"

    if-nez v9, :cond_a

    .line 1269
    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;->getAttempted()Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;

    move-result-object v9

    .line 1270
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;

    .line 1272
    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;->getFailure()Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;

    move-result-object v17

    if-eqz v17, :cond_1

    invoke-virtual/range {v17 .. v17}, Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;->getReason()Ljava/lang/String;

    move-result-object v17

    if-nez v17, :cond_2

    :cond_1
    const-string v17, "unmapped"

    :cond_2
    move-object/from16 v8, v17

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v7

    move-object/from16 p5, v0

    .line 1273
    iget-object v0, v6, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hookedTiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    move-object/from16 p3, v1

    iget v1, v6, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->sourceW:I

    iget v6, v6, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->sourceH:I

    move-object/from16 v17, v13

    .line 1274
    invoke-virtual/range {p1 .. p1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v13

    move-object/from16 v18, v10

    invoke-virtual/range {p1 .. p1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v10

    if-eqz v9, :cond_3

    .line 1275
    invoke-virtual {v9}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getFrameOriginX()I

    move-result v19

    move/from16 v42, v19

    move-object/from16 v19, v11

    move/from16 v11, v42

    goto :goto_0

    :cond_3
    move-object/from16 v19, v11

    move/from16 v11, v16

    :goto_0
    if-eqz v9, :cond_4

    invoke-virtual {v9}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getFrameOriginY()I

    move-result v16

    :cond_4
    move/from16 v20, v16

    if-eqz v9, :cond_5

    .line 1276
    invoke-virtual {v9}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getViewportW()I

    move-result v16

    move/from16 v21, v16

    goto :goto_1

    :cond_5
    const/16 v21, 0x0

    :goto_1
    if-eqz v9, :cond_6

    invoke-virtual {v9}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getViewportH()I

    move-result v16

    move/from16 v22, v16

    goto :goto_2

    :cond_6
    const/16 v22, 0x0

    :goto_2
    if-eqz v9, :cond_7

    .line 1277
    invoke-virtual {v9}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getViewportLeft()I

    move-result v16

    move/from16 v23, v16

    goto :goto_3

    :cond_7
    const/16 v23, 0x0

    :goto_3
    if-eqz v9, :cond_8

    invoke-virtual {v9}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getViewportTop()I

    move-result v9

    move/from16 v16, v9

    goto :goto_4

    :cond_8
    const/16 v16, 0x0

    :goto_4
    new-instance v9, Ljava/lang/StringBuilder;

    move-object/from16 v24, v3

    const-string v3, "reason="

    invoke-direct {v9, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, ";hints="

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v3, v24

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v7, v19

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v21

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v8, v18

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v9, v16

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v1, p3

    move-object/from16 v10, v17

    .line 1270
    invoke-virtual {v1, v10, v0}, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->note(Ljava/lang/String;Ljava/lang/String;)V

    .line 1281
    invoke-virtual/range {p5 .. p5}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;->getFailure()Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;

    move-result-object v0

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;->FRAME_UNMEASURED:Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;

    if-eq v0, v1, :cond_9

    const/4 v8, 0x1

    goto :goto_5

    :cond_9
    const/4 v8, 0x0

    :goto_5
    return v8

    :cond_a
    move-object v8, v10

    move-object v7, v11

    move-object v10, v13

    .line 1284
    invoke-virtual/range {p1 .. p1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    if-lez v1, :cond_b

    goto :goto_6

    :cond_b
    const/4 v0, 0x0

    :goto_6
    if-eqz v0, :cond_c

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_7

    :cond_c
    iget-object v0, v6, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->display:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    :goto_7
    move v13, v0

    .line 1285
    invoke-virtual/range {p1 .. p1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    if-lez v1, :cond_d

    goto :goto_8

    :cond_d
    const/4 v0, 0x0

    :goto_8
    if-eqz v0, :cond_e

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_9

    :cond_e
    iget-object v0, v6, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->display:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    :goto_9
    move v1, v0

    move-object/from16 v0, p0

    move/from16 p4, v1

    const/4 v11, 0x0

    move-object/from16 v1, p1

    move-object/from16 v25, v2

    move-object/from16 v2, p3

    move-object v11, v3

    move-object v3, v9

    move-object/from16 v24, v8

    move-object v8, v4

    move v4, v13

    move-object/from16 v26, v7

    move-object v7, v5

    move/from16 v5, p4

    .line 1286
    invoke-direct/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->placeButtonBadges(Landroid/widget/FrameLayout;Ljava/util/List;Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;II)V

    .line 1288
    iget-object v0, v6, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hookedTiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 1289
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgePlacement;

    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v28

    const/16 v33, 0x10

    const/16 v34, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const-string v31, ""

    const/16 v32, 0x0

    move-object/from16 v27, v0

    invoke-direct/range {v27 .. v34}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgePlacement;-><init>(Ljava/util/Map;IILjava/lang/String;Ljava/lang/Integer;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v2, p2

    goto :goto_a

    .line 1291
    :cond_f
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->Companion:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;

    iget-object v1, v6, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hookedTiles:Ljava/util/List;

    move-object/from16 v2, p2

    invoke-virtual {v0, v2, v1, v9}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;->computeBadgePlacement$MajsoulHookProbe_arm64Release(Ljava/util/List;Ljava/util/List;Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;)Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgePlacement;

    move-result-object v0

    .line 1294
    :goto_a
    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgePlacement;->getAmbiguous()I

    move-result v1

    const-string v3, ";hand="

    const-string v4, ";missing="

    const-string v5, ";placed="

    if-gtz v1, :cond_11

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgePlacement;->getMissing()I

    move-result v1

    if-lez v1, :cond_10

    goto :goto_b

    :cond_10
    move/from16 v2, p4

    move-object/from16 v31, v0

    move-object/from16 v30, v9

    move-object/from16 v19, v10

    move-object v9, v11

    move-object/from16 v27, v12

    move-object v6, v14

    goto/16 :goto_d

    .line 1295
    :cond_11
    :goto_b
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;

    .line 1297
    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgePlacement;->getAmbiguous()I

    move-result v2

    move-object/from16 v27, v12

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgePlacement;->getMissing()I

    move-result v12

    .line 1298
    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgePlacement;->getPlaced()Ljava/util/Map;

    move-result-object v18

    move-object/from16 v19, v10

    invoke-interface/range {v18 .. v18}, Ljava/util/Map;->size()I

    move-result v10

    move-object/from16 p3, v1

    iget-object v1, v6, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hand:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    move-object/from16 v28, v11

    .line 1299
    iget-object v11, v6, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hookedTiles:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    .line 1300
    invoke-virtual {v9}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getSourceW()I

    move-result v6

    move-object/from16 v29, v14

    invoke-virtual {v9}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getSourceH()I

    move-result v14

    move/from16 v18, v14

    .line 1301
    invoke-virtual {v9}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getFrameOriginX()I

    move-result v14

    move/from16 v20, v14

    invoke-virtual {v9}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getFrameOriginY()I

    move-result v14

    .line 1302
    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgePlacement;->getPairingTrace()Ljava/lang/String;

    move-result-object v21

    check-cast v21, Ljava/lang/CharSequence;

    invoke-interface/range {v21 .. v21}, Ljava/lang/CharSequence;->length()I

    move-result v21

    if-lez v21, :cond_12

    move-object/from16 v30, v9

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgePlacement;->getPairingTrace()Ljava/lang/String;

    move-result-object v9

    move-object/from16 v31, v0

    new-instance v0, Ljava/lang/StringBuilder;

    move/from16 v21, v14

    const-string v14, ";pairs="

    invoke-direct {v0, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    :cond_12
    move-object/from16 v31, v0

    move-object/from16 v30, v9

    move/from16 v21, v14

    const-string v0, ""

    :goto_c
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v14, "ambiguous="

    invoke-direct {v9, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ";overlayW="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ";overlayH="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v2, p4

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v6, v18

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v6, v29

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v9, v20

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v9, v28

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v10, v21

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1295
    const-string v1, "BADGE_PARTIAL"

    move-object/from16 v10, p3

    invoke-virtual {v10, v1, v0}, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->note(Ljava/lang/String;Ljava/lang/String;)V

    .line 1306
    :goto_d
    invoke-virtual/range {v31 .. v31}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgePlacement;->getCardHeightPx()Ljava/lang/Integer;

    move-result-object v0

    .line 1307
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->Companion:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;

    invoke-virtual {v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;->tileTopOffsetPx$MajsoulHookProbe_arm64Release(I)I

    move-result v10

    const/4 v12, 0x1

    move-object/from16 v11, p0

    .line 1308
    invoke-direct {v11, v12}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->dp(I)I

    move-result v14

    const/high16 v12, 0x40000000    # 2.0f

    .line 1309
    invoke-direct {v11, v12, v2}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->pxFromReference(FI)I

    move-result v12

    move-object/from16 p3, v0

    const/high16 v0, 0x41a00000    # 20.0f

    .line 1310
    invoke-direct {v11, v0, v2}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->pxFromReference(FI)I

    move-result v0

    move-object/from16 v28, v9

    .line 1312
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v29, v6

    const/high16 v6, -0x80000000

    move-object/from16 p4, v3

    .line 1319
    invoke-static {v13, v6}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 1320
    invoke-static {v2, v6}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    move/from16 v32, v12

    .line 1322
    iget-object v12, v11, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hookedTiles:Ljava/util/List;

    move/from16 v33, v0

    move-object/from16 v0, v30

    invoke-virtual {v1, v12, v0, v13, v2}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;->deriveBadgeSizePx$MajsoulHookProbe_arm64Release(Ljava/util/List;Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;II)Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgeSize;

    move-result-object v1

    .line 1324
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    move/from16 v34, v2

    move/from16 v30, v13

    const/4 v2, 0x0

    const/4 v13, 0x0

    :goto_e
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    move/from16 v35, v14

    if-eqz v18, :cond_19

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v14, v18

    check-cast v14, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$DiscardHint;

    move-object/from16 v18, v12

    .line 1325
    invoke-virtual/range {v31 .. v31}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgePlacement;->getPlaced()Ljava/util/Map;

    move-result-object v12

    invoke-virtual {v14}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$DiscardHint;->getHandIndex()I

    move-result v20

    move/from16 v36, v10

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v12, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lkotlin/Pair;

    if-nez v10, :cond_13

    move-object/from16 v12, v18

    move/from16 v14, v35

    move/from16 v10, v36

    goto :goto_e

    .line 1327
    :cond_13
    invoke-direct {v11, v14}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->createBadgeCard(Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$DiscardHint;)Lcom/yefeng/majmax/hookprobe/manager/CatHintView;

    move-result-object v12

    if-eqz v1, :cond_15

    move-object/from16 v37, v15

    .line 1329
    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgeSize;->getWidth()I

    move-result v15

    move-object/from16 v38, v7

    .line 1330
    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgeSize;->getHeight()I

    move-result v7

    .line 1334
    invoke-virtual {v12, v15}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->setMinimumWidth(I)V

    .line 1335
    invoke-virtual {v12, v7}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->setMinimumHeight(I)V

    move-object/from16 v20, v4

    const/high16 v4, 0x40000000    # 2.0f

    move-object/from16 v39, v8

    .line 1337
    invoke-static {v15, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v8

    .line 1338
    invoke-static {v7, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 1336
    invoke-virtual {v12, v8, v4}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->measure(II)V

    .line 1340
    invoke-virtual {v12}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->getMeasuredWidth()I

    move-result v4

    if-gt v4, v15, :cond_14

    invoke-virtual {v12}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->getMeasuredHeight()I

    move-result v4

    if-le v4, v7, :cond_16

    :cond_14
    add-int/lit8 v13, v13, 0x1

    goto :goto_f

    :cond_15
    move-object/from16 v20, v4

    move-object/from16 v38, v7

    move-object/from16 v39, v8

    move-object/from16 v37, v15

    .line 1344
    invoke-virtual {v12, v3, v6}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->measure(II)V

    .line 1346
    :cond_16
    :goto_f
    invoke-virtual {v12}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->getMeasuredHeight()I

    move-result v4

    if-gtz v4, :cond_17

    add-int/lit8 v2, v2, 0x1

    :goto_10
    move-object/from16 v12, v18

    move-object/from16 v4, v20

    move/from16 v14, v35

    move/from16 v10, v36

    move-object/from16 v15, v37

    move-object/from16 v7, v38

    move-object/from16 v8, v39

    goto/16 :goto_e

    :cond_17
    if-eqz v1, :cond_18

    .line 1351
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgeSize;->getWidth()I

    move-result v7

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgeSize;->getHeight()I

    move-result v8

    invoke-direct {v4, v7, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    goto :goto_11

    .line 1353
    :cond_18
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v4, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 1358
    :goto_11
    move-object v7, v12

    check-cast v7, Landroid/view/View;

    check-cast v4, Landroid/view/ViewGroup$LayoutParams;

    move-object/from16 v8, p1

    invoke-virtual {v8, v7, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1359
    new-instance v4, Lkotlin/Triple;

    invoke-direct {v4, v12, v10, v14}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v9, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_10

    :cond_19
    move-object/from16 v20, v4

    move-object/from16 v38, v7

    move-object/from16 v39, v8

    move/from16 v36, v10

    move-object/from16 v37, v15

    move-object/from16 v8, p1

    if-lez v13, :cond_1c

    .line 1363
    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;

    if-eqz v1, :cond_1a

    .line 1365
    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgeSize;->getWidth()I

    move-result v4

    goto :goto_12

    :cond_1a
    const/4 v4, 0x0

    :goto_12
    if-eqz v1, :cond_1b

    .line 1366
    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgeSize;->getHeight()I

    move-result v6

    goto :goto_13

    :cond_1b
    const/4 v6, 0x0

    :goto_13
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v10, "reason=text_overflow;count="

    invoke-direct {v7, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v10, ";cardW="

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, ";cardH="

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1363
    const-string v6, "BADGE_SIZE"

    invoke-virtual {v3, v6, v4}, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->note(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1c
    if-lez v2, :cond_1d

    .line 1371
    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;

    .line 1373
    invoke-virtual/range {v31 .. v31}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgePlacement;->getPlaced()Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Map;->size()I

    move-result v4

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "reason=measured_zero;skipped="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1371
    const-string v6, "BADGE_SKIPPED"

    invoke-virtual {v3, v6, v4}, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->note(Ljava/lang/String;Ljava/lang/String;)V

    .line 1377
    :cond_1d
    invoke-virtual {v9}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1e

    if-nez v2, :cond_1e

    .line 1380
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;

    .line 1382
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v2

    iget-object v3, v11, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hookedTiles:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    .line 1383
    invoke-virtual/range {v31 .. v31}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgePlacement;->getPlaced()Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Map;->size()I

    move-result v4

    invoke-virtual/range {v31 .. v31}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgePlacement;->getAmbiguous()I

    move-result v6

    .line 1384
    invoke-virtual/range {v31 .. v31}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgePlacement;->getMissing()I

    move-result v7

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getSourceW()I

    move-result v8

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getSourceH()I

    move-result v0

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "reason=no_anchor;hints="

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v10, v39

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ";ambiguous="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v3, v20

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v3, v38

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v4, v37

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v2, v19

    .line 1380
    invoke-virtual {v1, v2, v0}, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->note(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    return v0

    :cond_1e
    move-object/from16 v4, v37

    move-object/from16 v3, v38

    move-object/from16 v10, v39

    .line 1391
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 1395
    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const-string v7, "iterator(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move v12, v2

    const/4 v2, 0x0

    :cond_1f
    :goto_14
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    const-string v14, "next(...)"

    if-eqz v13, :cond_27

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    invoke-static {v13, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v13, Lkotlin/Triple;

    invoke-virtual {v13}, Lkotlin/Triple;->component1()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;

    invoke-virtual {v13}, Lkotlin/Triple;->component2()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lkotlin/Pair;

    .line 1396
    invoke-virtual {v14}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->getParent()Landroid/view/ViewParent;

    move-result-object v15

    if-ne v15, v8, :cond_1f

    .line 1397
    invoke-virtual {v13}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Number;

    invoke-virtual {v15}, Ljava/lang/Number;->intValue()I

    move-result v15

    invoke-virtual {v13}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->intValue()I

    move-result v19

    .line 1398
    invoke-virtual {v14}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->getMeasuredWidth()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    move-object/from16 v18, v13

    check-cast v18, Ljava/lang/Number;

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Number;->intValue()I

    move-result v18

    if-lez v18, :cond_20

    goto :goto_15

    :cond_20
    const/4 v13, 0x0

    :goto_15
    if-eqz v13, :cond_21

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    goto :goto_16

    :cond_21
    invoke-virtual {v14}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->getWidth()I

    move-result v13

    .line 1399
    :goto_16
    invoke-virtual {v14}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->getMeasuredHeight()I

    move-result v18

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v20, v18

    check-cast v20, Ljava/lang/Number;

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Number;->intValue()I

    move-result v20

    if-lez v20, :cond_22

    goto :goto_17

    :cond_22
    const/16 v18, 0x0

    :goto_17
    if-eqz v18, :cond_23

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Integer;->intValue()I

    move-result v18

    goto :goto_18

    :cond_23
    invoke-virtual {v14}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->getHeight()I

    move-result v18

    :goto_18
    move/from16 p2, v18

    .line 1404
    sget-object v18, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->Companion:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;

    move/from16 v20, v36

    move/from16 v21, p2

    move/from16 v22, v35

    move/from16 v23, v34

    invoke-virtual/range {v18 .. v23}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;->computeBadgeTop$MajsoulHookProbe_arm64Release(IIIII)Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgeVertical;

    move-result-object v18

    if-nez v18, :cond_24

    const/16 v13, 0x8

    .line 1412
    invoke-virtual {v14, v13}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->setVisibility(I)V

    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_14

    .line 1417
    :cond_24
    invoke-virtual/range {v18 .. v18}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgeVertical;->getHeight()I

    move-result v2

    move-object/from16 v19, v6

    move/from16 v6, p2

    if-ge v2, v6, :cond_25

    invoke-virtual/range {v18 .. v18}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgeVertical;->getHeight()I

    move-result v2

    move/from16 v6, v33

    if-ge v2, v6, :cond_26

    const/16 v2, 0x8

    .line 1420
    invoke-virtual {v14, v2}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->setVisibility(I)V

    add-int/lit8 v12, v12, 0x1

    move/from16 v33, v6

    goto :goto_19

    :cond_25
    move/from16 v6, v33

    .line 1425
    :cond_26
    div-int/lit8 v2, v13, 0x2

    sub-int/2addr v15, v2

    sub-int v2, v30, v13

    sub-int v2, v2, v32

    move/from16 v33, v6

    const/4 v6, 0x0

    .line 1426
    invoke-static {v2, v6}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v2

    move/from16 v6, v32

    invoke-static {v15, v6, v2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v2

    .line 1428
    new-instance v15, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v15, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 1432
    iput v13, v15, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 1433
    iput v2, v15, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 1434
    invoke-virtual/range {v18 .. v18}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgeVertical;->getTop()I

    move-result v2

    iput v2, v15, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1435
    invoke-virtual/range {v18 .. v18}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgeVertical;->getHeight()I

    move-result v2

    iput v2, v15, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 1436
    check-cast v15, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v14, v15}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :goto_19
    move-object/from16 v6, v19

    move/from16 v2, v36

    goto/16 :goto_14

    .line 1438
    :cond_27
    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_1a
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2b

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Lkotlin/Triple;

    invoke-virtual {v7}, Lkotlin/Triple;->component1()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;

    invoke-virtual {v7}, Lkotlin/Triple;->component2()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lkotlin/Pair;

    invoke-virtual {v7}, Lkotlin/Triple;->component3()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$DiscardHint;

    .line 1439
    invoke-virtual {v13}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->getParent()Landroid/view/ViewParent;

    move-result-object v15

    if-ne v15, v8, :cond_2a

    .line 1440
    invoke-virtual {v13}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->getVisibility()I

    move-result v15

    if-nez v15, :cond_2a

    .line 1441
    invoke-virtual {v13}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v15

    move-object/from16 p2, v6

    const-string v6, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams"

    invoke-static {v15, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v15, Landroid/widget/FrameLayout$LayoutParams;

    .line 1442
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    const/16 v8, 0xc8

    if-ge v6, v8, :cond_29

    .line 1443
    move-object v6, v5

    check-cast v6, Ljava/lang/CharSequence;

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-lez v6, :cond_28

    const/16 v6, 0x20

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1444
    :cond_28
    invoke-virtual {v7}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$DiscardHint;->getTile()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const/16 v8, 0x40

    .line 1445
    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v8, v15, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v13}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->getMeasuredWidth()I

    move-result v13

    div-int/lit8 v13, v13, 0x2

    add-int/2addr v8, v13

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const/16 v8, 0x2c

    .line 1446
    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v8, v15, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const/16 v8, 0x3a

    .line 1447
    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v7}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$DiscardHint;->getHandIndex()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_29
    move-object/from16 v8, p1

    move-object/from16 v6, p2

    goto/16 :goto_1a

    :cond_2a
    move-object/from16 v8, p1

    goto/16 :goto_1a

    .line 1450
    :cond_2b
    move-object v6, v5

    check-cast v6, Ljava/lang/CharSequence;

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-lez v6, :cond_42

    .line 1451
    sget-object v6, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;

    .line 1453
    check-cast v9, Ljava/lang/Iterable;

    .line 1679
    instance-of v7, v9, Ljava/util/Collection;

    if-eqz v7, :cond_2c

    move-object v7, v9

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_2c

    const/4 v8, 0x0

    goto :goto_1c

    .line 1681
    :cond_2c
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    const/4 v8, 0x0

    :cond_2d
    :goto_1b
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_2e

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lkotlin/Triple;

    .line 1453
    invoke-virtual {v13}, Lkotlin/Triple;->getFirst()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;

    invoke-virtual {v13}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->getVisibility()I

    move-result v13

    if-nez v13, :cond_2d

    add-int/lit8 v8, v8, 0x1

    if-gez v8, :cond_2d

    .line 1681
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwCountOverflow()V

    goto :goto_1b

    .line 1454
    :cond_2e
    :goto_1c
    invoke-virtual/range {p1 .. p1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v7

    invoke-virtual/range {p1 .. p1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v13

    .line 1455
    iget-object v14, v11, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hand:Ljava/util/List;

    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v14

    iget-object v11, v11, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hookedTiles:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    .line 1456
    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getSourceW()I

    move-result v15

    move/from16 p2, v12

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getSourceH()I

    move-result v12

    move/from16 v18, v2

    .line 1457
    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getFrameOriginX()I

    move-result v2

    move-object/from16 v19, v9

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getFrameOriginY()I

    move-result v9

    move-object/from16 v20, v6

    .line 1458
    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getViewportW()I

    move-result v6

    move/from16 p0, v6

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getViewportH()I

    move-result v6

    move/from16 p1, v6

    .line 1459
    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getViewportLeft()I

    move-result v6

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getViewportTop()I

    move-result v0

    if-eqz v1, :cond_2f

    .line 1460
    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgeSize;->getWidth()I

    move-result v21

    move/from16 v40, v21

    goto :goto_1d

    :cond_2f
    const/16 v40, 0x0

    :goto_1d
    if-eqz v1, :cond_30

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgeSize;->getHeight()I

    move-result v21

    move/from16 v41, v21

    goto :goto_1e

    :cond_30
    const/16 v41, 0x0

    :goto_1e
    if-eqz v1, :cond_31

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgeSize;->getSource()Ljava/lang/String;

    move-result-object v21

    if-nez v21, :cond_32

    :cond_31
    const-string v21, "text"

    :cond_32
    move-object/from16 v22, v1

    new-instance v1, Ljava/lang/StringBuilder;

    move/from16 v23, v0

    const-string v0, "placed="

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v25

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v7, p4

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, ";targets="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v3, v29

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v2, v28

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v3, v26

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v3, p0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v3, p1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v3, v24

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v2, v23

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ";badge="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v2, v40

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v41

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1451
    const-string v1, "BADGE_PLACED"

    move-object/from16 v2, v20

    invoke-virtual {v2, v1, v0}, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->note(Ljava/lang/String;Ljava/lang/String;)V

    .line 1683
    invoke-interface/range {v19 .. v19}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_33
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_34

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lkotlin/Triple;

    .line 1468
    invoke-virtual {v2}, Lkotlin/Triple;->getFirst()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;

    invoke-virtual {v2}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->getVisibility()I

    move-result v2

    if-nez v2, :cond_33

    goto :goto_1f

    :cond_34
    const/4 v1, 0x0

    :goto_1f
    check-cast v1, Lkotlin/Triple;

    if-eqz v1, :cond_35

    .line 1469
    invoke-virtual {v1}, Lkotlin/Triple;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;

    if-eqz v0, :cond_35

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    goto :goto_20

    :cond_35
    const/4 v0, 0x0

    .line 1468
    :goto_20
    instance-of v1, v0, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v1, :cond_36

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    goto :goto_21

    :cond_36
    const/4 v0, 0x0

    :goto_21
    if-eqz v0, :cond_37

    iget v0, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    goto :goto_22

    :cond_37
    move/from16 v0, v16

    .line 1685
    :goto_22
    invoke-interface/range {v19 .. v19}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_38
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_39

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lkotlin/Triple;

    .line 1470
    invoke-virtual {v3}, Lkotlin/Triple;->getFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;

    invoke-virtual {v3}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->getVisibility()I

    move-result v3

    if-nez v3, :cond_38

    goto :goto_23

    :cond_39
    const/4 v2, 0x0

    :goto_23
    check-cast v2, Lkotlin/Triple;

    if-eqz v2, :cond_3a

    .line 1471
    invoke-virtual {v2}, Lkotlin/Triple;->getFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;

    if-eqz v1, :cond_3a

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->getMeasuredHeight()I

    move-result v1

    goto :goto_24

    :cond_3a
    const/4 v1, 0x0

    .line 1687
    :goto_24
    invoke-interface/range {v19 .. v19}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lkotlin/Triple;

    .line 1472
    invoke-virtual {v4}, Lkotlin/Triple;->getFirst()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;

    invoke-virtual {v4}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->getVisibility()I

    move-result v4

    if-nez v4, :cond_3b

    move-object v11, v3

    goto :goto_25

    :cond_3c
    const/4 v11, 0x0

    :goto_25
    check-cast v11, Lkotlin/Triple;

    if-eqz v11, :cond_3d

    .line 1473
    invoke-virtual {v11}, Lkotlin/Triple;->getFirst()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;

    if-eqz v2, :cond_3d

    invoke-virtual {v2}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->getMeasuredWidth()I

    move-result v2

    goto :goto_26

    :cond_3d
    const/4 v2, 0x0

    .line 1474
    :goto_26
    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;

    .line 1476
    invoke-virtual/range {v31 .. v31}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgePlacement;->anchorY()Ljava/lang/Integer;

    move-result-object v4

    if-eqz v4, :cond_3e

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v16

    :cond_3e
    move/from16 v4, v16

    if-eqz p3, :cond_3f

    invoke-virtual/range {p3 .. p3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_27

    :cond_3f
    const/4 v5, 0x0

    :goto_27
    if-eqz v22, :cond_40

    .line 1478
    invoke-virtual/range {v22 .. v22}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgeSize;->getSource()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_41

    :cond_40
    const-string v6, "text"

    .line 1479
    :cond_41
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "anchor="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, ";cardH="

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ";off="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move/from16 v5, v18

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ";badgeH="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ";badgeW="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ";gap="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v2, v35

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ";top="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ";size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ";skipped="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v12, p2

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ";frameH="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v34

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1474
    const-string v1, "BADGE_VERTICAL"

    invoke-virtual {v3, v1, v0}, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->note(Ljava/lang/String;Ljava/lang/String;)V

    :cond_42
    const/4 v0, 0x1

    return v0

    :cond_43
    :goto_28
    const/4 v0, 0x1

    return v0
.end method

.method private final placeButtonBadges(Landroid/widget/FrameLayout;Ljava/util/List;Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;II)V
    .locals 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/FrameLayout;",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;",
            ">;",
            "Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;",
            "II)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p4

    move/from16 v2, p5

    const/4 v3, 0x1

    .line 1500
    invoke-direct {v0, v3}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->dp(I)I

    const/high16 v4, 0x40000000    # 2.0f

    .line 1501
    invoke-direct {v0, v4, v2}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->pxFromReference(FI)I

    move-result v4

    int-to-float v5, v1

    const v6, 0x3d1a0275    # 0.0376f

    mul-float/2addr v5, v6

    const v6, 0x3f4ccccd    # 0.8f

    mul-float/2addr v6, v5

    .line 1504
    invoke-static {v6}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v6

    const/high16 v7, 0x41a00000    # 20.0f

    .line 1505
    invoke-direct {v0, v7, v2}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->pxFromReference(FI)I

    move-result v7

    int-to-float v8, v2

    const v9, 0x3d851eb8    # 0.065f

    mul-float/2addr v9, v8

    invoke-static {v9}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v9

    invoke-static {v6, v7, v9}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v6

    const v7, 0x3e4ccccd    # 0.2f

    mul-float/2addr v7, v5

    .line 1507
    invoke-static {v7}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v7

    add-int/2addr v6, v7

    .line 1509
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    const/4 v10, 0x0

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_5

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;

    .line 1510
    iget-object v12, v0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hookedButtons:Ljava/util/Map;

    invoke-virtual {v11}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->getKey()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v12, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedButton;

    if-nez v12, :cond_0

    goto :goto_0

    .line 1511
    :cond_0
    sget-object v13, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper;

    invoke-virtual {v12}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedButton;->getNormX()D

    move-result-wide v14

    invoke-virtual {v12}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedButton;->getNormY()D

    move-result-wide v16

    move-object/from16 v18, p3

    invoke-virtual/range {v13 .. v18}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper;->toLocalPx(DDLcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;)Lkotlin/Pair;

    move-result-object v12

    if-nez v12, :cond_1

    goto :goto_0

    .line 1512
    :cond_1
    invoke-virtual {v12}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->intValue()I

    move-result v13

    invoke-virtual {v12}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->intValue()I

    move-result v12

    .line 1514
    sget-object v14, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->Companion:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;

    invoke-virtual {v11}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->getKind()Ljava/lang/String;

    move-result-object v15

    iget-object v9, v0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-virtual {v11}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->getWeight()D

    move-result-wide v17

    const-wide/16 v19, 0x0

    cmpg-double v17, v17, v19

    if-gtz v17, :cond_2

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    :goto_1
    invoke-virtual {v14, v15, v9, v3}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;->actionLabel$MajsoulHookProbe_arm64Release(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Z)Ljava/lang/String;

    move-result-object v3

    .line 1516
    invoke-virtual {v11}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->getWeight()D

    move-result-wide v14

    cmpl-double v9, v14, v19

    if-lez v9, :cond_3

    sget-object v9, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v11}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->getWeight()D

    move-result-wide v14

    invoke-static {v14, v15}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v14

    filled-new-array {v14}, [Ljava/lang/Object;

    move-result-object v14

    const/4 v15, 0x1

    invoke-static {v14, v15}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v14

    const-string v15, "%.1f%%"

    invoke-static {v9, v15, v14}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    const-string v14, "format(...)"

    invoke-static {v9, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_2

    :cond_3
    const-string v9, "\u2014"

    .line 1523
    :goto_2
    invoke-virtual {v11}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->getRank()I

    move-result v14

    .line 1524
    invoke-virtual {v11}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->getWeight()D

    move-result-wide v21

    cmpl-double v11, v21, v19

    if-lez v11, :cond_4

    const/4 v15, 0x1

    goto :goto_3

    :cond_4
    const/4 v15, 0x0

    .line 1520
    :goto_3
    invoke-direct {v0, v3, v9, v14, v15}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->createBadgeCard(Ljava/lang/String;Ljava/lang/String;IZ)Lcom/yefeng/majmax/hookprobe/manager/CatHintView;

    move-result-object v3

    .line 1530
    invoke-static {v5}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v9

    const/high16 v11, 0x40000000    # 2.0f

    invoke-static {v9, v11}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v9

    .line 1531
    invoke-static {v6, v11}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v11

    .line 1529
    invoke-virtual {v3, v9, v11}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->measure(II)V

    .line 1533
    invoke-virtual {v3}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->getMeasuredWidth()I

    move-result v9

    const/4 v11, 0x1

    invoke-static {v9, v11}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v9

    .line 1534
    invoke-virtual {v3}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView;->getMeasuredHeight()I

    move-result v14

    invoke-static {v14, v11}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v14

    const v15, 0x3d75c28f    # 0.06f

    mul-float/2addr v15, v8

    .line 1540
    invoke-static {v15}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v15

    sub-int/2addr v12, v14

    sub-int/2addr v12, v15

    sub-int v15, v2, v14

    const/4 v11, 0x0

    .line 1541
    invoke-static {v15, v11}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v15

    invoke-static {v12, v11, v15}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v12

    .line 1542
    div-int/lit8 v15, v9, 0x2

    sub-int/2addr v13, v15

    sub-int v15, v1, v9

    sub-int/2addr v15, v4

    .line 1543
    invoke-static {v15, v11}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v15

    invoke-static {v13, v4, v15}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v13

    .line 1545
    new-instance v15, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v15, v9, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 1546
    iput v13, v15, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 1547
    iput v12, v15, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1548
    check-cast v3, Landroid/view/View;

    check-cast v15, Landroid/view/ViewGroup$LayoutParams;

    move-object/from16 v9, p1

    invoke-virtual {v9, v3, v15}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v10, v10, 0x1

    const/4 v3, 0x1

    goto/16 :goto_0

    :cond_5
    if-lez v10, :cond_6

    .line 1552
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;

    .line 1554
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "placed="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ";hints="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ";frame="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "x"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1552
    const-string v2, "BUTTON_BADGE_PLACED"

    invoke-virtual {v0, v2, v1}, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->note(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    return-void
.end method

.method private final pxFromReference(FI)I
    .locals 0

    int-to-float p0, p2

    const/high16 p2, 0x44870000    # 1080.0f

    div-float/2addr p0, p2

    mul-float/2addr p1, p0

    .line 1615
    invoke-static {p1}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result p0

    return p0
.end method

.method private final refreshLanguage()V
    .locals 3

    .line 683
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->languageSeeded:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->seedLanguage()Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    .line 684
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->host:Landroid/view/ViewGroup;

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hostTagSeen:Z

    if-eqz v0, :cond_1

    goto :goto_1

    .line 686
    :cond_1
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    .line 687
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageSettings;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageSettings;->readChoice(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    move-result-object v0

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/ManagerSystemLanguage;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerSystemLanguage;

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerSystemLanguage;->current()Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->effective(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object v0

    .line 686
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 688
    :goto_0
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    move-object v0, v1

    :cond_2
    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    .line 686
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    :cond_3
    :goto_1
    return-void
.end method

.method private final render(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$DiscardHint;",
            ">;)V"
        }
    .end annotation

    .line 1123
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->pendingButtonHints:Ljava/util/List;

    invoke-direct {p0, p1, v0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->render(Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method private final render(Ljava/util/List;Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$DiscardHint;",
            ">;",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;",
            ">;)V"
        }
    .end annotation

    .line 1126
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1129
    iget-wide p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->renderGeneration:J

    const-wide/16 v0, 0x1

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->renderGeneration:J

    .line 1130
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->pendingHints:Ljava/util/List;

    .line 1131
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->pendingButtonHints:Ljava/util/List;

    .line 1132
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->detach()V

    return-void

    .line 1135
    :cond_0
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->pendingHints:Ljava/util/List;

    .line 1136
    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->pendingButtonHints:Ljava/util/List;

    .line 1137
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->host:Landroid/view/ViewGroup;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->windows:Landroid/view/WindowManager;

    if-nez v0, :cond_1

    return-void

    .line 1138
    :cond_1
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->root:Landroid/widget/FrameLayout;

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->context:Landroid/content/Context;

    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$render$frame$1;

    invoke-direct {v1, v0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$render$frame$1;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 1141
    invoke-virtual {v1, v0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$render$frame$1;->setClickable(Z)V

    .line 1142
    invoke-virtual {v1, v0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$render$frame$1;->setFocusable(Z)V

    .line 1143
    move-object v0, v1

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->root:Landroid/widget/FrameLayout;

    .line 1145
    :cond_2
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 1164
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->root:Landroid/widget/FrameLayout;

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    goto :goto_0

    :cond_3
    move-object v1, v2

    :goto_0
    if-nez v1, :cond_6

    .line 1165
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->host:Landroid/view/ViewGroup;

    if-eqz v1, :cond_4

    move-object v2, v0

    check-cast v2, Landroid/view/View;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    check-cast v3, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2

    .line 1167
    :cond_4
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->windows:Landroid/view/WindowManager;

    if-eqz v1, :cond_5

    move-object v2, v0

    check-cast v2, Landroid/view/View;

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->layout:Landroid/view/WindowManager$LayoutParams;

    check-cast v3, Landroid/view/ViewGroup$LayoutParams;

    invoke-interface {v1, v2, v3}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_5
    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    :goto_1
    invoke-static {v1}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    goto :goto_2

    .line 1168
    :cond_6
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->host:Landroid/view/ViewGroup;

    if-nez v1, :cond_8

    .line 1169
    :try_start_1
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->windows:Landroid/view/WindowManager;

    if-eqz v1, :cond_7

    move-object v2, v0

    check-cast v2, Landroid/view/View;

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->layout:Landroid/view/WindowManager$LayoutParams;

    check-cast v3, Landroid/view/ViewGroup$LayoutParams;

    invoke-interface {v1, v2, v3}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_7
    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1172
    :cond_8
    :goto_2
    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->isMeasured(Landroid/widget/FrameLayout;)Z

    move-result v1

    if-nez v1, :cond_9

    .line 1173
    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->awaitLayout(Landroid/widget/FrameLayout;)V

    .line 1175
    :cond_9
    invoke-direct {p0, v0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->schedulePlacement(Landroid/widget/FrameLayout;Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method private final renderHints()V
    .locals 15

    .line 774
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->refreshLanguage()V

    .line 775
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->result:Lorg/json/JSONObject;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string v2, "status"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 776
    :goto_0
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->result:Lorg/json/JSONObject;

    if-eqz v2, :cond_1

    const-string v3, "recommendations"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    goto :goto_1

    :cond_1
    move-object v2, v1

    .line 778
    :goto_1
    const-string v3, "live"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    const-string v5, "demo"

    if-nez v4, :cond_2

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    :cond_2
    if-eqz v2, :cond_3

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-lez v4, :cond_3

    .line 779
    invoke-direct {p0, v2}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->parseHints(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v4

    invoke-direct {p0, v2}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->parseButtonHints(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v2

    invoke-static {v4, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    goto :goto_2

    .line 781
    :cond_3
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    invoke-static {v2, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    .line 777
    :goto_2
    invoke-virtual {v2}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-virtual {v2}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 783
    move-object v6, v2

    check-cast v6, Ljava/lang/Iterable;

    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    check-cast v7, Ljava/util/Collection;

    .line 1636
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 1637
    check-cast v8, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;

    .line 783
    invoke-virtual {v8}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;->getKey()Ljava/lang/String;

    move-result-object v8

    .line 1637
    invoke-interface {v7, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 783
    :cond_4
    check-cast v7, Ljava/util/HashSet;

    .line 784
    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 785
    :cond_5
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->result:Lorg/json/JSONObject;

    if-eqz v0, :cond_6

    const-string v3, "canAct"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_6

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->result:Lorg/json/JSONObject;

    if-eqz v0, :cond_7

    const-string v5, "inputPending"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-ne v0, v3, :cond_7

    :cond_6
    const/4 v3, 0x0

    .line 786
    :cond_7
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hookedButtons:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 1639
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .line 1640
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v8, v6

    check-cast v8, Ljava/lang/String;

    if-eqz v3, :cond_8

    .line 787
    invoke-virtual {v7, v8}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_8

    .line 1640
    invoke-interface {v5, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 1641
    :cond_9
    check-cast v5, Ljava/util/List;

    .line 1639
    check-cast v5, Ljava/lang/Iterable;

    .line 1642
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 1651
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_a
    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_10

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 1650
    move-object v8, v5

    check-cast v8, Ljava/lang/String;

    .line 789
    sget-object v5, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->KIND_TO_BUTTON_KEY:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    .line 1652
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_c

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Ljava/util/Map$Entry;

    .line 789
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b

    goto :goto_6

    :cond_c
    move-object v6, v1

    :goto_6
    check-cast v6, Ljava/util/Map$Entry;

    if-eqz v6, :cond_f

    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    move-object v7, v5

    check-cast v7, Ljava/lang/String;

    if-nez v7, :cond_d

    goto :goto_8

    .line 790
    :cond_d
    new-instance v5, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;

    sget-object v6, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->BUTTON_NEUTRAL_NAME:Ljava/util/Map;

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-nez v6, :cond_e

    move-object v11, v7

    goto :goto_7

    :cond_e
    move-object v11, v6

    :goto_7
    const/16 v13, 0x10

    const/4 v14, 0x0

    const-wide/16 v9, 0x0

    const/4 v12, 0x0

    move-object v6, v5

    invoke-direct/range {v6 .. v14}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;-><init>(Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_9

    :cond_f
    :goto_8
    move-object v5, v1

    :goto_9
    if-eqz v5, :cond_a

    .line 1650
    invoke-interface {v0, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 1656
    :cond_10
    check-cast v0, Ljava/util/List;

    .line 792
    check-cast v2, Ljava/util/Collection;

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v2, v0}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v4, v0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->render(Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method private final schedulePlacement(Landroid/widget/FrameLayout;Ljava/util/List;Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/FrameLayout;",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$DiscardHint;",
            ">;",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;",
            ">;)V"
        }
    .end annotation

    .line 1184
    iget-wide v4, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->renderGeneration:J

    .line 1185
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->root:Landroid/widget/FrameLayout;

    if-eq v0, p1, :cond_0

    return-void

    .line 1190
    :cond_0
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->isMeasured(Landroid/widget/FrameLayout;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1191
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->cancelAwait()V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .line 1192
    invoke-direct/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->placeBadges(Landroid/widget/FrameLayout;Ljava/util/List;Ljava/util/List;J)Z

    move-result p3

    if-eqz p3, :cond_1

    return-void

    .line 1197
    :cond_1
    iget-boolean p3, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->pendingAwaitingLayout:Z

    if-nez p3, :cond_2

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->awaitLayout(Landroid/widget/FrameLayout;)V

    goto :goto_0

    .line 1198
    :cond_2
    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->pendingHints:Ljava/util/List;

    :goto_0
    return-void
.end method

.method private final seedLanguage()Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;
    .locals 3

    .line 678
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    .line 679
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageSettings;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageSettings;->readChoice(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    move-result-object v0

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/ManagerSystemLanguage;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerSystemLanguage;

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerSystemLanguage;->current()Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->effective(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object v0

    .line 678
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 680
    :goto_0
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->SIMPLIFIED:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move-object v0, v1

    :cond_0
    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->languageSeeded:Z

    return-object v0
.end method

.method public static synthetic setLanguageTag$default(Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;Ljava/lang/String;ZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 666
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->setLanguageTag(Ljava/lang/String;Z)V

    return-void
.end method

.method private final sortAndValidate(Ljava/util/List;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;",
            ">;"
        }
    .end annotation

    .line 938
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    const/4 v0, 0x2

    if-ge p0, v0, :cond_0

    return-object p1

    .line 940
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    const/4 v0, 0x0

    const/4 v1, 0x1

    move-object v3, v0

    move v2, v1

    :goto_0
    if-ge v2, p0, :cond_5

    .line 941
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;

    invoke-virtual {v4}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->getNormX()D

    move-result-wide v4

    add-int/lit8 v6, v2, -0x1

    invoke-interface {p1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;

    invoke-virtual {v6}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->getNormX()D

    move-result-wide v6

    sub-double/2addr v4, v6

    const-wide/16 v6, 0x0

    cmpg-double v8, v4, v6

    if-nez v8, :cond_1

    return-object v0

    :cond_1
    cmpl-double v4, v4, v6

    if-lez v4, :cond_2

    move v4, v1

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    :goto_1
    if-nez v3, :cond_3

    .line 945
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    goto :goto_2

    .line 946
    :cond_3
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    return-object v0

    :cond_4
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 950
    :cond_5
    check-cast p1, Ljava/lang/Iterable;

    .line 1657
    new-instance p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$sortAndValidate$$inlined$sortedBy$1;

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$sortAndValidate$$inlined$sortedBy$1;-><init>()V

    check-cast p0, Ljava/util/Comparator;

    invoke-static {p1, p0}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private final tileDisplayName(Ljava/lang/String;)Ljava/lang/String;
    .locals 12

    const/16 p0, 0xe

    .line 1598
    new-array p0, p0, [Lkotlin/Pair;

    const-string v0, "1z"

    const-string v1, "\u4e1c"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v2, 0x0

    aput-object v0, p0, v2

    const-string v0, "2z"

    const-string v3, "\u5357"

    invoke-static {v0, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v4, 0x1

    aput-object v0, p0, v4

    const-string v0, "3z"

    const-string v5, "\u897f"

    invoke-static {v0, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v6, 0x2

    aput-object v0, p0, v6

    const-string v0, "4z"

    const-string v7, "\u5317"

    invoke-static {v0, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v8, 0x3

    aput-object v0, p0, v8

    .line 1599
    const-string v0, "5z"

    const-string v8, "\u767d"

    invoke-static {v0, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v9, 0x4

    aput-object v0, p0, v9

    const-string v0, "6z"

    const-string v9, "\u53d1"

    invoke-static {v0, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v10, 0x5

    aput-object v0, p0, v10

    const-string v0, "7z"

    const-string v10, "\u4e2d"

    invoke-static {v0, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v11, 0x6

    aput-object v0, p0, v11

    .line 1600
    const-string v0, "E"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v1, 0x7

    aput-object v0, p0, v1

    const-string v0, "S"

    invoke-static {v0, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x8

    aput-object v0, p0, v1

    const-string v0, "W"

    invoke-static {v0, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x9

    aput-object v0, p0, v1

    const-string v0, "N"

    invoke-static {v0, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0xa

    aput-object v0, p0, v1

    const-string v0, "P"

    invoke-static {v0, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0xb

    aput-object v0, p0, v1

    const-string v0, "F"

    invoke-static {v0, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0xc

    aput-object v0, p0, v1

    const-string v0, "C"

    invoke-static {v0, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0xd

    aput-object v0, p0, v1

    .line 1597
    invoke-static {p0}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object p0

    .line 1602
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_0

    return-object p0

    .line 1603
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    if-ge p0, v6, :cond_1

    return-object p1

    .line 1604
    :cond_1
    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 v0, 0x6d

    const-string v1, ""

    if-eq p0, v0, :cond_4

    const/16 v0, 0x70

    if-eq p0, v0, :cond_3

    const/16 v0, 0x73

    if-eq p0, v0, :cond_2

    move-object p0, v1

    goto :goto_0

    :cond_2
    const-string p0, "\u7d22"

    goto :goto_0

    :cond_3
    const-string p0, "\u7b52"

    goto :goto_0

    :cond_4
    const-string p0, "\u4e07"

    .line 1605
    :goto_0
    const-string v0, "r"

    const/4 v3, 0x0

    invoke-static {p1, v0, v2, v6, v3}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v1, "\u8d64"

    :cond_5
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final traceOrders()V
    .locals 14

    .line 996
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hookedTiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hand:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_4

    .line 997
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hand:Ljava/util/List;

    move-object v1, v0

    check-cast v1, Ljava/lang/Iterable;

    const-string v0, ","

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    const/16 v8, 0x3e

    const/4 v9, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v1 .. v9}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hookedTiles:Ljava/util/List;

    move-object v3, v2

    check-cast v3, Ljava/lang/Iterable;

    move-object v4, v0

    check-cast v4, Ljava/lang/CharSequence;

    new-instance v9, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$$ExternalSyntheticLambda0;

    invoke-direct {v9}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$$ExternalSyntheticLambda0;-><init>()V

    const/16 v10, 0x1e

    const/4 v11, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v3 .. v11}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "#"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 998
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->lastOrderSignature:Ljava/lang/String;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-void

    .line 999
    :cond_1
    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->lastOrderSignature:Ljava/lang/String;

    .line 1000
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hookedTiles:Ljava/util/List;

    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    const-string v1, " "

    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    new-instance v8, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$$ExternalSyntheticLambda1;

    invoke-direct {v8}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$$ExternalSyntheticLambda1;-><init>()V

    const/16 v9, 0x1e

    const/4 v10, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v2 .. v10}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 1003
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hand:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    .line 1658
    instance-of v3, v2, Ljava/util/Collection;

    const/4 v5, 0x2

    const-string v6, "r"

    const/4 v7, 0x0

    if-eqz v3, :cond_2

    move-object v3, v2

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    move v3, v7

    goto :goto_1

    .line 1660
    :cond_2
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v3, v7

    :cond_3
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 1003
    sget-object v9, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->Companion:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;

    invoke-virtual {v9, v8}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;->canonicalTile$MajsoulHookProbe_arm64Release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v6, v7, v5, v4}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    add-int/lit8 v3, v3, 0x1

    if-gez v3, :cond_3

    .line 1660
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwCountOverflow()V

    goto :goto_0

    .line 1004
    :cond_4
    :goto_1
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hookedTiles:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    .line 1662
    instance-of v8, v2, Ljava/util/Collection;

    if-eqz v8, :cond_5

    move-object v8, v2

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_5

    goto :goto_3

    .line 1664
    :cond_5
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v8, v7

    :cond_6
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;

    .line 1004
    sget-object v10, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->Companion:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;

    invoke-virtual {v9}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->getTile()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;->canonicalTile$MajsoulHookProbe_arm64Release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v6, v7, v5, v4}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_6

    add-int/lit8 v8, v8, 0x1

    if-gez v8, :cond_6

    .line 1664
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwCountOverflow()V

    goto :goto_2

    :cond_7
    move v7, v8

    .line 1665
    :goto_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1005
    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;

    .line 1007
    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hand:Ljava/util/List;

    move-object v5, v4

    check-cast v5, Ljava/lang/Iterable;

    move-object v6, v0

    check-cast v6, Ljava/lang/CharSequence;

    const/16 v12, 0x3e

    const/4 v13, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v5 .. v13}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1008
    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hand:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hookedTiles:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "order="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ";views="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ";reds="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ";hand="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ";views_n="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1005
    const-string v0, "HINT_ORDER"

    invoke-virtual {v3, v0, p0}, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->note(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    :goto_4
    return-void
.end method

.method private static final traceOrders$lambda$14(Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;)Ljava/lang/CharSequence;
    .locals 3

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 997
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->getTile()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->getNormX()D

    move-result-wide v1

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "@"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    return-object p0
.end method

.method private static final traceOrders$lambda$15(Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;)Ljava/lang/CharSequence;
    .locals 4

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1001
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->Companion:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->getTile()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;->canonicalTile$MajsoulHookProbe_arm64Release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->getNormX()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v2, 0x1

    invoke-static {p0, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p0

    const-string v2, "%.3f"

    invoke-static {v1, v2, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "format(...)"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "@"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    return-object p0
.end method


# virtual methods
.method public final close()V
    .locals 1

    const/4 v0, 0x0

    .line 954
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->result:Lorg/json/JSONObject;

    .line 955
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hookedTiles:Ljava/util/List;

    .line 956
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hookedButtons:Ljava/util/Map;

    .line 957
    const-string v0, ""

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->lastOrderSignature:Ljava/lang/String;

    .line 958
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->reset()V

    .line 959
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->detach()V

    return-void
.end method

.method public final configurationChanged()V
    .locals 1

    .line 964
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hookedTiles:Ljava/util/List;

    .line 965
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hookedButtons:Ljava/util/Map;

    .line 966
    const-string v0, ""

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->lastOrderSignature:Ljava/lang/String;

    const/4 v0, 0x0

    .line 967
    iput v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->sourceW:I

    .line 968
    iput v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->sourceH:I

    .line 969
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->detach()V

    .line 970
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->result:Lorg/json/JSONObject;

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->update(Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method public final describeGeometry()Lkotlin/Pair;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 975
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->root:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 976
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    if-lez v3, :cond_0

    goto :goto_0

    :cond_0
    move-object v2, v1

    :goto_0
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->display:Landroid/util/DisplayMetrics;

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    :goto_1
    if-eqz v0, :cond_3

    .line 977
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    if-lez v3, :cond_2

    move-object v1, v0

    :cond_2
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_2

    :cond_3
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->display:Landroid/util/DisplayMetrics;

    iget p0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 978
    :goto_2
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {v0, p0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p0

    return-object p0
.end method

.method public final setLanguageTag(Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, p1, v2, v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->setLanguageTag$default(Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;Ljava/lang/String;ZILjava/lang/Object;)V

    return-void
.end method

.method public final setLanguageTag(Ljava/lang/String;Z)V
    .locals 2

    .line 668
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->languageSeeded:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->seedLanguage()Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object v0

    .line 669
    :goto_0
    sget-object v1, Lcom/yefeng/majmax/hookprobe/helper/GameMenuText;->INSTANCE:Lcom/yefeng/majmax/hookprobe/helper/GameMenuText;

    invoke-virtual {v1, p1, v0}, Lcom/yefeng/majmax/hookprobe/helper/GameMenuText;->languageOf(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz p2, :cond_2

    .line 670
    check-cast p1, Ljava/lang/CharSequence;

    if-eqz p1, :cond_2

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hostTagSeen:Z

    .line 671
    :cond_2
    :goto_1
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    if-ne v0, p1, :cond_3

    iget-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->languageSeeded:Z

    if-eqz p1, :cond_3

    return-void

    .line 672
    :cond_3
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    .line 673
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->languageSeeded:Z

    .line 675
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->root:Landroid/widget/FrameLayout;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_4

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->renderHints()V

    :cond_4
    return-void
.end method

.method public final show()V
    .locals 1

    .line 744
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->render(Ljava/util/List;)V

    return-void
.end method

.method public final update(Lorg/json/JSONObject;)V
    .locals 4

    const-string v0, "value"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 747
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->result:Lorg/json/JSONObject;

    .line 748
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->extractHand(Lorg/json/JSONObject;)Ljava/util/List;

    move-result-object p1

    .line 749
    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hand:Ljava/util/List;

    .line 759
    :cond_0
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hand:Ljava/util/List;

    check-cast p1, Ljava/util/Collection;

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hookedTiles:Ljava/util/List;

    check-cast p1, Ljava/util/Collection;

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    .line 760
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hand:Ljava/util/List;

    check-cast p1, Ljava/lang/Iterable;

    .line 1634
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$update$$inlined$groupingBy$1;

    invoke-direct {v0, p1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$update$$inlined$groupingBy$1;-><init>(Ljava/lang/Iterable;)V

    check-cast v0, Lkotlin/collections/Grouping;

    .line 760
    invoke-static {v0}, Lkotlin/collections/GroupingKt;->eachCount(Lkotlin/collections/Grouping;)Ljava/util/Map;

    move-result-object p1

    .line 761
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hookedTiles:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .line 1635
    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$update$$inlined$groupingBy$2;

    invoke-direct {v1, v0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$update$$inlined$groupingBy$2;-><init>(Ljava/lang/Iterable;)V

    check-cast v1, Lkotlin/collections/Grouping;

    .line 761
    invoke-static {v1}, Lkotlin/collections/GroupingKt;->eachCount(Lkotlin/collections/Grouping;)Ljava/util/Map;

    move-result-object v0

    .line 762
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 763
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hookedTiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hand:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "views="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ";hand="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HAND_SHAPE"

    invoke-virtual {p1, v1, v0}, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->note(Ljava/lang/String;Ljava/lang/String;)V

    .line 764
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hookedTiles:Ljava/util/List;

    .line 768
    :cond_1
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->traceOrders()V

    .line 769
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->renderHints()V

    return-void
.end method

.method public final updateHookedButtons(Lorg/json/JSONArray;II)V
    .locals 12

    const-string v0, "buttons"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-lez p2, :cond_0

    if-lez p3, :cond_0

    .line 900
    iput p2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->sourceW:I

    .line 901
    iput p3, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->sourceH:I

    .line 903
    :cond_0
    new-instance p2, Ljava/util/HashMap;

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p3

    invoke-direct {p2, p3}, Ljava/util/HashMap;-><init>(I)V

    .line 904
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p3

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p3, :cond_4

    .line 905
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_1

    goto :goto_1

    .line 906
    :cond_1
    const-string v2, "key"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 907
    const-string v3, "nx"

    const-wide/high16 v4, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {v1, v3, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    .line 908
    const-string v3, "ny"

    invoke-virtual {v1, v3, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    .line 909
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v1, v2

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-static {v6, v7}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-static {v8, v9}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    move-result v1

    if-nez v1, :cond_3

    const-wide v3, -0x408b851eb851eb85L    # -0.005

    cmpg-double v1, v6, v3

    if-ltz v1, :cond_3

    const-wide v10, 0x3ff0147ae147ae14L    # 1.005

    cmpl-double v1, v6, v10

    if-gtz v1, :cond_3

    cmpg-double v1, v8, v3

    if-ltz v1, :cond_3

    cmpl-double v1, v8, v10

    if-lez v1, :cond_2

    goto :goto_1

    .line 911
    :cond_2
    move-object v1, p2

    check-cast v1, Ljava/util/Map;

    new-instance v10, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedButton;

    move-object v3, v10

    move-object v4, v2

    move-wide v5, v6

    move-wide v7, v8

    invoke-direct/range {v3 .. v8}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedButton;-><init>(Ljava/lang/String;DD)V

    invoke-interface {v1, v2, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 913
    :cond_4
    invoke-virtual {p2}, Ljava/util/HashMap;->isEmpty()Z

    move-result p1

    const-string p3, "BUTTON_COORDS"

    if-eqz p1, :cond_5

    .line 914
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hookedButtons:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "kept=0;cleared="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p3, v0}, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->note(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 915
    :cond_5
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hookedButtons:Ljava/util/Map;

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    .line 916
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;

    .line 918
    invoke-virtual {p2}, Ljava/util/HashMap;->size()I

    move-result v0

    invoke-virtual {p2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    const-string v2, "<get-keys>(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->sorted(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    const-string v1, ","

    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    const/16 v9, 0x3e

    const/4 v10, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v2 .. v10}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "kept="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ";keys="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 916
    invoke-virtual {p1, p3, v0}, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->note(Ljava/lang/String;Ljava/lang/String;)V

    .line 921
    :cond_6
    :goto_2
    check-cast p2, Ljava/util/Map;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hookedButtons:Ljava/util/Map;

    .line 922
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->renderHints()V

    return-void
.end method

.method public final updateHookedCoords(Lorg/json/JSONArray;)V
    .locals 1

    const-string v0, "coords"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 808
    invoke-virtual {p0, p1, v0, v0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->updateHookedCoords(Lorg/json/JSONArray;II)V

    return-void
.end method

.method public final updateHookedCoords(Lorg/json/JSONArray;II)V
    .locals 8

    const-string v0, "coords"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-lez p2, :cond_0

    if-lez p3, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 826
    iput p2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->sourceW:I

    .line 827
    iput p3, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->sourceH:I

    :cond_1
    if-eqz v0, :cond_2

    .line 829
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_2
    const-string v1, "none"

    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 830
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->lastSourceNote:Ljava/lang/String;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    .line 831
    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->lastSourceNote:Ljava/lang/String;

    .line 832
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;

    if-eqz v0, :cond_3

    .line 834
    const-string v2, "wrapped"

    goto :goto_2

    :cond_3
    const-string v2, "legacy_bare_array"

    :goto_2
    if-eqz v0, :cond_4

    goto :goto_3

    .line 835
    :cond_4
    iget p2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->sourceW:I

    :goto_3
    if-eqz v0, :cond_5

    goto :goto_4

    .line 836
    :cond_5
    iget p3, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->sourceH:I

    :goto_4
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "reason="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ";sourceW="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, ";sourceH="

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ";coords="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 832
    const-string p3, "HOOK_SOURCE"

    invoke-virtual {v1, p3, p2}, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->note(Ljava/lang/String;Ljava/lang/String;)V

    .line 839
    :cond_6
    sget-object p2, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->Companion:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;

    invoke-virtual {p2, p1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;->filterCoords$MajsoulHookProbe_arm64Release(Lorg/json/JSONArray;)Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$FilteredCoords;

    move-result-object p1

    .line 840
    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$FilteredCoords;->getKept()Ljava/util/List;

    move-result-object p2

    .line 841
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p3

    const-string v0, ";sample="

    const-string v1, ""

    const-string v2, "HOOK_COORDS"

    if-eqz p3, :cond_8

    .line 844
    sget-object p2, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;

    .line 846
    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$FilteredCoords;->getRejected()I

    move-result p3

    .line 847
    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$FilteredCoords;->getSample()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-lez v3, :cond_7

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$FilteredCoords;->getSample()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_7
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "kept=0;rejected="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 844
    invoke-virtual {p2, v2, p1}, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->note(Ljava/lang/String;Ljava/lang/String;)V

    .line 850
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hookedTiles:Ljava/util/List;

    .line 851
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->renderHints()V

    return-void

    .line 855
    :cond_8
    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$FilteredCoords;->getRejected()I

    move-result p3

    const-string v3, ";rejected="

    const-string v4, "kept="

    if-gtz p3, :cond_9

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hookedTiles:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-eq p3, v5, :cond_b

    .line 856
    :cond_9
    sget-object p3, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;

    .line 858
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$FilteredCoords;->getRejected()I

    move-result v6

    .line 859
    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$FilteredCoords;->getSample()Ljava/lang/String;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    invoke-interface {v7}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-lez v7, :cond_a

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$FilteredCoords;->getSample()Ljava/lang/String;

    move-result-object v1

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 856
    invoke-virtual {p3, v2, v0}, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->note(Ljava/lang/String;Ljava/lang/String;)V

    .line 871
    :cond_b
    invoke-direct {p0, p2}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->sortAndValidate(Ljava/util/List;)Ljava/util/List;

    move-result-object p3

    if-nez p3, :cond_c

    .line 873
    sget-object p3, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;

    .line 875
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$FilteredCoords;->getRejected()I

    move-result p1

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hand:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ";hand="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 873
    const-string p2, "COORD_UNSTABLE"

    invoke-virtual {p3, p2, p1}, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->note(Ljava/lang/String;Ljava/lang/String;)V

    .line 877
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->renderHints()V

    return-void

    .line 881
    :cond_c
    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->hookedTiles:Ljava/util/List;

    .line 882
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->traceOrders()V

    .line 883
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->renderHints()V

    return-void
.end method
