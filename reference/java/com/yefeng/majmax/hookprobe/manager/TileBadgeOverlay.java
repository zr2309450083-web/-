package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import android.graphics.Rect;
import android.util.DisplayMetrics;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.ViewTreeObserver;
import android.view.WindowManager;
import android.view.WindowMetrics;
import android.widget.FrameLayout;
import androidx.core.app.NotificationCompat;
import com.google.common.primitives.Ints;
import com.yefeng.majmax.hookprobe.helper.GameMenuText;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Triple;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.Grouping;
import kotlin.collections.GroupingKt;
import kotlin.collections.IntIterator;
import kotlin.collections.MapsKt;
import kotlin.collections.SetsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.math.MathKt;
import kotlin.ranges.RangesKt;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: TileBadgeOverlay.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000È\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u000f\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0010\u0007\n\u0002\b\t\b\u0001\u0018\u0000 l2\u00020\u0001:\u0007lmnopqrB\u001b\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\u001c\u0010\r\u001a\u00020\u000e2\b\u0010\u000f\u001a\u0004\u0018\u00010\u00102\b\b\u0002\u0010\u0004\u001a\u00020\u000bH\u0007J\b\u0010\u0011\u001a\u00020\tH\u0002J\b\u0010\u0012\u001a\u00020\u000eH\u0002J\u0006\u00107\u001a\u00020\u000eJ\u000e\u00108\u001a\u00020\u000e2\u0006\u00109\u001a\u00020\u001fJ\b\u0010:\u001a\u00020\u000eH\u0002J\u0016\u0010;\u001a\b\u0012\u0004\u0012\u00020.0\u001d2\u0006\u0010<\u001a\u00020=H\u0002J\u000e\u0010>\u001a\u00020\u000e2\u0006\u0010?\u001a\u00020=J\u001e\u0010>\u001a\u00020\u000e2\u0006\u0010?\u001a\u00020=2\u0006\u0010%\u001a\u00020&2\u0006\u0010'\u001a\u00020&J\u001e\u0010@\u001a\u00020\u000e2\u0006\u0010A\u001a\u00020=2\u0006\u0010%\u001a\u00020&2\u0006\u0010'\u001a\u00020&J\u001e\u0010B\u001a\n\u0012\u0004\u0012\u00020!\u0018\u00010\u001d2\f\u0010C\u001a\b\u0012\u0004\u0012\u00020!0\u001dH\u0002J\u0006\u0010D\u001a\u00020\u000eJ\u0006\u0010E\u001a\u00020\u000eJ\u0012\u0010F\u001a\u000e\u0012\u0004\u0012\u00020&\u0012\u0004\u0012\u00020&0GJ\b\u0010H\u001a\u00020\u000eH\u0002J\u0016\u0010I\u001a\b\u0012\u0004\u0012\u00020,0\u001d2\u0006\u0010<\u001a\u00020=H\u0002J\u0010\u0010J\u001a\u00020K2\u0006\u0010L\u001a\u00020\u001bH\u0002J\u0016\u0010M\u001a\b\u0012\u0004\u0012\u00020\u00100\u001d2\u0006\u00109\u001a\u00020\u001fH\u0002J\u0018\u0010N\u001a\b\u0012\u0004\u0012\u00020\u00100\u001d2\b\u0010O\u001a\u0004\u0018\u00010=H\u0002J\u0016\u0010P\u001a\u00020\u000e2\f\u0010Q\u001a\b\u0012\u0004\u0012\u00020,0\u001dH\u0002J$\u0010P\u001a\u00020\u000e2\f\u0010Q\u001a\b\u0012\u0004\u0012\u00020,0\u001d2\f\u0010R\u001a\b\u0012\u0004\u0012\u00020.0\u001dH\u0002J,\u0010S\u001a\u00020\u000e2\u0006\u0010L\u001a\u00020\u001b2\f\u0010Q\u001a\b\u0012\u0004\u0012\u00020,0\u001d2\f\u0010R\u001a\b\u0012\u0004\u0012\u00020.0\u001dH\u0002J\u0010\u0010T\u001a\u00020\u000b2\u0006\u0010L\u001a\u00020\u001bH\u0002J\u0010\u0010U\u001a\u00020\u000e2\u0006\u0010L\u001a\u00020\u001bH\u0002J\b\u0010V\u001a\u00020\u000eH\u0002J4\u0010W\u001a\u00020\u000b2\u0006\u0010L\u001a\u00020\u001b2\f\u0010Q\u001a\b\u0012\u0004\u0012\u00020,0\u001d2\f\u0010R\u001a\b\u0012\u0004\u0012\u00020.0\u001d2\u0006\u0010X\u001a\u00020*H\u0002J6\u0010Y\u001a\u00020\u000e2\u0006\u0010L\u001a\u00020\u001b2\f\u0010R\u001a\b\u0012\u0004\u0012\u00020.0\u001d2\u0006\u0010Z\u001a\u00020[2\u0006\u0010\\\u001a\u00020&2\u0006\u0010]\u001a\u00020&H\u0002J\u0010\u0010^\u001a\u00020_2\u0006\u0010`\u001a\u00020,H\u0002J(\u0010^\u001a\u00020_2\u0006\u0010a\u001a\u00020\u00102\u0006\u0010b\u001a\u00020\u00102\u0006\u0010c\u001a\u00020&2\u0006\u0010d\u001a\u00020\u000bH\u0002J\u0010\u0010e\u001a\u00020\u00102\u0006\u0010f\u001a\u00020\u0010H\u0002J\u0010\u0010g\u001a\u00020&2\u0006\u00109\u001a\u00020&H\u0002J\u0018\u0010h\u001a\u00020&2\u0006\u0010i\u001a\u00020j2\u0006\u0010]\u001a\u00020&H\u0002J\b\u0010k\u001a\u00020\u000eH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\u000bX\u0082\u000e¢\u0006\u0002\n\u0000R\u0018\u0010\u0013\u001a\n \u0015*\u0004\u0018\u00010\u00140\u0014X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0016R\u0018\u0010\u0017\u001a\n \u0015*\u0004\u0018\u00010\u00180\u0018X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0019R\u0010\u0010\u001a\u001a\u0004\u0018\u00010\u001bX\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\u001c\u001a\b\u0012\u0004\u0012\u00020\u00100\u001dX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u001e\u001a\u0004\u0018\u00010\u001fX\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010 \u001a\b\u0012\u0004\u0012\u00020!0\u001dX\u0082\u000e¢\u0006\u0002\n\u0000R\u001a\u0010\"\u001a\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020$0#X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020&X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010'\u001a\u00020&X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020\u0010X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020*X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010+\u001a\b\u0012\u0004\u0012\u00020,0\u001dX\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010-\u001a\b\u0012\u0004\u0012\u00020.0\u001dX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010/\u001a\u00020\u000bX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00100\u001a\u0004\u0018\u000101X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00102\u001a\u0004\u0018\u000103X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u00104\u001a\u00020\u0010X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u00105\u001a\u000206X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006s"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;", "", "context", "Landroid/content/Context;", "host", "Landroid/view/ViewGroup;", "<init>", "(Landroid/content/Context;Landroid/view/ViewGroup;)V", "language", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "languageSeeded", "", "hostTagSeen", "setLanguageTag", "", "tag", "", "seedLanguage", "refreshLanguage", "windows", "Landroid/view/WindowManager;", "kotlin.jvm.PlatformType", "Landroid/view/WindowManager;", "display", "Landroid/util/DisplayMetrics;", "Landroid/util/DisplayMetrics;", "root", "Landroid/widget/FrameLayout;", "hand", "", "result", "Lorg/json/JSONObject;", "hookedTiles", "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;", "hookedButtons", "", "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedButton;", "sourceW", "", "sourceH", "lastOrderSignature", "renderGeneration", "", "pendingHints", "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$DiscardHint;", "pendingButtonHints", "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;", "pendingAwaitingLayout", "preDrawListener", "Landroid/view/ViewTreeObserver$OnPreDrawListener;", "globalLayoutListener", "Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;", "lastSourceNote", "layout", "Landroid/view/WindowManager$LayoutParams;", "show", "update", "value", "renderHints", "parseButtonHints", "rows", "Lorg/json/JSONArray;", "updateHookedCoords", "coords", "updateHookedButtons", "buttons", "sortAndValidate", "list", "close", "configurationChanged", "describeGeometry", "Lkotlin/Pair;", "traceOrders", "parseHints", "measureMapping", "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;", "frame", "extractHand", "parseTiles", "array", "render", "hints", "buttonHints", "schedulePlacement", "isMeasured", "awaitLayout", "cancelAwait", "placeBadges", "gen", "placeButtonBadges", "mapping", "Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;", "frameWidth", "frameHeight", "createBadgeCard", "Lcom/yefeng/majmax/hookprobe/manager/CatHintView;", "hint", "action", "percent", "rank", "hasWeight", "tileDisplayName", "tile", "dp", "pxFromReference", "referencePx", "", "detach", "Companion", "MappingResult", "FilteredCoords", "HookedTile", "DiscardHint", "HookedButton", "ButtonHint", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class TileBadgeOverlay {
    private static final float BADGE_ACTION_TEXT_SP = 10.0f;
    private static final int BADGE_GAP_DP = 1;
    private static final float BADGE_HEIGHT_MAX_OF_FRAME = 0.065f;
    private static final float BADGE_HEIGHT_MIN_OF_FRAME = 0.03f;
    private static final float BADGE_WEIGHT_TEXT_SP = 9.0f;
    private static final float BADGE_WIDTH_TO_TILE_PITCH = 0.94f;
    private static final float CARD_HEIGHT_MAX_OF_FRAME = 0.16f;
    private static final float CARD_HEIGHT_MIN_OF_FRAME = 0.045f;
    private static final float EDGE_INSET_REF = 2.0f;
    private static final double EPS = 0.005d;
    private static final float HAND_CARD_ASPECT = 1.36f;
    private static final float MAX_TILE_PITCH_OF_FRAME_WIDTH = 0.055f;
    private static final float MIN_BADGE_HEIGHT_REF = 20.0f;
    private static final float MIN_TILE_PITCH_OF_FRAME_WIDTH = 0.03f;
    private static final float REFERENCE_FRAME_HEIGHT = 1080.0f;
    private static final float TILE_FACE_HEIGHT_OF_FRAME = 0.065f;
    private static final float TILE_PITCH_OF_FRAME_WIDTH = 0.04f;
    private static final double TILE_PITCH_TOLERANCE = 0.15d;
    private static final float TILE_TOP_OFFSET_OF_FRAME_HEIGHT = 0.0694f;
    private final Context context;
    private final DisplayMetrics display;
    private ViewTreeObserver.OnGlobalLayoutListener globalLayoutListener;
    private List<String> hand;
    private Map<String, HookedButton> hookedButtons;
    private List<HookedTile> hookedTiles;
    private final ViewGroup host;
    private boolean hostTagSeen;
    private ManagerLanguage language;
    private boolean languageSeeded;
    private String lastOrderSignature;
    private String lastSourceNote;
    private final WindowManager.LayoutParams layout;
    private boolean pendingAwaitingLayout;
    private List<ButtonHint> pendingButtonHints;
    private List<DiscardHint> pendingHints;
    private ViewTreeObserver.OnPreDrawListener preDrawListener;
    private long renderGeneration;
    private JSONObject result;
    private FrameLayout root;
    private int sourceH;
    private int sourceW;
    private final WindowManager windows;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;
    private static final Set<String> DISCARD_KINDS = SetsKt.setOf(new String[]{"discard", "riichi"});
    private static final Set<String> BUTTON_KINDS = SetsKt.setOf(new String[]{"chi", "pon", "kan", "riichi", "hora", "abort", "kita", "pass"});
    private static final Map<String, String> KIND_TO_BUTTON_KEY = MapsKt.mapOf(new Pair[]{TuplesKt.to("chi", "chi"), TuplesKt.to("pon", "pon"), TuplesKt.to("kan", "kan"), TuplesKt.to("riichi", "riichi"), TuplesKt.to("hora", "hora"), TuplesKt.to("abort", "abort"), TuplesKt.to("kita", "kita"), TuplesKt.to("pass", "pass")});
    private static final Map<String, String> KIND_DISPLAY_NAME = MapsKt.mapOf(new Pair[]{TuplesKt.to("chi", "吃"), TuplesKt.to("pon", "碰"), TuplesKt.to("kan", "杠"), TuplesKt.to("riichi", "立"), TuplesKt.to("hora", "和"), TuplesKt.to("abort", "流局"), TuplesKt.to("kita", "拔北"), TuplesKt.to("pass", "跳过")});
    private static final Map<String, String> BUTTON_NEUTRAL_NAME = MapsKt.mapOf(new Pair[]{TuplesKt.to("chi", "吃"), TuplesKt.to("pon", "碰"), TuplesKt.to("kan", "杠"), TuplesKt.to("riichi", "立直"), TuplesKt.to("hora", "和了"), TuplesKt.to("abort", "流局"), TuplesKt.to("kita", "拔北"), TuplesKt.to("pass", "跳过")});
    private static final Map<String, String> HONOR_TO_Z = MapsKt.mapOf(new Pair[]{TuplesKt.to("E", "1z"), TuplesKt.to("S", "2z"), TuplesKt.to("W", "3z"), TuplesKt.to("N", "4z"), TuplesKt.to("P", "5z"), TuplesKt.to("F", "6z"), TuplesKt.to("C", "7z")});

    public final void setLanguageTag(String str) {
        setLanguageTag$default(this, str, false, 2, null);
    }

    /* JADX INFO: compiled from: TileBadgeOverlay.kt */
    @Metadata(d1 = {"\u0000\u009a\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u0006\n\u0000\n\u0002\u0010\"\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010$\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u0007\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u000f\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\r\b\u0086\u0003\u0018\u00002\u00020\u0001:\u0003cdeB\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J'\u0010\u000e\u001a\u00020\b2\u0006\u0010\u000f\u001a\u00020\b2\u0006\u0010\u0010\u001a\u00020\u00112\b\b\u0002\u0010\u0012\u001a\u00020\u0013H\u0000¢\u0006\u0002\b\u0014J\u0015\u0010*\u001a\u00020+2\u0006\u0010,\u001a\u00020-H\u0000¢\u0006\u0002\b.J\u0015\u0010/\u001a\u00020\b2\u0006\u00100\u001a\u00020\bH\u0000¢\u0006\u0002\b1J)\u00102\u001a\b\u0012\u0004\u0012\u000204032\u0006\u00105\u001a\u00020-2\f\u00106\u001a\b\u0012\u0004\u0012\u00020\b0\u0007H\u0000¢\u0006\u0002\b7J'\u00108\u001a\u0004\u0018\u00010\u001b2\f\u00109\u001a\b\u0012\u0004\u0012\u00020:032\u0006\u0010;\u001a\u00020<H\u0000¢\u0006\u0004\b=\u0010>J\u001f\u0010?\u001a\u0004\u0018\u00010\u00172\f\u0010@\u001a\b\u0012\u0004\u0012\u00020\u001703H\u0000¢\u0006\u0004\bA\u0010BJ)\u0010C\u001a\u0010\u0012\u0004\u0012\u00020\u0017\u0012\u0004\u0012\u00020\u001b\u0018\u00010D2\f\u00109\u001a\b\u0012\u0004\u0012\u00020:03H\u0000¢\u0006\u0002\bEJ7\u0010F\u001a\u0004\u0018\u00010G2\f\u00109\u001a\b\u0012\u0004\u0012\u00020:032\b\u0010;\u001a\u0004\u0018\u00010<2\u0006\u0010H\u001a\u00020\u001b2\u0006\u0010I\u001a\u00020\u001bH\u0000¢\u0006\u0002\bJJ7\u0010K\u001a\u0004\u0018\u00010L2\u0006\u0010M\u001a\u00020\u001b2\u0006\u0010N\u001a\u00020\u001b2\u0006\u0010O\u001a\u00020\u001b2\u0006\u0010P\u001a\u00020\u001b2\u0006\u0010I\u001a\u00020\u001bH\u0000¢\u0006\u0002\bQJ\u0015\u0010N\u001a\u00020\u001b2\u0006\u0010I\u001a\u00020\u001bH\u0000¢\u0006\u0002\bRJ1\u0010S\u001a\u00020T2\f\u0010U\u001a\b\u0012\u0004\u0012\u00020V032\f\u00109\u001a\b\u0012\u0004\u0012\u00020:032\u0006\u0010;\u001a\u00020<H\u0000¢\u0006\u0002\bWJ]\u0010X\u001a\u00020Y2\u0006\u0010Z\u001a\u00020\u001b2\u0006\u0010[\u001a\u00020\u001b2\u0006\u0010H\u001a\u00020\u001b2\u0006\u0010I\u001a\u00020\u001b2\u0006\u0010\\\u001a\u00020\u001b2\u0006\u0010]\u001a\u00020\u001b2\u0006\u0010^\u001a\u00020\u001b2\u0006\u0010_\u001a\u00020\u001b2\u0006\u0010`\u001a\u00020\u001b2\u0006\u0010a\u001a\u00020\u001bH\u0000¢\u0006\u0002\bbR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\b0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\t\u001a\b\u0012\u0004\u0012\u00020\b0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\b0\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\f\u001a\u000e\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\b0\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\b0\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0015\u001a\u000e\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\b0\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0017X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0017X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u0017X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u001bX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u0017X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u0017X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u0017X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020\u0017X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\u0017X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020\u0017X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020\u0017X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020\u0017X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020\u0017X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010&\u001a\u00020\u0017X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010'\u001a\u00020\u0017X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020\u0017X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020\u0017X\u0082T¢\u0006\u0002\n\u0000¨\u0006f"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;", "", "<init>", "()V", "EPS", "", "DISCARD_KINDS", "", "", "BUTTON_KINDS", "KIND_TO_BUTTON_KEY", "", "KIND_DISPLAY_NAME", "BUTTON_NEUTRAL_NAME", "actionLabel", "kind", "language", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "neutral", "", "actionLabel$MajsoulHookProbe_arm64Release", "HONOR_TO_Z", "TILE_TOP_OFFSET_OF_FRAME_HEIGHT", "", "CARD_HEIGHT_MIN_OF_FRAME", "CARD_HEIGHT_MAX_OF_FRAME", "BADGE_GAP_DP", "", "TILE_FACE_HEIGHT_OF_FRAME", "BADGE_WIDTH_TO_TILE_PITCH", "TILE_PITCH_OF_FRAME_WIDTH", "TILE_PITCH_TOLERANCE", "MIN_TILE_PITCH_OF_FRAME_WIDTH", "MAX_TILE_PITCH_OF_FRAME_WIDTH", "BADGE_HEIGHT_MIN_OF_FRAME", "BADGE_HEIGHT_MAX_OF_FRAME", "BADGE_ACTION_TEXT_SP", "BADGE_WEIGHT_TEXT_SP", "HAND_CARD_ASPECT", "REFERENCE_FRAME_HEIGHT", "EDGE_INSET_REF", "MIN_BADGE_HEIGHT_REF", "filterCoords", "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$FilteredCoords;", "coords", "Lorg/json/JSONArray;", "filterCoords$MajsoulHookProbe_arm64Release", "canonicalTile", "tile", "canonicalTile$MajsoulHookProbe_arm64Release", "resolveButtonHints", "", "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;", "rows", "visibleKeys", "resolveButtonHints$MajsoulHookProbe_arm64Release", "estimateCardHeightPx", "views", "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;", "mapping", "Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;", "estimateCardHeightPx$MajsoulHookProbe_arm64Release", "(Ljava/util/List;Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;)Ljava/lang/Integer;", "medianOf", "values", "medianOf$MajsoulHookProbe_arm64Release", "(Ljava/util/List;)Ljava/lang/Float;", "deriveTilePitchSourcePx", "Lkotlin/Pair;", "deriveTilePitchSourcePx$MajsoulHookProbe_arm64Release", "deriveBadgeSizePx", "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgeSize;", "frameWidth", "frameHeight", "deriveBadgeSizePx$MajsoulHookProbe_arm64Release", "computeBadgeTop", "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgeVertical;", "anchorY", "tileTopOffsetPx", "badgeHeightPx", "gapPx", "computeBadgeTop$MajsoulHookProbe_arm64Release", "tileTopOffsetPx$MajsoulHookProbe_arm64Release", "computeBadgePlacement", "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgePlacement;", "hints", "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$DiscardHint;", "computeBadgePlacement$MajsoulHookProbe_arm64Release", "buildMapping", "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;", "sourceW", "sourceH", "frameOriginX", "frameOriginY", "viewportLeft", "viewportTop", "viewportW", "viewportH", "buildMapping$MajsoulHookProbe_arm64Release", "BadgePlacement", "BadgeSize", "BadgeVertical", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final class Companion {

        /* JADX INFO: compiled from: TileBadgeOverlay.kt */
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

        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public static /* synthetic */ String actionLabel$MajsoulHookProbe_arm64Release$default(Companion companion, String str, ManagerLanguage managerLanguage, boolean z, int i, Object obj) {
            if ((i & 4) != 0) {
                z = false;
            }
            return companion.actionLabel$MajsoulHookProbe_arm64Release(str, managerLanguage, z);
        }

        public final String actionLabel$MajsoulHookProbe_arm64Release(String kind, ManagerLanguage language, boolean neutral) {
            String str;
            Intrinsics.checkNotNullParameter(kind, "kind");
            Intrinsics.checkNotNullParameter(language, "language");
            if (Intrinsics.areEqual(kind, "discard")) {
                str = "切";
            } else {
                str = (String) (neutral ? TileBadgeOverlay.BUTTON_NEUTRAL_NAME : TileBadgeOverlay.KIND_DISPLAY_NAME).get(kind);
                if (str == null) {
                    str = kind;
                }
            }
            int i = WhenMappings.$EnumSwitchMapping$0[language.ordinal()];
            if (i == 1) {
                return str;
            }
            if (i == 2) {
                int iHashCode = kind.hashCode();
                if (iHashCode == 105944) {
                    return !kind.equals("kan") ? str : "槓";
                }
                if (iHashCode != 3292235) {
                    return (iHashCode == 3433489 && kind.equals("pass")) ? "跳過" : str;
                }
                return !kind.equals("kita") ? str : "拔北";
            }
            if (i == 3) {
                switch (kind.hashCode()) {
                    case -931047854:
                        return !kind.equals("riichi") ? str : "Riichi";
                    case 98468:
                        return !kind.equals("chi") ? str : "Chi";
                    case 105944:
                        return !kind.equals("kan") ? str : "Kan";
                    case 111183:
                        return !kind.equals("pon") ? str : "Pon";
                    case 3208566:
                        return !kind.equals("hora") ? str : "Win";
                    case 3292235:
                        return !kind.equals("kita") ? str : "Kita";
                    case 3433489:
                        return !kind.equals("pass") ? str : "Pass";
                    case 92611376:
                        return !kind.equals("abort") ? str : "Draw";
                    case 1671366814:
                        return !kind.equals("discard") ? str : "Cut";
                    default:
                        return str;
                }
            }
            if (i != 4) {
                throw new NoWhenBranchMatchedException();
            }
            switch (kind.hashCode()) {
                case -931047854:
                    return !kind.equals("riichi") ? str : "リーチ";
                case 98468:
                    return !kind.equals("chi") ? str : "チー";
                case 105944:
                    return !kind.equals("kan") ? str : "カン";
                case 111183:
                    return !kind.equals("pon") ? str : "ポン";
                case 3208566:
                    return !kind.equals("hora") ? str : "和了";
                case 3292235:
                    return !kind.equals("kita") ? str : "北抜き";
                case 3433489:
                    return !kind.equals("pass") ? str : "パス";
                case 92611376:
                    return !kind.equals("abort") ? str : "流局";
                case 1671366814:
                    return !kind.equals("discard") ? str : "打";
                default:
                    return str;
            }
        }

        public final FilteredCoords filterCoords$MajsoulHookProbe_arm64Release(JSONArray coords) {
            Intrinsics.checkNotNullParameter(coords, "coords");
            ArrayList arrayList = new ArrayList(coords.length());
            StringBuilder sb = new StringBuilder();
            int length = coords.length();
            int i = 0;
            for (int i2 = 0; i2 < length; i2++) {
                JSONObject jSONObjectOptJSONObject = coords.optJSONObject(i2);
                if (jSONObjectOptJSONObject != null) {
                    String strOptString = jSONObjectOptJSONObject.optString("tile");
                    double dOptDouble = jSONObjectOptJSONObject.optDouble("nx", Double.NaN);
                    double dOptDouble2 = jSONObjectOptJSONObject.optDouble("ny", Double.NaN);
                    boolean zOptBoolean = jSONObjectOptJSONObject.optBoolean("last", false);
                    Intrinsics.checkNotNull(strOptString);
                    String str = strOptString;
                    if (!StringsKt.isBlank(str) && !Double.isInfinite(dOptDouble) && !Double.isNaN(dOptDouble) && !Double.isInfinite(dOptDouble2) && !Double.isNaN(dOptDouble2) && dOptDouble > -0.005d && dOptDouble < 1.005d && dOptDouble2 > -0.005d && dOptDouble2 < 1.005d) {
                        arrayList.add(new HookedTile(strOptString, dOptDouble, dOptDouble2, zOptBoolean));
                    } else {
                        i++;
                        if (sb.length() < 96 && !Double.isInfinite(dOptDouble) && !Double.isNaN(dOptDouble) && !Double.isInfinite(dOptDouble2) && !Double.isNaN(dOptDouble2)) {
                            if (sb.length() > 0) {
                                sb.append(' ');
                            }
                            if (StringsKt.isBlank(str)) {
                                str = "?";
                            }
                            StringBuilder sbAppend = sb.append(str).append('@');
                            StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
                            String str2 = String.format(Locale.ROOT, "%.3f", Arrays.copyOf(new Object[]{Double.valueOf(dOptDouble)}, 1));
                            Intrinsics.checkNotNullExpressionValue(str2, "format(...)");
                            StringBuilder sbAppend2 = sbAppend.append(str2).append(',');
                            StringCompanionObject stringCompanionObject2 = StringCompanionObject.INSTANCE;
                            String str3 = String.format(Locale.ROOT, "%.3f", Arrays.copyOf(new Object[]{Double.valueOf(dOptDouble2)}, 1));
                            Intrinsics.checkNotNullExpressionValue(str3, "format(...)");
                            sbAppend2.append(str3);
                        }
                    }
                }
            }
            String string = sb.toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            return new FilteredCoords(arrayList, i, string);
        }

        public final String canonicalTile$MajsoulHookProbe_arm64Release(String tile) {
            Intrinsics.checkNotNullParameter(tile, "tile");
            String string = StringsKt.trim(tile).toString();
            String str = string;
            if (str.length() == 0 || Intrinsics.areEqual(string, "null") || Intrinsics.areEqual(string, "?")) {
                return string;
            }
            String str2 = (String) TileBadgeOverlay.HONOR_TO_Z.get(string);
            if (str2 != null) {
                return str2;
            }
            if (!new Regex("^0([mps])$").matches(str)) {
                return string;
            }
            return "5" + string.charAt(1) + "r";
        }

        /* JADX WARN: Code duplicated, block: B:38:0x00cf  */
        /* JADX WARN: Code duplicated, block: B:39:0x00d1  */
        /* JADX WARN: Code duplicated, block: B:41:0x00db  */
        public final List<ButtonHint> resolveButtonHints$MajsoulHookProbe_arm64Release(JSONArray rows, Set<String> visibleKeys) {
            HashSet hashSet;
            String str;
            double d;
            double dDoubleValue;
            String str2;
            String str3;
            Intrinsics.checkNotNullParameter(rows, "rows");
            Intrinsics.checkNotNullParameter(visibleKeys, "visibleKeys");
            ArrayList arrayList = new ArrayList(4);
            HashSet hashSet2 = new HashSet();
            int length = rows.length();
            int i = 0;
            for (int i2 = 4; i < length && arrayList.size() < i2; i2 = 4) {
                JSONObject jSONObjectOptJSONObject = rows.optJSONObject(i);
                if (jSONObjectOptJSONObject == null) {
                    hashSet = hashSet2;
                } else {
                    String strOptString = jSONObjectOptJSONObject.optString("kind");
                    if (TileBadgeOverlay.BUTTON_KINDS.contains(strOptString) && hashSet2.add(strOptString) && (str = (String) TileBadgeOverlay.KIND_TO_BUTTON_KEY.get(strOptString)) != null && visibleKeys.contains(str)) {
                        Double dValueOf = Double.valueOf(jSONObjectOptJSONObject.optDouble("weight", Double.NaN));
                        double dDoubleValue2 = dValueOf.doubleValue();
                        Double d2 = null;
                        if (Double.isInfinite(dDoubleValue2) || Double.isNaN(dDoubleValue2)) {
                            dValueOf = null;
                        }
                        if (dValueOf != null) {
                            dDoubleValue = dValueOf.doubleValue();
                            hashSet = hashSet2;
                        } else {
                            hashSet = hashSet2;
                            Double dValueOf2 = Double.valueOf(jSONObjectOptJSONObject.optDouble("policyProbability", 0.0d) * ((double) 100));
                            double dDoubleValue3 = dValueOf2.doubleValue();
                            if (!Double.isInfinite(dDoubleValue3) && !Double.isNaN(dDoubleValue3)) {
                                d2 = dValueOf2;
                            }
                            if (d2 != null) {
                                dDoubleValue = d2.doubleValue();
                            } else {
                                d = 0.0d;
                            }
                            Intrinsics.checkNotNull(strOptString);
                            double dCoerceIn = RangesKt.coerceIn(d, 0.0d, 100.0d);
                            str2 = (String) TileBadgeOverlay.KIND_DISPLAY_NAME.get(strOptString);
                            if (str2 == null) {
                                str3 = strOptString;
                            } else {
                                str3 = str2;
                            }
                            arrayList.add(new ButtonHint(strOptString, str, dCoerceIn, str3, i));
                        }
                        d = dDoubleValue;
                        Intrinsics.checkNotNull(strOptString);
                        double dCoerceIn2 = RangesKt.coerceIn(d, 0.0d, 100.0d);
                        str2 = (String) TileBadgeOverlay.KIND_DISPLAY_NAME.get(strOptString);
                        if (str2 == null) {
                            str3 = strOptString;
                        } else {
                            str3 = str2;
                        }
                        arrayList.add(new ButtonHint(strOptString, str, dCoerceIn2, str3, i));
                    } else {
                        hashSet = hashSet2;
                    }
                }
                i++;
                hashSet2 = hashSet;
            }
            return arrayList;
        }

        /* JADX INFO: compiled from: TileBadgeOverlay.kt */
        @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010$\n\u0002\u0010\b\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0016\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0081\b\u0018\u00002\u00020\u0001BK\u0012\u001e\u0010\u0002\u001a\u001a\u0012\u0004\u0012\u00020\u0004\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u00050\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0004\u0012\u0006\u0010\u0007\u001a\u00020\u0004\u0012\u0006\u0010\b\u001a\u00020\t\u0012\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u0004¢\u0006\u0004\b\u000b\u0010\fJ\r\u0010\u0017\u001a\u0004\u0018\u00010\u0004¢\u0006\u0002\u0010\u0015J!\u0010\u0018\u001a\u001a\u0012\u0004\u0012\u00020\u0004\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u00050\u0003HÆ\u0003J\t\u0010\u0019\u001a\u00020\u0004HÆ\u0003J\t\u0010\u001a\u001a\u00020\u0004HÆ\u0003J\t\u0010\u001b\u001a\u00020\tHÆ\u0003J\u0010\u0010\u001c\u001a\u0004\u0018\u00010\u0004HÆ\u0003¢\u0006\u0002\u0010\u0015JZ\u0010\u001d\u001a\u00020\u00002 \b\u0002\u0010\u0002\u001a\u001a\u0012\u0004\u0012\u00020\u0004\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u00050\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u00042\b\b\u0002\u0010\u0007\u001a\u00020\u00042\b\b\u0002\u0010\b\u001a\u00020\t2\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u0004HÆ\u0001¢\u0006\u0002\u0010\u001eJ\u0013\u0010\u001f\u001a\u00020 2\b\u0010!\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\"\u001a\u00020\u0004HÖ\u0001J\t\u0010#\u001a\u00020\tHÖ\u0001R)\u0010\u0002\u001a\u001a\u0012\u0004\u0012\u00020\u0004\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u00050\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\u0007\u001a\u00020\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0010R\u0011\u0010\b\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u0015\u0010\n\u001a\u0004\u0018\u00010\u0004¢\u0006\n\n\u0002\u0010\u0016\u001a\u0004\b\u0014\u0010\u0015¨\u0006$"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgePlacement;", "", "placed", "", "", "Lkotlin/Pair;", "ambiguous", "missing", "pairingTrace", "", "cardHeightPx", "<init>", "(Ljava/util/Map;IILjava/lang/String;Ljava/lang/Integer;)V", "getPlaced", "()Ljava/util/Map;", "getAmbiguous", "()I", "getMissing", "getPairingTrace", "()Ljava/lang/String;", "getCardHeightPx", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "anchorY", "component1", "component2", "component3", "component4", "component5", "copy", "(Ljava/util/Map;IILjava/lang/String;Ljava/lang/Integer;)Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgePlacement;", "equals", "", "other", "hashCode", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
        public static final /* data */ class BadgePlacement {
            public static final int $stable = 8;
            private final int ambiguous;
            private final Integer cardHeightPx;
            private final int missing;
            private final String pairingTrace;
            private final Map<Integer, Pair<Integer, Integer>> placed;

            /* JADX WARN: Multi-variable type inference failed */
            public static /* synthetic */ BadgePlacement copy$default(BadgePlacement badgePlacement, Map map, int i, int i2, String str, Integer num, int i3, Object obj) {
                if ((i3 & 1) != 0) {
                    map = badgePlacement.placed;
                }
                if ((i3 & 2) != 0) {
                    i = badgePlacement.ambiguous;
                }
                int i4 = i;
                if ((i3 & 4) != 0) {
                    i2 = badgePlacement.missing;
                }
                int i5 = i2;
                if ((i3 & 8) != 0) {
                    str = badgePlacement.pairingTrace;
                }
                String str2 = str;
                if ((i3 & 16) != 0) {
                    num = badgePlacement.cardHeightPx;
                }
                return badgePlacement.copy(map, i4, i5, str2, num);
            }

            public final Map<Integer, Pair<Integer, Integer>> component1() {
                return this.placed;
            }

            /* JADX INFO: renamed from: component2, reason: from getter */
            public final int getAmbiguous() {
                return this.ambiguous;
            }

            /* JADX INFO: renamed from: component3, reason: from getter */
            public final int getMissing() {
                return this.missing;
            }

            /* JADX INFO: renamed from: component4, reason: from getter */
            public final String getPairingTrace() {
                return this.pairingTrace;
            }

            /* JADX INFO: renamed from: component5, reason: from getter */
            public final Integer getCardHeightPx() {
                return this.cardHeightPx;
            }

            public final BadgePlacement copy(Map<Integer, Pair<Integer, Integer>> placed, int ambiguous, int missing, String pairingTrace, Integer cardHeightPx) {
                Intrinsics.checkNotNullParameter(placed, "placed");
                Intrinsics.checkNotNullParameter(pairingTrace, "pairingTrace");
                return new BadgePlacement(placed, ambiguous, missing, pairingTrace, cardHeightPx);
            }

            public boolean equals(Object other) {
                if (this == other) {
                    return true;
                }
                if (!(other instanceof BadgePlacement)) {
                    return false;
                }
                BadgePlacement badgePlacement = (BadgePlacement) other;
                return Intrinsics.areEqual(this.placed, badgePlacement.placed) && this.ambiguous == badgePlacement.ambiguous && this.missing == badgePlacement.missing && Intrinsics.areEqual(this.pairingTrace, badgePlacement.pairingTrace) && Intrinsics.areEqual(this.cardHeightPx, badgePlacement.cardHeightPx);
            }

            public int hashCode() {
                int iHashCode = ((((((this.placed.hashCode() * 31) + Integer.hashCode(this.ambiguous)) * 31) + Integer.hashCode(this.missing)) * 31) + this.pairingTrace.hashCode()) * 31;
                Integer num = this.cardHeightPx;
                return iHashCode + (num == null ? 0 : num.hashCode());
            }

            public String toString() {
                return "BadgePlacement(placed=" + this.placed + ", ambiguous=" + this.ambiguous + ", missing=" + this.missing + ", pairingTrace=" + this.pairingTrace + ", cardHeightPx=" + this.cardHeightPx + ")";
            }

            public BadgePlacement(Map<Integer, Pair<Integer, Integer>> map, int i, int i2, String str, Integer num) {
                Intrinsics.checkNotNullParameter(map, "placed");
                Intrinsics.checkNotNullParameter(str, "pairingTrace");
                this.placed = map;
                this.ambiguous = i;
                this.missing = i2;
                this.pairingTrace = str;
                this.cardHeightPx = num;
            }

            public /* synthetic */ BadgePlacement(Map map, int i, int i2, String str, Integer num, int i3, DefaultConstructorMarker defaultConstructorMarker) {
                this(map, i, i2, str, (i3 & 16) != 0 ? null : num);
            }

            public final Map<Integer, Pair<Integer, Integer>> getPlaced() {
                return this.placed;
            }

            public final int getAmbiguous() {
                return this.ambiguous;
            }

            public final int getMissing() {
                return this.missing;
            }

            public final String getPairingTrace() {
                return this.pairingTrace;
            }

            public final Integer getCardHeightPx() {
                return this.cardHeightPx;
            }

            public final Integer anchorY() {
                Integer num;
                Iterator<T> it = this.placed.values().iterator();
                if (it.hasNext()) {
                    Integer numValueOf = Integer.valueOf(((Number) ((Pair) it.next()).getSecond()).intValue());
                    while (it.hasNext()) {
                        Integer numValueOf2 = Integer.valueOf(((Number) ((Pair) it.next()).getSecond()).intValue());
                        if (numValueOf.compareTo(numValueOf2) < 0) {
                            numValueOf = numValueOf2;
                        }
                    }
                    num = numValueOf;
                } else {
                    num = null;
                }
                return num;
            }
        }

        public final Integer estimateCardHeightPx$MajsoulHookProbe_arm64Release(List<HookedTile> views, HandCoordinateMapper.Mapping mapping) {
            List listEmptyList;
            double dDoubleValue;
            Intrinsics.checkNotNullParameter(views, "views");
            Intrinsics.checkNotNullParameter(mapping, "mapping");
            if (HandCoordinateMapper.INSTANCE.isUsable(mapping) && !views.isEmpty()) {
                double viewportH = ((double) mapping.getViewportH()) / ((double) mapping.getSourceH());
                double normY = views.get(0).getNormY();
                List<HookedTile> list = views;
                List listDrop = CollectionsKt.drop(list, 1);
                ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(listDrop, 10));
                Iterator it = listDrop.iterator();
                while (it.hasNext()) {
                    arrayList.add(Double.valueOf(normY - ((HookedTile) it.next()).getNormY()));
                }
                ArrayList arrayList2 = new ArrayList();
                for (Object obj : arrayList) {
                    if (((Number) obj).doubleValue() > 0.0d) {
                        arrayList2.add(obj);
                    }
                }
                ArrayList arrayList3 = arrayList2;
                if (!arrayList3.isEmpty()) {
                    dDoubleValue = CollectionsKt.averageOfDouble(arrayList3) * ((double) mapping.getSourceH());
                } else if (views.size() >= 2) {
                    Iterator<T> it2 = list.iterator();
                    if (it2.hasNext()) {
                        ArrayList arrayList4 = new ArrayList();
                        Object next = it2.next();
                        while (it2.hasNext()) {
                            Object next2 = it2.next();
                            arrayList4.add(Double.valueOf(Math.abs(((HookedTile) next2).getNormX() - ((HookedTile) next).getNormX())));
                            next = next2;
                        }
                        listEmptyList = arrayList4;
                    } else {
                        listEmptyList = CollectionsKt.emptyList();
                    }
                    ArrayList arrayList5 = new ArrayList();
                    for (Object obj2 : listEmptyList) {
                        if (((Number) obj2).doubleValue() > 0.0d) {
                            arrayList5.add(obj2);
                        }
                    }
                    List listSorted = CollectionsKt.sorted(arrayList5);
                    if (listSorted.isEmpty()) {
                        return null;
                    }
                    dDoubleValue = (((Number) listSorted.get(listSorted.size() / 2)).doubleValue() * ((double) mapping.getSourceW())) / ((double) TileBadgeOverlay.HAND_CARD_ASPECT);
                }
                return Integer.valueOf((int) Math.rint(RangesKt.coerceIn(dDoubleValue, 0.04500000178813934d * ((double) mapping.getSourceH()), 0.1599999964237213d * ((double) mapping.getSourceH())) * viewportH));
            }
            return null;
        }

        /* JADX INFO: compiled from: TileBadgeOverlay.kt */
        @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0081\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0006HÆ\u0003J'\u0010\u0011\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0006HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0003HÖ\u0001J\t\u0010\u0016\u001a\u00020\u0006HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\r¨\u0006\u0017"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgeSize;", "", "width", "", "height", "source", "", "<init>", "(IILjava/lang/String;)V", "getWidth", "()I", "getHeight", "getSource", "()Ljava/lang/String;", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
        public static final /* data */ class BadgeSize {
            public static final int $stable = 0;
            private final int height;
            private final String source;
            private final int width;

            public static /* synthetic */ BadgeSize copy$default(BadgeSize badgeSize, int i, int i2, String str, int i3, Object obj) {
                if ((i3 & 1) != 0) {
                    i = badgeSize.width;
                }
                if ((i3 & 2) != 0) {
                    i2 = badgeSize.height;
                }
                if ((i3 & 4) != 0) {
                    str = badgeSize.source;
                }
                return badgeSize.copy(i, i2, str);
            }

            /* JADX INFO: renamed from: component1, reason: from getter */
            public final int getWidth() {
                return this.width;
            }

            /* JADX INFO: renamed from: component2, reason: from getter */
            public final int getHeight() {
                return this.height;
            }

            /* JADX INFO: renamed from: component3, reason: from getter */
            public final String getSource() {
                return this.source;
            }

            public final BadgeSize copy(int width, int height, String source) {
                Intrinsics.checkNotNullParameter(source, "source");
                return new BadgeSize(width, height, source);
            }

            public boolean equals(Object other) {
                if (this == other) {
                    return true;
                }
                if (!(other instanceof BadgeSize)) {
                    return false;
                }
                BadgeSize badgeSize = (BadgeSize) other;
                return this.width == badgeSize.width && this.height == badgeSize.height && Intrinsics.areEqual(this.source, badgeSize.source);
            }

            public int hashCode() {
                return (((Integer.hashCode(this.width) * 31) + Integer.hashCode(this.height)) * 31) + this.source.hashCode();
            }

            public String toString() {
                return "BadgeSize(width=" + this.width + ", height=" + this.height + ", source=" + this.source + ")";
            }

            public BadgeSize(int i, int i2, String str) {
                Intrinsics.checkNotNullParameter(str, "source");
                this.width = i;
                this.height = i2;
                this.source = str;
            }

            public final int getHeight() {
                return this.height;
            }

            public final String getSource() {
                return this.source;
            }

            public final int getWidth() {
                return this.width;
            }
        }

        public final Float medianOf$MajsoulHookProbe_arm64Release(List<Float> values) {
            Intrinsics.checkNotNullParameter(values, "values");
            if (values.isEmpty()) {
                return null;
            }
            List listSorted = CollectionsKt.sorted(values);
            int size = listSorted.size() / 2;
            return listSorted.size() % 2 == 1 ? (Float) listSorted.get(size) : Float.valueOf((((Number) listSorted.get(size - 1)).floatValue() + ((Number) listSorted.get(size)).floatValue()) / TileBadgeOverlay.EDGE_INSET_REF);
        }

        public final Pair<Float, Integer> deriveTilePitchSourcePx$MajsoulHookProbe_arm64Release(List<HookedTile> views) {
            ArrayList arrayList;
            Float fMedianOf$MajsoulHookProbe_arm64Release;
            Intrinsics.checkNotNullParameter(views, "views");
            if (views.size() < 2) {
                return null;
            }
            ArrayList arrayList2 = new ArrayList(views.size() - 1);
            int size = views.size();
            for (int i = 1; i < size; i++) {
                float normX = (float) (views.get(i).getNormX() - views.get(i - 1).getNormX());
                if (normX > 0.0f && !Float.isInfinite(normX) && !Float.isNaN(normX)) {
                    arrayList2.add(Float.valueOf(normX));
                }
            }
            if (arrayList2.isEmpty() || (fMedianOf$MajsoulHookProbe_arm64Release = medianOf$MajsoulHookProbe_arm64Release((arrayList = arrayList2))) == null) {
                return null;
            }
            float fFloatValue = fMedianOf$MajsoulHookProbe_arm64Release.floatValue();
            double d = ((double) fFloatValue) * TileBadgeOverlay.TILE_PITCH_TOLERANCE;
            ArrayList arrayList3 = new ArrayList();
            for (Object obj : arrayList2) {
                if (Math.abs(((Number) obj).floatValue() - fFloatValue) <= d) {
                    arrayList3.add(obj);
                }
            }
            ArrayList arrayList4 = arrayList3;
            ArrayList arrayList5 = arrayList4;
            if (!arrayList5.isEmpty()) {
                arrayList = arrayList5;
            }
            Float fMedianOf$MajsoulHookProbe_arm64Release2 = medianOf$MajsoulHookProbe_arm64Release(arrayList);
            if (fMedianOf$MajsoulHookProbe_arm64Release2 == null) {
                return null;
            }
            float fFloatValue2 = fMedianOf$MajsoulHookProbe_arm64Release2.floatValue();
            if (fFloatValue2 > 0.0f) {
                return TuplesKt.to(Float.valueOf(fFloatValue2), Integer.valueOf(arrayList4.size()));
            }
            return null;
        }

        public final BadgeSize deriveBadgeSizePx$MajsoulHookProbe_arm64Release(List<HookedTile> views, HandCoordinateMapper.Mapping mapping, int frameWidth, int frameHeight) {
            float fCoerceIn;
            String str;
            Intrinsics.checkNotNullParameter(views, "views");
            if (frameWidth <= 0 || frameHeight <= 0) {
                return null;
            }
            float f = frameWidth;
            float f2 = f * 0.03f;
            float f3 = TileBadgeOverlay.MAX_TILE_PITCH_OF_FRAME_WIDTH * f;
            Pair<Float, Integer> pairDeriveTilePitchSourcePx$MajsoulHookProbe_arm64Release = deriveTilePitchSourcePx$MajsoulHookProbe_arm64Release(views);
            boolean z = mapping != null && HandCoordinateMapper.INSTANCE.isUsable(mapping);
            if (pairDeriveTilePitchSourcePx$MajsoulHookProbe_arm64Release != null && z) {
                Intrinsics.checkNotNull(mapping);
                fCoerceIn = RangesKt.coerceIn(pairDeriveTilePitchSourcePx$MajsoulHookProbe_arm64Release.getFirst().floatValue() * f * RangesKt.coerceIn(mapping.getViewportW() / f, 0.5f, TileBadgeOverlay.EDGE_INSET_REF), f2, f3) * TileBadgeOverlay.BADGE_WIDTH_TO_TILE_PITCH;
                str = pairDeriveTilePitchSourcePx$MajsoulHookProbe_arm64Release.getSecond().intValue() >= 2 ? "pitch" : "mixed";
            } else {
                fCoerceIn = f * TileBadgeOverlay.TILE_PITCH_OF_FRAME_WIDTH * TileBadgeOverlay.BADGE_WIDTH_TO_TILE_PITCH;
                str = "fallback";
            }
            float f4 = frameHeight;
            return new BadgeSize(RangesKt.coerceAtLeast((int) Math.rint(fCoerceIn), 1), RangesKt.coerceAtLeast((int) Math.rint(RangesKt.coerceIn(0.8f * fCoerceIn, 0.03f * f4, f4 * 0.065f) + (0.2f * fCoerceIn)), 1), str);
        }

        /* JADX INFO: compiled from: TileBadgeOverlay.kt */
        @Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\b\u0081\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J'\u0010\u000f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0010\u001a\u00020\u00112\b\u0010\u0012\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0013\u001a\u00020\u0003HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0015HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\t¨\u0006\u0016"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgeVertical;", "", "top", "", "height", "tileTop", "<init>", "(III)V", "getTop", "()I", "getHeight", "getTileTop", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "toString", "", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
        public static final /* data */ class BadgeVertical {
            public static final int $stable = 0;
            private final int height;
            private final int tileTop;
            private final int top;

            public static /* synthetic */ BadgeVertical copy$default(BadgeVertical badgeVertical, int i, int i2, int i3, int i4, Object obj) {
                if ((i4 & 1) != 0) {
                    i = badgeVertical.top;
                }
                if ((i4 & 2) != 0) {
                    i2 = badgeVertical.height;
                }
                if ((i4 & 4) != 0) {
                    i3 = badgeVertical.tileTop;
                }
                return badgeVertical.copy(i, i2, i3);
            }

            /* JADX INFO: renamed from: component1, reason: from getter */
            public final int getTop() {
                return this.top;
            }

            /* JADX INFO: renamed from: component2, reason: from getter */
            public final int getHeight() {
                return this.height;
            }

            /* JADX INFO: renamed from: component3, reason: from getter */
            public final int getTileTop() {
                return this.tileTop;
            }

            public final BadgeVertical copy(int top, int height, int tileTop) {
                return new BadgeVertical(top, height, tileTop);
            }

            public boolean equals(Object other) {
                if (this == other) {
                    return true;
                }
                if (!(other instanceof BadgeVertical)) {
                    return false;
                }
                BadgeVertical badgeVertical = (BadgeVertical) other;
                return this.top == badgeVertical.top && this.height == badgeVertical.height && this.tileTop == badgeVertical.tileTop;
            }

            public int hashCode() {
                return (((Integer.hashCode(this.top) * 31) + Integer.hashCode(this.height)) * 31) + Integer.hashCode(this.tileTop);
            }

            public String toString() {
                return "BadgeVertical(top=" + this.top + ", height=" + this.height + ", tileTop=" + this.tileTop + ")";
            }

            public BadgeVertical(int i, int i2, int i3) {
                this.top = i;
                this.height = i2;
                this.tileTop = i3;
            }

            public final int getTop() {
                return this.top;
            }

            public final int getHeight() {
                return this.height;
            }

            public final int getTileTop() {
                return this.tileTop;
            }
        }

        public final BadgeVertical computeBadgeTop$MajsoulHookProbe_arm64Release(int anchorY, int tileTopOffsetPx, int badgeHeightPx, int gapPx, int frameHeight) {
            if (frameHeight <= 0) {
                return null;
            }
            int i = anchorY - tileTopOffsetPx;
            int i2 = (i - badgeHeightPx) - gapPx;
            int i3 = i - gapPx;
            if (i3 <= 0) {
                return null;
            }
            int iMin = Math.min(badgeHeightPx, i3);
            return new BadgeVertical(RangesKt.coerceIn(i2, 0, frameHeight - iMin), iMin, i);
        }

        public final int tileTopOffsetPx$MajsoulHookProbe_arm64Release(int frameHeight) {
            return MathKt.roundToInt(frameHeight * TileBadgeOverlay.TILE_TOP_OFFSET_OF_FRAME_HEIGHT);
        }

        public final BadgePlacement computeBadgePlacement$MajsoulHookProbe_arm64Release(List<DiscardHint> hints, List<HookedTile> views, HandCoordinateMapper.Mapping mapping) {
            Integer num;
            Object obj;
            int i;
            Map map;
            String str;
            Object obj2;
            Intrinsics.checkNotNullParameter(hints, "hints");
            Intrinsics.checkNotNullParameter(views, "views");
            Intrinsics.checkNotNullParameter(mapping, "mapping");
            HashMap map2 = new HashMap(hints.size());
            if (hints.isEmpty() || views.isEmpty()) {
                return new BadgePlacement(map2, 0, 0, "", null, 16, null);
            }
            if (!HandCoordinateMapper.INSTANCE.isUsable(mapping)) {
                return new BadgePlacement(map2, 0, 0, "", null, 16, null);
            }
            final List<HookedTile> list = views;
            Map mapEachCount = GroupingKt.eachCount(new Grouping<HookedTile, String>() { // from class: com.yefeng.majmax.hookprobe.manager.TileBadgeOverlay$Companion$computeBadgePlacement$$inlined$groupingBy$1
                public Iterator<TileBadgeOverlay.HookedTile> sourceIterator() {
                    return list.iterator();
                }

                public String keyOf(TileBadgeOverlay.HookedTile element) {
                    return TileBadgeOverlay.INSTANCE.canonicalTile$MajsoulHookProbe_arm64Release(element.getTile());
                }
            });
            StringBuilder sb = new StringBuilder();
            HashSet hashSet = new HashSet();
            int i2 = 0;
            for (DiscardHint discardHint : hints) {
                String strCanonicalTile$MajsoulHookProbe_arm64Release = canonicalTile$MajsoulHookProbe_arm64Release(discardHint.getTile());
                Integer num2 = (Integer) mapEachCount.get(strCanonicalTile$MajsoulHookProbe_arm64Release);
                int iIntValue = num2 != null ? num2.intValue() : 0;
                Iterable indices = CollectionsKt.getIndices(views);
                ArrayList arrayList = new ArrayList();
                for (Object obj3 : indices) {
                    int iIntValue2 = ((Number) obj3).intValue();
                    if (!hashSet.contains(Integer.valueOf(iIntValue2)) && Intrinsics.areEqual(TileBadgeOverlay.INSTANCE.canonicalTile$MajsoulHookProbe_arm64Release(views.get(iIntValue2).getTile()), strCanonicalTile$MajsoulHookProbe_arm64Release)) {
                        arrayList.add(obj3);
                    }
                }
                ArrayList arrayList2 = arrayList;
                Boolean tsumogiri = discardHint.getTsumogiri();
                if (!Intrinsics.areEqual(tsumogiri, true)) {
                    if (Intrinsics.areEqual(tsumogiri, false)) {
                        Iterator it = arrayList2.iterator();
                        while (true) {
                            if (!it.hasNext()) {
                                obj = null;
                                break;
                            }
                            Object next = it.next();
                            if (!views.get(((Number) next).intValue()).isLast()) {
                                obj = next;
                                break;
                            }
                        }
                        num = (Integer) obj;
                    } else {
                        if (tsumogiri != null) {
                            throw new NoWhenBranchMatchedException();
                        }
                        num = null;
                    }
                } else {
                    Iterator it2 = arrayList2.iterator();
                    while (true) {
                        if (!it2.hasNext()) {
                            obj2 = null;
                            break;
                        }
                        Object next2 = it2.next();
                        if (views.get(((Number) next2).intValue()).isLast()) {
                            obj2 = next2;
                            break;
                        }
                    }
                    num = (Integer) obj2;
                }
                if (num == null) {
                    num = (Integer) CollectionsKt.firstOrNull(arrayList2);
                }
                if (num == null) {
                    i2++;
                    i = iIntValue;
                    map = mapEachCount;
                    str = strCanonicalTile$MajsoulHookProbe_arm64Release;
                } else {
                    hashSet.add(num);
                    HookedTile hookedTile = views.get(num.intValue());
                    i = iIntValue;
                    map = mapEachCount;
                    str = strCanonicalTile$MajsoulHookProbe_arm64Release;
                    Pair<Integer, Integer> localPx = HandCoordinateMapper.INSTANCE.toLocalPx(hookedTile.getNormX(), hookedTile.getNormY(), mapping);
                    if (localPx != null) {
                        map2.put(Integer.valueOf(discardHint.getHandIndex()), localPx);
                    } else {
                        i2++;
                    }
                }
                if (sb.length() < 112) {
                    if (sb.length() > 0) {
                        sb.append(' ');
                    }
                    sb.append(discardHint.getTile()).append('=').append(str).append(':').append(i);
                }
                mapEachCount = map;
            }
            String string = sb.toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            return new BadgePlacement(map2, 0, i2, string, estimateCardHeightPx$MajsoulHookProbe_arm64Release(views, mapping));
        }

        public final MappingResult buildMapping$MajsoulHookProbe_arm64Release(int sourceW, int sourceH, int frameWidth, int frameHeight, int frameOriginX, int frameOriginY, int viewportLeft, int viewportTop, int viewportW, int viewportH) {
            if (sourceW <= 0 || sourceH <= 0) {
                return new MappingResult(null, FrameFailure.SOURCE_MISSING, null);
            }
            if (frameWidth <= 0 || frameHeight <= 0) {
                return new MappingResult(null, FrameFailure.FRAME_UNMEASURED, null);
            }
            if (viewportW <= 0 || viewportH <= 0) {
                return new MappingResult(null, FrameFailure.METRICS_INVALID, null);
            }
            HandCoordinateMapper.Mapping mapping = new HandCoordinateMapper.Mapping(sourceW, sourceH, viewportLeft, viewportTop, viewportW, viewportH, frameOriginX, frameOriginY);
            if (!HandCoordinateMapper.INSTANCE.isUsable(mapping)) {
                return new MappingResult(null, FrameFailure.METRICS_INVALID, mapping);
            }
            return new MappingResult(mapping, null, mapping);
        }
    }

    public TileBadgeOverlay(Context context, ViewGroup viewGroup) {
        Intrinsics.checkNotNullParameter(context, "context");
        this.context = context;
        this.host = viewGroup;
        this.language = ManagerLanguage.SIMPLIFIED;
        this.windows = (WindowManager) context.getSystemService(WindowManager.class);
        this.display = context.getResources().getDisplayMetrics();
        this.hand = CollectionsKt.emptyList();
        this.hookedTiles = CollectionsKt.emptyList();
        this.hookedButtons = MapsKt.emptyMap();
        this.lastOrderSignature = "";
        this.pendingHints = CollectionsKt.emptyList();
        this.pendingButtonHints = CollectionsKt.emptyList();
        this.lastSourceNote = "";
        WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams(-1, -1, 2038, 792, -3);
        layoutParams.gravity = 8388659;
        layoutParams.x = 0;
        layoutParams.y = 0;
        this.layout = layoutParams;
    }

    public /* synthetic */ TileBadgeOverlay(Context context, ViewGroup viewGroup, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(context, (i & 2) != 0 ? null : viewGroup);
    }

    /* JADX INFO: compiled from: TileBadgeOverlay.kt */
    @Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0081\b\u0018\u00002\u00020\u0001B%\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\u0004\b\u0007\u0010\bJ\u000b\u0010\u000e\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u000f\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0003HÆ\u0003J-\u0010\u0011\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001J\t\u0010\u0017\u001a\u00020\u0018HÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\n¨\u0006\u0019"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;", "", "mapping", "Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;", "failure", "Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;", "attempted", "<init>", "(Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;)V", "getMapping", "()Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;", "getFailure", "()Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;", "getAttempted", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final /* data */ class MappingResult {
        public static final int $stable = 0;
        private final HandCoordinateMapper.Mapping attempted;
        private final FrameFailure failure;
        private final HandCoordinateMapper.Mapping mapping;

        public static /* synthetic */ MappingResult copy$default(MappingResult mappingResult, HandCoordinateMapper.Mapping mapping, FrameFailure frameFailure, HandCoordinateMapper.Mapping mapping2, int i, Object obj) {
            if ((i & 1) != 0) {
                mapping = mappingResult.mapping;
            }
            if ((i & 2) != 0) {
                frameFailure = mappingResult.failure;
            }
            if ((i & 4) != 0) {
                mapping2 = mappingResult.attempted;
            }
            return mappingResult.copy(mapping, frameFailure, mapping2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final HandCoordinateMapper.Mapping getMapping() {
            return this.mapping;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final FrameFailure getFailure() {
            return this.failure;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final HandCoordinateMapper.Mapping getAttempted() {
            return this.attempted;
        }

        public final MappingResult copy(HandCoordinateMapper.Mapping mapping, FrameFailure failure, HandCoordinateMapper.Mapping attempted) {
            return new MappingResult(mapping, failure, attempted);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof MappingResult)) {
                return false;
            }
            MappingResult mappingResult = (MappingResult) other;
            return Intrinsics.areEqual(this.mapping, mappingResult.mapping) && this.failure == mappingResult.failure && Intrinsics.areEqual(this.attempted, mappingResult.attempted);
        }

        public int hashCode() {
            HandCoordinateMapper.Mapping mapping = this.mapping;
            int iHashCode = (mapping == null ? 0 : mapping.hashCode()) * 31;
            FrameFailure frameFailure = this.failure;
            int iHashCode2 = (iHashCode + (frameFailure == null ? 0 : frameFailure.hashCode())) * 31;
            HandCoordinateMapper.Mapping mapping2 = this.attempted;
            return iHashCode2 + (mapping2 != null ? mapping2.hashCode() : 0);
        }

        public String toString() {
            return "MappingResult(mapping=" + this.mapping + ", failure=" + this.failure + ", attempted=" + this.attempted + ")";
        }

        public MappingResult(HandCoordinateMapper.Mapping mapping, FrameFailure frameFailure, HandCoordinateMapper.Mapping mapping2) {
            this.mapping = mapping;
            this.failure = frameFailure;
            this.attempted = mapping2;
        }

        public final HandCoordinateMapper.Mapping getMapping() {
            return this.mapping;
        }

        public final FrameFailure getFailure() {
            return this.failure;
        }

        public final HandCoordinateMapper.Mapping getAttempted() {
            return this.attempted;
        }
    }

    /* JADX INFO: compiled from: TileBadgeOverlay.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0081\b\u0018\u00002\u00020\u0001B%\u0012\f\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\b¢\u0006\u0004\b\t\u0010\nJ\u000f\u0010\u0011\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003HÆ\u0003J\t\u0010\u0012\u001a\u00020\u0006HÆ\u0003J\t\u0010\u0013\u001a\u00020\bHÆ\u0003J-\u0010\u0014\u001a\u00020\u00002\u000e\b\u0002\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00062\b\b\u0002\u0010\u0007\u001a\u00020\bHÆ\u0001J\u0013\u0010\u0015\u001a\u00020\u00162\b\u0010\u0017\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0018\u001a\u00020\u0006HÖ\u0001J\t\u0010\u0019\u001a\u00020\bHÖ\u0001R\u0017\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010¨\u0006\u001a"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$FilteredCoords;", "", "kept", "", "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;", "rejected", "", "sample", "", "<init>", "(Ljava/util/List;ILjava/lang/String;)V", "getKept", "()Ljava/util/List;", "getRejected", "()I", "getSample", "()Ljava/lang/String;", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final /* data */ class FilteredCoords {
        public static final int $stable = 8;
        private final List<HookedTile> kept;
        private final int rejected;
        private final String sample;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ FilteredCoords copy$default(FilteredCoords filteredCoords, List list, int i, String str, int i2, Object obj) {
            if ((i2 & 1) != 0) {
                list = filteredCoords.kept;
            }
            if ((i2 & 2) != 0) {
                i = filteredCoords.rejected;
            }
            if ((i2 & 4) != 0) {
                str = filteredCoords.sample;
            }
            return filteredCoords.copy(list, i, str);
        }

        public final List<HookedTile> component1() {
            return this.kept;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final int getRejected() {
            return this.rejected;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getSample() {
            return this.sample;
        }

        public final FilteredCoords copy(List<HookedTile> kept, int rejected, String sample) {
            Intrinsics.checkNotNullParameter(kept, "kept");
            Intrinsics.checkNotNullParameter(sample, "sample");
            return new FilteredCoords(kept, rejected, sample);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof FilteredCoords)) {
                return false;
            }
            FilteredCoords filteredCoords = (FilteredCoords) other;
            return Intrinsics.areEqual(this.kept, filteredCoords.kept) && this.rejected == filteredCoords.rejected && Intrinsics.areEqual(this.sample, filteredCoords.sample);
        }

        public int hashCode() {
            return (((this.kept.hashCode() * 31) + Integer.hashCode(this.rejected)) * 31) + this.sample.hashCode();
        }

        public String toString() {
            return "FilteredCoords(kept=" + this.kept + ", rejected=" + this.rejected + ", sample=" + this.sample + ")";
        }

        public FilteredCoords(List<HookedTile> list, int i, String str) {
            Intrinsics.checkNotNullParameter(list, "kept");
            Intrinsics.checkNotNullParameter(str, "sample");
            this.kept = list;
            this.rejected = i;
            this.sample = str;
        }

        public final List<HookedTile> getKept() {
            return this.kept;
        }

        public final int getRejected() {
            return this.rejected;
        }

        public final String getSample() {
            return this.sample;
        }
    }

    /* JADX INFO: compiled from: TileBadgeOverlay.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0006\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0010\n\u0002\u0010\b\n\u0002\b\u0002\b\u0081\b\u0018\u00002\u00020\u0001B'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\b¢\u0006\u0004\b\t\u0010\nJ\t\u0010\u0011\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0012\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0014\u001a\u00020\bHÆ\u0003J1\u0010\u0015\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00052\b\b\u0002\u0010\u0007\u001a\u00020\bHÆ\u0001J\u0013\u0010\u0016\u001a\u00020\b2\b\u0010\u0017\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0018\u001a\u00020\u0019HÖ\u0001J\t\u0010\u001a\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u000eR\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\u0010¨\u0006\u001b"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;", "", "tile", "", "normX", "", "normY", "isLast", "", "<init>", "(Ljava/lang/String;DDZ)V", "getTile", "()Ljava/lang/String;", "getNormX", "()D", "getNormY", "()Z", "component1", "component2", "component3", "component4", "copy", "equals", "other", "hashCode", "", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final /* data */ class HookedTile {
        public static final int $stable = 0;
        private final boolean isLast;
        private final double normX;
        private final double normY;
        private final String tile;

        public static /* synthetic */ HookedTile copy$default(HookedTile hookedTile, String str, double d, double d2, boolean z, int i, Object obj) {
            if ((i & 1) != 0) {
                str = hookedTile.tile;
            }
            if ((i & 2) != 0) {
                d = hookedTile.normX;
            }
            double d3 = d;
            if ((i & 4) != 0) {
                d2 = hookedTile.normY;
            }
            double d4 = d2;
            if ((i & 8) != 0) {
                z = hookedTile.isLast;
            }
            return hookedTile.copy(str, d3, d4, z);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getTile() {
            return this.tile;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final double getNormX() {
            return this.normX;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final double getNormY() {
            return this.normY;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final boolean getIsLast() {
            return this.isLast;
        }

        public final HookedTile copy(String tile, double normX, double normY, boolean isLast) {
            Intrinsics.checkNotNullParameter(tile, "tile");
            return new HookedTile(tile, normX, normY, isLast);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof HookedTile)) {
                return false;
            }
            HookedTile hookedTile = (HookedTile) other;
            return Intrinsics.areEqual(this.tile, hookedTile.tile) && Double.compare(this.normX, hookedTile.normX) == 0 && Double.compare(this.normY, hookedTile.normY) == 0 && this.isLast == hookedTile.isLast;
        }

        public int hashCode() {
            return (((((this.tile.hashCode() * 31) + Double.hashCode(this.normX)) * 31) + Double.hashCode(this.normY)) * 31) + Boolean.hashCode(this.isLast);
        }

        public String toString() {
            return "HookedTile(tile=" + this.tile + ", normX=" + this.normX + ", normY=" + this.normY + ", isLast=" + this.isLast + ")";
        }

        public HookedTile(String str, double d, double d2, boolean z) {
            Intrinsics.checkNotNullParameter(str, "tile");
            this.tile = str;
            this.normX = d;
            this.normY = d2;
            this.isLast = z;
        }

        public final String getTile() {
            return this.tile;
        }

        public final double getNormX() {
            return this.normX;
        }

        public final double getNormY() {
            return this.normY;
        }

        public final boolean isLast() {
            return this.isLast;
        }
    }

    /* JADX INFO: compiled from: TileBadgeOverlay.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u0006\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u001a\b\u0081\b\u0018\u00002\u00020\u0001B=\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\b\u0012\b\b\u0002\u0010\t\u001a\u00020\b\u0012\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u000b¢\u0006\u0004\b\f\u0010\rJ\t\u0010\u0019\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001a\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001b\u001a\u00020\u0006HÆ\u0003J\t\u0010\u001c\u001a\u00020\bHÆ\u0003J\t\u0010\u001d\u001a\u00020\bHÆ\u0003J\u0010\u0010\u001e\u001a\u0004\u0018\u00010\u000bHÆ\u0003¢\u0006\u0002\u0010\u0017JL\u0010\u001f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00062\b\b\u0002\u0010\u0007\u001a\u00020\b2\b\b\u0002\u0010\t\u001a\u00020\b2\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u000bHÆ\u0001¢\u0006\u0002\u0010 J\u0013\u0010!\u001a\u00020\u000b2\b\u0010\"\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010#\u001a\u00020\bHÖ\u0001J\t\u0010$\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000fR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0011\u0010\t\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0014R\u0015\u0010\n\u001a\u0004\u0018\u00010\u000b¢\u0006\n\n\u0002\u0010\u0018\u001a\u0004\b\u0016\u0010\u0017¨\u0006%"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$DiscardHint;", "", "kind", "", "tile", "weight", "", "handIndex", "", "rank", "tsumogiri", "", "<init>", "(Ljava/lang/String;Ljava/lang/String;DIILjava/lang/Boolean;)V", "getKind", "()Ljava/lang/String;", "getTile", "getWeight", "()D", "getHandIndex", "()I", "getRank", "getTsumogiri", "()Ljava/lang/Boolean;", "Ljava/lang/Boolean;", "component1", "component2", "component3", "component4", "component5", "component6", "copy", "(Ljava/lang/String;Ljava/lang/String;DIILjava/lang/Boolean;)Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$DiscardHint;", "equals", "other", "hashCode", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final /* data */ class DiscardHint {
        public static final int $stable = 0;
        private final int handIndex;
        private final String kind;
        private final int rank;
        private final String tile;
        private final Boolean tsumogiri;
        private final double weight;

        public static /* synthetic */ DiscardHint copy$default(DiscardHint discardHint, String str, String str2, double d, int i, int i2, Boolean bool, int i3, Object obj) {
            if ((i3 & 1) != 0) {
                str = discardHint.kind;
            }
            if ((i3 & 2) != 0) {
                str2 = discardHint.tile;
            }
            String str3 = str2;
            if ((i3 & 4) != 0) {
                d = discardHint.weight;
            }
            double d2 = d;
            if ((i3 & 8) != 0) {
                i = discardHint.handIndex;
            }
            int i4 = i;
            if ((i3 & 16) != 0) {
                i2 = discardHint.rank;
            }
            int i5 = i2;
            if ((i3 & 32) != 0) {
                bool = discardHint.tsumogiri;
            }
            return discardHint.copy(str, str3, d2, i4, i5, bool);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getKind() {
            return this.kind;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getTile() {
            return this.tile;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final double getWeight() {
            return this.weight;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final int getHandIndex() {
            return this.handIndex;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final int getRank() {
            return this.rank;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final Boolean getTsumogiri() {
            return this.tsumogiri;
        }

        public final DiscardHint copy(String kind, String tile, double weight, int handIndex, int rank, Boolean tsumogiri) {
            Intrinsics.checkNotNullParameter(kind, "kind");
            Intrinsics.checkNotNullParameter(tile, "tile");
            return new DiscardHint(kind, tile, weight, handIndex, rank, tsumogiri);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof DiscardHint)) {
                return false;
            }
            DiscardHint discardHint = (DiscardHint) other;
            return Intrinsics.areEqual(this.kind, discardHint.kind) && Intrinsics.areEqual(this.tile, discardHint.tile) && Double.compare(this.weight, discardHint.weight) == 0 && this.handIndex == discardHint.handIndex && this.rank == discardHint.rank && Intrinsics.areEqual(this.tsumogiri, discardHint.tsumogiri);
        }

        public int hashCode() {
            int iHashCode = ((((((((this.kind.hashCode() * 31) + this.tile.hashCode()) * 31) + Double.hashCode(this.weight)) * 31) + Integer.hashCode(this.handIndex)) * 31) + Integer.hashCode(this.rank)) * 31;
            Boolean bool = this.tsumogiri;
            return iHashCode + (bool == null ? 0 : bool.hashCode());
        }

        public String toString() {
            return "DiscardHint(kind=" + this.kind + ", tile=" + this.tile + ", weight=" + this.weight + ", handIndex=" + this.handIndex + ", rank=" + this.rank + ", tsumogiri=" + this.tsumogiri + ")";
        }

        public DiscardHint(String str, String str2, double d, int i, int i2, Boolean bool) {
            Intrinsics.checkNotNullParameter(str, "kind");
            Intrinsics.checkNotNullParameter(str2, "tile");
            this.kind = str;
            this.tile = str2;
            this.weight = d;
            this.handIndex = i;
            this.rank = i2;
            this.tsumogiri = bool;
        }

        public /* synthetic */ DiscardHint(String str, String str2, double d, int i, int i2, Boolean bool, int i3, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, str2, d, i, (i3 & 16) != 0 ? 0 : i2, (i3 & 32) != 0 ? null : bool);
        }

        public final String getKind() {
            return this.kind;
        }

        public final String getTile() {
            return this.tile;
        }

        public final double getWeight() {
            return this.weight;
        }

        public final int getHandIndex() {
            return this.handIndex;
        }

        public final int getRank() {
            return this.rank;
        }

        public final Boolean getTsumogiri() {
            return this.tsumogiri;
        }
    }

    /* JADX INFO: compiled from: TileBadgeOverlay.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0006\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0081\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0005HÆ\u0003J'\u0010\u0011\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001J\t\u0010\u0017\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0006\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\f¨\u0006\u0018"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedButton;", "", "key", "", "normX", "", "normY", "<init>", "(Ljava/lang/String;DD)V", "getKey", "()Ljava/lang/String;", "getNormX", "()D", "getNormY", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final /* data */ class HookedButton {
        public static final int $stable = 0;
        private final String key;
        private final double normX;
        private final double normY;

        public static /* synthetic */ HookedButton copy$default(HookedButton hookedButton, String str, double d, double d2, int i, Object obj) {
            if ((i & 1) != 0) {
                str = hookedButton.key;
            }
            if ((i & 2) != 0) {
                d = hookedButton.normX;
            }
            double d3 = d;
            if ((i & 4) != 0) {
                d2 = hookedButton.normY;
            }
            return hookedButton.copy(str, d3, d2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getKey() {
            return this.key;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final double getNormX() {
            return this.normX;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final double getNormY() {
            return this.normY;
        }

        public final HookedButton copy(String key, double normX, double normY) {
            Intrinsics.checkNotNullParameter(key, "key");
            return new HookedButton(key, normX, normY);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof HookedButton)) {
                return false;
            }
            HookedButton hookedButton = (HookedButton) other;
            return Intrinsics.areEqual(this.key, hookedButton.key) && Double.compare(this.normX, hookedButton.normX) == 0 && Double.compare(this.normY, hookedButton.normY) == 0;
        }

        public int hashCode() {
            return (((this.key.hashCode() * 31) + Double.hashCode(this.normX)) * 31) + Double.hashCode(this.normY);
        }

        public String toString() {
            return "HookedButton(key=" + this.key + ", normX=" + this.normX + ", normY=" + this.normY + ")";
        }

        public HookedButton(String str, double d, double d2) {
            Intrinsics.checkNotNullParameter(str, "key");
            this.key = str;
            this.normX = d;
            this.normY = d2;
        }

        public final String getKey() {
            return this.key;
        }

        public final double getNormX() {
            return this.normX;
        }

        public final double getNormY() {
            return this.normY;
        }
    }

    /* JADX INFO: compiled from: TileBadgeOverlay.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u0006\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0011\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0081\b\u0018\u00002\u00020\u0001B1\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\b\b\u0002\u0010\b\u001a\u00020\t¢\u0006\u0004\b\n\u0010\u000bJ\t\u0010\u0014\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0015\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0016\u001a\u00020\u0006HÆ\u0003J\t\u0010\u0017\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0018\u001a\u00020\tHÆ\u0003J;\u0010\u0019\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00062\b\b\u0002\u0010\u0007\u001a\u00020\u00032\b\b\u0002\u0010\b\u001a\u00020\tHÆ\u0001J\u0013\u0010\u001a\u001a\u00020\u001b2\b\u0010\u001c\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001d\u001a\u00020\tHÖ\u0001J\t\u0010\u001e\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\rR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\u0007\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\rR\u0011\u0010\b\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013¨\u0006\u001f"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;", "", "kind", "", "key", "weight", "", "displayName", "rank", "", "<init>", "(Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;I)V", "getKind", "()Ljava/lang/String;", "getKey", "getWeight", "()D", "getDisplayName", "getRank", "()I", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "", "other", "hashCode", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final /* data */ class ButtonHint {
        public static final int $stable = 0;
        private final String displayName;
        private final String key;
        private final String kind;
        private final int rank;
        private final double weight;

        public static /* synthetic */ ButtonHint copy$default(ButtonHint buttonHint, String str, String str2, double d, String str3, int i, int i2, Object obj) {
            if ((i2 & 1) != 0) {
                str = buttonHint.kind;
            }
            if ((i2 & 2) != 0) {
                str2 = buttonHint.key;
            }
            String str4 = str2;
            if ((i2 & 4) != 0) {
                d = buttonHint.weight;
            }
            double d2 = d;
            if ((i2 & 8) != 0) {
                str3 = buttonHint.displayName;
            }
            String str5 = str3;
            if ((i2 & 16) != 0) {
                i = buttonHint.rank;
            }
            return buttonHint.copy(str, str4, d2, str5, i);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getKind() {
            return this.kind;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getKey() {
            return this.key;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final double getWeight() {
            return this.weight;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getDisplayName() {
            return this.displayName;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final int getRank() {
            return this.rank;
        }

        public final ButtonHint copy(String kind, String key, double weight, String displayName, int rank) {
            Intrinsics.checkNotNullParameter(kind, "kind");
            Intrinsics.checkNotNullParameter(key, "key");
            Intrinsics.checkNotNullParameter(displayName, "displayName");
            return new ButtonHint(kind, key, weight, displayName, rank);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof ButtonHint)) {
                return false;
            }
            ButtonHint buttonHint = (ButtonHint) other;
            return Intrinsics.areEqual(this.kind, buttonHint.kind) && Intrinsics.areEqual(this.key, buttonHint.key) && Double.compare(this.weight, buttonHint.weight) == 0 && Intrinsics.areEqual(this.displayName, buttonHint.displayName) && this.rank == buttonHint.rank;
        }

        public int hashCode() {
            return (((((((this.kind.hashCode() * 31) + this.key.hashCode()) * 31) + Double.hashCode(this.weight)) * 31) + this.displayName.hashCode()) * 31) + Integer.hashCode(this.rank);
        }

        public String toString() {
            return "ButtonHint(kind=" + this.kind + ", key=" + this.key + ", weight=" + this.weight + ", displayName=" + this.displayName + ", rank=" + this.rank + ")";
        }

        public ButtonHint(String str, String str2, double d, String str3, int i) {
            Intrinsics.checkNotNullParameter(str, "kind");
            Intrinsics.checkNotNullParameter(str2, "key");
            Intrinsics.checkNotNullParameter(str3, "displayName");
            this.kind = str;
            this.key = str2;
            this.weight = d;
            this.displayName = str3;
            this.rank = i;
        }

        public /* synthetic */ ButtonHint(String str, String str2, double d, String str3, int i, int i2, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, str2, d, str3, (i2 & 16) != 0 ? 0 : i);
        }

        public final String getKind() {
            return this.kind;
        }

        public final String getKey() {
            return this.key;
        }

        public final double getWeight() {
            return this.weight;
        }

        public final String getDisplayName() {
            return this.displayName;
        }

        public final int getRank() {
            return this.rank;
        }
    }

    public static /* synthetic */ void setLanguageTag$default(TileBadgeOverlay tileBadgeOverlay, String str, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        tileBadgeOverlay.setLanguageTag(str, z);
    }

    public final void setLanguageTag(String tag, boolean host) {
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
        FrameLayout frameLayout = this.root;
        if (frameLayout == null || frameLayout.getVisibility() != 0) {
            return;
        }
        renderHints();
    }

    private final ManagerLanguage seedLanguage() {
        Object objM3584constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            TileBadgeOverlay tileBadgeOverlay = this;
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

    private final void refreshLanguage() {
        Object objM3584constructorimpl;
        if (!this.languageSeeded) {
            seedLanguage();
        }
        if (this.host != null || this.hostTagSeen) {
            return;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            TileBadgeOverlay tileBadgeOverlay = this;
            objM3584constructorimpl = Result.m3584constructorimpl(ManagerLanguageSettings.INSTANCE.readChoice(this.context).effective(ManagerSystemLanguage.INSTANCE.current()));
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

    public final void show() {
        render(CollectionsKt.emptyList());
    }

    public final void update(JSONObject value) throws JSONException {
        Intrinsics.checkNotNullParameter(value, "value");
        this.result = value;
        List<String> listExtractHand = extractHand(value);
        if (!listExtractHand.isEmpty()) {
            this.hand = listExtractHand;
        }
        if (!this.hand.isEmpty() && !this.hookedTiles.isEmpty()) {
            final List<String> list = this.hand;
            Map mapEachCount = GroupingKt.eachCount(new Grouping<String, String>() { // from class: com.yefeng.majmax.hookprobe.manager.TileBadgeOverlay$update$$inlined$groupingBy$1
                public Iterator<String> sourceIterator() {
                    return list.iterator();
                }

                public String keyOf(String element) {
                    return TileBadgeOverlay.INSTANCE.canonicalTile$MajsoulHookProbe_arm64Release(element);
                }
            });
            final List<HookedTile> list2 = this.hookedTiles;
            if (!Intrinsics.areEqual(mapEachCount, GroupingKt.eachCount(new Grouping<HookedTile, String>() { // from class: com.yefeng.majmax.hookprobe.manager.TileBadgeOverlay$update$$inlined$groupingBy$2
                public Iterator<TileBadgeOverlay.HookedTile> sourceIterator() {
                    return list2.iterator();
                }

                public String keyOf(TileBadgeOverlay.HookedTile element) {
                    return TileBadgeOverlay.INSTANCE.canonicalTile$MajsoulHookProbe_arm64Release(element.getTile());
                }
            }))) {
                GeometryTrace.INSTANCE.note("HAND_SHAPE", "views=" + this.hookedTiles.size() + ";hand=" + this.hand.size());
                this.hookedTiles = CollectionsKt.emptyList();
            }
        }
        traceOrders();
        renderHints();
    }

    /* JADX WARN: Code duplicated, block: B:35:0x00a2  */
    private final void renderHints() {
        Pair pair;
        JSONObject jSONObject;
        boolean z;
        JSONObject jSONObject2;
        Object next;
        ButtonHint buttonHint;
        String str;
        refreshLanguage();
        JSONObject jSONObject3 = this.result;
        String strOptString = jSONObject3 != null ? jSONObject3.optString(NotificationCompat.CATEGORY_STATUS) : null;
        JSONObject jSONObject4 = this.result;
        JSONArray jSONArrayOptJSONArray = jSONObject4 != null ? jSONObject4.optJSONArray("recommendations") : null;
        if ((Intrinsics.areEqual(strOptString, "live") || Intrinsics.areEqual(strOptString, "demo")) && jSONArrayOptJSONArray != null && jSONArrayOptJSONArray.length() > 0) {
            pair = TuplesKt.to(parseHints(jSONArrayOptJSONArray), parseButtonHints(jSONArrayOptJSONArray));
        } else {
            pair = TuplesKt.to(CollectionsKt.emptyList(), CollectionsKt.emptyList());
        }
        List<DiscardHint> list = (List) pair.component1();
        List list2 = (List) pair.component2();
        HashSet hashSet = new HashSet();
        Iterator it = list2.iterator();
        while (it.hasNext()) {
            hashSet.add(((ButtonHint) it.next()).getKey());
        }
        HashSet hashSet2 = hashSet;
        if ((Intrinsics.areEqual(strOptString, "live") || Intrinsics.areEqual(strOptString, "demo")) && (jSONObject = this.result) != null) {
            z = true;
            if (!jSONObject.optBoolean("canAct") || ((jSONObject2 = this.result) != null && jSONObject2.optBoolean("inputPending"))) {
                z = false;
            }
        } else {
            z = false;
        }
        Set<String> setKeySet = this.hookedButtons.keySet();
        ArrayList<String> arrayList = new ArrayList();
        for (Object obj : setKeySet) {
            String str2 = (String) obj;
            if (z && !hashSet2.contains(str2)) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = new ArrayList();
        for (String str3 : arrayList) {
            Iterator<T> it2 = KIND_TO_BUTTON_KEY.entrySet().iterator();
            do {
                if (!it2.hasNext()) {
                    next = null;
                    break;
                }
                next = it2.next();
            } while (!Intrinsics.areEqual(((Map.Entry) next).getValue(), str3));
            Map.Entry entry = (Map.Entry) next;
            if (entry == null || (str = (String) entry.getKey()) == null) {
                buttonHint = null;
            } else {
                String str4 = BUTTON_NEUTRAL_NAME.get(str);
                buttonHint = new ButtonHint(str, str3, 0.0d, str4 == null ? str : str4, 0, 16, null);
            }
            if (buttonHint != null) {
                arrayList2.add(buttonHint);
            }
        }
        render(list, CollectionsKt.plus(list2, arrayList2));
    }

    private final List<ButtonHint> parseButtonHints(JSONArray rows) {
        return INSTANCE.resolveButtonHints$MajsoulHookProbe_arm64Release(rows, this.hookedButtons.keySet());
    }

    public final void updateHookedCoords(JSONArray coords) throws JSONException {
        Intrinsics.checkNotNullParameter(coords, "coords");
        updateHookedCoords(coords, 0, 0);
    }

    public final void updateHookedCoords(JSONArray coords, int sourceW, int sourceH) throws JSONException {
        Intrinsics.checkNotNullParameter(coords, "coords");
        boolean z = sourceW > 0 && sourceH > 0;
        if (z) {
            this.sourceW = sourceW;
            this.sourceH = sourceH;
        }
        String str = z + ":" + (z ? sourceW + "x" + sourceH : "none");
        if (!Intrinsics.areEqual(str, this.lastSourceNote)) {
            this.lastSourceNote = str;
            GeometryTrace geometryTrace = GeometryTrace.INSTANCE;
            String str2 = z ? "wrapped" : "legacy_bare_array";
            if (!z) {
                sourceW = this.sourceW;
            }
            if (!z) {
                sourceH = this.sourceH;
            }
            geometryTrace.note("HOOK_SOURCE", "reason=" + str2 + ";sourceW=" + sourceW + ";sourceH=" + sourceH + ";coords=" + coords.length());
        }
        FilteredCoords filteredCoordsFilterCoords$MajsoulHookProbe_arm64Release = INSTANCE.filterCoords$MajsoulHookProbe_arm64Release(coords);
        List<HookedTile> kept = filteredCoordsFilterCoords$MajsoulHookProbe_arm64Release.getKept();
        String str3 = "";
        if (kept.isEmpty()) {
            GeometryTrace geometryTrace2 = GeometryTrace.INSTANCE;
            int rejected = filteredCoordsFilterCoords$MajsoulHookProbe_arm64Release.getRejected();
            if (filteredCoordsFilterCoords$MajsoulHookProbe_arm64Release.getSample().length() > 0) {
                str3 = ";sample=" + filteredCoordsFilterCoords$MajsoulHookProbe_arm64Release.getSample();
            }
            geometryTrace2.note("HOOK_COORDS", "kept=0;rejected=" + rejected + str3);
            this.hookedTiles = CollectionsKt.emptyList();
            renderHints();
            return;
        }
        if (filteredCoordsFilterCoords$MajsoulHookProbe_arm64Release.getRejected() > 0 || kept.size() != this.hookedTiles.size()) {
            GeometryTrace geometryTrace3 = GeometryTrace.INSTANCE;
            int size = kept.size();
            int rejected2 = filteredCoordsFilterCoords$MajsoulHookProbe_arm64Release.getRejected();
            if (filteredCoordsFilterCoords$MajsoulHookProbe_arm64Release.getSample().length() > 0) {
                str3 = ";sample=" + filteredCoordsFilterCoords$MajsoulHookProbe_arm64Release.getSample();
            }
            geometryTrace3.note("HOOK_COORDS", "kept=" + size + ";rejected=" + rejected2 + str3);
        }
        List<HookedTile> listSortAndValidate = sortAndValidate(kept);
        if (listSortAndValidate == null) {
            GeometryTrace.INSTANCE.note("COORD_UNSTABLE", "kept=" + kept.size() + ";rejected=" + filteredCoordsFilterCoords$MajsoulHookProbe_arm64Release.getRejected() + ";hand=" + this.hand.size());
            renderHints();
            return;
        }
        this.hookedTiles = listSortAndValidate;
        traceOrders();
        renderHints();
    }

    public final void updateHookedButtons(JSONArray buttons, int sourceW, int sourceH) throws JSONException {
        Intrinsics.checkNotNullParameter(buttons, "buttons");
        if (sourceW > 0 && sourceH > 0) {
            this.sourceW = sourceW;
            this.sourceH = sourceH;
        }
        HashMap map = new HashMap(buttons.length());
        int length = buttons.length();
        for (int i = 0; i < length; i++) {
            JSONObject jSONObjectOptJSONObject = buttons.optJSONObject(i);
            if (jSONObjectOptJSONObject != null) {
                String strOptString = jSONObjectOptJSONObject.optString("key");
                double dOptDouble = jSONObjectOptJSONObject.optDouble("nx", Double.NaN);
                double dOptDouble2 = jSONObjectOptJSONObject.optDouble("ny", Double.NaN);
                Intrinsics.checkNotNull(strOptString);
                if (!StringsKt.isBlank(strOptString) && !Double.isInfinite(dOptDouble) && !Double.isNaN(dOptDouble) && !Double.isInfinite(dOptDouble2) && !Double.isNaN(dOptDouble2) && dOptDouble >= -0.005d && dOptDouble <= 1.005d && dOptDouble2 >= -0.005d && dOptDouble2 <= 1.005d) {
                    map.put(strOptString, new HookedButton(strOptString, dOptDouble, dOptDouble2));
                }
            }
        }
        if (map.isEmpty()) {
            GeometryTrace.INSTANCE.note("BUTTON_COORDS", "kept=0;cleared=" + (!this.hookedButtons.isEmpty()));
        } else if (!Intrinsics.areEqual(map, this.hookedButtons)) {
            GeometryTrace geometryTrace = GeometryTrace.INSTANCE;
            int size = map.size();
            Set setKeySet = map.keySet();
            Intrinsics.checkNotNullExpressionValue(setKeySet, "<get-keys>(...)");
            geometryTrace.note("BUTTON_COORDS", "kept=" + size + ";keys=" + CollectionsKt.joinToString$default(CollectionsKt.sorted(setKeySet), ",", (CharSequence) null, (CharSequence) null, 0, (CharSequence) null, (Function1) null, 62, (Object) null));
        }
        this.hookedButtons = map;
        renderHints();
    }

    private final List<HookedTile> sortAndValidate(List<HookedTile> list) {
        if (list.size() < 2) {
            return list;
        }
        int size = list.size();
        Boolean boolValueOf = null;
        for (int i = 1; i < size; i++) {
            double normX = list.get(i).getNormX() - list.get(i - 1).getNormX();
            if (normX == 0.0d) {
                return null;
            }
            boolean z = normX > 0.0d;
            if (boolValueOf == null) {
                boolValueOf = Boolean.valueOf(z);
            } else if (!Intrinsics.areEqual(Boolean.valueOf(z), boolValueOf)) {
                return null;
            }
        }
        return CollectionsKt.sortedWith(list, new Comparator() { // from class: com.yefeng.majmax.hookprobe.manager.TileBadgeOverlay$sortAndValidate$$inlined$sortedBy$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                return ComparisonsKt.compareValues(Double.valueOf(((TileBadgeOverlay.HookedTile) t).getNormX()), Double.valueOf(((TileBadgeOverlay.HookedTile) t2).getNormX()));
            }
        });
    }

    public final void close() {
        this.result = null;
        this.hookedTiles = CollectionsKt.emptyList();
        this.hookedButtons = MapsKt.emptyMap();
        this.lastOrderSignature = "";
        GeometryTrace.INSTANCE.reset();
        detach();
    }

    public final void configurationChanged() throws JSONException {
        this.hookedTiles = CollectionsKt.emptyList();
        this.hookedButtons = MapsKt.emptyMap();
        this.lastOrderSignature = "";
        this.sourceW = 0;
        this.sourceH = 0;
        detach();
        JSONObject jSONObject = this.result;
        if (jSONObject != null) {
            update(jSONObject);
        }
    }

    /* JADX WARN: Code duplicated, block: B:10:0x001f  */
    /* JADX WARN: Code duplicated, block: B:17:0x003e  */
    public final Pair<Integer, Integer> describeGeometry() {
        int iIntValue;
        int iIntValue2;
        FrameLayout frameLayout = this.root;
        if (frameLayout != null) {
            Integer numValueOf = Integer.valueOf(frameLayout.getWidth());
            if (numValueOf.intValue() <= 0) {
                numValueOf = null;
            }
            if (numValueOf != null) {
                iIntValue = numValueOf.intValue();
            } else {
                iIntValue = this.display.widthPixels;
            }
        } else {
            iIntValue = this.display.widthPixels;
        }
        if (frameLayout != null) {
            Integer numValueOf2 = Integer.valueOf(frameLayout.getHeight());
            Integer num = numValueOf2.intValue() > 0 ? numValueOf2 : null;
            if (num != null) {
                iIntValue2 = num.intValue();
            } else {
                iIntValue2 = this.display.heightPixels;
            }
        } else {
            iIntValue2 = this.display.heightPixels;
        }
        return TuplesKt.to(Integer.valueOf(iIntValue), Integer.valueOf(iIntValue2));
    }

    private final void traceOrders() throws JSONException {
        int i;
        if (this.hookedTiles.isEmpty() || this.hand.isEmpty()) {
            return;
        }
        String str = CollectionsKt.joinToString$default(this.hand, ",", (CharSequence) null, (CharSequence) null, 0, (CharSequence) null, (Function1) null, 62, (Object) null) + "#" + CollectionsKt.joinToString$default(this.hookedTiles, ",", (CharSequence) null, (CharSequence) null, 0, (CharSequence) null, new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.TileBadgeOverlay$$ExternalSyntheticLambda0
            public final Object invoke(Object obj) {
                return TileBadgeOverlay.traceOrders$lambda$14((TileBadgeOverlay.HookedTile) obj);
            }
        }, 30, (Object) null);
        if (Intrinsics.areEqual(str, this.lastOrderSignature)) {
            return;
        }
        this.lastOrderSignature = str;
        String strJoinToString$default = CollectionsKt.joinToString$default(this.hookedTiles, " ", (CharSequence) null, (CharSequence) null, 0, (CharSequence) null, new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.TileBadgeOverlay$$ExternalSyntheticLambda1
            public final Object invoke(Object obj) {
                return TileBadgeOverlay.traceOrders$lambda$15((TileBadgeOverlay.HookedTile) obj);
            }
        }, 30, (Object) null);
        List<String> list = this.hand;
        int i2 = 0;
        if ((list instanceof Collection) && list.isEmpty()) {
            i = 0;
        } else {
            Iterator<T> it = list.iterator();
            i = 0;
            while (it.hasNext()) {
                if (StringsKt.endsWith$default(INSTANCE.canonicalTile$MajsoulHookProbe_arm64Release((String) it.next()), "r", false, 2, (Object) null) && (i = i + 1) < 0) {
                    CollectionsKt.throwCountOverflow();
                }
            }
        }
        List<HookedTile> list2 = this.hookedTiles;
        if (!(list2 instanceof Collection) || !list2.isEmpty()) {
            Iterator<T> it2 = list2.iterator();
            int i3 = 0;
            while (it2.hasNext()) {
                if (StringsKt.endsWith$default(INSTANCE.canonicalTile$MajsoulHookProbe_arm64Release(((HookedTile) it2.next()).getTile()), "r", false, 2, (Object) null) && (i3 = i3 + 1) < 0) {
                    CollectionsKt.throwCountOverflow();
                }
            }
            i2 = i3;
        }
        String str2 = i + "/" + i2;
        GeometryTrace.INSTANCE.note("HINT_ORDER", "order=" + CollectionsKt.joinToString$default(this.hand, ",", (CharSequence) null, (CharSequence) null, 0, (CharSequence) null, (Function1) null, 62, (Object) null) + ";views=" + strJoinToString$default + ";reds=" + str2 + ";hand=" + this.hand.size() + ";views_n=" + this.hookedTiles.size());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final CharSequence traceOrders$lambda$14(HookedTile hookedTile) {
        Intrinsics.checkNotNullParameter(hookedTile, "it");
        return hookedTile.getTile() + "@" + hookedTile.getNormX();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final CharSequence traceOrders$lambda$15(HookedTile hookedTile) {
        Intrinsics.checkNotNullParameter(hookedTile, "it");
        String strCanonicalTile$MajsoulHookProbe_arm64Release = INSTANCE.canonicalTile$MajsoulHookProbe_arm64Release(hookedTile.getTile());
        StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
        String str = String.format(Locale.ROOT, "%.3f", Arrays.copyOf(new Object[]{Double.valueOf(hookedTile.getNormX())}, 1));
        Intrinsics.checkNotNullExpressionValue(str, "format(...)");
        return strCanonicalTile$MajsoulHookProbe_arm64Release + "@" + str;
    }

    /* JADX WARN: Code duplicated, block: B:49:0x0104  */
    private final List<DiscardHint> parseHints(JSONArray rows) {
        int i;
        double d;
        double dDoubleValue;
        Boolean boolValueOf;
        ArrayList arrayList = new ArrayList(4);
        HashSet hashSet = new HashSet();
        int length = rows.length();
        int i2 = 0;
        for (int i3 = 4; i2 < length && arrayList.size() < i3; i3 = 4) {
            JSONObject jSONObjectOptJSONObject = rows.optJSONObject(i2);
            if (jSONObjectOptJSONObject != null) {
                String strOptString = jSONObjectOptJSONObject.optString("kind");
                String strOptString2 = jSONObjectOptJSONObject.optString("tile");
                if (DISCARD_KINDS.contains(strOptString)) {
                    Intrinsics.checkNotNull(strOptString2);
                    if (!StringsKt.isBlank(strOptString2) && !Intrinsics.areEqual(strOptString2, "null")) {
                        String strCanonicalTile$MajsoulHookProbe_arm64Release = INSTANCE.canonicalTile$MajsoulHookProbe_arm64Release(strOptString2);
                        int size = this.hand.size();
                        int i4 = 0;
                        while (true) {
                            if (i4 >= size) {
                                i = -1;
                                break;
                            }
                            if (!hashSet.contains(Integer.valueOf(i4)) && Intrinsics.areEqual(INSTANCE.canonicalTile$MajsoulHookProbe_arm64Release(this.hand.get(i4)), strCanonicalTile$MajsoulHookProbe_arm64Release)) {
                                hashSet.add(Integer.valueOf(i4));
                                i = i4;
                                break;
                            }
                            i4++;
                        }
                        if (i >= 0) {
                            Double dValueOf = Double.valueOf(jSONObjectOptJSONObject.optDouble("weight", Double.NaN));
                            double dDoubleValue2 = dValueOf.doubleValue();
                            if (Double.isInfinite(dDoubleValue2) || Double.isNaN(dDoubleValue2)) {
                                dValueOf = null;
                            }
                            if (dValueOf != null) {
                                dDoubleValue = dValueOf.doubleValue();
                            } else {
                                Double dValueOf2 = Double.valueOf(jSONObjectOptJSONObject.optDouble("policyProbability", 0.0d) * ((double) 100));
                                double dDoubleValue3 = dValueOf2.doubleValue();
                                if (Double.isInfinite(dDoubleValue3) || Double.isNaN(dDoubleValue3)) {
                                    dValueOf2 = null;
                                }
                                if (dValueOf2 != null) {
                                    dDoubleValue = dValueOf2.doubleValue();
                                } else {
                                    d = 0.0d;
                                }
                                if (Intrinsics.areEqual(strOptString, "discard") || !jSONObjectOptJSONObject.has("tsumogiri")) {
                                    boolValueOf = null;
                                } else {
                                    boolValueOf = Boolean.valueOf(jSONObjectOptJSONObject.optBoolean("tsumogiri"));
                                }
                                Intrinsics.checkNotNull(strOptString);
                                arrayList.add(new DiscardHint(strOptString, strCanonicalTile$MajsoulHookProbe_arm64Release, RangesKt.coerceIn(d, 0.0d, 100.0d), i, i2, boolValueOf));
                            }
                            d = dDoubleValue;
                            if (Intrinsics.areEqual(strOptString, "discard")) {
                                boolValueOf = null;
                            } else {
                                boolValueOf = null;
                            }
                            Intrinsics.checkNotNull(strOptString);
                            arrayList.add(new DiscardHint(strOptString, strCanonicalTile$MajsoulHookProbe_arm64Release, RangesKt.coerceIn(d, 0.0d, 100.0d), i, i2, boolValueOf));
                        }
                    }
                }
            }
            i2++;
        }
        return arrayList;
    }

    private final MappingResult measureMapping(FrameLayout frame) {
        Object objM3584constructorimpl;
        WindowMetrics currentWindowMetrics;
        int i;
        int i2;
        int iWidth;
        int iHeight;
        int[] iArr = new int[2];
        frame.getLocationOnScreen(iArr);
        int i3 = iArr[0];
        int i4 = iArr[1];
        Rect rect = null;
        if (this.host == null) {
            try {
                Result.Companion companion = Result.INSTANCE;
                TileBadgeOverlay tileBadgeOverlay = this;
                WindowManager windowManager = this.windows;
                objM3584constructorimpl = Result.m3584constructorimpl((windowManager == null || (currentWindowMetrics = windowManager.getCurrentWindowMetrics()) == null) ? null : currentWindowMetrics.getBounds());
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
            }
            rect = (Rect) (Result.m3590isFailureimpl(objM3584constructorimpl) ? null : objM3584constructorimpl);
        }
        if (this.host != null) {
            i = i3;
        } else {
            i = rect != null ? rect.left : 0;
        }
        if (this.host != null) {
            i2 = i4;
        } else {
            i2 = rect != null ? rect.top : 0;
        }
        if (this.host != null) {
            iWidth = frame.getWidth();
        } else {
            iWidth = rect != null ? rect.width() : frame.getWidth() + i3;
        }
        int i5 = iWidth;
        if (this.host != null) {
            iHeight = frame.getHeight();
        } else {
            iHeight = rect != null ? rect.height() : frame.getHeight() + i4;
        }
        return INSTANCE.buildMapping$MajsoulHookProbe_arm64Release(this.sourceW, this.sourceH, frame.getWidth(), frame.getHeight(), i3, i4, i, i2, i5, iHeight);
    }

    private final List<String> extractHand(JSONObject value) {
        List<String> tiles;
        JSONArray jSONArrayOptJSONArray = value.optJSONArray("hand");
        if (jSONArrayOptJSONArray != null && (tiles = parseTiles(jSONArrayOptJSONArray)) != null) {
            if (tiles.isEmpty()) {
                tiles = null;
            }
            if (tiles != null) {
                return tiles;
            }
        }
        JSONObject jSONObjectOptJSONObject = value.optJSONObject("analysis");
        if (jSONObjectOptJSONObject == null) {
            return CollectionsKt.emptyList();
        }
        List<String> tiles2 = parseTiles(jSONObjectOptJSONObject.optJSONArray("hand14"));
        List<String> list = tiles2.isEmpty() ? null : tiles2;
        return list != null ? list : parseTiles(jSONObjectOptJSONObject.optJSONArray("hand13"));
    }

    private final List<String> parseTiles(JSONArray array) {
        if (array == null) {
            return CollectionsKt.emptyList();
        }
        Iterable iterableUntil = RangesKt.until(0, array.length());
        ArrayList arrayList = new ArrayList();
        IntIterator it = iterableUntil.iterator();
        while (it.hasNext()) {
            String strOptString = array.optString(it.nextInt());
            Intrinsics.checkNotNull(strOptString);
            if (StringsKt.isBlank(strOptString) || Intrinsics.areEqual(strOptString, "null") || Intrinsics.areEqual(strOptString, "?")) {
                strOptString = null;
            }
            if (strOptString != null) {
                arrayList.add(strOptString);
            }
        }
        return arrayList;
    }

    private final void render(List<DiscardHint> hints) {
        render(hints, this.pendingButtonHints);
    }

    /* JADX WARN: Type inference failed for: r1v22, types: [com.yefeng.majmax.hookprobe.manager.TileBadgeOverlay$render$frame$1] */
    private final void render(List<DiscardHint> hints, List<ButtonHint> buttonHints) {
        Object objM3584constructorimpl;
        if (hints.isEmpty() && buttonHints.isEmpty()) {
            this.renderGeneration++;
            this.pendingHints = CollectionsKt.emptyList();
            this.pendingButtonHints = CollectionsKt.emptyList();
            detach();
            return;
        }
        this.pendingHints = hints;
        this.pendingButtonHints = buttonHints;
        if (this.host == null && this.windows == null) {
            return;
        }
        FrameLayout frameLayout = this.root;
        if (frameLayout == null) {
            final Context context = this.context;
            ?? r1 = new FrameLayout(context) { // from class: com.yefeng.majmax.hookprobe.manager.TileBadgeOverlay$render$frame$1
                @Override // android.view.ViewGroup, android.view.View
                public boolean dispatchTouchEvent(MotionEvent event) {
                    Intrinsics.checkNotNullParameter(event, NotificationCompat.CATEGORY_EVENT);
                    return false;
                }
            };
            r1.setClickable(false);
            r1.setFocusable(false);
            frameLayout = (FrameLayout) r1;
            this.root = frameLayout;
        }
        frameLayout.removeAllViews();
        FrameLayout frameLayout2 = this.root;
        Unit unit = null;
        if ((frameLayout2 != null ? frameLayout2.getParent() : null) == null) {
            ViewGroup viewGroup = this.host;
            if (viewGroup != null) {
                viewGroup.addView(frameLayout, new FrameLayout.LayoutParams(-1, -1));
            } else {
                try {
                    Result.Companion companion = Result.INSTANCE;
                    TileBadgeOverlay tileBadgeOverlay = this;
                    WindowManager windowManager = this.windows;
                    if (windowManager != null) {
                        windowManager.addView(frameLayout, this.layout);
                        unit = Unit.INSTANCE;
                    }
                    objM3584constructorimpl = Result.m3584constructorimpl(unit);
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
                }
                Result.m3583boximpl(objM3584constructorimpl);
            }
        } else if (this.host == null) {
            try {
                Result.Companion companion3 = Result.INSTANCE;
                TileBadgeOverlay tileBadgeOverlay2 = this;
                WindowManager windowManager2 = this.windows;
                if (windowManager2 != null) {
                    windowManager2.updateViewLayout(frameLayout, this.layout);
                    unit = Unit.INSTANCE;
                }
                Result.m3584constructorimpl(unit);
            } catch (Throwable th2) {
                Result.Companion companion4 = Result.INSTANCE;
                Result.m3584constructorimpl(ResultKt.createFailure(th2));
            }
        }
        if (!isMeasured(frameLayout)) {
            awaitLayout(frameLayout);
        }
        schedulePlacement(frameLayout, hints, buttonHints);
    }

    private final void schedulePlacement(FrameLayout frame, List<DiscardHint> hints, List<ButtonHint> buttonHints) {
        long j = this.renderGeneration;
        if (this.root != frame) {
            return;
        }
        if (isMeasured(frame)) {
            cancelAwait();
            if (placeBadges(frame, hints, buttonHints, j)) {
                return;
            }
        }
        if (this.pendingAwaitingLayout) {
            this.pendingHints = hints;
        } else {
            awaitLayout(frame);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean isMeasured(FrameLayout frame) {
        return frame.getWidth() > 0 && frame.getHeight() > 0;
    }

    private final void awaitLayout(final FrameLayout frame) {
        if (this.pendingAwaitingLayout) {
            return;
        }
        this.pendingAwaitingLayout = true;
        final long j = this.renderGeneration;
        this.preDrawListener = new ViewTreeObserver.OnPreDrawListener() { // from class: com.yefeng.majmax.hookprobe.manager.TileBadgeOverlay.awaitLayout.1
            @Override // android.view.ViewTreeObserver.OnPreDrawListener
            public boolean onPreDraw() throws JSONException {
                if (TileBadgeOverlay.this.root != frame || j != TileBadgeOverlay.this.renderGeneration) {
                    TileBadgeOverlay.this.cancelAwait();
                    return true;
                }
                if (!TileBadgeOverlay.this.isMeasured(frame)) {
                    return true;
                }
                TileBadgeOverlay.this.cancelAwait();
                TileBadgeOverlay tileBadgeOverlay = TileBadgeOverlay.this;
                tileBadgeOverlay.placeBadges(frame, tileBadgeOverlay.pendingHints, TileBadgeOverlay.this.pendingButtonHints, j);
                return true;
            }
        };
        this.globalLayoutListener = new ViewTreeObserver.OnGlobalLayoutListener() { // from class: com.yefeng.majmax.hookprobe.manager.TileBadgeOverlay.awaitLayout.2
            @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
            public void onGlobalLayout() throws JSONException {
                if (TileBadgeOverlay.this.root == frame && j == TileBadgeOverlay.this.renderGeneration && TileBadgeOverlay.this.isMeasured(frame)) {
                    TileBadgeOverlay.this.cancelAwait();
                    TileBadgeOverlay tileBadgeOverlay = TileBadgeOverlay.this;
                    tileBadgeOverlay.placeBadges(frame, tileBadgeOverlay.pendingHints, TileBadgeOverlay.this.pendingButtonHints, j);
                }
            }
        };
        ViewTreeObserver viewTreeObserver = frame.getViewTreeObserver();
        viewTreeObserver.addOnPreDrawListener(this.preDrawListener);
        viewTreeObserver.addOnGlobalLayoutListener(this.globalLayoutListener);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void cancelAwait() {
        ViewTreeObserver viewTreeObserver;
        FrameLayout frameLayout = this.root;
        if (frameLayout == null || (viewTreeObserver = frameLayout.getViewTreeObserver()) == null || !viewTreeObserver.isAlive()) {
            viewTreeObserver = null;
        }
        ViewTreeObserver.OnPreDrawListener onPreDrawListener = this.preDrawListener;
        if (onPreDrawListener != null && viewTreeObserver != null) {
            try {
                Result.Companion companion = Result.INSTANCE;
                TileBadgeOverlay tileBadgeOverlay = this;
                viewTreeObserver.removeOnPreDrawListener(onPreDrawListener);
                Result.m3584constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                Result.m3584constructorimpl(ResultKt.createFailure(th));
            }
        }
        ViewTreeObserver.OnGlobalLayoutListener onGlobalLayoutListener = this.globalLayoutListener;
        if (onGlobalLayoutListener != null && viewTreeObserver != null) {
            try {
                Result.Companion companion3 = Result.INSTANCE;
                TileBadgeOverlay tileBadgeOverlay2 = this;
                viewTreeObserver.removeOnGlobalLayoutListener(onGlobalLayoutListener);
                Result.m3584constructorimpl(Unit.INSTANCE);
            } catch (Throwable th2) {
                Result.Companion companion4 = Result.INSTANCE;
                Result.m3584constructorimpl(ResultKt.createFailure(th2));
            }
        }
        this.preDrawListener = null;
        this.globalLayoutListener = null;
        this.pendingAwaitingLayout = false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean placeBadges(FrameLayout frame, List<DiscardHint> hints, List<ButtonHint> buttonHints, long gen) throws JSONException {
        Companion.BadgePlacement badgePlacementComputeBadgePlacement$MajsoulHookProbe_arm64Release;
        int i;
        String str;
        String str2;
        int i2;
        String source;
        Object next;
        Object next2;
        Object obj;
        String source2;
        CatHintView catHintView;
        CatHintView catHintView2;
        CatHintView catHintView3;
        int i3;
        String str3;
        String str4;
        String str5;
        String str6;
        FrameLayout.LayoutParams layoutParams;
        String reason;
        if (this.root != frame || gen != this.renderGeneration) {
            return true;
        }
        MappingResult mappingResultMeasureMapping = measureMapping(frame);
        HandCoordinateMapper.Mapping mapping = mappingResultMeasureMapping.getMapping();
        String str7 = ";sourceH=";
        if (mapping == null) {
            HandCoordinateMapper.Mapping attempted = mappingResultMeasureMapping.getAttempted();
            GeometryTrace geometryTrace = GeometryTrace.INSTANCE;
            FrameFailure failure = mappingResultMeasureMapping.getFailure();
            if (failure == null || (reason = failure.getReason()) == null) {
                reason = "unmapped";
            }
            geometryTrace.note("BADGE_HIDDEN", "reason=" + reason + ";hints=" + hints.size() + ";views=" + this.hookedTiles.size() + ";sourceW=" + this.sourceW + ";sourceH=" + this.sourceH + ";frame=" + frame.getWidth() + "x" + frame.getHeight() + ";frameOrigin=" + (attempted != null ? attempted.getFrameOriginX() : -1) + "," + (attempted != null ? attempted.getFrameOriginY() : -1) + ";viewport=" + (attempted != null ? attempted.getViewportW() : 0) + "x" + (attempted != null ? attempted.getViewportH() : 0) + "@" + (attempted != null ? attempted.getViewportLeft() : 0) + "," + (attempted != null ? attempted.getViewportTop() : 0));
            return mappingResultMeasureMapping.getFailure() != FrameFailure.FRAME_UNMEASURED;
        }
        Integer numValueOf = Integer.valueOf(frame.getWidth());
        if (numValueOf.intValue() <= 0) {
            numValueOf = null;
        }
        int iIntValue = numValueOf != null ? numValueOf.intValue() : this.display.widthPixels;
        Integer numValueOf2 = Integer.valueOf(frame.getHeight());
        if (numValueOf2.intValue() <= 0) {
            numValueOf2 = null;
        }
        int iIntValue2 = numValueOf2 != null ? numValueOf2.intValue() : this.display.heightPixels;
        String str8 = ";views=";
        String str9 = ";sourceW=";
        placeButtonBadges(frame, buttonHints, mapping, iIntValue, iIntValue2);
        if (this.hookedTiles.isEmpty()) {
            badgePlacementComputeBadgePlacement$MajsoulHookProbe_arm64Release = new Companion.BadgePlacement(MapsKt.emptyMap(), 0, 0, "", null, 16, null);
        } else {
            badgePlacementComputeBadgePlacement$MajsoulHookProbe_arm64Release = INSTANCE.computeBadgePlacement$MajsoulHookProbe_arm64Release(hints, this.hookedTiles, mapping);
        }
        String str10 = ";missing=";
        if (badgePlacementComputeBadgePlacement$MajsoulHookProbe_arm64Release.getAmbiguous() > 0 || badgePlacementComputeBadgePlacement$MajsoulHookProbe_arm64Release.getMissing() > 0) {
            GeometryTrace geometryTrace2 = GeometryTrace.INSTANCE;
            int ambiguous = badgePlacementComputeBadgePlacement$MajsoulHookProbe_arm64Release.getAmbiguous();
            int missing = badgePlacementComputeBadgePlacement$MajsoulHookProbe_arm64Release.getMissing();
            int size = badgePlacementComputeBadgePlacement$MajsoulHookProbe_arm64Release.getPlaced().size();
            int size2 = this.hand.size();
            int size3 = this.hookedTiles.size();
            int sourceW = mapping.getSourceW();
            int sourceH = mapping.getSourceH();
            int frameOriginX = mapping.getFrameOriginX();
            int frameOriginY = mapping.getFrameOriginY();
            String str11 = badgePlacementComputeBadgePlacement$MajsoulHookProbe_arm64Release.getPairingTrace().length() > 0 ? ";pairs=" + badgePlacementComputeBadgePlacement$MajsoulHookProbe_arm64Release.getPairingTrace() : "";
            StringBuilder sbAppend = new StringBuilder("ambiguous=").append(ambiguous).append(";missing=").append(missing).append(";placed=").append(size).append(";hand=").append(size2).append(str8).append(size3).append(";overlayW=").append(iIntValue).append(";overlayH=");
            i = iIntValue2;
            StringBuilder sbAppend2 = sbAppend.append(i).append(str9).append(sourceW).append(";sourceH=").append(sourceH);
            str = ";frameOrigin=";
            str2 = ",";
            geometryTrace2.note("BADGE_PARTIAL", sbAppend2.append(str).append(frameOriginX).append(str2).append(frameOriginY).append(str11).toString());
        } else {
            i = iIntValue2;
            badgePlacementComputeBadgePlacement$MajsoulHookProbe_arm64Release = badgePlacementComputeBadgePlacement$MajsoulHookProbe_arm64Release;
            mapping = mapping;
            str2 = ",";
            str = ";frameOrigin=";
        }
        Integer cardHeightPx = badgePlacementComputeBadgePlacement$MajsoulHookProbe_arm64Release.getCardHeightPx();
        Companion companion = INSTANCE;
        int iTileTopOffsetPx$MajsoulHookProbe_arm64Release = companion.tileTopOffsetPx$MajsoulHookProbe_arm64Release(i);
        int iDp = dp(1);
        int iPxFromReference = pxFromReference(EDGE_INSET_REF, i);
        int iPxFromReference2 = pxFromReference(MIN_BADGE_HEIGHT_REF, i);
        String str12 = str2;
        ArrayList arrayList = new ArrayList();
        String str13 = str;
        int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(iIntValue, Integer.MIN_VALUE);
        int iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(i, Integer.MIN_VALUE);
        int i4 = iPxFromReference2;
        HandCoordinateMapper.Mapping mapping2 = mapping;
        Companion.BadgeSize badgeSizeDeriveBadgeSizePx$MajsoulHookProbe_arm64Release = companion.deriveBadgeSizePx$MajsoulHookProbe_arm64Release(this.hookedTiles, mapping2, iIntValue, i);
        Iterator<DiscardHint> it = hints.iterator();
        int i5 = i;
        int i6 = 0;
        int i7 = 0;
        while (true) {
            iDp = iDp;
            if (!it.hasNext()) {
                break;
            }
            DiscardHint next3 = it.next();
            it = it;
            iTileTopOffsetPx$MajsoulHookProbe_arm64Release = iTileTopOffsetPx$MajsoulHookProbe_arm64Release;
            Pair<Integer, Integer> pair = badgePlacementComputeBadgePlacement$MajsoulHookProbe_arm64Release.getPlaced().get(Integer.valueOf(next3.getHandIndex()));
            if (pair != null) {
                CatHintView catHintViewCreateBadgeCard = createBadgeCard(next3);
                if (badgeSizeDeriveBadgeSizePx$MajsoulHookProbe_arm64Release != null) {
                    str6 = str7;
                    int width = badgeSizeDeriveBadgeSizePx$MajsoulHookProbe_arm64Release.getWidth();
                    str4 = str9;
                    int height = badgeSizeDeriveBadgeSizePx$MajsoulHookProbe_arm64Release.getHeight();
                    catHintViewCreateBadgeCard.setMinimumWidth(width);
                    catHintViewCreateBadgeCard.setMinimumHeight(height);
                    str3 = str10;
                    str5 = str8;
                    catHintViewCreateBadgeCard.measure(View.MeasureSpec.makeMeasureSpec(width, Ints.MAX_POWER_OF_TWO), View.MeasureSpec.makeMeasureSpec(height, Ints.MAX_POWER_OF_TWO));
                    if (catHintViewCreateBadgeCard.getMeasuredWidth() > width || catHintViewCreateBadgeCard.getMeasuredHeight() > height) {
                        i7++;
                    }
                } else {
                    str3 = str10;
                    str4 = str9;
                    str5 = str8;
                    str6 = str7;
                    catHintViewCreateBadgeCard.measure(iMakeMeasureSpec, iMakeMeasureSpec2);
                }
                if (catHintViewCreateBadgeCard.getMeasuredHeight() <= 0) {
                    i6++;
                } else {
                    if (badgeSizeDeriveBadgeSizePx$MajsoulHookProbe_arm64Release != null) {
                        layoutParams = new FrameLayout.LayoutParams(badgeSizeDeriveBadgeSizePx$MajsoulHookProbe_arm64Release.getWidth(), badgeSizeDeriveBadgeSizePx$MajsoulHookProbe_arm64Release.getHeight());
                    } else {
                        layoutParams = new FrameLayout.LayoutParams(-2, -2);
                    }
                    frame.addView(catHintViewCreateBadgeCard, layoutParams);
                    arrayList.add(new Triple(catHintViewCreateBadgeCard, pair, next3));
                }
                str10 = str3;
                str7 = str6;
                str9 = str4;
                str8 = str5;
            }
        }
        String str14 = str10;
        String str15 = str9;
        String str16 = str8;
        int i8 = iTileTopOffsetPx$MajsoulHookProbe_arm64Release;
        String str17 = str7;
        frame = frame;
        if (i7 > 0) {
            GeometryTrace.INSTANCE.note("BADGE_SIZE", "reason=text_overflow;count=" + i7 + ";cardW=" + (badgeSizeDeriveBadgeSizePx$MajsoulHookProbe_arm64Release != null ? badgeSizeDeriveBadgeSizePx$MajsoulHookProbe_arm64Release.getWidth() : 0) + ";cardH=" + (badgeSizeDeriveBadgeSizePx$MajsoulHookProbe_arm64Release != null ? badgeSizeDeriveBadgeSizePx$MajsoulHookProbe_arm64Release.getHeight() : 0));
        }
        if (i6 > 0) {
            GeometryTrace.INSTANCE.note("BADGE_SKIPPED", "reason=measured_zero;skipped=" + i6 + ";placed=" + badgePlacementComputeBadgePlacement$MajsoulHookProbe_arm64Release.getPlaced().size());
        }
        if (arrayList.isEmpty() && i6 == 0) {
            GeometryTrace.INSTANCE.note("BADGE_HIDDEN", "reason=no_anchor;hints=" + hints.size() + str16 + this.hookedTiles.size() + ";placed=" + badgePlacementComputeBadgePlacement$MajsoulHookProbe_arm64Release.getPlaced().size() + ";ambiguous=" + badgePlacementComputeBadgePlacement$MajsoulHookProbe_arm64Release.getAmbiguous() + str14 + badgePlacementComputeBadgePlacement$MajsoulHookProbe_arm64Release.getMissing() + str15 + mapping2.getSourceW() + str17 + mapping2.getSourceH());
            return true;
        }
        StringBuilder sb = new StringBuilder();
        Iterator it2 = arrayList.iterator();
        Intrinsics.checkNotNullExpressionValue(it2, "iterator(...)");
        int i9 = i6;
        int i10 = 0;
        while (it2.hasNext()) {
            Object next4 = it2.next();
            Intrinsics.checkNotNullExpressionValue(next4, "next(...)");
            Triple triple = (Triple) next4;
            CatHintView catHintView4 = (CatHintView) triple.component1();
            Pair pair2 = (Pair) triple.component2();
            if (catHintView4.getParent() == frame) {
                int iIntValue3 = ((Number) pair2.component1()).intValue();
                int iIntValue4 = ((Number) pair2.component2()).intValue();
                Integer numValueOf3 = Integer.valueOf(catHintView4.getMeasuredWidth());
                if (numValueOf3.intValue() <= 0) {
                    numValueOf3 = null;
                }
                int iIntValue5 = numValueOf3 != null ? numValueOf3.intValue() : catHintView4.getWidth();
                Integer numValueOf4 = Integer.valueOf(catHintView4.getMeasuredHeight());
                if (numValueOf4.intValue() <= 0) {
                    numValueOf4 = null;
                }
                int iIntValue6 = numValueOf4 != null ? numValueOf4.intValue() : catHintView4.getHeight();
                Companion.BadgeVertical badgeVerticalComputeBadgeTop$MajsoulHookProbe_arm64Release = INSTANCE.computeBadgeTop$MajsoulHookProbe_arm64Release(iIntValue4, i8, iIntValue6, iDp, i5);
                if (badgeVerticalComputeBadgeTop$MajsoulHookProbe_arm64Release == null) {
                    catHintView4.setVisibility(8);
                    i9++;
                } else {
                    Iterator it3 = it2;
                    if (badgeVerticalComputeBadgeTop$MajsoulHookProbe_arm64Release.getHeight() < iIntValue6) {
                        i3 = i4;
                        if (badgeVerticalComputeBadgeTop$MajsoulHookProbe_arm64Release.getHeight() < i3) {
                            catHintView4.setVisibility(8);
                            i9++;
                            i4 = i3;
                        }
                        it2 = it3;
                        i10 = i8;
                    } else {
                        i3 = i4;
                    }
                    i4 = i3;
                    int iCoerceIn = RangesKt.coerceIn(iIntValue3 - (iIntValue5 / 2), iPxFromReference, RangesKt.coerceAtLeast((iIntValue - iIntValue5) - iPxFromReference, 0));
                    FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(-2, -2);
                    layoutParams2.width = iIntValue5;
                    layoutParams2.leftMargin = iCoerceIn;
                    layoutParams2.topMargin = badgeVerticalComputeBadgeTop$MajsoulHookProbe_arm64Release.getTop();
                    layoutParams2.height = badgeVerticalComputeBadgeTop$MajsoulHookProbe_arm64Release.getHeight();
                    catHintView4.setLayoutParams(layoutParams2);
                    it2 = it3;
                    i10 = i8;
                }
            }
        }
        Iterator it4 = arrayList.iterator();
        Intrinsics.checkNotNullExpressionValue(it4, "iterator(...)");
        while (it4.hasNext()) {
            Object next5 = it4.next();
            Intrinsics.checkNotNullExpressionValue(next5, "next(...)");
            Triple triple2 = (Triple) next5;
            CatHintView catHintView5 = (CatHintView) triple2.component1();
            DiscardHint discardHint = (DiscardHint) triple2.component3();
            if (catHintView5.getParent() == frame && catHintView5.getVisibility() == 0) {
                ViewGroup.LayoutParams layoutParams3 = catHintView5.getLayoutParams();
                Iterator it5 = it4;
                Intrinsics.checkNotNull(layoutParams3, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
                FrameLayout.LayoutParams layoutParams4 = (FrameLayout.LayoutParams) layoutParams3;
                if (sb.length() < 200) {
                    if (sb.length() > 0) {
                        sb.append(' ');
                    }
                    sb.append(discardHint.getTile()).append('@').append(layoutParams4.leftMargin + (catHintView5.getMeasuredWidth() / 2)).append(',').append(layoutParams4.topMargin).append(':').append(discardHint.getHandIndex());
                }
                it4 = it5;
            }
        }
        if (sb.length() <= 0) {
            return true;
        }
        GeometryTrace geometryTrace3 = GeometryTrace.INSTANCE;
        ArrayList arrayList2 = arrayList;
        if ((arrayList2 instanceof Collection) && arrayList2.isEmpty()) {
            i2 = 0;
        } else {
            Iterator it6 = arrayList2.iterator();
            i2 = 0;
            while (it6.hasNext()) {
                if (((CatHintView) ((Triple) it6.next()).getFirst()).getVisibility() == 0 && (i2 = i2 + 1) < 0) {
                    CollectionsKt.throwCountOverflow();
                }
            }
        }
        int width2 = frame.getWidth();
        int height2 = frame.getHeight();
        int size4 = this.hand.size();
        int size5 = this.hookedTiles.size();
        int sourceW2 = mapping2.getSourceW();
        int i11 = i9;
        int sourceH2 = mapping2.getSourceH();
        int i12 = i10;
        int frameOriginX2 = mapping2.getFrameOriginX();
        int frameOriginY2 = mapping2.getFrameOriginY();
        int viewportW = mapping2.getViewportW();
        int viewportH = mapping2.getViewportH();
        int viewportLeft = mapping2.getViewportLeft();
        int viewportTop = mapping2.getViewportTop();
        int width3 = badgeSizeDeriveBadgeSizePx$MajsoulHookProbe_arm64Release != null ? badgeSizeDeriveBadgeSizePx$MajsoulHookProbe_arm64Release.getWidth() : 0;
        int height3 = badgeSizeDeriveBadgeSizePx$MajsoulHookProbe_arm64Release != null ? badgeSizeDeriveBadgeSizePx$MajsoulHookProbe_arm64Release.getHeight() : 0;
        if (badgeSizeDeriveBadgeSizePx$MajsoulHookProbe_arm64Release == null || (source = badgeSizeDeriveBadgeSizePx$MajsoulHookProbe_arm64Release.getSource()) == null) {
            source = "text";
        }
        geometryTrace3.note("BADGE_PLACED", "placed=" + i2 + ";frame=" + width2 + "x" + height2 + ";hand=" + size4 + str16 + size5 + ";targets=" + ((Object) sb) + str15 + sourceW2 + str17 + sourceH2 + str13 + frameOriginX2 + str12 + frameOriginY2 + ";viewport=" + viewportW + "x" + viewportH + "@" + viewportLeft + str12 + viewportTop + ";badge=" + width3 + "x" + height3 + "(" + source + ")");
        Iterator it7 = arrayList2.iterator();
        do {
            if (!it7.hasNext()) {
                next = null;
                break;
            }
            next = it7.next();
        } while (((CatHintView) ((Triple) next).getFirst()).getVisibility() != 0);
        Triple triple3 = (Triple) next;
        ViewGroup.LayoutParams layoutParams5 = (triple3 == null || (catHintView3 = (CatHintView) triple3.getFirst()) == null) ? null : catHintView3.getLayoutParams();
        FrameLayout.LayoutParams layoutParams6 = layoutParams5 instanceof FrameLayout.LayoutParams ? (FrameLayout.LayoutParams) layoutParams5 : null;
        int i13 = layoutParams6 != null ? layoutParams6.topMargin : -1;
        Iterator it8 = arrayList2.iterator();
        do {
            if (!it8.hasNext()) {
                next2 = null;
                break;
            }
            next2 = it8.next();
        } while (((CatHintView) ((Triple) next2).getFirst()).getVisibility() != 0);
        Triple triple4 = (Triple) next2;
        int measuredHeight = (triple4 == null || (catHintView2 = (CatHintView) triple4.getFirst()) == null) ? 0 : catHintView2.getMeasuredHeight();
        Iterator it9 = arrayList2.iterator();
        while (true) {
            if (!it9.hasNext()) {
                obj = null;
                break;
            }
            Object next6 = it9.next();
            if (((CatHintView) ((Triple) next6).getFirst()).getVisibility() == 0) {
                obj = next6;
                break;
            }
        }
        Triple triple5 = (Triple) obj;
        int measuredWidth = (triple5 == null || (catHintView = (CatHintView) triple5.getFirst()) == null) ? 0 : catHintView.getMeasuredWidth();
        GeometryTrace geometryTrace4 = GeometryTrace.INSTANCE;
        Integer numAnchorY = badgePlacementComputeBadgePlacement$MajsoulHookProbe_arm64Release.anchorY();
        int iIntValue7 = numAnchorY != null ? numAnchorY.intValue() : -1;
        int iIntValue8 = cardHeightPx != null ? cardHeightPx.intValue() : 0;
        if (badgeSizeDeriveBadgeSizePx$MajsoulHookProbe_arm64Release == null || (source2 = badgeSizeDeriveBadgeSizePx$MajsoulHookProbe_arm64Release.getSource()) == null) {
            source2 = "text";
        }
        geometryTrace4.note("BADGE_VERTICAL", "anchor=" + iIntValue7 + ";cardH=" + iIntValue8 + ";off=" + i12 + ";badgeH=" + measuredHeight + ";badgeW=" + measuredWidth + ";gap=" + iDp + ";top=" + i13 + ";size=" + source2 + ";skipped=" + i11 + ";frameH=" + i5);
        return true;
    }

    private final void placeButtonBadges(FrameLayout frame, List<ButtonHint> buttonHints, HandCoordinateMapper.Mapping mapping, int frameWidth, int frameHeight) throws JSONException {
        Pair<Integer, Integer> localPx;
        String str;
        boolean z = true;
        dp(1);
        int iPxFromReference = pxFromReference(EDGE_INSET_REF, frameHeight);
        float f = frameWidth * 0.0376f;
        float f2 = frameHeight;
        int iCoerceIn = RangesKt.coerceIn(MathKt.roundToInt(0.8f * f), pxFromReference(MIN_BADGE_HEIGHT_REF, frameHeight), MathKt.roundToInt(0.065f * f2)) + MathKt.roundToInt(0.2f * f);
        int i = 0;
        for (ButtonHint buttonHint : buttonHints) {
            HookedButton hookedButton = this.hookedButtons.get(buttonHint.getKey());
            if (hookedButton != null && (localPx = HandCoordinateMapper.INSTANCE.toLocalPx(hookedButton.getNormX(), hookedButton.getNormY(), mapping)) != null) {
                int iIntValue = localPx.component1().intValue();
                int iIntValue2 = localPx.component2().intValue();
                Companion companion = INSTANCE;
                String kind = buttonHint.getKind();
                ManagerLanguage managerLanguage = this.language;
                if (buttonHint.getWeight() > 0.0d) {
                    z = false;
                }
                String strActionLabel$MajsoulHookProbe_arm64Release = companion.actionLabel$MajsoulHookProbe_arm64Release(kind, managerLanguage, z);
                if (buttonHint.getWeight() > 0.0d) {
                    StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
                    str = String.format(Locale.ROOT, "%.1f%%", Arrays.copyOf(new Object[]{Double.valueOf(buttonHint.getWeight())}, 1));
                    Intrinsics.checkNotNullExpressionValue(str, "format(...)");
                } else {
                    str = "—";
                }
                CatHintView catHintViewCreateBadgeCard = createBadgeCard(strActionLabel$MajsoulHookProbe_arm64Release, str, buttonHint.getRank(), buttonHint.getWeight() > 0.0d);
                catHintViewCreateBadgeCard.measure(View.MeasureSpec.makeMeasureSpec(MathKt.roundToInt(f), Ints.MAX_POWER_OF_TWO), View.MeasureSpec.makeMeasureSpec(iCoerceIn, Ints.MAX_POWER_OF_TWO));
                int iCoerceAtLeast = RangesKt.coerceAtLeast(catHintViewCreateBadgeCard.getMeasuredWidth(), 1);
                int iCoerceAtLeast2 = RangesKt.coerceAtLeast(catHintViewCreateBadgeCard.getMeasuredHeight(), 1);
                int iCoerceIn2 = RangesKt.coerceIn((iIntValue2 - iCoerceAtLeast2) - MathKt.roundToInt(0.06f * f2), 0, RangesKt.coerceAtLeast(frameHeight - iCoerceAtLeast2, 0));
                int iCoerceIn3 = RangesKt.coerceIn(iIntValue - (iCoerceAtLeast / 2), iPxFromReference, RangesKt.coerceAtLeast((frameWidth - iCoerceAtLeast) - iPxFromReference, 0));
                FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(iCoerceAtLeast, iCoerceAtLeast2);
                layoutParams.leftMargin = iCoerceIn3;
                layoutParams.topMargin = iCoerceIn2;
                frame.addView(catHintViewCreateBadgeCard, layoutParams);
                i++;
                z = true;
            }
        }
        if (i > 0) {
            GeometryTrace.INSTANCE.note("BUTTON_BADGE_PLACED", "placed=" + i + ";hints=" + buttonHints.size() + ";frame=" + frameWidth + "x" + frameHeight);
        }
    }

    private final CatHintView createBadgeCard(DiscardHint hint) {
        String str;
        String strActionLabel$MajsoulHookProbe_arm64Release$default = Companion.actionLabel$MajsoulHookProbe_arm64Release$default(INSTANCE, "discard", this.language, false, 4, null);
        if (hint.getWeight() > 0.0d) {
            StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
            str = String.format(Locale.ROOT, "%.0f", Arrays.copyOf(new Object[]{Double.valueOf(hint.getWeight())}, 1));
            Intrinsics.checkNotNullExpressionValue(str, "format(...)");
        } else {
            str = "—";
        }
        return createBadgeCard(strActionLabel$MajsoulHookProbe_arm64Release$default, str, hint.getRank(), hint.getWeight() > 0.0d);
    }

    private final CatHintView createBadgeCard(String action, String percent, int rank, boolean hasWeight) {
        CatHintView catHintView = new CatHintView(this.context);
        catHintView.bind(action, percent, rank, hasWeight);
        return catHintView;
    }

    private final String tileDisplayName(String tile) {
        String str;
        String str2 = (String) MapsKt.mapOf(new Pair[]{TuplesKt.to("1z", "东"), TuplesKt.to("2z", "南"), TuplesKt.to("3z", "西"), TuplesKt.to("4z", "北"), TuplesKt.to("5z", "白"), TuplesKt.to("6z", "发"), TuplesKt.to("7z", "中"), TuplesKt.to("E", "东"), TuplesKt.to("S", "南"), TuplesKt.to("W", "西"), TuplesKt.to("N", "北"), TuplesKt.to("P", "白"), TuplesKt.to("F", "发"), TuplesKt.to("C", "中")}).get(tile);
        if (str2 != null) {
            return str2;
        }
        if (tile.length() < 2) {
            return tile;
        }
        char cCharAt = tile.charAt(1);
        if (cCharAt == 'm') {
            str = "万";
        } else if (cCharAt != 'p') {
            str = cCharAt != 's' ? "" : "索";
        } else {
            str = "筒";
        }
        return (StringsKt.endsWith$default(tile, "r", false, 2, (Object) null) ? "赤" : "") + tile.charAt(0) + str;
    }

    private final int dp(int value) {
        return MathKt.roundToInt(value * this.display.density);
    }

    private final int pxFromReference(float referencePx, int frameHeight) {
        return MathKt.roundToInt(referencePx * (frameHeight / REFERENCE_FRAME_HEIGHT));
    }

    private final void detach() {
        FrameLayout frameLayout = this.root;
        if (frameLayout == null) {
            cancelAwait();
            return;
        }
        Unit unit = null;
        this.root = null;
        this.renderGeneration++;
        this.pendingHints = CollectionsKt.emptyList();
        cancelAwait();
        if (this.host == null) {
            try {
                Result.Companion companion = Result.INSTANCE;
                TileBadgeOverlay tileBadgeOverlay = this;
                WindowManager windowManager = this.windows;
                if (windowManager != null) {
                    windowManager.removeView(frameLayout);
                    unit = Unit.INSTANCE;
                }
                Result.m3584constructorimpl(unit);
                return;
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                Result.m3584constructorimpl(ResultKt.createFailure(th));
                return;
            }
        }
        try {
            Result.Companion companion3 = Result.INSTANCE;
            TileBadgeOverlay tileBadgeOverlay2 = this;
            ViewParent parent = frameLayout.getParent();
            ViewGroup viewGroup = parent instanceof ViewGroup ? (ViewGroup) parent : null;
            if (viewGroup != null) {
                viewGroup.removeView(frameLayout);
                unit = Unit.INSTANCE;
            }
            Result.m3584constructorimpl(unit);
        } catch (Throwable th2) {
            Result.Companion companion4 = Result.INSTANCE;
            Result.m3584constructorimpl(ResultKt.createFailure(th2));
        }
    }
}
