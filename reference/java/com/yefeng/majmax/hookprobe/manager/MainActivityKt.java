package com.yefeng.majmax.hookprobe.manager;

import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.net.Uri;
import android.os.Build;
import androidx.activity.compose.BackHandlerKt;
import androidx.compose.foundation.BorderStroke;
import androidx.compose.foundation.ClickableKt;
import androidx.compose.foundation.ScrollKt;
import androidx.compose.foundation.ScrollState;
import androidx.compose.foundation.gestures.FlingBehavior;
import androidx.compose.foundation.interaction.MutableInteractionSource;
import androidx.compose.foundation.layout.Arrangement;
import androidx.compose.foundation.layout.BoxKt;
import androidx.compose.foundation.layout.BoxScope;
import androidx.compose.foundation.layout.BoxScopeInstance;
import androidx.compose.foundation.layout.ColumnKt;
import androidx.compose.foundation.layout.ColumnScope;
import androidx.compose.foundation.layout.ColumnScopeInstance;
import androidx.compose.foundation.layout.FlowLayoutKt;
import androidx.compose.foundation.layout.FlowRowOverflow;
import androidx.compose.foundation.layout.FlowRowScope;
import androidx.compose.foundation.layout.PaddingKt;
import androidx.compose.foundation.layout.PaddingValues;
import androidx.compose.foundation.layout.RowKt;
import androidx.compose.foundation.layout.RowScope;
import androidx.compose.foundation.layout.RowScopeInstance;
import androidx.compose.foundation.layout.SizeKt;
import androidx.compose.foundation.layout.SpacerKt;
import androidx.compose.foundation.layout.WindowInsets;
import androidx.compose.foundation.layout.WindowInsetsKt;
import androidx.compose.foundation.lazy.LazyDslKt;
import androidx.compose.foundation.lazy.LazyItemScope;
import androidx.compose.foundation.lazy.LazyListScope;
import androidx.compose.foundation.lazy.LazyListState;
import androidx.compose.foundation.lazy.LazyListStateKt;
import androidx.compose.foundation.text.KeyboardActions;
import androidx.compose.foundation.text.KeyboardOptions;
import androidx.compose.foundation.text.selection.SelectionContainerKt;
import androidx.compose.material.icons.Icons;
import androidx.compose.material.icons.automirrored.filled.ArrowBackKt;
import androidx.compose.material.icons.automirrored.filled.ArticleKt;
import androidx.compose.material.icons.automirrored.filled.KeyboardArrowRightKt;
import androidx.compose.material.icons.filled.CheckCircleKt;
import androidx.compose.material.icons.filled.DeleteKt;
import androidx.compose.material.icons.filled.HomeKt;
import androidx.compose.material.icons.filled.RadioButtonUncheckedKt;
import androidx.compose.material.icons.filled.RefreshKt;
import androidx.compose.material.icons.filled.SettingsKt;
import androidx.compose.material.icons.filled.ShareKt;
import androidx.compose.material.icons.filled.SmartToyKt;
import androidx.compose.material.icons.filled.SystemUpdateKt;
import androidx.compose.material3.AndroidAlertDialog_androidKt;
import androidx.compose.material3.AndroidMenu_androidKt;
import androidx.compose.material3.AppBarKt;
import androidx.compose.material3.BadgeKt;
import androidx.compose.material3.ButtonColors;
import androidx.compose.material3.ButtonDefaults;
import androidx.compose.material3.ButtonElevation;
import androidx.compose.material3.ButtonKt;
import androidx.compose.material3.CardDefaults;
import androidx.compose.material3.ChipKt;
import androidx.compose.material3.IconButtonColors;
import androidx.compose.material3.IconButtonKt;
import androidx.compose.material3.IconKt;
import androidx.compose.material3.MaterialTheme;
import androidx.compose.material3.NavigationBarItemColors;
import androidx.compose.material3.NavigationBarKt;
import androidx.compose.material3.NavigationRailKt;
import androidx.compose.material3.OutlinedTextFieldKt;
import androidx.compose.material3.ProgressIndicatorKt;
import androidx.compose.material3.ScaffoldKt;
import androidx.compose.material3.SelectableChipColors;
import androidx.compose.material3.SelectableChipElevation;
import androidx.compose.material3.SnackbarData;
import androidx.compose.material3.SnackbarDuration;
import androidx.compose.material3.SnackbarHostKt;
import androidx.compose.material3.SnackbarHostState;
import androidx.compose.material3.SnackbarKt;
import androidx.compose.material3.SnackbarVisuals;
import androidx.compose.material3.SurfaceKt;
import androidx.compose.material3.TextFieldColors;
import androidx.compose.material3.TextKt;
import androidx.compose.material3.TopAppBarColors;
import androidx.compose.material3.TopAppBarScrollBehavior;
import androidx.compose.runtime.Applier;
import androidx.compose.runtime.ComposablesKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.CompositionLocal;
import androidx.compose.runtime.CompositionLocalMap;
import androidx.compose.runtime.CompositionScopedCoroutineScopeCanceller;
import androidx.compose.runtime.EffectsKt;
import androidx.compose.runtime.IntState;
import androidx.compose.runtime.MutableIntState;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.RecomposeScopeImplKt;
import androidx.compose.runtime.ScopeUpdateScope;
import androidx.compose.runtime.SnapshotIntStateKt;
import androidx.compose.runtime.SnapshotMutationPolicy;
import androidx.compose.runtime.SnapshotStateKt;
import androidx.compose.runtime.State;
import androidx.compose.runtime.Updater;
import androidx.compose.runtime.internal.ComposableLambdaKt;
import androidx.compose.runtime.saveable.RememberSaveableKt;
import androidx.compose.runtime.saveable.SaveableStateHolder;
import androidx.compose.runtime.saveable.SaveableStateHolderKt;
import androidx.compose.runtime.saveable.Saver;
import androidx.compose.runtime.saveable.SaverKt;
import androidx.compose.runtime.saveable.SaverScope;
import androidx.compose.ui.Alignment;
import androidx.compose.ui.ComposedModifierKt;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.draw.ClipKt;
import androidx.compose.ui.draw.DrawModifierKt;
import androidx.compose.ui.geometry.Size;
import androidx.compose.ui.graphics.Color;
import androidx.compose.ui.graphics.Shape;
import androidx.compose.ui.graphics.drawscope.ContentDrawScope;
import androidx.compose.ui.graphics.drawscope.DrawScope;
import androidx.compose.ui.graphics.vector.ImageVector;
import androidx.compose.ui.layout.MeasurePolicy;
import androidx.compose.ui.node.ComposeUiNode;
import androidx.compose.ui.platform.AndroidCompositionLocals_androidKt;
import androidx.compose.ui.semantics.Role;
import androidx.compose.ui.text.TextStyle;
import androidx.compose.ui.text.font.FontFamily;
import androidx.compose.ui.text.font.FontStyle;
import androidx.compose.ui.text.font.FontWeight;
import androidx.compose.ui.text.input.KeyboardType;
import androidx.compose.ui.text.input.PlatformImeOptions;
import androidx.compose.ui.text.input.VisualTransformation;
import androidx.compose.ui.text.intl.LocaleList;
import androidx.compose.ui.text.style.TextAlign;
import androidx.compose.ui.text.style.TextDecoration;
import androidx.compose.ui.text.style.TextOverflow;
import androidx.compose.ui.unit.Dp;
import androidx.compose.ui.unit.TextUnitKt;
import androidx.compose.ui.window.DialogProperties;
import androidx.compose.ui.window.PopupProperties;
import androidx.core.app.NotificationCompat;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.compose.FlowExtKt;
import androidx.profileinstaller.ProfileVerifier;
import com.android.apksig.internal.apk.AndroidBinXmlParser;
import com.google.common.net.HttpHeaders;
import com.wind.meditor.utils.NodeValue;
import com.yefeng.majmax.hookprobe.BuildConfig;
import java.io.File;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.collections.IntIterator;
import kotlin.comparisons.ComparisonsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.EmptyCoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.functions.Function4;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.ranges.RangesKt;
import kotlin.reflect.KFunction;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.CoroutineStart;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.SupervisorKt;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: compiled from: MainActivity.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\u0090\u0001\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u000e\n\u0002\b\u000b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u000e\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0013\u001a\b\u0010\u0000\u001a\u00020\u0001H\u0002\u001a\u0015\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0001H\u0003¢\u0006\u0002\u0010\u0005\u001a%\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\fH\u0003¢\u0006\u0002\u0010\r\u001a\u001b\u0010\u000e\u001a\u00020\u00032\f\u0010\u000f\u001a\b\u0012\u0004\u0012\u00020\u00030\u0010H\u0003¢\u0006\u0002\u0010\u0011\u001a)\u0010\u0012\u001a\u00020\u00032\u0006\u0010\u0013\u001a\u00020\u00142\u0012\u0010\u0015\u001a\u000e\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\u00030\u0016H\u0003¢\u0006\u0002\u0010\u0017\u001a3\u0010\u0018\u001a\u00020\u00032\u0006\u0010\u0019\u001a\u00020\n2\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u001b2\f\u0010\u001d\u001a\b\u0012\u0004\u0012\u00020\u00030\u0010H\u0003¢\u0006\u0002\u0010\u001e\u001a\u001d\u0010\u001f\u001a\u00020\u00032\u0006\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0004\u001a\u00020\u0001H\u0003¢\u0006\u0002\u0010 \u001a\u0018\u0010!\u001a\u00020\u001b2\u0006\u0010\"\u001a\u00020\u001b2\u0006\u0010\u000b\u001a\u00020\fH\u0000\u001a\u0018\u0010#\u001a\u00020\u001b2\u0006\u0010$\u001a\u00020\u001b2\u0006\u0010\u000b\u001a\u00020\fH\u0000\u001a2\u0010%\u001a\u00020\u00032\u0006\u0010&\u001a\u00020'2\u0006\u0010(\u001a\u00020)2\u0012\u0010*\u001a\u000e\u0012\u0004\u0012\u00020+\u0012\u0004\u0012\u00020\u00030\u0016H\u0082@¢\u0006\u0002\u0010,\u001a#\u0010-\u001a\u00020\u00032\u0006\u0010.\u001a\u00020/2\f\u00100\u001a\b\u0012\u0004\u0012\u00020\u00030\u0010H\u0001¢\u0006\u0002\u00101\u001a\u0014\u00102\u001a\u00020\u001b*\u00020/2\u0006\u0010\u000b\u001a\u00020\fH\u0002\u001a\u0010\u00103\u001a\u00020/2\u0006\u00104\u001a\u00020'H\u0002\u001a\u0018\u00105\u001a\u00020\u00032\u0006\u00104\u001a\u00020'2\u0006\u00106\u001a\u00020\u001bH\u0002\u001a\u0010\u00107\u001a\u00020\n2\u0006\u00108\u001a\u00020\u001bH\u0002\u001a\u001d\u00109\u001a\u00020\u00032\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010:\u001a\u00020\u001bH\u0003¢\u0006\u0002\u0010;\u001a)\u0010<\u001a\u00020\u00032\u0006\u00102\u001a\u00020\u001b2\u0006\u00108\u001a\u00020\u001b2\b\b\u0002\u0010=\u001a\u00020>H\u0003¢\u0006\u0004\b?\u0010@\u001a\u0010\u0010A\u001a\u00020B2\u0006\u00104\u001a\u00020'H\u0002¨\u0006C²\u0006\n\u0010D\u001a\u00020\u001bX\u008a\u008e\u0002²\u0006\n\u0010E\u001a\u00020\nX\u008a\u008e\u0002²\u0006\n\u0010F\u001a\u00020\nX\u008a\u008e\u0002²\u0006\n\u0010G\u001a\u00020\nX\u008a\u008e\u0002²\u0006\n\u0010H\u001a\u00020\nX\u008a\u008e\u0002²\u0006\n\u0010.\u001a\u00020/X\u008a\u008e\u0002²\u0006\n\u0010I\u001a\u00020\nX\u008a\u008e\u0002²\u0006\n\u0010J\u001a\u00020KX\u008a\u008e\u0002²\u0006\n\u0010L\u001a\u00020BX\u008a\u008e\u0002²\u0006\n\u0010M\u001a\u00020NX\u008a\u0084\u0002²\u0006\n\u0010O\u001a\u00020PX\u008a\u0084\u0002²\u0006\n\u0010Q\u001a\u00020KX\u008a\u008e\u0002²\u0006\u0010\u0010R\u001a\b\u0012\u0004\u0012\u00020T0SX\u008a\u008e\u0002²\u0006\u0010\u0010U\u001a\b\u0012\u0004\u0012\u00020T0SX\u008a\u008e\u0002²\u0006\n\u0010V\u001a\u00020\nX\u008a\u008e\u0002²\u0006\n\u0010W\u001a\u00020KX\u008a\u008e\u0002²\u0006\n\u0010X\u001a\u00020\u001bX\u008a\u008e\u0002²\u0006\n\u0010Y\u001a\u00020\u001bX\u008a\u008e\u0002²\u0006\n\u0010Z\u001a\u00020\u001bX\u008a\u008e\u0002²\u0006\n\u0010[\u001a\u00020\u001bX\u008a\u008e\u0002²\u0006\n\u0010\\\u001a\u00020\nX\u008a\u008e\u0002²\u0006\n\u0010]\u001a\u00020\nX\u008a\u008e\u0002²\u0006\n\u0010^\u001a\u00020\nX\u008a\u008e\u0002²\u0006\n\u0010_\u001a\u00020\nX\u008a\u008e\u0002²\u0006\n\u0010`\u001a\u00020\nX\u008a\u008e\u0002²\u0006\n\u0010a\u001a\u00020\nX\u008a\u008e\u0002²\u0006\u0010\u0010b\u001a\b\u0012\u0004\u0012\u00020T0SX\u008a\u0084\u0002²\u0006\n\u0010c\u001a\u00020\nX\u008a\u008e\u0002²\u0006\n\u0010d\u001a\u00020\nX\u008a\u008e\u0002²\u0006\f\u0010e\u001a\u0004\u0018\u00010\u001bX\u008a\u008e\u0002²\u0006\f\u0010f\u001a\u0004\u0018\u00010+X\u008a\u008e\u0002²\u0006\n\u0010g\u001a\u00020KX\u008a\u008e\u0002"}, d2 = {"newExportScope", "Lkotlinx/coroutines/CoroutineScope;", "HookManagerApp", "", "exportScope", "(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/Composer;I)V", "DestinationIcon", "item", "Lcom/yefeng/majmax/hookprobe/manager/Destination;", "hasUpdate", "", "language", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "(Lcom/yefeng/majmax/hookprobe/manager/Destination;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Landroidx/compose/runtime/Composer;I)V", "AboutDialog", "onDismiss", "Lkotlin/Function0;", "(Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V", "OverviewScreen", "padding", "Landroidx/compose/foundation/layout/PaddingValues;", "onNavigate", "Lkotlin/Function1;", "(Landroidx/compose/foundation/layout/PaddingValues;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V", "ReadinessRow", "ready", "title", "", "detail", "onClick", "(ZLjava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V", "LogsScreen", "(Landroidx/compose/foundation/layout/PaddingValues;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/Composer;I)V", "managerChannelLabel", "channel", "diagnosticExportFailure", "raw", "deliverExport", "appContext", "Landroid/content/Context;", "file", "Ljava/io/File;", "report", "Lcom/yefeng/majmax/hookprobe/manager/ExportOutcome;", "(Landroid/content/Context;Ljava/io/File;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "AppUpdateCard", "updateState", "Lcom/yefeng/majmax/hookprobe/manager/UpdateState;", "onCheck", "(Lcom/yefeng/majmax/hookprobe/manager/UpdateState;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V", "label", "checkForUpdate", "context", "openUrl", "url", "isAllowedGitHubUrl", "value", "EmptyState", "message", "(Ljava/lang/String;Ljava/lang/String;Landroidx/compose/runtime/Composer;I)V", "InfoRow", "labelColor", "Landroidx/compose/ui/graphics/Color;", "InfoRow-FNF3uiM", "(Ljava/lang/String;Ljava/lang/String;JLandroidx/compose/runtime/Composer;II)V", "readStatus", "Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;", "MajsoulHookProbe_arm64Release", "selectedName", "embedOpen", "showAbout", "showLicenses", "languageMenu", "showLicense", "refresh", "", NotificationCompat.CATEGORY_STATUS, "assistant", "Lcom/yefeng/majmax/hookprobe/manager/AiServiceStatus;", "automation", "Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardStatus;", "selectedTab", "hookLines", "", "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;", "assistantLines", "loading", "refreshVersion", "hookQuery", "assistantQuery", "hookLevel", "assistantLevel", "followLatest", "showExport", "showClear", "clearAll", "clearBusy", "clearError", "visible", "expanded", "exportBusy", "exportError", "exportOutcome", "range"}, k = 2, mv = {2, 0, 0}, xi = 48)
public final class MainActivityKt {

    /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.MainActivityKt$deliverExport$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivity.kt */
    @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
    @DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.MainActivityKt", f = "MainActivity.kt", i = {0, 0, 0, 0, 1, 1, 1, 1}, l = {962, 984}, m = "deliverExport", n = {"appContext", "file", "report", "name", "appContext", "report", "name", "prepared"}, s = {"L$0", "L$1", "L$2", "L$3", "L$0", "L$1", "L$2", "L$3"})
    static final class C01071 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;
        /* synthetic */ Object result;

        C01071(Continuation<? super C01071> continuation) {
            super(continuation);
        }

        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MainActivityKt.deliverExport(null, null, null, (Continuation) this);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit AboutDialog$lambda$38(Function0 function0, int i, Composer composer, int i2) {
        AboutDialog(function0, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit AppUpdateCard$lambda$134(UpdateState updateState, Function0 function0, int i, Composer composer, int i2) {
        AppUpdateCard(updateState, function0, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit DestinationIcon$lambda$32(Destination destination, boolean z, ManagerLanguage managerLanguage, int i, Composer composer, int i2) {
        DestinationIcon(destination, z, managerLanguage, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit EmptyState$lambda$151(String str, String str2, int i, Composer composer, int i2) {
        EmptyState(str, str2, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Object HookManagerApp$lambda$3$lambda$0(SaverScope saverScope, String str) {
        Intrinsics.checkNotNullParameter(saverScope, "$this$Saver");
        Intrinsics.checkNotNullParameter(str, "it");
        return str;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit HookManagerApp$lambda$31(CoroutineScope coroutineScope, int i, Composer composer, int i2) {
        HookManagerApp(coroutineScope, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit InfoRow_FNF3uiM$lambda$153(String str, String str2, long j, int i, int i2, Composer composer, int i3) {
        m3528InfoRowFNF3uiM(str, str2, j, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1), i2);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit LogsScreen$lambda$128(PaddingValues paddingValues, CoroutineScope coroutineScope, int i, Composer composer, int i2) {
        LogsScreen(paddingValues, coroutineScope, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit OverviewScreen$lambda$50(PaddingValues paddingValues, Function1 function1, int i, Composer composer, int i2) {
        OverviewScreen(paddingValues, function1, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit ReadinessRow$lambda$53(boolean z, String str, String str2, Function0 function0, int i, Composer composer, int i2) {
        ReadinessRow(z, str, str2, function0, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final CoroutineScope newExportScope() {
        return CoroutineScopeKt.CoroutineScope(SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null).plus(Dispatchers.getMain().getImmediate()));
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:80:0x02ca  */
    /* JADX WARN: Code duplicated, block: B:85:0x0301  */
    /* JADX WARN: Code duplicated, block: B:88:0x0355  */
    public static final void HookManagerApp(final CoroutineScope coroutineScope, Composer composer, final int i) {
        int i2;
        boolean z;
        boolean zChanged;
        Object objRememberedValue;
        boolean zChanged2;
        MainActivityKt$HookManagerApp$3$1 mainActivityKt$HookManagerApp$3$1RememberedValue;
        Composer composer2;
        Composer composerStartRestartGroup = composer.startRestartGroup(-2042093882);
        if ((i & 6) == 0) {
            i2 = (composerStartRestartGroup.changedInstance(coroutineScope) ? 4 : 2) | i;
        } else {
            i2 = i;
        }
        if ((i2 & 3) != 2 || !composerStartRestartGroup.getSkipping()) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-2042093882, i2, -1, "com.yefeng.majmax.hookprobe.manager.HookManagerApp (MainActivity.kt:222)");
            }
            CompositionLocal localContext = AndroidCompositionLocals_androidKt.getLocalContext();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC:CompositionLocal.kt#9igjgp");
            Object objConsume = composerStartRestartGroup.consume(localContext);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            Context context = (Context) objConsume;
            composerStartRestartGroup.startReplaceGroup(460596813);
            Object objRememberedValue2 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue2 == Composer.Companion.getEmpty()) {
                objRememberedValue2 = SaverKt.Saver(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$$ExternalSyntheticLambda3
                    public final Object invoke(Object obj, Object obj2) {
                        return MainActivityKt.HookManagerApp$lambda$3$lambda$0((SaverScope) obj, (String) obj2);
                    }
                }, new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$$ExternalSyntheticLambda4
                    public final Object invoke(Object obj) {
                        return MainActivityKt.HookManagerApp$lambda$3$lambda$2(obj);
                    }
                });
                composerStartRestartGroup.updateRememberedValue(objRememberedValue2);
            }
            Saver saver = (Saver) objRememberedValue2;
            composerStartRestartGroup.endReplaceGroup();
            Object[] objArr = new Object[0];
            composerStartRestartGroup.startReplaceGroup(460606426);
            Object objRememberedValue3 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue3 == Composer.Companion.getEmpty()) {
                objRememberedValue3 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$$ExternalSyntheticLambda5
                    public final Object invoke() {
                        return MainActivityKt.HookManagerApp$lambda$5$lambda$4();
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue3);
            }
            composerStartRestartGroup.endReplaceGroup();
            MutableState mutableStateRememberSaveable = RememberSaveableKt.rememberSaveable(objArr, saver, (String) null, (Function0) objRememberedValue3, composerStartRestartGroup, 3072, 4);
            final ManagerRoute managerRouteRestore = ManagerNavigation.INSTANCE.restore(HookManagerApp$lambda$6(mutableStateRememberSaveable));
            Destination destination = managerRouteRestore.getDestination();
            Object[] objArr2 = new Object[0];
            composerStartRestartGroup.startReplaceGroup(460611902);
            boolean zChanged3 = composerStartRestartGroup.changed(managerRouteRestore);
            Object objRememberedValue4 = composerStartRestartGroup.rememberedValue();
            if (zChanged3 || objRememberedValue4 == Composer.Companion.getEmpty()) {
                objRememberedValue4 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$$ExternalSyntheticLambda6
                    public final Object invoke() {
                        return MainActivityKt.HookManagerApp$lambda$9$lambda$8(managerRouteRestore);
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue4);
            }
            composerStartRestartGroup.endReplaceGroup();
            final MutableState mutableState = (MutableState) RememberSaveableKt.rememberSaveable(objArr2, (Saver) null, (String) null, (Function0) objRememberedValue4, composerStartRestartGroup, 0, 6);
            Object[] objArr3 = new Object[0];
            composerStartRestartGroup.startReplaceGroup(460614229);
            Object objRememberedValue5 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue5 == Composer.Companion.getEmpty()) {
                objRememberedValue5 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$$ExternalSyntheticLambda7
                    public final Object invoke() {
                        return MainActivityKt.HookManagerApp$lambda$13$lambda$12();
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue5);
            }
            composerStartRestartGroup.endReplaceGroup();
            MutableState mutableState2 = (MutableState) RememberSaveableKt.rememberSaveable(objArr3, (Saver) null, (String) null, (Function0) objRememberedValue5, composerStartRestartGroup, 3072, 6);
            Object[] objArr4 = new Object[0];
            composerStartRestartGroup.startReplaceGroup(460616373);
            Object objRememberedValue6 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue6 == Composer.Companion.getEmpty()) {
                objRememberedValue6 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$$ExternalSyntheticLambda8
                    public final Object invoke() {
                        return MainActivityKt.HookManagerApp$lambda$17$lambda$16();
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue6);
            }
            composerStartRestartGroup.endReplaceGroup();
            MutableState mutableState3 = (MutableState) RememberSaveableKt.rememberSaveable(objArr4, (Saver) null, (String) null, (Function0) objRememberedValue6, composerStartRestartGroup, 3072, 6);
            composerStartRestartGroup.startReplaceGroup(460617982);
            Object objRememberedValue7 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue7 == Composer.Companion.getEmpty()) {
                objRememberedValue7 = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue7);
            }
            MutableState mutableState4 = (MutableState) objRememberedValue7;
            composerStartRestartGroup.endReplaceGroup();
            ManagerLanguage managerLanguage = ManagerLanguageKt.managerLanguage();
            ManagerLanguageChoice managerLanguageChoice = ManagerLanguageKt.managerLanguageChoice();
            boolean z2 = (StringsKt.isBlank(BuildConfig.UPDATE_OWNER) || StringsKt.isBlank(BuildConfig.UPDATE_REPO)) ? false : true;
            composerStartRestartGroup.startReplaceGroup(460625857);
            boolean zChanged4 = composerStartRestartGroup.changed(z2);
            Object objRememberedValue8 = composerStartRestartGroup.rememberedValue();
            if (zChanged4 || objRememberedValue8 == Composer.Companion.getEmpty()) {
                objRememberedValue8 = SnapshotStateKt.mutableStateOf$default(z2 ? UpdateState.Checking.INSTANCE : UpdateState.NotConfigured.INSTANCE, (SnapshotMutationPolicy) null, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue8);
            }
            MutableState mutableState5 = (MutableState) objRememberedValue8;
            composerStartRestartGroup.endReplaceGroup();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)482@20332L144:Effects.kt#9igjgp");
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954367824, "CC(remember):Effects.kt#9igjgp");
            Object objRememberedValue9 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue9 == Composer.Companion.getEmpty()) {
                CompositionScopedCoroutineScopeCanceller compositionScopedCoroutineScopeCanceller = new CompositionScopedCoroutineScopeCanceller(EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup));
                composerStartRestartGroup.updateRememberedValue(compositionScopedCoroutineScopeCanceller);
                objRememberedValue9 = compositionScopedCoroutineScopeCanceller;
            }
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            CoroutineScope coroutineScope2 = ((CompositionScopedCoroutineScopeCanceller) objRememberedValue9).getCoroutineScope();
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            SaveableStateHolder saveableStateHolderRememberSaveableStateHolder = SaveableStateHolderKt.rememberSaveableStateHolder(composerStartRestartGroup, 0);
            composerStartRestartGroup.startReplaceGroup(460633815);
            Object objRememberedValue10 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue10 == Composer.Companion.getEmpty()) {
                objRememberedValue10 = new SnackbarHostState();
                composerStartRestartGroup.updateRememberedValue(objRememberedValue10);
            }
            SnackbarHostState snackbarHostState = (SnackbarHostState) objRememberedValue10;
            composerStartRestartGroup.endReplaceGroup();
            CompositionLocal localConfiguration = AndroidCompositionLocals_androidKt.getLocalConfiguration();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC:CompositionLocal.kt#9igjgp");
            Object objConsume2 = composerStartRestartGroup.consume(localConfiguration);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            boolean z3 = ((Configuration) objConsume2).screenWidthDp >= 600;
            boolean z4 = destination == Destination.Settings && HookManagerApp$lambda$10(mutableState);
            boolean z5 = HookManagerApp$lambda$24(mutableState5) instanceof UpdateState.Available;
            String strHookManagerApp$lambda$6 = HookManagerApp$lambda$6(mutableStateRememberSaveable);
            composerStartRestartGroup.startReplaceGroup(460646526);
            boolean zChanged5 = composerStartRestartGroup.changed(managerRouteRestore) | composerStartRestartGroup.changed(mutableState) | composerStartRestartGroup.changed(mutableStateRememberSaveable) | composerStartRestartGroup.changed(destination);
            MainActivityKt$HookManagerApp$1$1 mainActivityKt$HookManagerApp$1$1RememberedValue = composerStartRestartGroup.rememberedValue();
            if (zChanged5) {
                z = z3;
            } else {
                z = z3;
                if (mainActivityKt$HookManagerApp$1$1RememberedValue == Composer.Companion.getEmpty()) {
                }
                composerStartRestartGroup.endReplaceGroup();
                EffectsKt.LaunchedEffect(strHookManagerApp$lambda$6, (Function2) mainActivityKt$HookManagerApp$1$1RememberedValue, composerStartRestartGroup, 0);
                composerStartRestartGroup.startReplaceGroup(460652305);
                zChanged = composerStartRestartGroup.changed(mutableState);
                objRememberedValue = composerStartRestartGroup.rememberedValue();
                if (!zChanged || objRememberedValue == Composer.Companion.getEmpty()) {
                    objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$$ExternalSyntheticLambda9
                        public final Object invoke() {
                            return MainActivityKt.HookManagerApp$lambda$29$lambda$28(mutableState);
                        }
                    };
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                }
                composerStartRestartGroup.endReplaceGroup();
                BackHandlerKt.BackHandler(z4, (Function0) objRememberedValue, composerStartRestartGroup, 0, 0);
                Boolean boolValueOf = Boolean.valueOf(z2);
                composerStartRestartGroup.startReplaceGroup(460654152);
                zChanged2 = composerStartRestartGroup.changed(z2) | composerStartRestartGroup.changed(mutableState5) | composerStartRestartGroup.changedInstance(context);
                mainActivityKt$HookManagerApp$3$1RememberedValue = composerStartRestartGroup.rememberedValue();
                if (!zChanged2 || mainActivityKt$HookManagerApp$3$1RememberedValue == Composer.Companion.getEmpty()) {
                    mainActivityKt$HookManagerApp$3$1RememberedValue = new MainActivityKt$HookManagerApp$3$1(z2, mutableState5, context, null);
                    composerStartRestartGroup.updateRememberedValue(mainActivityKt$HookManagerApp$3$1RememberedValue);
                }
                composerStartRestartGroup.endReplaceGroup();
                EffectsKt.LaunchedEffect(boolValueOf, (Function2) mainActivityKt$HookManagerApp$3$1RememberedValue, composerStartRestartGroup, 0);
                AnonymousClass4 anonymousClass4 = new AnonymousClass4(mutableState2, mutableState3, z4, managerLanguage, mutableState, mutableState4, managerLanguageChoice, context, z, destination, mutableStateRememberSaveable, z5, snackbarHostState, saveableStateHolderRememberSaveableStateHolder, coroutineScope, coroutineScope2, mutableState5);
                composer2 = composerStartRestartGroup;
                ManagerThemeKt.HookManagerTheme(ComposableLambdaKt.rememberComposableLambda(-1515749582, true, anonymousClass4, composer2, 54), composer2, 6);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
            }
            mainActivityKt$HookManagerApp$1$1RememberedValue = new MainActivityKt$HookManagerApp$1$1(managerRouteRestore, destination, mutableState, mutableStateRememberSaveable, null);
            composerStartRestartGroup.updateRememberedValue(mainActivityKt$HookManagerApp$1$1RememberedValue);
            composerStartRestartGroup.endReplaceGroup();
            EffectsKt.LaunchedEffect(strHookManagerApp$lambda$6, (Function2) mainActivityKt$HookManagerApp$1$1RememberedValue, composerStartRestartGroup, 0);
            composerStartRestartGroup.startReplaceGroup(460652305);
            zChanged = composerStartRestartGroup.changed(mutableState);
            objRememberedValue = composerStartRestartGroup.rememberedValue();
            if (!zChanged) {
                objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$$ExternalSyntheticLambda9
                    public final Object invoke() {
                        return MainActivityKt.HookManagerApp$lambda$29$lambda$28(mutableState);
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
            } else {
                objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$$ExternalSyntheticLambda9
                    public final Object invoke() {
                        return MainActivityKt.HookManagerApp$lambda$29$lambda$28(mutableState);
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
            }
            composerStartRestartGroup.endReplaceGroup();
            BackHandlerKt.BackHandler(z4, (Function0) objRememberedValue, composerStartRestartGroup, 0, 0);
            Boolean boolValueOf2 = Boolean.valueOf(z2);
            composerStartRestartGroup.startReplaceGroup(460654152);
            zChanged2 = composerStartRestartGroup.changed(z2) | composerStartRestartGroup.changed(mutableState5) | composerStartRestartGroup.changedInstance(context);
            mainActivityKt$HookManagerApp$3$1RememberedValue = composerStartRestartGroup.rememberedValue();
            if (!zChanged2) {
                mainActivityKt$HookManagerApp$3$1RememberedValue = new MainActivityKt$HookManagerApp$3$1(z2, mutableState5, context, null);
                composerStartRestartGroup.updateRememberedValue(mainActivityKt$HookManagerApp$3$1RememberedValue);
            } else {
                mainActivityKt$HookManagerApp$3$1RememberedValue = new MainActivityKt$HookManagerApp$3$1(z2, mutableState5, context, null);
                composerStartRestartGroup.updateRememberedValue(mainActivityKt$HookManagerApp$3$1RememberedValue);
            }
            composerStartRestartGroup.endReplaceGroup();
            EffectsKt.LaunchedEffect(boolValueOf2, (Function2) mainActivityKt$HookManagerApp$3$1RememberedValue, composerStartRestartGroup, 0);
            AnonymousClass4 anonymousClass5 = new AnonymousClass4(mutableState2, mutableState3, z4, managerLanguage, mutableState, mutableState4, managerLanguageChoice, context, z, destination, mutableStateRememberSaveable, z5, snackbarHostState, saveableStateHolderRememberSaveableStateHolder, coroutineScope, coroutineScope2, mutableState5);
            composer2 = composerStartRestartGroup;
            ManagerThemeKt.HookManagerTheme(ComposableLambdaKt.rememberComposableLambda(-1515749582, true, anonymousClass5, composer2, 54), composer2, 6);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            composerStartRestartGroup.skipToGroupEnd();
            composer2 = composerStartRestartGroup;
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$$ExternalSyntheticLambda10
                public final Object invoke(Object obj, Object obj2) {
                    return MainActivityKt.HookManagerApp$lambda$31(coroutineScope, i, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String HookManagerApp$lambda$3$lambda$2(Object obj) {
        Intrinsics.checkNotNullParameter(obj, "it");
        Object obj2 = "Overview";
        if (!(obj instanceof Integer)) {
            String str = obj instanceof String ? (String) obj : null;
            return str == null ? "Overview" : str;
        }
        List listListOf = CollectionsKt.listOf(new String[]{"Overview", "Assistant", "Logs", "Updates", "Embed"});
        int iIntValue = ((Number) obj).intValue();
        if (iIntValue >= 0 && iIntValue < listListOf.size()) {
            obj2 = listListOf.get(iIntValue);
        }
        return (String) obj2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final MutableState HookManagerApp$lambda$5$lambda$4() {
        return SnapshotStateKt.mutableStateOf$default("Overview", (SnapshotMutationPolicy) null, 2, (Object) null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String HookManagerApp$lambda$6(MutableState<String> mutableState) {
        return (String) ((State) mutableState).getValue();
    }

    private static final boolean HookManagerApp$lambda$10(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void HookManagerApp$lambda$11(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final MutableState HookManagerApp$lambda$9$lambda$8(ManagerRoute managerRoute) {
        return SnapshotStateKt.mutableStateOf$default(Boolean.valueOf(managerRoute.getEmbed()), (SnapshotMutationPolicy) null, 2, (Object) null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final MutableState HookManagerApp$lambda$13$lambda$12() {
        return SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean HookManagerApp$lambda$14(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void HookManagerApp$lambda$15(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final MutableState HookManagerApp$lambda$17$lambda$16() {
        return SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean HookManagerApp$lambda$18(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void HookManagerApp$lambda$19(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean HookManagerApp$lambda$21(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void HookManagerApp$lambda$22(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final UpdateState HookManagerApp$lambda$24(MutableState<UpdateState> mutableState) {
        return (UpdateState) ((State) mutableState).getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void HookManagerApp$navigate(MutableState<String> mutableState, MutableState<Boolean> mutableState2, Destination destination) {
        mutableState.setValue(destination.name());
        HookManagerApp$lambda$11(mutableState2, false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit HookManagerApp$lambda$29$lambda$28(MutableState mutableState) {
        HookManagerApp$lambda$11(mutableState, false);
        return Unit.INSTANCE;
    }

    /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.MainActivityKt$HookManagerApp$4, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivity.kt */
    @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
    static final class AnonymousClass4 implements Function2<Composer, Integer, Unit> {
        final /* synthetic */ Context $context;
        final /* synthetic */ Destination $destination;
        final /* synthetic */ MutableState<Boolean> $embedOpen$delegate;
        final /* synthetic */ CoroutineScope $exportScope;
        final /* synthetic */ boolean $hasUpdate;
        final /* synthetic */ ManagerLanguage $language;
        final /* synthetic */ ManagerLanguageChoice $languageChoice;
        final /* synthetic */ MutableState<Boolean> $languageMenu$delegate;
        final /* synthetic */ SaveableStateHolder $pageState;
        final /* synthetic */ boolean $secondary;
        final /* synthetic */ MutableState<String> $selectedName$delegate;
        final /* synthetic */ MutableState<Boolean> $showAbout$delegate;
        final /* synthetic */ MutableState<Boolean> $showLicenses$delegate;
        final /* synthetic */ SnackbarHostState $snackbars;
        final /* synthetic */ CoroutineScope $updateScope;
        final /* synthetic */ MutableState<UpdateState> $updateState$delegate;
        final /* synthetic */ boolean $wide;

        AnonymousClass4(MutableState<Boolean> mutableState, MutableState<Boolean> mutableState2, boolean z, ManagerLanguage managerLanguage, MutableState<Boolean> mutableState3, MutableState<Boolean> mutableState4, ManagerLanguageChoice managerLanguageChoice, Context context, boolean z2, Destination destination, MutableState<String> mutableState5, boolean z3, SnackbarHostState snackbarHostState, SaveableStateHolder saveableStateHolder, CoroutineScope coroutineScope, CoroutineScope coroutineScope2, MutableState<UpdateState> mutableState6) {
            this.$showAbout$delegate = mutableState;
            this.$showLicenses$delegate = mutableState2;
            this.$secondary = z;
            this.$language = managerLanguage;
            this.$embedOpen$delegate = mutableState3;
            this.$languageMenu$delegate = mutableState4;
            this.$languageChoice = managerLanguageChoice;
            this.$context = context;
            this.$wide = z2;
            this.$destination = destination;
            this.$selectedName$delegate = mutableState5;
            this.$hasUpdate = z3;
            this.$snackbars = snackbarHostState;
            this.$pageState = saveableStateHolder;
            this.$exportScope = coroutineScope;
            this.$updateScope = coroutineScope2;
            this.$updateState$delegate = mutableState6;
        }

        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
            invoke((Composer) obj, ((Number) obj2).intValue());
            return Unit.INSTANCE;
        }

        public final void invoke(Composer composer, int i) {
            if ((i & 3) == 2 && composer.getSkipping()) {
                composer.skipToGroupEnd();
                return;
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1515749582, i, -1, "com.yefeng.majmax.hookprobe.manager.HookManagerApp.<anonymous> (MainActivity.kt:258)");
            }
            long j = MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getBackground-0d7_KjU();
            final boolean z = this.$secondary;
            final ManagerLanguage managerLanguage = this.$language;
            final MutableState<Boolean> mutableState = this.$embedOpen$delegate;
            final MutableState<Boolean> mutableState2 = this.$languageMenu$delegate;
            final ManagerLanguageChoice managerLanguageChoice = this.$languageChoice;
            final Context context = this.$context;
            Function2 function2RememberComposableLambda = ComposableLambdaKt.rememberComposableLambda(1098631670, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt.HookManagerApp.4.1
                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.MainActivityKt$HookManagerApp$4$1$2, reason: invalid class name */
                /* JADX INFO: compiled from: MainActivity.kt */
                @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
                static final class AnonymousClass2 implements Function2<Composer, Integer, Unit> {
                    final /* synthetic */ MutableState<Boolean> $embedOpen$delegate;
                    final /* synthetic */ ManagerLanguage $language;
                    final /* synthetic */ boolean $secondary;

                    AnonymousClass2(boolean z, MutableState<Boolean> mutableState, ManagerLanguage managerLanguage) {
                        this.$secondary = z;
                        this.$embedOpen$delegate = mutableState;
                        this.$language = managerLanguage;
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                        invoke((Composer) obj, ((Number) obj2).intValue());
                        return Unit.INSTANCE;
                    }

                    /* JADX INFO: Access modifiers changed from: private */
                    public static final Unit invoke$lambda$1$lambda$0(MutableState mutableState) {
                        MainActivityKt.HookManagerApp$lambda$11(mutableState, false);
                        return Unit.INSTANCE;
                    }

                    public final void invoke(Composer composer, int i) {
                        if ((i & 3) == 2 && composer.getSkipping()) {
                            composer.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(-1003344528, i, -1, "com.yefeng.majmax.hookprobe.manager.HookManagerApp.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:273)");
                        }
                        if (this.$secondary) {
                            composer.startReplaceGroup(1661468302);
                            boolean zChanged = composer.changed(this.$embedOpen$delegate);
                            final MutableState<Boolean> mutableState = this.$embedOpen$delegate;
                            Object objRememberedValue = composer.rememberedValue();
                            if (zChanged || objRememberedValue == Composer.Companion.getEmpty()) {
                                objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$HookManagerApp$4$1$2$$ExternalSyntheticLambda0
                                    public final Object invoke() {
                                        return MainActivityKt.AnonymousClass4.AnonymousClass1.AnonymousClass2.invoke$lambda$1$lambda$0(mutableState);
                                    }
                                };
                                composer.updateRememberedValue(objRememberedValue);
                            }
                            composer.endReplaceGroup();
                            final ManagerLanguage managerLanguage = this.$language;
                            IconButtonKt.IconButton((Function0) objRememberedValue, (Modifier) null, false, (IconButtonColors) null, (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(-1040057224, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt.HookManagerApp.4.1.2.2
                                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                    invoke((Composer) obj, ((Number) obj2).intValue());
                                    return Unit.INSTANCE;
                                }

                                public final void invoke(Composer composer2, int i2) {
                                    if ((i2 & 3) == 2 && composer2.getSkipping()) {
                                        composer2.skipToGroupEnd();
                                        return;
                                    }
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventStart(-1040057224, i2, -1, "com.yefeng.majmax.hookprobe.manager.HookManagerApp.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:274)");
                                    }
                                    IconKt.Icon-ww6aTOc(ArrowBackKt.getArrowBack(Icons.AutoMirrored.Filled.INSTANCE), ManagerLanguageKt.tr(managerLanguage, "返回设置", "Back to settings", "設定に戻る"), (Modifier) null, 0L, composer2, 0, 12);
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventEnd();
                                    }
                                }
                            }, composer, 54), composer, ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE, 30);
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }

                public final void invoke(Composer composer2, int i2) {
                    if ((i2 & 3) != 2 || !composer2.getSkipping()) {
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(1098631670, i2, -1, "com.yefeng.majmax.hookprobe.manager.HookManagerApp.<anonymous>.<anonymous> (MainActivity.kt:271)");
                        }
                        final boolean z2 = z;
                        final ManagerLanguage managerLanguage2 = managerLanguage;
                        AppBarKt.TopAppBar-GHTll3U(ComposableLambdaKt.rememberComposableLambda(-129678926, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt.HookManagerApp.4.1.1
                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                invoke((Composer) obj, ((Number) obj2).intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(Composer composer3, int i3) {
                                if ((i3 & 3) != 2 || !composer3.getSkipping()) {
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventStart(-129678926, i3, -1, "com.yefeng.majmax.hookprobe.manager.HookManagerApp.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:278)");
                                    }
                                    if (z2) {
                                        composer3.startReplaceGroup(1661476751);
                                        TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage2, "嵌入模块", "Embed module", "モジュール埋め込み"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer3, 0, 0, 131070);
                                        composer3.endReplaceGroup();
                                    } else {
                                        composer3.startReplaceGroup(1661479920);
                                        Alignment.Vertical centerVertically = Alignment.Companion.getCenterVertically();
                                        ManagerLanguage managerLanguage3 = managerLanguage2;
                                        ComposerKt.sourceInformationMarkerStart(composer3, 693286680, "CC(Row)P(2,1,3)99@5018L58,100@5081L130:Row.kt#2w3rfo");
                                        Modifier modifier = Modifier.Companion;
                                        MeasurePolicy measurePolicyRowMeasurePolicy = RowKt.rowMeasurePolicy(Arrangement.INSTANCE.getStart(), centerVertically, composer3, 48);
                                        ComposerKt.sourceInformationMarkerStart(composer3, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                                        int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composer3, 0);
                                        CompositionLocalMap currentCompositionLocalMap = composer3.getCurrentCompositionLocalMap();
                                        Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composer3, modifier);
                                        Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
                                        ComposerKt.sourceInformationMarkerStart(composer3, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                                        if (!(composer3.getApplier() instanceof Applier)) {
                                            ComposablesKt.invalidApplier();
                                        }
                                        composer3.startReusableNode();
                                        if (composer3.getInserting()) {
                                            composer3.createNode(constructor);
                                        } else {
                                            composer3.useNode();
                                        }
                                        Composer composer4 = Updater.constructor-impl(composer3);
                                        Updater.set-impl(composer4, measurePolicyRowMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                                        Updater.set-impl(composer4, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                                        Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                                        if (composer4.getInserting() || !Intrinsics.areEqual(composer4.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                                            composer4.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                                            composer4.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                                        }
                                        Updater.set-impl(composer4, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
                                        ComposerKt.sourceInformationMarkerStart(composer3, -407840262, "C101@5126L9:Row.kt#2w3rfo");
                                        RowScope rowScope = RowScopeInstance.INSTANCE;
                                        ManagerUiAssetsKt.m3563ManagerLogo8Feqmps(Dp.m2987constructorimpl(38), composer3, 6);
                                        SpacerKt.Spacer(SizeKt.width-3ABfNKs(Modifier.Companion, Dp.m2987constructorimpl(10)), composer3, 6);
                                        ComposerKt.sourceInformationMarkerStart(composer3, -483455358, "CC(Column)P(2,3,1)86@4330L61,87@4396L133:Column.kt#2w3rfo");
                                        Modifier modifier2 = Modifier.Companion;
                                        MeasurePolicy measurePolicyColumnMeasurePolicy = ColumnKt.columnMeasurePolicy(Arrangement.INSTANCE.getTop(), Alignment.Companion.getStart(), composer3, 0);
                                        ComposerKt.sourceInformationMarkerStart(composer3, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                                        int currentCompositeKeyHash2 = ComposablesKt.getCurrentCompositeKeyHash(composer3, 0);
                                        CompositionLocalMap currentCompositionLocalMap2 = composer3.getCurrentCompositionLocalMap();
                                        Modifier modifierMaterializeModifier2 = ComposedModifierKt.materializeModifier(composer3, modifier2);
                                        Function0<ComposeUiNode> constructor2 = ComposeUiNode.INSTANCE.getConstructor();
                                        ComposerKt.sourceInformationMarkerStart(composer3, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                                        if (!(composer3.getApplier() instanceof Applier)) {
                                            ComposablesKt.invalidApplier();
                                        }
                                        composer3.startReusableNode();
                                        if (composer3.getInserting()) {
                                            composer3.createNode(constructor2);
                                        } else {
                                            composer3.useNode();
                                        }
                                        Composer composer5 = Updater.constructor-impl(composer3);
                                        Updater.set-impl(composer5, measurePolicyColumnMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                                        Updater.set-impl(composer5, currentCompositionLocalMap2, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                                        Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash2 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                                        if (composer5.getInserting() || !Intrinsics.areEqual(composer5.rememberedValue(), Integer.valueOf(currentCompositeKeyHash2))) {
                                            composer5.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                                            composer5.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
                                        }
                                        Updater.set-impl(composer5, modifierMaterializeModifier2, ComposeUiNode.INSTANCE.getSetModifier());
                                        ComposerKt.sourceInformationMarkerStart(composer3, -384784025, "C88@4444L9:Column.kt#2w3rfo");
                                        ColumnScope columnScope = ColumnScopeInstance.INSTANCE;
                                        TextKt.Text--4IGK_g(managerLanguage3.getAppName(), (Modifier) null, 0L, 0L, (FontStyle) null, FontWeight.INSTANCE.getSemiBold(), (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer3, ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE, 0, 131038);
                                        TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage3, "独立模块管理", "Module manager", "モジュール管理"), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer3, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), TextUnitKt.getSp(11), (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer3, 3072, 0, 131058);
                                        ComposerKt.sourceInformationMarkerEnd(composer3);
                                        composer3.endNode();
                                        ComposerKt.sourceInformationMarkerEnd(composer3);
                                        ComposerKt.sourceInformationMarkerEnd(composer3);
                                        ComposerKt.sourceInformationMarkerEnd(composer3);
                                        ComposerKt.sourceInformationMarkerEnd(composer3);
                                        composer3.endNode();
                                        ComposerKt.sourceInformationMarkerEnd(composer3);
                                        ComposerKt.sourceInformationMarkerEnd(composer3);
                                        ComposerKt.sourceInformationMarkerEnd(composer3);
                                        composer3.endReplaceGroup();
                                    }
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventEnd();
                                        return;
                                    }
                                    return;
                                }
                                composer3.skipToGroupEnd();
                            }
                        }, composer2, 54), (Modifier) null, ComposableLambdaKt.rememberComposableLambda(-1003344528, true, new AnonymousClass2(z, mutableState, managerLanguage), composer2, 54), ComposableLambdaKt.rememberComposableLambda(-1863294297, true, new AnonymousClass3(mutableState2, managerLanguageChoice, managerLanguage, context), composer2, 54), 0.0f, (WindowInsets) null, (TopAppBarColors) null, (TopAppBarScrollBehavior) null, composer2, 3462, 242);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                            return;
                        }
                        return;
                    }
                    composer2.skipToGroupEnd();
                }

                /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.MainActivityKt$HookManagerApp$4$1$3, reason: invalid class name */
                /* JADX INFO: compiled from: MainActivity.kt */
                @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
                static final class AnonymousClass3 implements Function3<RowScope, Composer, Integer, Unit> {
                    final /* synthetic */ Context $context;
                    final /* synthetic */ ManagerLanguage $language;
                    final /* synthetic */ ManagerLanguageChoice $languageChoice;
                    final /* synthetic */ MutableState<Boolean> $languageMenu$delegate;

                    AnonymousClass3(MutableState<Boolean> mutableState, ManagerLanguageChoice managerLanguageChoice, ManagerLanguage managerLanguage, Context context) {
                        this.$languageMenu$delegate = mutableState;
                        this.$languageChoice = managerLanguageChoice;
                        this.$language = managerLanguage;
                        this.$context = context;
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                        invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(RowScope rowScope, Composer composer, int i) {
                        Intrinsics.checkNotNullParameter(rowScope, "$this$TopAppBar");
                        if ((i & 17) != 16 || !composer.getSkipping()) {
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(-1863294297, i, -1, "com.yefeng.majmax.hookprobe.manager.HookManagerApp.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:290)");
                            }
                            final MutableState<Boolean> mutableState = this.$languageMenu$delegate;
                            final ManagerLanguageChoice managerLanguageChoice = this.$languageChoice;
                            final ManagerLanguage managerLanguage = this.$language;
                            Context context = this.$context;
                            ComposerKt.sourceInformationMarkerStart(composer, 733328855, "CC(Box)P(2,1,3)72@3384L130:Box.kt#2w3rfo");
                            Modifier modifier = Modifier.Companion;
                            MeasurePolicy measurePolicyMaybeCachedBoxMeasurePolicy = BoxKt.maybeCachedBoxMeasurePolicy(Alignment.Companion.getTopStart(), false);
                            ComposerKt.sourceInformationMarkerStart(composer, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                            int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composer, 0);
                            CompositionLocalMap currentCompositionLocalMap = composer.getCurrentCompositionLocalMap();
                            Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composer, modifier);
                            Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
                            ComposerKt.sourceInformationMarkerStart(composer, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                            if (!(composer.getApplier() instanceof Applier)) {
                                ComposablesKt.invalidApplier();
                            }
                            composer.startReusableNode();
                            if (composer.getInserting()) {
                                composer.createNode(constructor);
                            } else {
                                composer.useNode();
                            }
                            Composer composer2 = Updater.constructor-impl(composer);
                            Updater.set-impl(composer2, measurePolicyMaybeCachedBoxMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                            Updater.set-impl(composer2, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                            Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                            if (composer2.getInserting() || !Intrinsics.areEqual(composer2.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                                composer2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                                composer2.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                            }
                            Updater.set-impl(composer2, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
                            ComposerKt.sourceInformationMarkerStart(composer, -2146769399, "C73@3429L9:Box.kt#2w3rfo");
                            BoxScope boxScope = BoxScopeInstance.INSTANCE;
                            composer.startReplaceGroup(1518682671);
                            Object objRememberedValue = composer.rememberedValue();
                            if (objRememberedValue == Composer.Companion.getEmpty()) {
                                objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$HookManagerApp$4$1$3$$ExternalSyntheticLambda0
                                    public final Object invoke() {
                                        return MainActivityKt.AnonymousClass4.AnonymousClass1.AnonymousClass3.invoke$lambda$4$lambda$1$lambda$0(mutableState);
                                    }
                                };
                                composer.updateRememberedValue(objRememberedValue);
                            }
                            composer.endReplaceGroup();
                            ButtonKt.TextButton((Function0) objRememberedValue, (Modifier) null, false, (Shape) null, (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, (PaddingValues) null, (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(1504462314, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$HookManagerApp$4$1$3$1$2
                                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                    invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                    return Unit.INSTANCE;
                                }

                                public final void invoke(RowScope rowScope2, Composer composer3, int i2) {
                                    Intrinsics.checkNotNullParameter(rowScope2, "$this$TextButton");
                                    if ((i2 & 17) == 16 && composer3.getSkipping()) {
                                        composer3.skipToGroupEnd();
                                        return;
                                    }
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventStart(1504462314, i2, -1, "com.yefeng.majmax.hookprobe.manager.HookManagerApp.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:291)");
                                    }
                                    TextKt.Text--4IGK_g(ManagerLanguageKt.topBarLanguageTag(managerLanguageChoice, managerLanguage), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer3, 0, 0, 131070);
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventEnd();
                                    }
                                }
                            }, composer, 54), composer, 805306374, 510);
                            boolean zHookManagerApp$lambda$21 = MainActivityKt.HookManagerApp$lambda$21(mutableState);
                            composer.startReplaceGroup(1518687920);
                            Object objRememberedValue2 = composer.rememberedValue();
                            if (objRememberedValue2 == Composer.Companion.getEmpty()) {
                                objRememberedValue2 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$HookManagerApp$4$1$3$$ExternalSyntheticLambda1
                                    public final Object invoke() {
                                        return MainActivityKt.AnonymousClass4.AnonymousClass1.AnonymousClass3.invoke$lambda$4$lambda$3$lambda$2(mutableState);
                                    }
                                };
                                composer.updateRememberedValue(objRememberedValue2);
                            }
                            composer.endReplaceGroup();
                            AndroidMenu_androidKt.DropdownMenu-IlH_yew(zHookManagerApp$lambda$21, (Function0) objRememberedValue2, (Modifier) null, 0L, (ScrollState) null, (PopupProperties) null, (Shape) null, 0L, 0.0f, 0.0f, (BorderStroke) null, ComposableLambdaKt.rememberComposableLambda(1203930706, true, new MainActivityKt$HookManagerApp$4$1$3$1$4(context, managerLanguage, mutableState, managerLanguageChoice), composer, 54), composer, 48, 48, 2044);
                            ComposerKt.sourceInformationMarkerEnd(composer);
                            composer.endNode();
                            ComposerKt.sourceInformationMarkerEnd(composer);
                            ComposerKt.sourceInformationMarkerEnd(composer);
                            ComposerKt.sourceInformationMarkerEnd(composer);
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                                return;
                            }
                            return;
                        }
                        composer.skipToGroupEnd();
                    }

                    /* JADX INFO: Access modifiers changed from: private */
                    public static final Unit invoke$lambda$4$lambda$1$lambda$0(MutableState mutableState) {
                        MainActivityKt.HookManagerApp$lambda$22(mutableState, true);
                        return Unit.INSTANCE;
                    }

                    /* JADX INFO: Access modifiers changed from: private */
                    public static final Unit invoke$lambda$4$lambda$3$lambda$2(MutableState mutableState) {
                        MainActivityKt.HookManagerApp$lambda$22(mutableState, false);
                        return Unit.INSTANCE;
                    }
                }
            }, composer, 54);
            final boolean z2 = this.$wide;
            final Destination destination = this.$destination;
            final MutableState<String> mutableState3 = this.$selectedName$delegate;
            final MutableState<Boolean> mutableState4 = this.$embedOpen$delegate;
            final boolean z3 = this.$hasUpdate;
            final ManagerLanguage managerLanguage2 = this.$language;
            Function2 function2RememberComposableLambda2 = ComposableLambdaKt.rememberComposableLambda(137006455, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt.HookManagerApp.4.2

                /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.MainActivityKt$HookManagerApp$4$2$1, reason: invalid class name */
                /* JADX INFO: compiled from: MainActivity.kt */
                @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
                static final class AnonymousClass1 implements Function3<RowScope, Composer, Integer, Unit> {
                    final /* synthetic */ Destination $destination;
                    final /* synthetic */ MutableState<Boolean> $embedOpen$delegate;
                    final /* synthetic */ boolean $hasUpdate;
                    final /* synthetic */ ManagerLanguage $language;
                    final /* synthetic */ MutableState<String> $selectedName$delegate;

                    AnonymousClass1(Destination destination, MutableState<String> mutableState, MutableState<Boolean> mutableState2, boolean z, ManagerLanguage managerLanguage) {
                        this.$destination = destination;
                        this.$selectedName$delegate = mutableState;
                        this.$embedOpen$delegate = mutableState2;
                        this.$hasUpdate = z;
                        this.$language = managerLanguage;
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                        invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(RowScope rowScope, Composer composer, int i) {
                        Intrinsics.checkNotNullParameter(rowScope, "$this$NavigationBar");
                        int i2 = (i & 6) == 0 ? i | (composer.changed(rowScope) ? 4 : 2) : i;
                        if ((i2 & 19) == 18 && composer.getSkipping()) {
                            composer.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(-237774407, i2, -1, "com.yefeng.majmax.hookprobe.manager.HookManagerApp.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:305)");
                        }
                        Iterable<Destination> entries = Destination.getEntries();
                        Destination destination = this.$destination;
                        final MutableState<String> mutableState = this.$selectedName$delegate;
                        final MutableState<Boolean> mutableState2 = this.$embedOpen$delegate;
                        final boolean z = this.$hasUpdate;
                        final ManagerLanguage managerLanguage = this.$language;
                        for (final Destination destination2 : entries) {
                            boolean z2 = destination == destination2;
                            composer.startReplaceGroup(1518715146);
                            boolean zChanged = composer.changed(mutableState) | composer.changed(mutableState2) | composer.changed(destination2);
                            Object objRememberedValue = composer.rememberedValue();
                            if (zChanged || objRememberedValue == Composer.Companion.getEmpty()) {
                                objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$HookManagerApp$4$2$1$$ExternalSyntheticLambda0
                                    public final Object invoke() {
                                        return MainActivityKt.AnonymousClass4.AnonymousClass2.AnonymousClass1.invoke$lambda$2$lambda$1$lambda$0(destination2, mutableState, mutableState2);
                                    }
                                };
                                composer.updateRememberedValue(objRememberedValue);
                            }
                            composer.endReplaceGroup();
                            NavigationBarKt.NavigationBarItem(rowScope, z2, (Function0) objRememberedValue, ComposableLambdaKt.rememberComposableLambda(-657489899, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$HookManagerApp$4$2$1$1$2
                                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                    invoke((Composer) obj, ((Number) obj2).intValue());
                                    return Unit.INSTANCE;
                                }

                                public final void invoke(Composer composer2, int i3) {
                                    if ((i3 & 3) == 2 && composer2.getSkipping()) {
                                        composer2.skipToGroupEnd();
                                        return;
                                    }
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventStart(-657489899, i3, -1, "com.yefeng.majmax.hookprobe.manager.HookManagerApp.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:307)");
                                    }
                                    MainActivityKt.DestinationIcon(destination2, z, managerLanguage, composer2, 0);
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventEnd();
                                    }
                                }
                            }, composer, 54), (Modifier) null, false, ComposableLambdaKt.rememberComposableLambda(1912460530, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$HookManagerApp$4$2$1$1$3
                                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                    invoke((Composer) obj, ((Number) obj2).intValue());
                                    return Unit.INSTANCE;
                                }

                                public final void invoke(Composer composer2, int i3) {
                                    if ((i3 & 3) == 2 && composer2.getSkipping()) {
                                        composer2.skipToGroupEnd();
                                        return;
                                    }
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventStart(1912460530, i3, -1, "com.yefeng.majmax.hookprobe.manager.HookManagerApp.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:308)");
                                    }
                                    TextKt.Text--4IGK_g(destination2.title(managerLanguage), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, TextOverflow.INSTANCE.m2925getEllipsisgIe3tQ8(), false, 1, 0, (Function1) null, (TextStyle) null, composer2, 0, 3120, 120830);
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventEnd();
                                    }
                                }
                            }, composer, 54), false, (NavigationBarItemColors) null, (MutableInteractionSource) null, composer, (i2 & 14) | 1575936, 472);
                            destination = destination;
                            managerLanguage = managerLanguage;
                            z = z;
                            mutableState2 = mutableState2;
                            mutableState = mutableState;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }

                    /* JADX INFO: Access modifiers changed from: private */
                    public static final Unit invoke$lambda$2$lambda$1$lambda$0(Destination destination, MutableState mutableState, MutableState mutableState2) {
                        MainActivityKt.HookManagerApp$navigate(mutableState, mutableState2, destination);
                        return Unit.INSTANCE;
                    }
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer2, int i2) {
                    if ((i2 & 3) != 2 || !composer2.getSkipping()) {
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(137006455, i2, -1, "com.yefeng.majmax.hookprobe.manager.HookManagerApp.<anonymous>.<anonymous> (MainActivity.kt:304)");
                        }
                        if (!z2) {
                            NavigationBarKt.NavigationBar-HsRjFd4((Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer2, MaterialTheme.$stable).getSurface-0d7_KjU(), 0L, 0.0f, (WindowInsets) null, ComposableLambdaKt.rememberComposableLambda(-237774407, true, new AnonymousClass1(destination, mutableState3, mutableState4, z3, managerLanguage2), composer2, 54), composer2, ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE, 29);
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                            return;
                        }
                        return;
                    }
                    composer2.skipToGroupEnd();
                }
            }, composer, 54);
            final SnackbarHostState snackbarHostState = this.$snackbars;
            final ManagerLanguage managerLanguage3 = this.$language;
            Function2 function2RememberComposableLambda3 = ComposableLambdaKt.rememberComposableLambda(-824618760, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt.HookManagerApp.4.3
                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer2, int i2) {
                    if ((i2 & 3) != 2 || !composer2.getSkipping()) {
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(-824618760, i2, -1, "com.yefeng.majmax.hookprobe.manager.HookManagerApp.<anonymous>.<anonymous> (MainActivity.kt:261)");
                        }
                        SnackbarHostState snackbarHostState2 = snackbarHostState;
                        final ManagerLanguage managerLanguage4 = managerLanguage3;
                        SnackbarHostKt.SnackbarHost(snackbarHostState2, (Modifier) null, ComposableLambdaKt.rememberComposableLambda(1731806917, true, new Function3<SnackbarData, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt.HookManagerApp.4.3.1
                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                invoke((SnackbarData) obj, (Composer) obj2, ((Number) obj3).intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(SnackbarData snackbarData, Composer composer3, int i3) {
                                int i4;
                                Intrinsics.checkNotNullParameter(snackbarData, "data");
                                if ((i3 & 6) == 0) {
                                    i4 = i3 | (composer3.changed(snackbarData) ? 4 : 2);
                                } else {
                                    i4 = i3;
                                }
                                if ((i4 & 19) != 18 || !composer3.getSkipping()) {
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventStart(1731806917, i4, -1, "com.yefeng.majmax.hookprobe.manager.HookManagerApp.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:263)");
                                    }
                                    SnackbarKt.Snackbar-sDKtq54(new SnackbarData(snackbarData, managerLanguage4) { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt.HookManagerApp.4.3.1.1
                                        private final /* synthetic */ SnackbarData $$delegate_0;
                                        private final MainActivityKt$HookManagerApp$4$3$1$1$visuals$1 visuals;

                                        public void dismiss() {
                                            this.$$delegate_0.dismiss();
                                        }

                                        public void performAction() {
                                            this.$$delegate_0.performAction();
                                        }

                                        /* JADX WARN: Type inference failed for: r0v0, types: [com.yefeng.majmax.hookprobe.manager.MainActivityKt$HookManagerApp$4$3$1$1$visuals$1] */
                                        {
                                            this.$$delegate_0 = snackbarData;
                                            this.visuals = new SnackbarVisuals(snackbarData, managerLanguage) { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$HookManagerApp$4$3$1$1$visuals$1
                                                private final /* synthetic */ SnackbarVisuals $$delegate_0;
                                                private final String message;

                                                public String getActionLabel() {
                                                    return this.$$delegate_0.getActionLabel();
                                                }

                                                public SnackbarDuration getDuration() {
                                                    return this.$$delegate_0.getDuration();
                                                }

                                                public boolean getWithDismissAction() {
                                                    return this.$$delegate_0.getWithDismissAction();
                                                }

                                                {
                                                    this.$$delegate_0 = snackbarData.getVisuals();
                                                    this.message = ModuleEmbeddingScreenKt.embeddingNoticeText(snackbarData.getVisuals().getMessage(), managerLanguage);
                                                }

                                                public String getMessage() {
                                                    return this.message;
                                                }
                                            };
                                        }

                                        public MainActivityKt$HookManagerApp$4$3$1$1$visuals$1 getVisuals() {
                                            return this.visuals;
                                        }
                                    }, (Modifier) null, false, (Shape) null, 0L, 0L, 0L, 0L, 0L, composer3, 0, 510);
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventEnd();
                                        return;
                                    }
                                    return;
                                }
                                composer3.skipToGroupEnd();
                            }
                        }, composer2, 54), composer2, 390, 2);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                            return;
                        }
                        return;
                    }
                    composer2.skipToGroupEnd();
                }
            }, composer, 54);
            final boolean z4 = this.$wide;
            final Destination destination2 = this.$destination;
            final MutableState<String> mutableState5 = this.$selectedName$delegate;
            final MutableState<Boolean> mutableState6 = this.$embedOpen$delegate;
            final boolean z5 = this.$hasUpdate;
            final ManagerLanguage managerLanguage4 = this.$language;
            final SaveableStateHolder saveableStateHolder = this.$pageState;
            final boolean z6 = this.$secondary;
            final CoroutineScope coroutineScope = this.$exportScope;
            final CoroutineScope coroutineScope2 = this.$updateScope;
            final MutableState<UpdateState> mutableState7 = this.$updateState$delegate;
            final Context context2 = this.$context;
            final MutableState<Boolean> mutableState8 = this.$showAbout$delegate;
            final MutableState<Boolean> mutableState9 = this.$showLicenses$delegate;
            final SnackbarHostState snackbarHostState2 = this.$snackbars;
            ScaffoldKt.Scaffold-TvnljyQ((Modifier) null, function2RememberComposableLambda, function2RememberComposableLambda2, function2RememberComposableLambda3, (Function2) null, 0, j, 0L, (WindowInsets) null, ComposableLambdaKt.rememberComposableLambda(1060525377, true, new Function3<PaddingValues, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt.HookManagerApp.4.4
                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                    invoke((PaddingValues) obj, (Composer) obj2, ((Number) obj3).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(PaddingValues paddingValues, Composer composer2, int i2) {
                    int i3;
                    int i4;
                    Intrinsics.checkNotNullParameter(paddingValues, "padding");
                    if ((i2 & 6) == 0) {
                        i3 = i2 | (composer2.changed(paddingValues) ? 4 : 2);
                    } else {
                        i3 = i2;
                    }
                    if ((i3 & 19) != 18 || !composer2.getSkipping()) {
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(1060525377, i3, -1, "com.yefeng.majmax.hookprobe.manager.HookManagerApp.<anonymous>.<anonymous> (MainActivity.kt:313)");
                        }
                        Modifier modifierThen = SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, 1, (Object) null).then(z4 ? PaddingKt.padding(Modifier.Companion, paddingValues) : Modifier.Companion);
                        boolean z7 = z4;
                        Destination destination3 = destination2;
                        MutableState<String> mutableState10 = mutableState5;
                        MutableState<Boolean> mutableState11 = mutableState6;
                        boolean z8 = z5;
                        ManagerLanguage managerLanguage5 = managerLanguage4;
                        SaveableStateHolder saveableStateHolder2 = saveableStateHolder;
                        boolean z9 = z6;
                        CoroutineScope coroutineScope3 = coroutineScope;
                        CoroutineScope coroutineScope4 = coroutineScope2;
                        MutableState<UpdateState> mutableState12 = mutableState7;
                        Context context3 = context2;
                        MutableState<Boolean> mutableState13 = mutableState8;
                        MutableState<Boolean> mutableState14 = mutableState9;
                        SnackbarHostState snackbarHostState3 = snackbarHostState2;
                        ComposerKt.sourceInformationMarkerStart(composer2, 693286680, "CC(Row)P(2,1,3)99@5018L58,100@5081L130:Row.kt#2w3rfo");
                        MeasurePolicy measurePolicyRowMeasurePolicy = RowKt.rowMeasurePolicy(Arrangement.INSTANCE.getStart(), Alignment.Companion.getTop(), composer2, 0);
                        ComposerKt.sourceInformationMarkerStart(composer2, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                        int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composer2, 0);
                        CompositionLocalMap currentCompositionLocalMap = composer2.getCurrentCompositionLocalMap();
                        Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composer2, modifierThen);
                        Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
                        ComposerKt.sourceInformationMarkerStart(composer2, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                        if (!(composer2.getApplier() instanceof Applier)) {
                            ComposablesKt.invalidApplier();
                        }
                        composer2.startReusableNode();
                        if (composer2.getInserting()) {
                            composer2.createNode(constructor);
                        } else {
                            composer2.useNode();
                        }
                        Composer composer3 = Updater.constructor-impl(composer2);
                        Updater.set-impl(composer3, measurePolicyRowMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                        Updater.set-impl(composer3, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                        Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                        if (composer3.getInserting() || !Intrinsics.areEqual(composer3.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                            composer3.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                            composer3.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                        }
                        Updater.set-impl(composer3, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
                        ComposerKt.sourceInformationMarkerStart(composer2, -407840262, "C101@5126L9:Row.kt#2w3rfo");
                        RowScope rowScope = RowScopeInstance.INSTANCE;
                        composer2.startReplaceGroup(1661547092);
                        if (z7) {
                            i4 = -692256719;
                            NavigationRailKt.NavigationRail-qi6gXK8((Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer2, MaterialTheme.$stable).getSurface-0d7_KjU(), 0L, (Function3) null, WindowInsetsKt.WindowInsets(0, 0, 0, 0), ComposableLambdaKt.rememberComposableLambda(102019706, true, new MainActivityKt$HookManagerApp$4$4$1$1(destination3, mutableState10, mutableState11, z8, managerLanguage5), composer2, 54), composer2, ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE, 13);
                        } else {
                            i4 = -692256719;
                        }
                        composer2.endReplaceGroup();
                        Modifier modifierWeight$default = RowScope.weight$default(rowScope, Modifier.Companion, 1.0f, false, 2, (Object) null);
                        ComposerKt.sourceInformationMarkerStart(composer2, 733328855, "CC(Box)P(2,1,3)72@3384L130:Box.kt#2w3rfo");
                        MeasurePolicy measurePolicyMaybeCachedBoxMeasurePolicy = BoxKt.maybeCachedBoxMeasurePolicy(Alignment.Companion.getTopStart(), false);
                        ComposerKt.sourceInformationMarkerStart(composer2, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                        int currentCompositeKeyHash2 = ComposablesKt.getCurrentCompositeKeyHash(composer2, 0);
                        CompositionLocalMap currentCompositionLocalMap2 = composer2.getCurrentCompositionLocalMap();
                        Modifier modifierMaterializeModifier2 = ComposedModifierKt.materializeModifier(composer2, modifierWeight$default);
                        Function0<ComposeUiNode> constructor2 = ComposeUiNode.INSTANCE.getConstructor();
                        ComposerKt.sourceInformationMarkerStart(composer2, i4, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                        if (!(composer2.getApplier() instanceof Applier)) {
                            ComposablesKt.invalidApplier();
                        }
                        composer2.startReusableNode();
                        if (composer2.getInserting()) {
                            composer2.createNode(constructor2);
                        } else {
                            composer2.useNode();
                        }
                        Composer composer4 = Updater.constructor-impl(composer2);
                        Updater.set-impl(composer4, measurePolicyMaybeCachedBoxMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                        Updater.set-impl(composer4, currentCompositionLocalMap2, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                        Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash2 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                        if (composer4.getInserting() || !Intrinsics.areEqual(composer4.rememberedValue(), Integer.valueOf(currentCompositeKeyHash2))) {
                            composer4.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                            composer4.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
                        }
                        Updater.set-impl(composer4, modifierMaterializeModifier2, ComposeUiNode.INSTANCE.getSetModifier());
                        ComposerKt.sourceInformationMarkerStart(composer2, -2146769399, "C73@3429L9:Box.kt#2w3rfo");
                        BoxScope boxScope = BoxScopeInstance.INSTANCE;
                        saveableStateHolder2.SaveableStateProvider(z9 != 0 ? "Settings/Embed" : destination3.name(), ComposableLambdaKt.rememberComposableLambda(-1692122824, true, new MainActivityKt$HookManagerApp$4$4$1$2$1(z7, paddingValues, destination3, mutableState10, mutableState11, coroutineScope3, z9, coroutineScope4, mutableState12, context3, mutableState13, mutableState14, snackbarHostState3), composer2, 54), composer2, 48);
                        ComposerKt.sourceInformationMarkerEnd(composer2);
                        composer2.endNode();
                        ComposerKt.sourceInformationMarkerEnd(composer2);
                        ComposerKt.sourceInformationMarkerEnd(composer2);
                        ComposerKt.sourceInformationMarkerEnd(composer2);
                        ComposerKt.sourceInformationMarkerEnd(composer2);
                        composer2.endNode();
                        ComposerKt.sourceInformationMarkerEnd(composer2);
                        ComposerKt.sourceInformationMarkerEnd(composer2);
                        ComposerKt.sourceInformationMarkerEnd(composer2);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                            return;
                        }
                        return;
                    }
                    composer2.skipToGroupEnd();
                }
            }, composer, 54), composer, 805309872, 433);
            composer.startReplaceGroup(151535787);
            if (MainActivityKt.HookManagerApp$lambda$14(this.$showAbout$delegate)) {
                composer.startReplaceGroup(151536624);
                boolean zChanged = composer.changed(this.$showAbout$delegate);
                final MutableState<Boolean> mutableState10 = this.$showAbout$delegate;
                Object objRememberedValue = composer.rememberedValue();
                if (zChanged || objRememberedValue == Composer.Companion.getEmpty()) {
                    objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$HookManagerApp$4$$ExternalSyntheticLambda0
                        public final Object invoke() {
                            return MainActivityKt.AnonymousClass4.invoke$lambda$1$lambda$0(mutableState10);
                        }
                    };
                    composer.updateRememberedValue(objRememberedValue);
                }
                composer.endReplaceGroup();
                MainActivityKt.AboutDialog((Function0) objRememberedValue, composer, 0);
            }
            composer.endReplaceGroup();
            if (MainActivityKt.HookManagerApp$lambda$18(this.$showLicenses$delegate)) {
                composer.startReplaceGroup(151538867);
                boolean zChanged2 = composer.changed(this.$showLicenses$delegate);
                final MutableState<Boolean> mutableState11 = this.$showLicenses$delegate;
                Object objRememberedValue2 = composer.rememberedValue();
                if (zChanged2 || objRememberedValue2 == Composer.Companion.getEmpty()) {
                    objRememberedValue2 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$HookManagerApp$4$$ExternalSyntheticLambda1
                        public final Object invoke() {
                            return MainActivityKt.AnonymousClass4.invoke$lambda$3$lambda$2(mutableState11);
                        }
                    };
                    composer.updateRememberedValue(objRememberedValue2);
                }
                composer.endReplaceGroup();
                SettingsScreenKt.ManagerLicensesDialog((Function0) objRememberedValue2, composer, 0);
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invoke$lambda$1$lambda$0(MutableState mutableState) {
            MainActivityKt.HookManagerApp$lambda$15(mutableState, false);
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invoke$lambda$3$lambda$2(MutableState mutableState) {
            MainActivityKt.HookManagerApp$lambda$19(mutableState, false);
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void DestinationIcon(final Destination destination, final boolean z, final ManagerLanguage managerLanguage, Composer composer, final int i) {
        int i2;
        Composer composerStartRestartGroup = composer.startRestartGroup(1521213083);
        if ((i & 6) == 0) {
            i2 = (composerStartRestartGroup.changed(destination) ? 4 : 2) | i;
        } else {
            i2 = i;
        }
        if ((i & 48) == 0) {
            i2 |= composerStartRestartGroup.changed(z) ? 32 : 16;
        }
        if ((i & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
            i2 |= composerStartRestartGroup.changed(managerLanguage) ? 256 : 128;
        }
        if ((i2 & 147) != 146 || !composerStartRestartGroup.getSkipping()) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1521213083, i2, -1, "com.yefeng.majmax.hookprobe.manager.DestinationIcon (MainActivity.kt:348)");
            }
            BadgeKt.BadgedBox(ComposableLambdaKt.rememberComposableLambda(-1267006685, true, new Function3<BoxScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt.DestinationIcon.1
                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                    invoke((BoxScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(BoxScope boxScope, Composer composer2, int i3) {
                    Intrinsics.checkNotNullParameter(boxScope, "$this$BadgedBox");
                    if ((i3 & 17) == 16 && composer2.getSkipping()) {
                        composer2.skipToGroupEnd();
                        return;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(-1267006685, i3, -1, "com.yefeng.majmax.hookprobe.manager.DestinationIcon.<anonymous> (MainActivity.kt:350)");
                    }
                    if (destination == Destination.Settings && z) {
                        BadgeKt.Badge-eopBjH0((Modifier) null, 0L, 0L, (Function3) null, composer2, 0, 15);
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                }
            }, composerStartRestartGroup, 54), (Modifier) null, ComposableLambdaKt.rememberComposableLambda(892077409, true, new Function3<BoxScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt.DestinationIcon.2

                /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.MainActivityKt$DestinationIcon$2$WhenMappings */
                /* JADX INFO: compiled from: MainActivity.kt */
                @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
                public /* synthetic */ class WhenMappings {
                    public static final /* synthetic */ int[] $EnumSwitchMapping$0;

                    static {
                        int[] iArr = new int[Destination.values().length];
                        try {
                            iArr[Destination.Overview.ordinal()] = 1;
                        } catch (NoSuchFieldError unused) {
                        }
                        try {
                            iArr[Destination.Assistant.ordinal()] = 2;
                        } catch (NoSuchFieldError unused2) {
                        }
                        try {
                            iArr[Destination.Logs.ordinal()] = 3;
                        } catch (NoSuchFieldError unused3) {
                        }
                        try {
                            iArr[Destination.Settings.ordinal()] = 4;
                        } catch (NoSuchFieldError unused4) {
                        }
                        $EnumSwitchMapping$0 = iArr;
                    }
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                    invoke((BoxScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(BoxScope boxScope, Composer composer2, int i3) {
                    ImageVector home;
                    Intrinsics.checkNotNullParameter(boxScope, "$this$BadgedBox");
                    if ((i3 & 17) == 16 && composer2.getSkipping()) {
                        composer2.skipToGroupEnd();
                        return;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(892077409, i3, -1, "com.yefeng.majmax.hookprobe.manager.DestinationIcon.<anonymous> (MainActivity.kt:352)");
                    }
                    int i4 = WhenMappings.$EnumSwitchMapping$0[destination.ordinal()];
                    if (i4 == 1) {
                        home = HomeKt.getHome(Icons.INSTANCE.getDefault());
                    } else if (i4 == 2) {
                        home = SmartToyKt.getSmartToy(Icons.INSTANCE.getDefault());
                    } else if (i4 == 3) {
                        home = ArticleKt.getArticle(Icons.AutoMirrored.Filled.INSTANCE);
                    } else {
                        if (i4 != 4) {
                            throw new NoWhenBranchMatchedException();
                        }
                        home = SettingsKt.getSettings(Icons.INSTANCE.getDefault());
                    }
                    IconKt.Icon-ww6aTOc(home, destination.title(managerLanguage), (Modifier) null, 0L, composer2, 0, 12);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                }
            }, composerStartRestartGroup, 54), composerStartRestartGroup, 390, 2);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            composerStartRestartGroup.skipToGroupEnd();
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$$ExternalSyntheticLambda25
                public final Object invoke(Object obj, Object obj2) {
                    return MainActivityKt.DestinationIcon$lambda$32(destination, z, managerLanguage, i, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void AboutDialog(final Function0<Unit> function0, Composer composer, final int i) {
        int i2;
        Composer composer2;
        Composer composerStartRestartGroup = composer.startRestartGroup(-917726018);
        if ((i & 6) == 0) {
            i2 = (composerStartRestartGroup.changedInstance(function0) ? 4 : 2) | i;
        } else {
            i2 = i;
        }
        if ((i2 & 3) != 2 || !composerStartRestartGroup.getSkipping()) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-917726018, i2, -1, "com.yefeng.majmax.hookprobe.manager.AboutDialog (MainActivity.kt:362)");
            }
            CompositionLocal localContext = AndroidCompositionLocals_androidKt.getLocalContext();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC:CompositionLocal.kt#9igjgp");
            Object objConsume = composerStartRestartGroup.consume(localContext);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            Context context = (Context) objConsume;
            final ManagerLanguage managerLanguage = ManagerLanguageKt.managerLanguage();
            composerStartRestartGroup.startReplaceGroup(-551985614);
            Object objRememberedValue = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue == Composer.Companion.getEmpty()) {
                objRememberedValue = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
            }
            final MutableState mutableState = (MutableState) objRememberedValue;
            composerStartRestartGroup.endReplaceGroup();
            AndroidAlertDialog_androidKt.AlertDialog-Oix01E0(function0, ComposableLambdaKt.rememberComposableLambda(-656391306, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt.AboutDialog.1
                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer3, int i3) {
                    if ((i3 & 3) == 2 && composer3.getSkipping()) {
                        composer3.skipToGroupEnd();
                        return;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(-656391306, i3, -1, "com.yefeng.majmax.hookprobe.manager.AboutDialog.<anonymous> (MainActivity.kt:394)");
                    }
                    Function0<Unit> function1 = function0;
                    final ManagerLanguage managerLanguage2 = managerLanguage;
                    ButtonKt.TextButton(function1, (Modifier) null, false, (Shape) null, (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, (PaddingValues) null, (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(549199641, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt.AboutDialog.1.1
                        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                            invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(RowScope rowScope, Composer composer4, int i4) {
                            Intrinsics.checkNotNullParameter(rowScope, "$this$TextButton");
                            if ((i4 & 17) == 16 && composer4.getSkipping()) {
                                composer4.skipToGroupEnd();
                                return;
                            }
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(549199641, i4, -1, "com.yefeng.majmax.hookprobe.manager.AboutDialog.<anonymous>.<anonymous> (MainActivity.kt:394)");
                            }
                            TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage2, "关闭", "Close", "閉じる"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer4, 0, 0, 131070);
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        }
                    }, composer3, 54), composer3, 805306368, 510);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                }
            }, composerStartRestartGroup, 54), (Modifier) null, (Function2) null, (Function2) null, ComposableLambdaKt.rememberComposableLambda(-624125454, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt.AboutDialog.2
                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer3, int i3) {
                    if ((i3 & 3) == 2 && composer3.getSkipping()) {
                        composer3.skipToGroupEnd();
                        return;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(-624125454, i3, -1, "com.yefeng.majmax.hookprobe.manager.AboutDialog.<anonymous> (MainActivity.kt:370)");
                    }
                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage, "关于雀魂 Max Hook", "About Majsoul Max Hook", "雀魂 Max Hook について"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer3, 0, 0, 131070);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                }
            }, composerStartRestartGroup, 54), ComposableLambdaKt.rememberComposableLambda(457682833, true, new AnonymousClass3(managerLanguage, context, managerLanguage.getAppName() + " 0.9.8 (79) · stable · 5323b74 · com.yefeng.majmax.hookprobe", mutableState), composerStartRestartGroup, 54), (Shape) null, 0L, 0L, 0L, 0L, 0.0f, (DialogProperties) null, composerStartRestartGroup, (i2 & 14) | 1769520, 0, 16284);
            if (AboutDialog$lambda$34(mutableState)) {
                composer2 = composerStartRestartGroup;
                composer2.startReplaceGroup(-551916569);
                Object objRememberedValue2 = composer2.rememberedValue();
                if (objRememberedValue2 == Composer.Companion.getEmpty()) {
                    objRememberedValue2 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$$ExternalSyntheticLambda1
                        public final Object invoke() {
                            return MainActivityKt.AboutDialog$lambda$37$lambda$36(mutableState);
                        }
                    };
                    composer2.updateRememberedValue(objRememberedValue2);
                }
                composer2.endReplaceGroup();
                SettingsScreenKt.ManagerLicensesDialog((Function0) objRememberedValue2, composer2, 6);
            } else {
                composer2 = composerStartRestartGroup;
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            composerStartRestartGroup.skipToGroupEnd();
            composer2 = composerStartRestartGroup;
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$$ExternalSyntheticLambda2
                public final Object invoke(Object obj, Object obj2) {
                    return MainActivityKt.AboutDialog$lambda$38(function0, i, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    private static final boolean AboutDialog$lambda$34(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void AboutDialog$lambda$35(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.MainActivityKt$AboutDialog$3, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivity.kt */
    @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
    static final class AnonymousClass3 implements Function2<Composer, Integer, Unit> {
        final /* synthetic */ Context $context;
        final /* synthetic */ ManagerLanguage $language;
        final /* synthetic */ MutableState<Boolean> $showLicense$delegate;
        final /* synthetic */ String $versionText;

        AnonymousClass3(ManagerLanguage managerLanguage, Context context, String str, MutableState<Boolean> mutableState) {
            this.$language = managerLanguage;
            this.$context = context;
            this.$versionText = str;
            this.$showLicense$delegate = mutableState;
        }

        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
            invoke((Composer) obj, ((Number) obj2).intValue());
            return Unit.INSTANCE;
        }

        public final void invoke(Composer composer, int i) {
            if ((i & 3) != 2 || !composer.getSkipping()) {
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(457682833, i, -1, "com.yefeng.majmax.hookprobe.manager.AboutDialog.<anonymous> (MainActivity.kt:372)");
                }
                Modifier modifierVerticalScroll$default = ScrollKt.verticalScroll$default(Modifier.Companion, ScrollKt.rememberScrollState(0, composer, 0, 1), false, (FlingBehavior) null, false, 14, (Object) null);
                Arrangement.Vertical vertical = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(12));
                final ManagerLanguage managerLanguage = this.$language;
                final Context context = this.$context;
                final String str = this.$versionText;
                final MutableState<Boolean> mutableState = this.$showLicense$delegate;
                ComposerKt.sourceInformationMarkerStart(composer, -483455358, "CC(Column)P(2,3,1)86@4330L61,87@4396L133:Column.kt#2w3rfo");
                MeasurePolicy measurePolicyColumnMeasurePolicy = ColumnKt.columnMeasurePolicy(vertical, Alignment.Companion.getStart(), composer, 6);
                ComposerKt.sourceInformationMarkerStart(composer, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composer, 0);
                CompositionLocalMap currentCompositionLocalMap = composer.getCurrentCompositionLocalMap();
                Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composer, modifierVerticalScroll$default);
                Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
                ComposerKt.sourceInformationMarkerStart(composer, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                if (!(composer.getApplier() instanceof Applier)) {
                    ComposablesKt.invalidApplier();
                }
                composer.startReusableNode();
                if (composer.getInserting()) {
                    composer.createNode(constructor);
                } else {
                    composer.useNode();
                }
                Composer composer2 = Updater.constructor-impl(composer);
                Updater.set-impl(composer2, measurePolicyColumnMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                Updater.set-impl(composer2, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                if (composer2.getInserting() || !Intrinsics.areEqual(composer2.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                    composer2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                    composer2.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                }
                Updater.set-impl(composer2, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
                ComposerKt.sourceInformationMarkerStart(composer, -384784025, "C88@4444L9:Column.kt#2w3rfo");
                ColumnScope columnScope = ColumnScopeInstance.INSTANCE;
                MainActivityKt.m3528InfoRowFNF3uiM(ManagerLanguageKt.tr(managerLanguage, "应用", "App", "アプリ"), managerLanguage.getAppName(), 0L, composer, 0, 4);
                MainActivityKt.m3528InfoRowFNF3uiM(ManagerLanguageKt.tr(managerLanguage, "版本", "Version", "バージョン"), "0.9.8 · 79", 0L, composer, 0, 4);
                MainActivityKt.m3528InfoRowFNF3uiM(ManagerLanguageKt.tr(managerLanguage, "发布通道", "Channel", "リリースチャンネル"), MainActivityKt.managerChannelLabel(BuildConfig.UPDATE_CHANNEL, managerLanguage), 0L, composer, 0, 4);
                MainActivityKt.m3528InfoRowFNF3uiM(ManagerLanguageKt.tr(managerLanguage, "构建提交", "Build commit", "ビルドコミット"), BuildConfig.BUILD_SHA, 0L, composer, 48, 4);
                MainActivityKt.m3528InfoRowFNF3uiM(ManagerLanguageKt.tr(managerLanguage, "包名", "Package", "パッケージ名"), BuildConfig.APPLICATION_ID, 0L, composer, 48, 4);
                MainActivityKt.m3528InfoRowFNF3uiM(ManagerLanguageKt.tr(managerLanguage, "开发者", "Developer", "開発者"), BuildConfig.UPDATE_OWNER, 0L, composer, 48, 4);
                composer.startReplaceGroup(-2102435563);
                boolean zChangedInstance = composer.changedInstance(context);
                Object objRememberedValue = composer.rememberedValue();
                if (zChangedInstance || objRememberedValue == Composer.Companion.getEmpty()) {
                    objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$AboutDialog$3$$ExternalSyntheticLambda0
                        public final Object invoke() {
                            return MainActivityKt.AnonymousClass3.invoke$lambda$6$lambda$1$lambda$0(context);
                        }
                    };
                    composer.updateRememberedValue(objRememberedValue);
                }
                composer.endReplaceGroup();
                ManagerLayoutKt.ManagerOutlinedButton((Function0) objRememberedValue, null, false, false, ComposableLambdaKt.rememberComposableLambda(-100046415, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$AboutDialog$3$1$2
                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                        invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(RowScope rowScope, Composer composer3, int i2) {
                        Intrinsics.checkNotNullParameter(rowScope, "$this$ManagerOutlinedButton");
                        if ((i2 & 17) == 16 && composer3.getSkipping()) {
                            composer3.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(-100046415, i2, -1, "com.yefeng.majmax.hookprobe.manager.AboutDialog.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:381)");
                        }
                        TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage, "项目地址 · GitHub", "Project on GitHub", "プロジェクト · GitHub"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer3, 0, 0, 131070);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composer, 54), composer, 24576, 14);
                composer.startReplaceGroup(-2102427801);
                boolean zChangedInstance2 = composer.changedInstance(context) | composer.changed(managerLanguage) | composer.changed(str);
                Object objRememberedValue2 = composer.rememberedValue();
                if (zChangedInstance2 || objRememberedValue2 == Composer.Companion.getEmpty()) {
                    objRememberedValue2 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$AboutDialog$3$$ExternalSyntheticLambda1
                        public final Object invoke() {
                            return MainActivityKt.AnonymousClass3.invoke$lambda$6$lambda$3$lambda$2(context, managerLanguage, str);
                        }
                    };
                    composer.updateRememberedValue(objRememberedValue2);
                }
                composer.endReplaceGroup();
                ManagerLayoutKt.ManagerOutlinedButton((Function0) objRememberedValue2, null, false, false, ComposableLambdaKt.rememberComposableLambda(2004885530, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$AboutDialog$3$1$4
                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                        invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(RowScope rowScope, Composer composer3, int i2) {
                        Intrinsics.checkNotNullParameter(rowScope, "$this$ManagerOutlinedButton");
                        if ((i2 & 17) == 16 && composer3.getSkipping()) {
                            composer3.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(2004885530, i2, -1, "com.yefeng.majmax.hookprobe.manager.AboutDialog.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:387)");
                        }
                        TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage, "复制版本信息", "Copy version info", "バージョン情報をコピー"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer3, 0, 0, 131070);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composer, 54), composer, 24576, 14);
                composer.startReplaceGroup(-2102415292);
                Object objRememberedValue3 = composer.rememberedValue();
                if (objRememberedValue3 == Composer.Companion.getEmpty()) {
                    objRememberedValue3 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$AboutDialog$3$$ExternalSyntheticLambda2
                        public final Object invoke() {
                            return MainActivityKt.AnonymousClass3.invoke$lambda$6$lambda$5$lambda$4(mutableState);
                        }
                    };
                    composer.updateRememberedValue(objRememberedValue3);
                }
                composer.endReplaceGroup();
                ManagerLayoutKt.ManagerOutlinedButton((Function0) objRememberedValue3, null, false, false, ComposableLambdaKt.rememberComposableLambda(1768267705, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$AboutDialog$3$1$6
                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                        invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(RowScope rowScope, Composer composer3, int i2) {
                        Intrinsics.checkNotNullParameter(rowScope, "$this$ManagerOutlinedButton");
                        if ((i2 & 17) == 16 && composer3.getSkipping()) {
                            composer3.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(1768267705, i2, -1, "com.yefeng.majmax.hookprobe.manager.AboutDialog.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:389)");
                        }
                        TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage, "开源许可", "Open-source licenses", "オープンソースライセンス"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer3, 0, 0, 131070);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composer, 54), composer, 24582, 14);
                ComposerKt.sourceInformationMarkerEnd(composer);
                composer.endNode();
                ComposerKt.sourceInformationMarkerEnd(composer);
                ComposerKt.sourceInformationMarkerEnd(composer);
                ComposerKt.sourceInformationMarkerEnd(composer);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                    return;
                }
                return;
            }
            composer.skipToGroupEnd();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invoke$lambda$6$lambda$1$lambda$0(Context context) {
            MainActivityKt.openUrl(context, "https://github.com/YeFeng233/lsp-majsoul-unlock");
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invoke$lambda$6$lambda$3$lambda$2(Context context, ManagerLanguage managerLanguage, String str) {
            Object systemService = context.getSystemService("clipboard");
            Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.content.ClipboardManager");
            ((ClipboardManager) systemService).setPrimaryClip(ClipData.newPlainText(ManagerLanguageKt.tr(managerLanguage, "版本信息", "Version info", "バージョン情報"), str));
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invoke$lambda$6$lambda$5$lambda$4(MutableState mutableState) {
            MainActivityKt.AboutDialog$lambda$35(mutableState, true);
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit AboutDialog$lambda$37$lambda$36(MutableState mutableState) {
        AboutDialog$lambda$35(mutableState, false);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void OverviewScreen(final PaddingValues paddingValues, final Function1<? super Destination, Unit> function1, Composer composer, final int i) {
        int i2;
        Composer composerStartRestartGroup = composer.startRestartGroup(1612899634);
        if ((i & 6) == 0) {
            i2 = (composerStartRestartGroup.changed(paddingValues) ? 4 : 2) | i;
        } else {
            i2 = i;
        }
        if ((i & 48) == 0) {
            i2 |= composerStartRestartGroup.changedInstance(function1) ? 32 : 16;
        }
        int i3 = i2;
        if ((i3 & 19) != 18 || !composerStartRestartGroup.getSkipping()) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1612899634, i3, -1, "com.yefeng.majmax.hookprobe.manager.OverviewScreen (MainActivity.kt:401)");
            }
            CompositionLocal localContext = AndroidCompositionLocals_androidKt.getLocalContext();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC:CompositionLocal.kt#9igjgp");
            Object objConsume = composerStartRestartGroup.consume(localContext);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            final Context context = (Context) objConsume;
            final ManagerLanguage managerLanguage = ManagerLanguageKt.managerLanguage();
            composerStartRestartGroup.startReplaceGroup(-220629909);
            Object objRememberedValue = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue == Composer.Companion.getEmpty()) {
                objRememberedValue = SnapshotIntStateKt.mutableIntStateOf(0);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
            }
            final MutableIntState mutableIntState = (MutableIntState) objRememberedValue;
            composerStartRestartGroup.endReplaceGroup();
            composerStartRestartGroup.startReplaceGroup(-220628208);
            Object objRememberedValue2 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue2 == Composer.Companion.getEmpty()) {
                objRememberedValue2 = SnapshotStateKt.mutableStateOf$default(new ModuleStatus(false, null, true), (SnapshotMutationPolicy) null, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue2);
            }
            final MutableState mutableState = (MutableState) objRememberedValue2;
            composerStartRestartGroup.endReplaceGroup();
            final List<MajsoulClient> listRememberLaunchableMajsoulClients = MajsoulLauncherKt.rememberLaunchableMajsoulClients(OverviewScreen$lambda$40(mutableIntState), composerStartRestartGroup, 0, 0);
            final State stateCollectAsStateWithLifecycle = FlowExtKt.collectAsStateWithLifecycle(AiStatus.INSTANCE.getState(), (LifecycleOwner) null, (Lifecycle.State) null, (CoroutineContext) null, composerStartRestartGroup, 0, 7);
            final State stateCollectAsStateWithLifecycle2 = FlowExtKt.collectAsStateWithLifecycle(AutoDiscardState.INSTANCE.getState(), (LifecycleOwner) null, (Lifecycle.State) null, (CoroutineContext) null, composerStartRestartGroup, 0, 7);
            Integer numValueOf = Integer.valueOf(OverviewScreen$lambda$40(mutableIntState));
            composerStartRestartGroup.startReplaceGroup(-220618557);
            boolean zChangedInstance = composerStartRestartGroup.changedInstance(context);
            MainActivityKt$OverviewScreen$1$1 mainActivityKt$OverviewScreen$1$1RememberedValue = composerStartRestartGroup.rememberedValue();
            if (zChangedInstance || mainActivityKt$OverviewScreen$1$1RememberedValue == Composer.Companion.getEmpty()) {
                mainActivityKt$OverviewScreen$1$1RememberedValue = new MainActivityKt$OverviewScreen$1$1(mutableState, context, null);
                composerStartRestartGroup.updateRememberedValue(mainActivityKt$OverviewScreen$1$1RememberedValue);
            }
            composerStartRestartGroup.endReplaceGroup();
            EffectsKt.LaunchedEffect(numValueOf, (Function2) mainActivityKt$OverviewScreen$1$1RememberedValue, composerStartRestartGroup, 0);
            composerStartRestartGroup.startReplaceGroup(-220609092);
            boolean zChanged = composerStartRestartGroup.changed(managerLanguage) | composerStartRestartGroup.changedInstance(listRememberLaunchableMajsoulClients) | ((i3 & 112) == 32) | composerStartRestartGroup.changed(stateCollectAsStateWithLifecycle) | composerStartRestartGroup.changed(stateCollectAsStateWithLifecycle2) | composerStartRestartGroup.changedInstance(context);
            Object objRememberedValue3 = composerStartRestartGroup.rememberedValue();
            if (zChanged || objRememberedValue3 == Composer.Companion.getEmpty()) {
                Function1 function2 = new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$$ExternalSyntheticLambda13
                    public final Object invoke(Object obj) {
                        return MainActivityKt.OverviewScreen$lambda$49$lambda$48(managerLanguage, listRememberLaunchableMajsoulClients, function1, mutableState, stateCollectAsStateWithLifecycle, stateCollectAsStateWithLifecycle2, context, mutableIntState, (LazyListScope) obj);
                    }
                };
                composerStartRestartGroup.updateRememberedValue(function2);
                objRememberedValue3 = function2;
            }
            composerStartRestartGroup.endReplaceGroup();
            ManagerLayoutKt.ManagerLazyPage(paddingValues, (Function1) objRememberedValue3, composerStartRestartGroup, i3 & 14);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            composerStartRestartGroup.skipToGroupEnd();
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$$ExternalSyntheticLambda14
                public final Object invoke(Object obj, Object obj2) {
                    return MainActivityKt.OverviewScreen$lambda$50(paddingValues, function1, i, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int OverviewScreen$lambda$40(MutableIntState mutableIntState) {
        return ((IntState) mutableIntState).getIntValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final ModuleStatus OverviewScreen$lambda$43(MutableState<ModuleStatus> mutableState) {
        return (ModuleStatus) ((State) mutableState).getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit OverviewScreen$lambda$49$lambda$48(final ManagerLanguage managerLanguage, final List list, final Function1 function1, final MutableState mutableState, final State state, final State state2, final Context context, final MutableIntState mutableIntState, LazyListScope lazyListScope) {
        Intrinsics.checkNotNullParameter(lazyListScope, "$this$ManagerLazyPage");
        ManagerLayoutKt.managerSection(lazyListScope, "heading", ComposableLambdaKt.composableLambdaInstance(-1086558472, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$OverviewScreen$2$1$1
            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                return Unit.INSTANCE;
            }

            public final void invoke(ColumnScope columnScope, Composer composer, int i) {
                Intrinsics.checkNotNullParameter(columnScope, "$this$managerSection");
                if ((i & 17) != 16 || !composer.getSkipping()) {
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(-1086558472, i, -1, "com.yefeng.majmax.hookprobe.manager.OverviewScreen.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:415)");
                    }
                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage, "概览", "Overview", "概要"), (Modifier) null, 0L, 0L, (FontStyle) null, FontWeight.INSTANCE.getSemiBold(), (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getHeadlineSmall(), composer, ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE, 0, 65502);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                        return;
                    }
                    return;
                }
                composer.skipToGroupEnd();
            }
        }));
        ManagerLayoutKt.managerSection(lazyListScope, "readiness", ComposableLambdaKt.composableLambdaInstance(-680836497, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$OverviewScreen$2$1$2
            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                return Unit.INSTANCE;
            }

            /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.MainActivityKt$OverviewScreen$2$1$2$1, reason: invalid class name */
            /* JADX INFO: compiled from: MainActivity.kt */
            @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
            static final class AnonymousClass1 implements Function3<ColumnScope, Composer, Integer, Unit> {
                final /* synthetic */ State<AiServiceStatus> $assistant$delegate;
                final /* synthetic */ State<AutoDiscardStatus> $automation$delegate;
                final /* synthetic */ List<MajsoulClient> $clients;
                final /* synthetic */ Context $context;
                final /* synthetic */ ManagerLanguage $language;
                final /* synthetic */ Function1<Destination, Unit> $onNavigate;
                final /* synthetic */ MutableIntState $refresh$delegate;
                final /* synthetic */ MutableState<ModuleStatus> $status$delegate;

                /* JADX WARN: Multi-variable type inference failed */
                AnonymousClass1(ManagerLanguage managerLanguage, List<? extends MajsoulClient> list, Function1<? super Destination, Unit> function1, MutableState<ModuleStatus> mutableState, State<AiServiceStatus> state, State<AutoDiscardStatus> state2, Context context, MutableIntState mutableIntState) {
                    this.$language = managerLanguage;
                    this.$clients = list;
                    this.$onNavigate = function1;
                    this.$status$delegate = mutableState;
                    this.$assistant$delegate = state;
                    this.$automation$delegate = state2;
                    this.$context = context;
                    this.$refresh$delegate = mutableIntState;
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                    invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                    return Unit.INSTANCE;
                }

                /* JADX WARN: Code duplicated, block: B:43:0x0198  */
                public final void invoke(ColumnScope columnScope, Composer composer, int i) {
                    String strJoinToString$default;
                    String strTr;
                    Intrinsics.checkNotNullParameter(columnScope, "$this$ManagerCard");
                    if ((i & 17) == 16 && composer.getSkipping()) {
                        composer.skipToGroupEnd();
                        return;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(-1429114962, i, -1, "com.yefeng.majmax.hookprobe.manager.OverviewScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:421)");
                    }
                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(this.$language, "就绪检查清单", "Readiness checklist", "準備チェックリスト"), (Modifier) null, 0L, 0L, (FontStyle) null, FontWeight.INSTANCE.getSemiBold(), (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getTitleMedium(), composer, ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE, 0, 65502);
                    composer.startReplaceGroup(2072357609);
                    List<MajsoulClient> list = this.$clients;
                    if (list == null) {
                        strJoinToString$default = ManagerLanguageKt.tr(this.$language, "正在检查客户端…", "Checking for clients…", "クライアントを確認中…");
                    } else if (list.isEmpty()) {
                        strJoinToString$default = ManagerLanguageKt.tr(this.$language, "未找到可启动的雀魂客户端", "No launchable Majsoul clients", "起動できる雀魂クライアントがありません");
                    } else {
                        List<MajsoulClient> list2 = this.$clients;
                        composer.startReplaceGroup(2072367356);
                        boolean zChanged = composer.changed(this.$language);
                        final ManagerLanguage managerLanguage = this.$language;
                        Object objRememberedValue = composer.rememberedValue();
                        if (zChanged || objRememberedValue == Composer.Companion.getEmpty()) {
                            objRememberedValue = 
                            /*  JADX ERROR: Method code generation error
                                jadx.core.utils.exceptions.CodegenException: Error generate insn: 0x00c5: CONSTRUCTOR (r3v6 'objRememberedValue' java.lang.Object) = (r2v8 'managerLanguage' com.yefeng.majmax.hookprobe.manager.ManagerLanguage A[DONT_INLINE]) A[MD:(com.yefeng.majmax.hookprobe.manager.ManagerLanguage):void (m)] (LINE:428) call: com.yefeng.majmax.hookprobe.manager.MainActivityKt$OverviewScreen$2$1$2$1$$ExternalSyntheticLambda0.<init>(com.yefeng.majmax.hookprobe.manager.ManagerLanguage):void type: CONSTRUCTOR in method: com.yefeng.majmax.hookprobe.manager.MainActivityKt$OverviewScreen$2$1$2.1.invoke(androidx.compose.foundation.layout.ColumnScope, androidx.compose.runtime.Composer, int):void, file: E:\xitongwenjianjitubiaoshipin\wendang\shipin\deepseek-harness\default-workspace\.recovery-tools\classes2.dex
                                	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:310)
                                	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:273)
                                	at jadx.core.codegen.RegionGen.makeSimpleBlock(RegionGen.java:94)
                                	at jadx.core.dex.nodes.IBlock.generate(IBlock.java:15)
                                	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                	at jadx.core.codegen.RegionGen.makeRegionIndent(RegionGen.java:83)
                                	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:126)
                                	at jadx.core.dex.regions.conditions.IfRegion.generate(IfRegion.java:90)
                                	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                	at jadx.core.codegen.RegionGen.makeRegionIndent(RegionGen.java:83)
                                	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:140)
                                	at jadx.core.codegen.RegionGen.connectElseIf(RegionGen.java:157)
                                	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:136)
                                	at jadx.core.dex.regions.conditions.IfRegion.generate(IfRegion.java:90)
                                	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                	at jadx.core.codegen.MethodGen.addRegionInsns(MethodGen.java:291)
                                	at jadx.core.codegen.MethodGen.addInstructions(MethodGen.java:270)
                                	at jadx.core.codegen.ClassGen.addMethodCode(ClassGen.java:420)
                                	at jadx.core.codegen.ClassGen.addMethod(ClassGen.java:345)
                                	at jadx.core.codegen.ClassGen.lambda$addInnerClsAndMethods$3(ClassGen.java:299)
                                	at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.accept(Unknown Source)
                                	at java.base/java.util.ArrayList.forEach(Unknown Source)
                                	at java.base/java.util.stream.SortedOps$RefSortingSink.end(Unknown Source)
                                	at java.base/java.util.stream.Sink$ChainedReference.end(Unknown Source)
                                Caused by: jadx.core.utils.exceptions.JadxRuntimeException: Expected class to be processed at this point, class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$OverviewScreen$2$1$2$1$$ExternalSyntheticLambda0, state: NOT_LOADED
                                	at jadx.core.dex.nodes.ClassNode.ensureProcessed(ClassNode.java:315)
                                	at jadx.core.codegen.InsnGen.inlineAnonymousConstructor(InsnGen.java:807)
                                	at jadx.core.codegen.InsnGen.makeConstructor(InsnGen.java:730)
                                	at jadx.core.codegen.InsnGen.makeInsnBody(InsnGen.java:418)
                                	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:303)
                                	... 33 more
                                */
                            /*
                                Method dump skipped, instruction units count: 749
                                To view this dump add '--comments-level debug' option
                            */
                            throw new UnsupportedOperationException("Method not decompiled: com.yefeng.majmax.hookprobe.manager.MainActivityKt$OverviewScreen$2$1$2.AnonymousClass1.invoke(androidx.compose.foundation.layout.ColumnScope, androidx.compose.runtime.Composer, int):void");
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final CharSequence invoke$lambda$1$lambda$0(ManagerLanguage managerLanguage, MajsoulClient majsoulClient) {
                            Intrinsics.checkNotNullParameter(majsoulClient, "it");
                            return majsoulClient.label(managerLanguage);
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final Unit invoke$lambda$3$lambda$2(Function1 function1) {
                            function1.invoke(Destination.Settings);
                            return Unit.INSTANCE;
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final Unit invoke$lambda$6$lambda$5(Function1 function1) {
                            function1.invoke(Destination.Logs);
                            return Unit.INSTANCE;
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final Unit invoke$lambda$8$lambda$7(Function1 function1) {
                            function1.invoke(Destination.Assistant);
                            return Unit.INSTANCE;
                        }

                        /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.MainActivityKt$OverviewScreen$2$1$2$1$6, reason: invalid class name */
                        /* JADX INFO: compiled from: MainActivity.kt */
                        @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
                        static final class AnonymousClass6 implements Function3<Modifier, Composer, Integer, Unit> {
                            final /* synthetic */ List<MajsoulClient> $clients;
                            final /* synthetic */ Context $context;

                            /* JADX WARN: Multi-variable type inference failed */
                            AnonymousClass6(List<? extends MajsoulClient> list, Context context) {
                                this.$clients = list;
                                this.$context = context;
                            }

                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                invoke((Modifier) obj, (Composer) obj2, ((Number) obj3).intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(Modifier modifier, Composer composer, int i) {
                                Intrinsics.checkNotNullParameter(modifier, "modifier");
                                if ((i & 6) == 0) {
                                    i |= composer.changed(modifier) ? 4 : 2;
                                }
                                if ((i & 19) == 18 && composer.getSkipping()) {
                                    composer.skipToGroupEnd();
                                    return;
                                }
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(-1278846552, i, -1, "com.yefeng.majmax.hookprobe.manager.OverviewScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:448)");
                                }
                                List<MajsoulClient> listEmptyList = this.$clients;
                                if (listEmptyList == null) {
                                    listEmptyList = CollectionsKt.emptyList();
                                }
                                List<MajsoulClient> list = listEmptyList;
                                composer.startReplaceGroup(-1689551697);
                                boolean zChangedInstance = composer.changedInstance(this.$context);
                                final Context context = this.$context;
                                Object objRememberedValue = composer.rememberedValue();
                                if (zChangedInstance || objRememberedValue == Composer.Companion.getEmpty()) {
                                    objRememberedValue = 
                                    /*  JADX ERROR: Method code generation error
                                        jadx.core.utils.exceptions.CodegenException: Error generate insn: 0x005a: CONSTRUCTOR (r2v1 'objRememberedValue' java.lang.Object) = (r8v1 'context' android.content.Context A[DONT_INLINE]) A[MD:(android.content.Context):void (m)] (LINE:449) call: com.yefeng.majmax.hookprobe.manager.MainActivityKt$OverviewScreen$2$1$2$1$6$$ExternalSyntheticLambda0.<init>(android.content.Context):void type: CONSTRUCTOR in method: com.yefeng.majmax.hookprobe.manager.MainActivityKt.OverviewScreen.2.1.2.1.6.invoke(androidx.compose.ui.Modifier, androidx.compose.runtime.Composer, int):void, file: E:\xitongwenjianjitubiaoshipin\wendang\shipin\deepseek-harness\default-workspace\.recovery-tools\classes2.dex
                                        	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:310)
                                        	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:273)
                                        	at jadx.core.codegen.RegionGen.makeSimpleBlock(RegionGen.java:94)
                                        	at jadx.core.dex.nodes.IBlock.generate(IBlock.java:15)
                                        	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                        	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                        	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                        	at jadx.core.codegen.RegionGen.makeRegionIndent(RegionGen.java:83)
                                        	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:126)
                                        	at jadx.core.dex.regions.conditions.IfRegion.generate(IfRegion.java:90)
                                        	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                        	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                        	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                        	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                        	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                        	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                        	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                        	at jadx.core.codegen.MethodGen.addRegionInsns(MethodGen.java:291)
                                        	at jadx.core.codegen.MethodGen.addInstructions(MethodGen.java:270)
                                        	at jadx.core.codegen.ClassGen.addMethodCode(ClassGen.java:420)
                                        	at jadx.core.codegen.ClassGen.addMethod(ClassGen.java:345)
                                        	at jadx.core.codegen.ClassGen.lambda$addInnerClsAndMethods$3(ClassGen.java:299)
                                        	at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.accept(Unknown Source)
                                        	at java.base/java.util.ArrayList.forEach(Unknown Source)
                                        	at java.base/java.util.stream.SortedOps$RefSortingSink.end(Unknown Source)
                                        	at java.base/java.util.stream.Sink$ChainedReference.end(Unknown Source)
                                        Caused by: jadx.core.utils.exceptions.JadxRuntimeException: Expected class to be processed at this point, class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$OverviewScreen$2$1$2$1$6$$ExternalSyntheticLambda0, state: NOT_LOADED
                                        	at jadx.core.dex.nodes.ClassNode.ensureProcessed(ClassNode.java:315)
                                        	at jadx.core.codegen.InsnGen.inlineAnonymousConstructor(InsnGen.java:807)
                                        	at jadx.core.codegen.InsnGen.makeConstructor(InsnGen.java:730)
                                        	at jadx.core.codegen.InsnGen.makeInsnBody(InsnGen.java:418)
                                        	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:303)
                                        	... 25 more
                                        */
                                    /*
                                        this = this;
                                        java.lang.String r0 = "modifier"
                                        kotlin.jvm.internal.Intrinsics.checkNotNullParameter(r9, r0)
                                        r0 = r11 & 6
                                        if (r0 != 0) goto L13
                                        boolean r0 = r10.changed(r9)
                                        if (r0 == 0) goto L11
                                        r0 = 4
                                        goto L12
                                    L11:
                                        r0 = 2
                                    L12:
                                        r11 = r11 | r0
                                    L13:
                                        r0 = r11 & 19
                                        r1 = 18
                                        if (r0 != r1) goto L24
                                        boolean r0 = r10.getSkipping()
                                        if (r0 != 0) goto L20
                                        goto L24
                                    L20:
                                        r10.skipToGroupEnd()
                                        goto L7c
                                    L24:
                                        boolean r0 = androidx.compose.runtime.ComposerKt.isTraceInProgress()
                                        if (r0 == 0) goto L33
                                        r0 = -1
                                        java.lang.String r1 = "com.yefeng.majmax.hookprobe.manager.OverviewScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:448)"
                                        r2 = -1278846552(0xffffffffb3c659a8, float:-9.236402E-8)
                                        androidx.compose.runtime.ComposerKt.traceEventStart(r2, r11, r0, r1)
                                    L33:
                                        java.util.List<com.yefeng.majmax.hookprobe.manager.MajsoulClient> r0 = r8.$clients
                                        if (r0 != 0) goto L3b
                                        java.util.List r0 = kotlin.collections.CollectionsKt.emptyList()
                                    L3b:
                                        r1 = r0
                                        r0 = -1689551697(0xffffffff9b4b7caf, float:-1.6832054E-22)
                                        r10.startReplaceGroup(r0)
                                        android.content.Context r0 = r8.$context
                                        boolean r0 = r10.changedInstance(r0)
                                        android.content.Context r8 = r8.$context
                                        java.lang.Object r2 = r10.rememberedValue()
                                        if (r0 != 0) goto L58
                                        androidx.compose.runtime.Composer$Companion r0 = androidx.compose.runtime.Composer.Companion
                                        java.lang.Object r0 = r0.getEmpty()
                                        if (r2 != r0) goto L60
                                    L58:
                                        com.yefeng.majmax.hookprobe.manager.MainActivityKt$OverviewScreen$2$1$2$1$6$$ExternalSyntheticLambda0 r2 = new com.yefeng.majmax.hookprobe.manager.MainActivityKt$OverviewScreen$2$1$2$1$6$$ExternalSyntheticLambda0
                                        r2.<init>(r8)
                                        r10.updateRememberedValue(r2)
                                    L60:
                                        r4 = r2
                                        kotlin.jvm.functions.Function0 r4 = (kotlin.jvm.functions.Function0) r4
                                        r10.endReplaceGroup()
                                        int r8 = r11 << 3
                                        r8 = r8 & 112(0x70, float:1.57E-43)
                                        r6 = r8 | 384(0x180, float:5.38E-43)
                                        r7 = 0
                                        r3 = 1
                                        r2 = r9
                                        r5 = r10
                                        com.yefeng.majmax.hookprobe.manager.MajsoulLauncherKt.MajsoulLaunchButton(r1, r2, r3, r4, r5, r6, r7)
                                        boolean r8 = androidx.compose.runtime.ComposerKt.isTraceInProgress()
                                        if (r8 == 0) goto L7c
                                        androidx.compose.runtime.ComposerKt.traceEventEnd()
                                    L7c:
                                        return
                                    */
                                    throw new UnsupportedOperationException("Method not decompiled: com.yefeng.majmax.hookprobe.manager.MainActivityKt$OverviewScreen$2$1$2.AnonymousClass1.AnonymousClass6.invoke(androidx.compose.ui.Modifier, androidx.compose.runtime.Composer, int):void");
                                }

                                /* JADX INFO: Access modifiers changed from: private */
                                public static final Unit invoke$lambda$1$lambda$0(Context context) {
                                    ManagerDiagnostics.append$default(ManagerDiagnostics.INSTANCE, context, "INFO", "ui", "启动目标游戏", null, 16, null);
                                    return Unit.INSTANCE;
                                }
                            }

                            /* JADX INFO: Access modifiers changed from: private */
                            public static final Unit invoke$lambda$10$lambda$9(Function1 function1) {
                                function1.invoke(Destination.Assistant);
                                return Unit.INSTANCE;
                            }

                            /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.MainActivityKt$OverviewScreen$2$1$2$1$7, reason: invalid class name */
                            /* JADX INFO: compiled from: MainActivity.kt */
                            @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
                            static final class AnonymousClass7 implements Function3<Modifier, Composer, Integer, Unit> {
                                final /* synthetic */ ManagerLanguage $language;
                                final /* synthetic */ MutableIntState $refresh$delegate;
                                final /* synthetic */ MutableState<ModuleStatus> $status$delegate;

                                AnonymousClass7(MutableState<ModuleStatus> mutableState, MutableIntState mutableIntState, ManagerLanguage managerLanguage) {
                                    this.$status$delegate = mutableState;
                                    this.$refresh$delegate = mutableIntState;
                                    this.$language = managerLanguage;
                                }

                                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                    invoke((Modifier) obj, (Composer) obj2, ((Number) obj3).intValue());
                                    return Unit.INSTANCE;
                                }

                                public final void invoke(Modifier modifier, Composer composer, int i) {
                                    int i2;
                                    Intrinsics.checkNotNullParameter(modifier, "modifier");
                                    if ((i & 6) == 0) {
                                        i2 = i | (composer.changed(modifier) ? 4 : 2);
                                    } else {
                                        i2 = i;
                                    }
                                    if ((i2 & 19) != 18 || !composer.getSkipping()) {
                                        if (ComposerKt.isTraceInProgress()) {
                                            ComposerKt.traceEventStart(-865940345, i2, -1, "com.yefeng.majmax.hookprobe.manager.OverviewScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:452)");
                                        }
                                        boolean z = !MainActivityKt.OverviewScreen$lambda$43(this.$status$delegate).getLoading();
                                        ButtonColors buttonColors = ButtonDefaults.INSTANCE.outlinedButtonColors-ro_MJ88(0L, MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getOnPrimaryContainer-0d7_KjU(), 0L, 0L, composer, ButtonDefaults.$stable << 12, 13);
                                        composer.startReplaceGroup(-1689536430);
                                        final MutableIntState mutableIntState = this.$refresh$delegate;
                                        Object objRememberedValue = composer.rememberedValue();
                                        if (objRememberedValue == Composer.Companion.getEmpty()) {
                                            objRememberedValue = 
                                            /*  JADX ERROR: Method code generation error
                                                jadx.core.utils.exceptions.CodegenException: Error generate insn: 0x0085: CONSTRUCTOR (r3v9 'objRememberedValue' java.lang.Object) = (r2v9 'mutableIntState' androidx.compose.runtime.MutableIntState A[DONT_INLINE]) A[MD:(androidx.compose.runtime.MutableIntState):void (m)] (LINE:456) call: com.yefeng.majmax.hookprobe.manager.MainActivityKt$OverviewScreen$2$1$2$1$7$$ExternalSyntheticLambda0.<init>(androidx.compose.runtime.MutableIntState):void type: CONSTRUCTOR in method: com.yefeng.majmax.hookprobe.manager.MainActivityKt.OverviewScreen.2.1.2.1.7.invoke(androidx.compose.ui.Modifier, androidx.compose.runtime.Composer, int):void, file: E:\xitongwenjianjitubiaoshipin\wendang\shipin\deepseek-harness\default-workspace\.recovery-tools\classes2.dex
                                                	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:310)
                                                	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:273)
                                                	at jadx.core.codegen.RegionGen.makeSimpleBlock(RegionGen.java:94)
                                                	at jadx.core.dex.nodes.IBlock.generate(IBlock.java:15)
                                                	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                                	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                                	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                                	at jadx.core.codegen.RegionGen.makeRegionIndent(RegionGen.java:83)
                                                	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:126)
                                                	at jadx.core.dex.regions.conditions.IfRegion.generate(IfRegion.java:90)
                                                	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                                	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                                	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                                	at jadx.core.codegen.RegionGen.makeRegionIndent(RegionGen.java:83)
                                                	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:126)
                                                	at jadx.core.dex.regions.conditions.IfRegion.generate(IfRegion.java:90)
                                                	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                                	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                                	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                                	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                                	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                                	at jadx.core.codegen.MethodGen.addRegionInsns(MethodGen.java:291)
                                                	at jadx.core.codegen.MethodGen.addInstructions(MethodGen.java:270)
                                                	at jadx.core.codegen.ClassGen.addMethodCode(ClassGen.java:420)
                                                	at jadx.core.codegen.ClassGen.addMethod(ClassGen.java:345)
                                                	at jadx.core.codegen.ClassGen.lambda$addInnerClsAndMethods$3(ClassGen.java:299)
                                                	at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.accept(Unknown Source)
                                                	at java.base/java.util.ArrayList.forEach(Unknown Source)
                                                	at java.base/java.util.stream.SortedOps$RefSortingSink.end(Unknown Source)
                                                	at java.base/java.util.stream.Sink$ChainedReference.end(Unknown Source)
                                                Caused by: jadx.core.utils.exceptions.JadxRuntimeException: Expected class to be processed at this point, class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$OverviewScreen$2$1$2$1$7$$ExternalSyntheticLambda0, state: NOT_LOADED
                                                	at jadx.core.dex.nodes.ClassNode.ensureProcessed(ClassNode.java:315)
                                                	at jadx.core.codegen.InsnGen.inlineAnonymousConstructor(InsnGen.java:807)
                                                	at jadx.core.codegen.InsnGen.makeConstructor(InsnGen.java:730)
                                                	at jadx.core.codegen.InsnGen.makeInsnBody(InsnGen.java:418)
                                                	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:303)
                                                	... 29 more
                                                */
                                            /*
                                                this = this;
                                                r0 = r18
                                                r1 = r19
                                                r14 = r20
                                                java.lang.String r2 = "modifier"
                                                kotlin.jvm.internal.Intrinsics.checkNotNullParameter(r1, r2)
                                                r2 = r21 & 6
                                                if (r2 != 0) goto L1c
                                                boolean r2 = r14.changed(r1)
                                                if (r2 == 0) goto L17
                                                r2 = 4
                                                goto L18
                                            L17:
                                                r2 = 2
                                            L18:
                                                r2 = r21 | r2
                                                r15 = r2
                                                goto L1e
                                            L1c:
                                                r15 = r21
                                            L1e:
                                                r2 = r15 & 19
                                                r3 = 18
                                                if (r2 != r3) goto L30
                                                boolean r2 = r20.getSkipping()
                                                if (r2 != 0) goto L2b
                                                goto L30
                                            L2b:
                                                r20.skipToGroupEnd()
                                                goto Lc7
                                            L30:
                                                boolean r2 = androidx.compose.runtime.ComposerKt.isTraceInProgress()
                                                if (r2 == 0) goto L3f
                                                r2 = -1
                                                java.lang.String r3 = "com.yefeng.majmax.hookprobe.manager.OverviewScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:452)"
                                                r4 = -865940345(0xffffffffcc62cc87, float:-5.945398E7)
                                                androidx.compose.runtime.ComposerKt.traceEventStart(r4, r15, r2, r3)
                                            L3f:
                                                androidx.compose.runtime.MutableState<com.yefeng.majmax.hookprobe.manager.ModuleStatus> r2 = r0.$status$delegate
                                                com.yefeng.majmax.hookprobe.manager.ModuleStatus r2 = com.yefeng.majmax.hookprobe.manager.MainActivityKt.access$OverviewScreen$lambda$43(r2)
                                                boolean r2 = r2.getLoading()
                                                r13 = 1
                                                r16 = r2 ^ 1
                                                androidx.compose.material3.ButtonDefaults r2 = androidx.compose.material3.ButtonDefaults.INSTANCE
                                                androidx.compose.material3.MaterialTheme r3 = androidx.compose.material3.MaterialTheme.INSTANCE
                                                int r4 = androidx.compose.material3.MaterialTheme.$stable
                                                androidx.compose.material3.ColorScheme r3 = r3.getColorScheme(r14, r4)
                                                long r5 = r3.getOnPrimaryContainer-0d7_KjU()
                                                int r3 = androidx.compose.material3.ButtonDefaults.$stable
                                                int r12 = r3 << 12
                                                r17 = 13
                                                r3 = 0
                                                r7 = 0
                                                r9 = 0
                                                r11 = r20
                                                r1 = r13
                                                r13 = r17
                                                androidx.compose.material3.ButtonColors r4 = r2.outlinedButtonColors-ro_MJ88(r3, r5, r7, r9, r11, r12, r13)
                                                r2 = -1689536430(0xffffffff9b4bb852, float:-1.6851324E-22)
                                                r14.startReplaceGroup(r2)
                                                androidx.compose.runtime.MutableIntState r2 = r0.$refresh$delegate
                                                java.lang.Object r3 = r20.rememberedValue()
                                                androidx.compose.runtime.Composer$Companion r5 = androidx.compose.runtime.Composer.Companion
                                                java.lang.Object r5 = r5.getEmpty()
                                                if (r3 != r5) goto L8b
                                                com.yefeng.majmax.hookprobe.manager.MainActivityKt$OverviewScreen$2$1$2$1$7$$ExternalSyntheticLambda0 r3 = new com.yefeng.majmax.hookprobe.manager.MainActivityKt$OverviewScreen$2$1$2$1$7$$ExternalSyntheticLambda0
                                                r3.<init>(r2)
                                                r14.updateRememberedValue(r3)
                                            L8b:
                                                r2 = r3
                                                kotlin.jvm.functions.Function0 r2 = (kotlin.jvm.functions.Function0) r2
                                                r20.endReplaceGroup()
                                                com.yefeng.majmax.hookprobe.manager.MainActivityKt$OverviewScreen$2$1$2$1$7$2 r3 = new com.yefeng.majmax.hookprobe.manager.MainActivityKt$OverviewScreen$2$1$2$1$7$2
                                                com.yefeng.majmax.hookprobe.manager.ManagerLanguage r0 = r0.$language
                                                r3.<init>()
                                                r0 = 54
                                                r5 = 842556245(0x32386355, float:1.0732795E-8)
                                                androidx.compose.runtime.internal.ComposableLambda r0 = androidx.compose.runtime.internal.ComposableLambdaKt.rememberComposableLambda(r5, r1, r3, r14, r0)
                                                r9 = r0
                                                kotlin.jvm.functions.Function3 r9 = (kotlin.jvm.functions.Function3) r9
                                                int r0 = r15 << 3
                                                r0 = r0 & 112(0x70, float:1.57E-43)
                                                r1 = 805306374(0x30000006, float:4.656616E-10)
                                                r11 = r0 | r1
                                                r12 = 488(0x1e8, float:6.84E-43)
                                                r3 = 0
                                                r5 = 0
                                                r6 = 0
                                                r7 = 0
                                                r8 = 0
                                                r0 = r2
                                                r1 = r19
                                                r2 = r16
                                                r10 = r20
                                                androidx.compose.material3.ButtonKt.OutlinedButton(r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12)
                                                boolean r0 = androidx.compose.runtime.ComposerKt.isTraceInProgress()
                                                if (r0 == 0) goto Lc7
                                                androidx.compose.runtime.ComposerKt.traceEventEnd()
                                            Lc7:
                                                return
                                            */
                                            throw new UnsupportedOperationException("Method not decompiled: com.yefeng.majmax.hookprobe.manager.MainActivityKt$OverviewScreen$2$1$2.AnonymousClass1.AnonymousClass7.invoke(androidx.compose.ui.Modifier, androidx.compose.runtime.Composer, int):void");
                                        }

                                        /* JADX INFO: Access modifiers changed from: private */
                                        public static final Unit invoke$lambda$1$lambda$0(MutableIntState mutableIntState) {
                                            mutableIntState.setIntValue(MainActivityKt.OverviewScreen$lambda$40(mutableIntState) + 1);
                                            return Unit.INSTANCE;
                                        }
                                    }
                                }

                                public final void invoke(ColumnScope columnScope, Composer composer, int i) {
                                    Intrinsics.checkNotNullParameter(columnScope, "$this$managerSection");
                                    if ((i & 17) == 16 && composer.getSkipping()) {
                                        composer.skipToGroupEnd();
                                        return;
                                    }
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventStart(-680836497, i, -1, "com.yefeng.majmax.hookprobe.manager.OverviewScreen.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:419)");
                                    }
                                    ManagerLayoutKt.ManagerCard(null, CardDefaults.INSTANCE.cardColors-ro_MJ88(MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getPrimaryContainer-0d7_KjU(), MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getOnPrimaryContainer-0d7_KjU(), 0L, 0L, composer, CardDefaults.$stable << 12, 12), null, ComposableLambdaKt.rememberComposableLambda(-1429114962, true, new AnonymousClass1(managerLanguage, list, function1, mutableState, state, state2, context, mutableIntState), composer, 54), composer, 3072, 5);
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventEnd();
                                    }
                                }
                            }));
                            ManagerLayoutKt.managerSection(lazyListScope, "installation", ComposableLambdaKt.composableLambdaInstance(-417139472, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$OverviewScreen$2$1$3
                                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                    invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                    return Unit.INSTANCE;
                                }

                                public final void invoke(ColumnScope columnScope, Composer composer, int i) {
                                    Intrinsics.checkNotNullParameter(columnScope, "$this$managerSection");
                                    if ((i & 17) != 16 || !composer.getSkipping()) {
                                        if (ComposerKt.isTraceInProgress()) {
                                            ComposerKt.traceEventStart(-417139472, i, -1, "com.yefeng.majmax.hookprobe.manager.OverviewScreen.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:464)");
                                        }
                                        final ManagerLanguage managerLanguage2 = managerLanguage;
                                        ManagerLayoutKt.ManagerCard(null, null, null, ComposableLambdaKt.rememberComposableLambda(-1165417937, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$OverviewScreen$2$1$3.1
                                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                                invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                                return Unit.INSTANCE;
                                            }

                                            public final void invoke(ColumnScope columnScope2, Composer composer2, int i2) {
                                                Intrinsics.checkNotNullParameter(columnScope2, "$this$ManagerCard");
                                                if ((i2 & 17) != 16 || !composer2.getSkipping()) {
                                                    if (ComposerKt.isTraceInProgress()) {
                                                        ComposerKt.traceEventStart(-1165417937, i2, -1, "com.yefeng.majmax.hookprobe.manager.OverviewScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:465)");
                                                    }
                                                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage2, "当前安装", "Installed now", "現在のインストール"), (Modifier) null, 0L, 0L, (FontStyle) null, FontWeight.INSTANCE.getSemiBold(), (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer2, MaterialTheme.$stable).getTitleMedium(), composer2, ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE, 0, 65502);
                                                    Modifier modifierFillMaxWidth$default = SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null);
                                                    Arrangement.Horizontal horizontal = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(16));
                                                    ManagerLanguage managerLanguage3 = managerLanguage2;
                                                    ComposerKt.sourceInformationMarkerStart(composer2, 693286680, "CC(Row)P(2,1,3)99@5018L58,100@5081L130:Row.kt#2w3rfo");
                                                    MeasurePolicy measurePolicyRowMeasurePolicy = RowKt.rowMeasurePolicy(horizontal, Alignment.Companion.getTop(), composer2, 6);
                                                    ComposerKt.sourceInformationMarkerStart(composer2, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                                                    int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composer2, 0);
                                                    CompositionLocalMap currentCompositionLocalMap = composer2.getCurrentCompositionLocalMap();
                                                    Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composer2, modifierFillMaxWidth$default);
                                                    Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
                                                    ComposerKt.sourceInformationMarkerStart(composer2, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                                                    if (!(composer2.getApplier() instanceof Applier)) {
                                                        ComposablesKt.invalidApplier();
                                                    }
                                                    composer2.startReusableNode();
                                                    if (composer2.getInserting()) {
                                                        composer2.createNode(constructor);
                                                    } else {
                                                        composer2.useNode();
                                                    }
                                                    Composer composer3 = Updater.constructor-impl(composer2);
                                                    Updater.set-impl(composer3, measurePolicyRowMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                                                    Updater.set-impl(composer3, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                                                    Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                                                    if (composer3.getInserting() || !Intrinsics.areEqual(composer3.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                                                        composer3.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                                                        composer3.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                                                    }
                                                    Updater.set-impl(composer3, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
                                                    ComposerKt.sourceInformationMarkerStart(composer2, -407840262, "C101@5126L9:Row.kt#2w3rfo");
                                                    RowScope rowScope = RowScopeInstance.INSTANCE;
                                                    Modifier modifierWeight$default = RowScope.weight$default(rowScope, Modifier.Companion, 1.0f, false, 2, (Object) null);
                                                    ComposerKt.sourceInformationMarkerStart(composer2, 733328855, "CC(Box)P(2,1,3)72@3384L130:Box.kt#2w3rfo");
                                                    MeasurePolicy measurePolicyMaybeCachedBoxMeasurePolicy = BoxKt.maybeCachedBoxMeasurePolicy(Alignment.Companion.getTopStart(), false);
                                                    ComposerKt.sourceInformationMarkerStart(composer2, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                                                    int currentCompositeKeyHash2 = ComposablesKt.getCurrentCompositeKeyHash(composer2, 0);
                                                    CompositionLocalMap currentCompositionLocalMap2 = composer2.getCurrentCompositionLocalMap();
                                                    Modifier modifierMaterializeModifier2 = ComposedModifierKt.materializeModifier(composer2, modifierWeight$default);
                                                    Function0<ComposeUiNode> constructor2 = ComposeUiNode.INSTANCE.getConstructor();
                                                    ComposerKt.sourceInformationMarkerStart(composer2, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                                                    if (!(composer2.getApplier() instanceof Applier)) {
                                                        ComposablesKt.invalidApplier();
                                                    }
                                                    composer2.startReusableNode();
                                                    if (composer2.getInserting()) {
                                                        composer2.createNode(constructor2);
                                                    } else {
                                                        composer2.useNode();
                                                    }
                                                    Composer composer4 = Updater.constructor-impl(composer2);
                                                    Updater.set-impl(composer4, measurePolicyMaybeCachedBoxMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                                                    Updater.set-impl(composer4, currentCompositionLocalMap2, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                                                    Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash2 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                                                    if (composer4.getInserting() || !Intrinsics.areEqual(composer4.rememberedValue(), Integer.valueOf(currentCompositeKeyHash2))) {
                                                        composer4.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                                                        composer4.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
                                                    }
                                                    Updater.set-impl(composer4, modifierMaterializeModifier2, ComposeUiNode.INSTANCE.getSetModifier());
                                                    ComposerKt.sourceInformationMarkerStart(composer2, -2146769399, "C73@3429L9:Box.kt#2w3rfo");
                                                    BoxScope boxScope = BoxScopeInstance.INSTANCE;
                                                    MainActivityKt.m3528InfoRowFNF3uiM(ManagerLanguageKt.tr(managerLanguage3, "模块版本", "Module version", "モジュールのバージョン"), "0.9.8 (79)", 0L, composer2, 0, 4);
                                                    ComposerKt.sourceInformationMarkerEnd(composer2);
                                                    composer2.endNode();
                                                    ComposerKt.sourceInformationMarkerEnd(composer2);
                                                    ComposerKt.sourceInformationMarkerEnd(composer2);
                                                    ComposerKt.sourceInformationMarkerEnd(composer2);
                                                    Modifier modifierWeight$default2 = RowScope.weight$default(rowScope, Modifier.Companion, 1.0f, false, 2, (Object) null);
                                                    ComposerKt.sourceInformationMarkerStart(composer2, 733328855, "CC(Box)P(2,1,3)72@3384L130:Box.kt#2w3rfo");
                                                    MeasurePolicy measurePolicyMaybeCachedBoxMeasurePolicy2 = BoxKt.maybeCachedBoxMeasurePolicy(Alignment.Companion.getTopStart(), false);
                                                    ComposerKt.sourceInformationMarkerStart(composer2, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                                                    int currentCompositeKeyHash3 = ComposablesKt.getCurrentCompositeKeyHash(composer2, 0);
                                                    CompositionLocalMap currentCompositionLocalMap3 = composer2.getCurrentCompositionLocalMap();
                                                    Modifier modifierMaterializeModifier3 = ComposedModifierKt.materializeModifier(composer2, modifierWeight$default2);
                                                    Function0<ComposeUiNode> constructor3 = ComposeUiNode.INSTANCE.getConstructor();
                                                    ComposerKt.sourceInformationMarkerStart(composer2, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                                                    if (!(composer2.getApplier() instanceof Applier)) {
                                                        ComposablesKt.invalidApplier();
                                                    }
                                                    composer2.startReusableNode();
                                                    if (composer2.getInserting()) {
                                                        composer2.createNode(constructor3);
                                                    } else {
                                                        composer2.useNode();
                                                    }
                                                    Composer composer5 = Updater.constructor-impl(composer2);
                                                    Updater.set-impl(composer5, measurePolicyMaybeCachedBoxMeasurePolicy2, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                                                    Updater.set-impl(composer5, currentCompositionLocalMap3, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                                                    Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash3 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                                                    if (composer5.getInserting() || !Intrinsics.areEqual(composer5.rememberedValue(), Integer.valueOf(currentCompositeKeyHash3))) {
                                                        composer5.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash3));
                                                        composer5.apply(Integer.valueOf(currentCompositeKeyHash3), setCompositeKeyHash3);
                                                    }
                                                    Updater.set-impl(composer5, modifierMaterializeModifier3, ComposeUiNode.INSTANCE.getSetModifier());
                                                    ComposerKt.sourceInformationMarkerStart(composer2, -2146769399, "C73@3429L9:Box.kt#2w3rfo");
                                                    BoxScope boxScope2 = BoxScopeInstance.INSTANCE;
                                                    MainActivityKt.m3528InfoRowFNF3uiM(ManagerLanguageKt.tr(managerLanguage3, "发布通道", "Channel", "リリースチャンネル"), MainActivityKt.managerChannelLabel(BuildConfig.UPDATE_CHANNEL, managerLanguage3), 0L, composer2, 0, 4);
                                                    ComposerKt.sourceInformationMarkerEnd(composer2);
                                                    composer2.endNode();
                                                    ComposerKt.sourceInformationMarkerEnd(composer2);
                                                    ComposerKt.sourceInformationMarkerEnd(composer2);
                                                    ComposerKt.sourceInformationMarkerEnd(composer2);
                                                    ComposerKt.sourceInformationMarkerEnd(composer2);
                                                    composer2.endNode();
                                                    ComposerKt.sourceInformationMarkerEnd(composer2);
                                                    ComposerKt.sourceInformationMarkerEnd(composer2);
                                                    ComposerKt.sourceInformationMarkerEnd(composer2);
                                                    if (ComposerKt.isTraceInProgress()) {
                                                        ComposerKt.traceEventEnd();
                                                        return;
                                                    }
                                                    return;
                                                }
                                                composer2.skipToGroupEnd();
                                            }
                                        }, composer, 54), composer, 3072, 7);
                                        if (ComposerKt.isTraceInProgress()) {
                                            ComposerKt.traceEventEnd();
                                            return;
                                        }
                                        return;
                                    }
                                    composer.skipToGroupEnd();
                                }
                            }));
                            ManagerLayoutKt.managerSection(lazyListScope, "game-settings", ComposableLambdaKt.composableLambdaInstance(-153442447, true, new MainActivityKt$OverviewScreen$2$1$4(function1, managerLanguage)));
                            return Unit.INSTANCE;
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final void ReadinessRow(final boolean z, final String str, final String str2, final Function0<Unit> function0, Composer composer, final int i) {
                            int i2;
                            Composer composerStartRestartGroup = composer.startRestartGroup(1880250993);
                            if ((i & 6) == 0) {
                                i2 = (composerStartRestartGroup.changed(z) ? 4 : 2) | i;
                            } else {
                                i2 = i;
                            }
                            if ((i & 48) == 0) {
                                i2 |= composerStartRestartGroup.changed(str) ? 32 : 16;
                            }
                            if ((i & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                                i2 |= composerStartRestartGroup.changed(str2) ? 256 : 128;
                            }
                            if ((i & 3072) == 0) {
                                i2 |= composerStartRestartGroup.changedInstance(function0) ? 2048 : 1024;
                            }
                            if ((i2 & 1171) == 1170 && composerStartRestartGroup.getSkipping()) {
                                composerStartRestartGroup.skipToGroupEnd();
                            } else {
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(1880250993, i2, -1, "com.yefeng.majmax.hookprobe.manager.ReadinessRow (MainActivity.kt:490)");
                                }
                                Modifier modifier = PaddingKt.padding-VpY3zN4$default(ClickableKt.clickable-XHw0xAI$default(SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(64), 0.0f, 2, (Object) null), false, (String) null, (Role) null, function0, 7, (Object) null), 0.0f, Dp.m2987constructorimpl(8), 1, (Object) null);
                                Alignment.Vertical centerVertically = Alignment.Companion.getCenterVertically();
                                Arrangement.Horizontal horizontal = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(12));
                                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 693286680, "CC(Row)P(2,1,3)99@5018L58,100@5081L130:Row.kt#2w3rfo");
                                MeasurePolicy measurePolicyRowMeasurePolicy = RowKt.rowMeasurePolicy(horizontal, centerVertically, composerStartRestartGroup, 54);
                                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                                int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
                                CompositionLocalMap currentCompositionLocalMap = composerStartRestartGroup.getCurrentCompositionLocalMap();
                                Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifier);
                                Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
                                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                                if (!(composerStartRestartGroup.getApplier() instanceof Applier)) {
                                    ComposablesKt.invalidApplier();
                                }
                                composerStartRestartGroup.startReusableNode();
                                if (composerStartRestartGroup.getInserting()) {
                                    composerStartRestartGroup.createNode(constructor);
                                } else {
                                    composerStartRestartGroup.useNode();
                                }
                                Composer composer2 = Updater.constructor-impl(composerStartRestartGroup);
                                Updater.set-impl(composer2, measurePolicyRowMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                                Updater.set-impl(composer2, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                                Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                                if (composer2.getInserting() || !Intrinsics.areEqual(composer2.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                                    composer2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                                    composer2.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                                }
                                Updater.set-impl(composer2, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
                                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -407840262, "C101@5126L9:Row.kt#2w3rfo");
                                RowScope rowScope = RowScopeInstance.INSTANCE;
                                Icons.Filled filled = Icons.INSTANCE.getDefault();
                                IconKt.Icon-ww6aTOc(z ? CheckCircleKt.getCheckCircle(filled) : RadioButtonUncheckedKt.getRadioButtonUnchecked(filled), (String) null, (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOnPrimaryContainer-0d7_KjU(), composerStartRestartGroup, 48, 4);
                                Modifier modifierWeight$default = RowScope.weight$default(rowScope, Modifier.Companion, 1.0f, false, 2, (Object) null);
                                Arrangement.Vertical vertical = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(4));
                                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -483455358, "CC(Column)P(2,3,1)86@4330L61,87@4396L133:Column.kt#2w3rfo");
                                MeasurePolicy measurePolicyColumnMeasurePolicy = ColumnKt.columnMeasurePolicy(vertical, Alignment.Companion.getStart(), composerStartRestartGroup, 6);
                                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                                int currentCompositeKeyHash2 = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
                                CompositionLocalMap currentCompositionLocalMap2 = composerStartRestartGroup.getCurrentCompositionLocalMap();
                                Modifier modifierMaterializeModifier2 = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifierWeight$default);
                                Function0<ComposeUiNode> constructor2 = ComposeUiNode.INSTANCE.getConstructor();
                                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                                if (!(composerStartRestartGroup.getApplier() instanceof Applier)) {
                                    ComposablesKt.invalidApplier();
                                }
                                composerStartRestartGroup.startReusableNode();
                                if (composerStartRestartGroup.getInserting()) {
                                    composerStartRestartGroup.createNode(constructor2);
                                } else {
                                    composerStartRestartGroup.useNode();
                                }
                                Composer composer3 = Updater.constructor-impl(composerStartRestartGroup);
                                Updater.set-impl(composer3, measurePolicyColumnMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                                Updater.set-impl(composer3, currentCompositionLocalMap2, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                                Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash2 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                                if (composer3.getInserting() || !Intrinsics.areEqual(composer3.rememberedValue(), Integer.valueOf(currentCompositeKeyHash2))) {
                                    composer3.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                                    composer3.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
                                }
                                Updater.set-impl(composer3, modifierMaterializeModifier2, ComposeUiNode.INSTANCE.getSetModifier());
                                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -384784025, "C88@4444L9:Column.kt#2w3rfo");
                                ColumnScope columnScope = ColumnScopeInstance.INSTANCE;
                                TextKt.Text--4IGK_g(str, (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composerStartRestartGroup, MaterialTheme.$stable).getBodyLarge(), composerStartRestartGroup, (i2 >> 3) & 14, 0, 65534);
                                TextKt.Text--4IGK_g(str2, (Modifier) null, Color.m375copywmQWz5c$default(MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOnPrimaryContainer-0d7_KjU(), 0.85f, 0.0f, 0.0f, 0.0f, 14, null), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composerStartRestartGroup, MaterialTheme.$stable).getBodySmall(), composerStartRestartGroup, (i2 >> 6) & 14, 0, 65530);
                                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                                composerStartRestartGroup.endNode();
                                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                                IconKt.Icon-ww6aTOc(KeyboardArrowRightKt.getKeyboardArrowRight(Icons.AutoMirrored.Filled.INSTANCE), (String) null, (Modifier) null, 0L, composerStartRestartGroup, 48, 12);
                                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                                composerStartRestartGroup.endNode();
                                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            }
                            ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                            if (scopeUpdateScopeEndRestartGroup != null) {
                                scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$$ExternalSyntheticLambda12
                                    public final Object invoke(Object obj, Object obj2) {
                                        return MainActivityKt.ReadinessRow$lambda$53(z, str, str2, function0, i, (Composer) obj, ((Integer) obj2).intValue());
                                    }
                                });
                            }
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final void LogsScreen(final PaddingValues paddingValues, final CoroutineScope coroutineScope, Composer composer, final int i) {
                            SnapshotMutationPolicy snapshotMutationPolicy;
                            SnapshotMutationPolicy snapshotMutationPolicy2;
                            Composer composer2;
                            String str;
                            final MutableState mutableState;
                            final MutableState mutableState2;
                            final MutableState mutableState3;
                            Composer composerStartRestartGroup = composer.startRestartGroup(-1375085605);
                            int i2 = (i & 6) == 0 ? (composerStartRestartGroup.changed(paddingValues) ? 4 : 2) | i : i;
                            if ((i & 48) == 0) {
                                i2 |= composerStartRestartGroup.changedInstance(coroutineScope) ? 32 : 16;
                            }
                            int i3 = i2;
                            if ((i3 & 19) != 18 || !composerStartRestartGroup.getSkipping()) {
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(-1375085605, i3, -1, "com.yefeng.majmax.hookprobe.manager.LogsScreen (MainActivity.kt:506)");
                                }
                                CompositionLocal localContext = AndroidCompositionLocals_androidKt.getLocalContext();
                                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC:CompositionLocal.kt#9igjgp");
                                Object objConsume = composerStartRestartGroup.consume(localContext);
                                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                                Context context = (Context) objConsume;
                                final ManagerLanguage managerLanguage = ManagerLanguageKt.managerLanguage();
                                Object[] objArr = new Object[0];
                                composerStartRestartGroup.startReplaceGroup(1150901592);
                                Object objRememberedValue = composerStartRestartGroup.rememberedValue();
                                if (objRememberedValue == Composer.Companion.getEmpty()) {
                                    objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$$ExternalSyntheticLambda0
                                        public final Object invoke() {
                                            return MainActivityKt.LogsScreen$lambda$55$lambda$54();
                                        }
                                    };
                                    composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                                }
                                composerStartRestartGroup.endReplaceGroup();
                                MutableIntState mutableIntState = (MutableIntState) RememberSaveableKt.rememberSaveable(objArr, (Saver) null, (String) null, (Function0) objRememberedValue, composerStartRestartGroup, 3072, 6);
                                composerStartRestartGroup.startReplaceGroup(1150903104);
                                Object objRememberedValue2 = composerStartRestartGroup.rememberedValue();
                                if (objRememberedValue2 == Composer.Companion.getEmpty()) {
                                    objRememberedValue2 = SnapshotStateKt.mutableStateOf$default(CollectionsKt.emptyList(), (SnapshotMutationPolicy) null, 2, (Object) null);
                                    composerStartRestartGroup.updateRememberedValue(objRememberedValue2);
                                }
                                MutableState mutableState4 = (MutableState) objRememberedValue2;
                                composerStartRestartGroup.endReplaceGroup();
                                composerStartRestartGroup.startReplaceGroup(1150906016);
                                Object objRememberedValue3 = composerStartRestartGroup.rememberedValue();
                                if (objRememberedValue3 == Composer.Companion.getEmpty()) {
                                    objRememberedValue3 = SnapshotStateKt.mutableStateOf$default(CollectionsKt.emptyList(), (SnapshotMutationPolicy) null, 2, (Object) null);
                                    composerStartRestartGroup.updateRememberedValue(objRememberedValue3);
                                }
                                MutableState mutableState5 = (MutableState) objRememberedValue3;
                                composerStartRestartGroup.endReplaceGroup();
                                composerStartRestartGroup.startReplaceGroup(1150908673);
                                Object objRememberedValue4 = composerStartRestartGroup.rememberedValue();
                                if (objRememberedValue4 == Composer.Companion.getEmpty()) {
                                    objRememberedValue4 = SnapshotStateKt.mutableStateOf$default(true, (SnapshotMutationPolicy) null, 2, (Object) null);
                                    composerStartRestartGroup.updateRememberedValue(objRememberedValue4);
                                }
                                MutableState mutableState6 = (MutableState) objRememberedValue4;
                                composerStartRestartGroup.endReplaceGroup();
                                composerStartRestartGroup.startReplaceGroup(1150910593);
                                Object objRememberedValue5 = composerStartRestartGroup.rememberedValue();
                                if (objRememberedValue5 == Composer.Companion.getEmpty()) {
                                    objRememberedValue5 = SnapshotIntStateKt.mutableIntStateOf(0);
                                    composerStartRestartGroup.updateRememberedValue(objRememberedValue5);
                                }
                                MutableIntState mutableIntState2 = (MutableIntState) objRememberedValue5;
                                composerStartRestartGroup.endReplaceGroup();
                                Integer numValueOf = Integer.valueOf(LogsScreen$lambda$68(mutableIntState2));
                                composerStartRestartGroup.startReplaceGroup(1150913102);
                                boolean zChangedInstance = composerStartRestartGroup.changedInstance(context);
                                MainActivityKt$LogsScreen$1$1 mainActivityKt$LogsScreen$1$1RememberedValue = composerStartRestartGroup.rememberedValue();
                                if (zChangedInstance || mainActivityKt$LogsScreen$1$1RememberedValue == Composer.Companion.getEmpty()) {
                                    mainActivityKt$LogsScreen$1$1RememberedValue = new MainActivityKt$LogsScreen$1$1(mutableState6, context, mutableState4, mutableState5, null);
                                    composerStartRestartGroup.updateRememberedValue(mainActivityKt$LogsScreen$1$1RememberedValue);
                                }
                                composerStartRestartGroup.endReplaceGroup();
                                EffectsKt.LaunchedEffect(numValueOf, (Function2) mainActivityKt$LogsScreen$1$1RememberedValue, composerStartRestartGroup, 0);
                                Object[] objArr2 = new Object[0];
                                composerStartRestartGroup.startReplaceGroup(1150924726);
                                Object objRememberedValue6 = composerStartRestartGroup.rememberedValue();
                                if (objRememberedValue6 == Composer.Companion.getEmpty()) {
                                    objRememberedValue6 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$$ExternalSyntheticLambda11
                                        public final Object invoke() {
                                            return MainActivityKt.LogsScreen$lambda$72$lambda$71();
                                        }
                                    };
                                    composerStartRestartGroup.updateRememberedValue(objRememberedValue6);
                                }
                                composerStartRestartGroup.endReplaceGroup();
                                MutableState mutableState7 = (MutableState) RememberSaveableKt.rememberSaveable(objArr2, (Saver) null, (String) null, (Function0) objRememberedValue6, composerStartRestartGroup, 3072, 6);
                                Object[] objArr3 = new Object[0];
                                composerStartRestartGroup.startReplaceGroup(1150926838);
                                Object objRememberedValue7 = composerStartRestartGroup.rememberedValue();
                                if (objRememberedValue7 == Composer.Companion.getEmpty()) {
                                    objRememberedValue7 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$$ExternalSyntheticLambda18
                                        public final Object invoke() {
                                            return MainActivityKt.LogsScreen$lambda$76$lambda$75();
                                        }
                                    };
                                    composerStartRestartGroup.updateRememberedValue(objRememberedValue7);
                                }
                                composerStartRestartGroup.endReplaceGroup();
                                MutableState mutableState8 = (MutableState) RememberSaveableKt.rememberSaveable(objArr3, (Saver) null, (String) null, (Function0) objRememberedValue7, composerStartRestartGroup, 3072, 6);
                                Object[] objArr4 = new Object[0];
                                composerStartRestartGroup.startReplaceGroup(1150934305);
                                Object objRememberedValue8 = composerStartRestartGroup.rememberedValue();
                                if (objRememberedValue8 == Composer.Companion.getEmpty()) {
                                    objRememberedValue8 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$$ExternalSyntheticLambda19
                                        public final Object invoke() {
                                            return MainActivityKt.LogsScreen$lambda$80$lambda$79();
                                        }
                                    };
                                    composerStartRestartGroup.updateRememberedValue(objRememberedValue8);
                                }
                                composerStartRestartGroup.endReplaceGroup();
                                MutableState mutableState9 = (MutableState) RememberSaveableKt.rememberSaveable(objArr4, (Saver) null, (String) null, (Function0) objRememberedValue8, composerStartRestartGroup, 3072, 6);
                                Object[] objArr5 = new Object[0];
                                composerStartRestartGroup.startReplaceGroup(1150936769);
                                Object objRememberedValue9 = composerStartRestartGroup.rememberedValue();
                                if (objRememberedValue9 == Composer.Companion.getEmpty()) {
                                    objRememberedValue9 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$$ExternalSyntheticLambda20
                                        public final Object invoke() {
                                            return MainActivityKt.LogsScreen$lambda$84$lambda$83();
                                        }
                                    };
                                    composerStartRestartGroup.updateRememberedValue(objRememberedValue9);
                                }
                                composerStartRestartGroup.endReplaceGroup();
                                MutableState mutableState10 = (MutableState) RememberSaveableKt.rememberSaveable(objArr5, (Saver) null, (String) null, (Function0) objRememberedValue9, composerStartRestartGroup, 3072, 6);
                                Object[] objArr6 = new Object[0];
                                composerStartRestartGroup.startReplaceGroup(1150939160);
                                Object objRememberedValue10 = composerStartRestartGroup.rememberedValue();
                                if (objRememberedValue10 == Composer.Companion.getEmpty()) {
                                    objRememberedValue10 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$$ExternalSyntheticLambda21
                                        public final Object invoke() {
                                            return MainActivityKt.LogsScreen$lambda$88$lambda$87();
                                        }
                                    };
                                    composerStartRestartGroup.updateRememberedValue(objRememberedValue10);
                                }
                                composerStartRestartGroup.endReplaceGroup();
                                MutableState mutableState11 = (MutableState) RememberSaveableKt.rememberSaveable(objArr6, (Saver) null, (String) null, (Function0) objRememberedValue10, composerStartRestartGroup, 3072, 6);
                                LazyListState lazyListStateRememberLazyListState = LazyListStateKt.rememberLazyListState(0, 0, composerStartRestartGroup, 0, 3);
                                LazyListState lazyListStateRememberLazyListState2 = LazyListStateKt.rememberLazyListState(0, 0, composerStartRestartGroup, 0, 3);
                                composerStartRestartGroup.startReplaceGroup(1150943714);
                                Object objRememberedValue11 = composerStartRestartGroup.rememberedValue();
                                if (objRememberedValue11 == Composer.Companion.getEmpty()) {
                                    snapshotMutationPolicy = null;
                                    objRememberedValue11 = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                                    composerStartRestartGroup.updateRememberedValue(objRememberedValue11);
                                } else {
                                    snapshotMutationPolicy = null;
                                }
                                MutableState mutableState12 = (MutableState) objRememberedValue11;
                                composerStartRestartGroup.endReplaceGroup();
                                composerStartRestartGroup.startReplaceGroup(1150945506);
                                Object objRememberedValue12 = composerStartRestartGroup.rememberedValue();
                                if (objRememberedValue12 == Composer.Companion.getEmpty()) {
                                    objRememberedValue12 = SnapshotStateKt.mutableStateOf$default(false, snapshotMutationPolicy, 2, snapshotMutationPolicy);
                                    composerStartRestartGroup.updateRememberedValue(objRememberedValue12);
                                }
                                MutableState mutableState13 = (MutableState) objRememberedValue12;
                                composerStartRestartGroup.endReplaceGroup();
                                composerStartRestartGroup.startReplaceGroup(1150947266);
                                Object objRememberedValue13 = composerStartRestartGroup.rememberedValue();
                                if (objRememberedValue13 == Composer.Companion.getEmpty()) {
                                    objRememberedValue13 = SnapshotStateKt.mutableStateOf$default(false, snapshotMutationPolicy, 2, snapshotMutationPolicy);
                                    composerStartRestartGroup.updateRememberedValue(objRememberedValue13);
                                }
                                MutableState mutableState14 = (MutableState) objRememberedValue13;
                                composerStartRestartGroup.endReplaceGroup();
                                composerStartRestartGroup.startReplaceGroup(1150949058);
                                Object objRememberedValue14 = composerStartRestartGroup.rememberedValue();
                                if (objRememberedValue14 == Composer.Companion.getEmpty()) {
                                    objRememberedValue14 = SnapshotStateKt.mutableStateOf$default(false, snapshotMutationPolicy, 2, snapshotMutationPolicy);
                                    composerStartRestartGroup.updateRememberedValue(objRememberedValue14);
                                }
                                MutableState mutableState15 = (MutableState) objRememberedValue14;
                                composerStartRestartGroup.endReplaceGroup();
                                composerStartRestartGroup.startReplaceGroup(1150950882);
                                Object objRememberedValue15 = composerStartRestartGroup.rememberedValue();
                                if (objRememberedValue15 == Composer.Companion.getEmpty()) {
                                    objRememberedValue15 = SnapshotStateKt.mutableStateOf$default(false, snapshotMutationPolicy, 2, snapshotMutationPolicy);
                                    composerStartRestartGroup.updateRememberedValue(objRememberedValue15);
                                }
                                MutableState mutableState16 = (MutableState) objRememberedValue15;
                                composerStartRestartGroup.endReplaceGroup();
                                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)482@20332L144:Effects.kt#9igjgp");
                                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954367824, "CC(remember):Effects.kt#9igjgp");
                                Object objRememberedValue16 = composerStartRestartGroup.rememberedValue();
                                if (objRememberedValue16 == Composer.Companion.getEmpty()) {
                                    CompositionScopedCoroutineScopeCanceller compositionScopedCoroutineScopeCanceller = new CompositionScopedCoroutineScopeCanceller(EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup));
                                    composerStartRestartGroup.updateRememberedValue(compositionScopedCoroutineScopeCanceller);
                                    objRememberedValue16 = compositionScopedCoroutineScopeCanceller;
                                }
                                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                                CoroutineScope coroutineScope2 = ((CompositionScopedCoroutineScopeCanceller) objRememberedValue16).getCoroutineScope();
                                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                                List<DiagnosticRecord> listLogsScreen$lambda$59 = LogsScreen$lambda$56(mutableIntState) == 0 ? LogsScreen$lambda$59(mutableState4) : LogsScreen$lambda$62(mutableState5);
                                String strLogsScreen$lambda$73 = LogsScreen$lambda$56(mutableIntState) == 0 ? LogsScreen$lambda$73(mutableState7) : LogsScreen$lambda$77(mutableState8);
                                String strLogsScreen$lambda$81 = LogsScreen$lambda$56(mutableIntState) == 0 ? LogsScreen$lambda$81(mutableState9) : LogsScreen$lambda$85(mutableState10);
                                List listEmptyList = CollectionsKt.emptyList();
                                Object[] objArr7 = {listLogsScreen$lambda$59, strLogsScreen$lambda$73, strLogsScreen$lambda$81, managerLanguage};
                                composerStartRestartGroup.startReplaceGroup(1150963320);
                                boolean zChanged = composerStartRestartGroup.changed(strLogsScreen$lambda$73) | composerStartRestartGroup.changedInstance(listLogsScreen$lambda$59) | composerStartRestartGroup.changed(strLogsScreen$lambda$81) | composerStartRestartGroup.changed(managerLanguage);
                                String str2 = strLogsScreen$lambda$73;
                                MainActivityKt$LogsScreen$visible$2$1 mainActivityKt$LogsScreen$visible$2$1RememberedValue = composerStartRestartGroup.rememberedValue();
                                if (zChanged || mainActivityKt$LogsScreen$visible$2$1RememberedValue == Composer.Companion.getEmpty()) {
                                    snapshotMutationPolicy2 = null;
                                    mainActivityKt$LogsScreen$visible$2$1RememberedValue = new MainActivityKt$LogsScreen$visible$2$1(str2, listLogsScreen$lambda$59, strLogsScreen$lambda$81, managerLanguage, null);
                                    composerStartRestartGroup.updateRememberedValue(mainActivityKt$LogsScreen$visible$2$1RememberedValue);
                                } else {
                                    snapshotMutationPolicy2 = null;
                                }
                                composerStartRestartGroup.endReplaceGroup();
                                State stateProduceState = SnapshotStateKt.produceState(listEmptyList, objArr7, (Function2) mainActivityKt$LogsScreen$visible$2$1RememberedValue, composerStartRestartGroup, 6);
                                LazyListState lazyListState = LogsScreen$lambda$56(mutableIntState) == 0 ? lazyListStateRememberLazyListState : lazyListStateRememberLazyListState2;
                                Integer numValueOf2 = Integer.valueOf(LogsScreen$lambda$56(mutableIntState));
                                Integer numValueOf3 = Integer.valueOf(LogsScreen$lambda$107(stateProduceState).size());
                                Boolean boolValueOf = Boolean.valueOf(LogsScreen$lambda$89(mutableState11));
                                composerStartRestartGroup.startReplaceGroup(1150972550);
                                boolean zChanged2 = composerStartRestartGroup.changed(mutableState11) | composerStartRestartGroup.changed(stateProduceState) | composerStartRestartGroup.changed(lazyListState);
                                MainActivityKt$LogsScreen$2$1 mainActivityKt$LogsScreen$2$1RememberedValue = composerStartRestartGroup.rememberedValue();
                                if (zChanged2 || mainActivityKt$LogsScreen$2$1RememberedValue == Composer.Companion.getEmpty()) {
                                    mainActivityKt$LogsScreen$2$1RememberedValue = new MainActivityKt$LogsScreen$2$1(lazyListState, mutableState11, stateProduceState, snapshotMutationPolicy2);
                                    composerStartRestartGroup.updateRememberedValue(mainActivityKt$LogsScreen$2$1RememberedValue);
                                }
                                composerStartRestartGroup.endReplaceGroup();
                                EffectsKt.LaunchedEffect(numValueOf2, numValueOf3, boolValueOf, (Function2) mainActivityKt$LogsScreen$2$1RememberedValue, composerStartRestartGroup, 0);
                                ManagerLayoutKt.ManagerContent(paddingValues, ComposableLambdaKt.rememberComposableLambda(651127413, true, new C01063(listLogsScreen$lambda$59, managerLanguage, lazyListState, stateProduceState, str2, mutableIntState, mutableState7, mutableState8, mutableState14, mutableState16, mutableState13, mutableState6, mutableState4, mutableState5, mutableIntState2, r20, mutableState12, mutableState11, mutableState9, mutableState10), composerStartRestartGroup, 54), composerStartRestartGroup, (i3 & 14) | 48);
                                composerStartRestartGroup.startReplaceGroup(1151293754);
                                if (LogsScreen$lambda$95(mutableState13)) {
                                    DiagnosticKind diagnosticKind = LogsScreen$lambda$56(mutableIntState) == 0 ? DiagnosticKind.Hook : DiagnosticKind.Assistant;
                                    String str3 = ManagerLanguageKt.logTabs(managerLanguage).get(LogsScreen$lambda$56(mutableIntState));
                                    composerStartRestartGroup.startReplaceGroup(1151297317);
                                    Object objRememberedValue17 = composerStartRestartGroup.rememberedValue();
                                    if (objRememberedValue17 == Composer.Companion.getEmpty()) {
                                        mutableState2 = mutableState15;
                                        mutableState3 = mutableState13;
                                        objRememberedValue17 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$$ExternalSyntheticLambda22
                                            public final Object invoke() {
                                                return MainActivityKt.LogsScreen$lambda$110$lambda$109(mutableState2, mutableState3);
                                            }
                                        };
                                        composerStartRestartGroup.updateRememberedValue(objRememberedValue17);
                                    } else {
                                        mutableState2 = r20;
                                        mutableState3 = mutableState13;
                                    }
                                    composerStartRestartGroup.endReplaceGroup();
                                    AndroidAlertDialog_androidKt.AlertDialog-Oix01E0((Function0) objRememberedValue17, ComposableLambdaKt.rememberComposableLambda(-1632048658, true, new AnonymousClass5(diagnosticKind, coroutineScope2, context, mutableState2, mutableState14, mutableState16, mutableState4, mutableState5, mutableState3, managerLanguage), composerStartRestartGroup, 54), (Modifier) null, ComposableLambdaKt.rememberComposableLambda(527035436, true, new AnonymousClass6(mutableState2, mutableState3, managerLanguage), composerStartRestartGroup, 54), (Function2) null, ComposableLambdaKt.rememberComposableLambda(-1608847766, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt.LogsScreen.7
                                        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                            invoke((Composer) obj, ((Number) obj2).intValue());
                                            return Unit.INSTANCE;
                                        }

                                        public final void invoke(Composer composer3, int i4) {
                                            if ((i4 & 3) == 2 && composer3.getSkipping()) {
                                                composer3.skipToGroupEnd();
                                                return;
                                            }
                                            if (ComposerKt.isTraceInProgress()) {
                                                ComposerKt.traceEventStart(-1608847766, i4, -1, "com.yefeng.majmax.hookprobe.manager.LogsScreen.<anonymous> (MainActivity.kt:708)");
                                            }
                                            TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage, "清理日志", "Clear logs", "ログを消去"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer3, 0, 0, 131070);
                                            if (ComposerKt.isTraceInProgress()) {
                                                ComposerKt.traceEventEnd();
                                            }
                                        }
                                    }, composerStartRestartGroup, 54), ComposableLambdaKt.rememberComposableLambda(-529305719, true, new AnonymousClass8(managerLanguage, mutableState14, mutableState2, str3, listLogsScreen$lambda$59, mutableState4, mutableState5, mutableState16), composerStartRestartGroup, 54), (Shape) null, 0L, 0L, 0L, 0L, 0.0f, (DialogProperties) null, composerStartRestartGroup, 1772598, 0, 16276);
                                }
                                composerStartRestartGroup.endReplaceGroup();
                                composerStartRestartGroup.startReplaceGroup(1151411234);
                                Object objRememberedValue18 = composerStartRestartGroup.rememberedValue();
                                if (objRememberedValue18 == Composer.Companion.getEmpty()) {
                                    objRememberedValue18 = SnapshotStateKt.mutableStateOf$default(false, snapshotMutationPolicy2, 2, snapshotMutationPolicy2);
                                    composerStartRestartGroup.updateRememberedValue(objRememberedValue18);
                                }
                                final MutableState mutableState17 = (MutableState) objRememberedValue18;
                                composerStartRestartGroup.endReplaceGroup();
                                composerStartRestartGroup.startReplaceGroup(1151413098);
                                Object objRememberedValue19 = composerStartRestartGroup.rememberedValue();
                                if (objRememberedValue19 == Composer.Companion.getEmpty()) {
                                    objRememberedValue19 = SnapshotStateKt.mutableStateOf$default(snapshotMutationPolicy2, snapshotMutationPolicy2, 2, snapshotMutationPolicy2);
                                    composerStartRestartGroup.updateRememberedValue(objRememberedValue19);
                                }
                                MutableState mutableState18 = (MutableState) objRememberedValue19;
                                composerStartRestartGroup.endReplaceGroup();
                                composerStartRestartGroup.startReplaceGroup(1151415281);
                                Object objRememberedValue20 = composerStartRestartGroup.rememberedValue();
                                if (objRememberedValue20 == Composer.Companion.getEmpty()) {
                                    objRememberedValue20 = SnapshotStateKt.mutableStateOf$default(snapshotMutationPolicy2, snapshotMutationPolicy2, 2, snapshotMutationPolicy2);
                                    composerStartRestartGroup.updateRememberedValue(objRememberedValue20);
                                }
                                final MutableState mutableState19 = (MutableState) objRememberedValue20;
                                composerStartRestartGroup.endReplaceGroup();
                                if (LogsScreen$lambda$92(mutableState12)) {
                                    composerStartRestartGroup.startReplaceGroup(1151418241);
                                    Object objRememberedValue21 = composerStartRestartGroup.rememberedValue();
                                    if (objRememberedValue21 == Composer.Companion.getEmpty()) {
                                        objRememberedValue21 = SnapshotIntStateKt.mutableIntStateOf(0);
                                        composerStartRestartGroup.updateRememberedValue(objRememberedValue21);
                                    }
                                    MutableIntState mutableIntState3 = (MutableIntState) objRememberedValue21;
                                    composerStartRestartGroup.endReplaceGroup();
                                    List listListOf = CollectionsKt.listOf(new String[]{ManagerLanguageKt.tr(managerLanguage, "最近 1 小时", "Last hour", "直近 1 時間"), ManagerLanguageKt.tr(managerLanguage, "最近 24 小时", "Last 24 hours", "直近 24 時間"), ManagerLanguageKt.tr(managerLanguage, "全部保留日志", "All retained logs", "保存されているすべてのログ")});
                                    List listListOf2 = CollectionsKt.listOf(new Long[]{3600000L, 86400000L, snapshotMutationPolicy2});
                                    Long l = (Long) listListOf2.get(LogsScreen$lambda$121(mutableIntState3));
                                    long jCurrentTimeMillis = System.currentTimeMillis();
                                    List<DiagnosticRecord> listLogsScreen$lambda$510 = LogsScreen$lambda$59(mutableState4);
                                    ArrayList arrayList = new ArrayList();
                                    for (Object obj : listLogsScreen$lambda$510) {
                                        DiagnosticRecord diagnosticRecord = (DiagnosticRecord) obj;
                                        if (l == null || jCurrentTimeMillis - diagnosticRecord.getTimeUtcMs() <= l.longValue()) {
                                            arrayList.add(obj);
                                        }
                                    }
                                    ArrayList arrayList2 = arrayList;
                                    List<DiagnosticRecord> listLogsScreen$lambda$62 = LogsScreen$lambda$62(mutableState5);
                                    ArrayList arrayList3 = new ArrayList();
                                    for (Object obj2 : listLogsScreen$lambda$62) {
                                        DiagnosticRecord diagnosticRecord2 = (DiagnosticRecord) obj2;
                                        if (l == null || jCurrentTimeMillis - diagnosticRecord2.getTimeUtcMs() <= l.longValue()) {
                                            arrayList3.add(obj2);
                                        }
                                    }
                                    ArrayList arrayList4 = arrayList3;
                                    long jEstimateBytes = DiagnosticsStore.INSTANCE.estimateBytes(arrayList2, arrayList4);
                                    if (jEstimateBytes < 1048576) {
                                        str = (jEstimateBytes / ((long) 1024)) + " KiB";
                                    } else {
                                        StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
                                        String str4 = String.format(managerLanguage.getLocale(), "%.1f", Arrays.copyOf(new Object[]{Float.valueOf(jEstimateBytes / 1048576.0f)}, 1));
                                        Intrinsics.checkNotNullExpressionValue(str4, "format(...)");
                                        str = str4 + " MiB";
                                    }
                                    String str5 = str;
                                    composerStartRestartGroup.startReplaceGroup(1151456623);
                                    Object objRememberedValue22 = composerStartRestartGroup.rememberedValue();
                                    if (objRememberedValue22 == Composer.Companion.getEmpty()) {
                                        objRememberedValue22 = Boolean.valueOf(DiagnosticsStore.INSTANCE.canShare(context));
                                        composerStartRestartGroup.updateRememberedValue(objRememberedValue22);
                                    }
                                    boolean zBooleanValue = ((Boolean) objRememberedValue22).booleanValue();
                                    composerStartRestartGroup.endReplaceGroup();
                                    Context applicationContext = context.getApplicationContext();
                                    composerStartRestartGroup.startReplaceGroup(1151461505);
                                    Object objRememberedValue23 = composerStartRestartGroup.rememberedValue();
                                    if (objRememberedValue23 == Composer.Companion.getEmpty()) {
                                        mutableState = mutableState12;
                                        objRememberedValue23 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$$ExternalSyntheticLambda23
                                            public final Object invoke() {
                                                return MainActivityKt.LogsScreen$lambda$127$lambda$126(mutableState17, mutableState, mutableState19);
                                            }
                                        };
                                        composerStartRestartGroup.updateRememberedValue(objRememberedValue23);
                                    } else {
                                        mutableState = mutableState12;
                                    }
                                    composerStartRestartGroup.endReplaceGroup();
                                    composer2 = composerStartRestartGroup;
                                    AndroidAlertDialog_androidKt.AlertDialog-Oix01E0((Function0) objRememberedValue23, ComposableLambdaKt.rememberComposableLambda(983679077, true, new AnonymousClass10(context, coroutineScope, applicationContext, mutableState17, mutableState18, mutableState19, listListOf2, mutableIntState3, managerLanguage, zBooleanValue), composer2, 54), (Modifier) null, ComposableLambdaKt.rememberComposableLambda(1394289443, true, new AnonymousClass11(mutableState17, mutableState, mutableState19, managerLanguage), composer2, 54), (Function2) null, ComposableLambdaKt.rememberComposableLambda(1804899809, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt.LogsScreen.12
                                        public /* bridge */ /* synthetic */ Object invoke(Object obj3, Object obj4) {
                                            invoke((Composer) obj3, ((Number) obj4).intValue());
                                            return Unit.INSTANCE;
                                        }

                                        public final void invoke(Composer composer3, int i4) {
                                            if ((i4 & 3) == 2 && composer3.getSkipping()) {
                                                composer3.skipToGroupEnd();
                                                return;
                                            }
                                            if (ComposerKt.isTraceInProgress()) {
                                                ComposerKt.traceEventStart(1804899809, i4, -1, "com.yefeng.majmax.hookprobe.manager.LogsScreen.<anonymous> (MainActivity.kt:795)");
                                            }
                                            TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage, "打包发送", "Package and send", "まとめて送信"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer3, 0, 0, 131070);
                                            if (ComposerKt.isTraceInProgress()) {
                                                ComposerKt.traceEventEnd();
                                            }
                                        }
                                    }, composer2, 54), ComposableLambdaKt.rememberComposableLambda(-137278656, true, new AnonymousClass13(listListOf, managerLanguage, arrayList2, arrayList4, str5, zBooleanValue, mutableIntState3, mutableState17, mutableState18, mutableState19), composer2, 54), (Shape) null, 0L, 0L, 0L, 0L, 0.0f, (DialogProperties) null, composer2, 1772598, 0, 16276);
                                } else {
                                    composer2 = composerStartRestartGroup;
                                }
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            } else {
                                composerStartRestartGroup.skipToGroupEnd();
                                composer2 = composerStartRestartGroup;
                            }
                            ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
                            if (scopeUpdateScopeEndRestartGroup != null) {
                                scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$$ExternalSyntheticLambda24
                                    public final Object invoke(Object obj3, Object obj4) {
                                        return MainActivityKt.LogsScreen$lambda$128(paddingValues, coroutineScope, i, (Composer) obj3, ((Integer) obj4).intValue());
                                    }
                                });
                            }
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final MutableIntState LogsScreen$lambda$55$lambda$54() {
                            return SnapshotIntStateKt.mutableIntStateOf(0);
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final int LogsScreen$lambda$56(MutableIntState mutableIntState) {
                            return ((IntState) mutableIntState).getIntValue();
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final List<DiagnosticRecord> LogsScreen$lambda$59(MutableState<List<DiagnosticRecord>> mutableState) {
                            return (List) ((State) mutableState).getValue();
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final List<DiagnosticRecord> LogsScreen$lambda$62(MutableState<List<DiagnosticRecord>> mutableState) {
                            return (List) ((State) mutableState).getValue();
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final boolean LogsScreen$lambda$65(MutableState<Boolean> mutableState) {
                            return ((Boolean) ((State) mutableState).getValue()).booleanValue();
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final void LogsScreen$lambda$66(MutableState<Boolean> mutableState, boolean z) {
                            mutableState.setValue(Boolean.valueOf(z));
                        }

                        private static final int LogsScreen$lambda$68(MutableIntState mutableIntState) {
                            return ((IntState) mutableIntState).getIntValue();
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final MutableState LogsScreen$lambda$72$lambda$71() {
                            return SnapshotStateKt.mutableStateOf$default("", (SnapshotMutationPolicy) null, 2, (Object) null);
                        }

                        private static final String LogsScreen$lambda$73(MutableState<String> mutableState) {
                            return (String) ((State) mutableState).getValue();
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final MutableState LogsScreen$lambda$76$lambda$75() {
                            return SnapshotStateKt.mutableStateOf$default("", (SnapshotMutationPolicy) null, 2, (Object) null);
                        }

                        private static final String LogsScreen$lambda$77(MutableState<String> mutableState) {
                            return (String) ((State) mutableState).getValue();
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final MutableState LogsScreen$lambda$80$lambda$79() {
                            return SnapshotStateKt.mutableStateOf$default(ManagerLanguageKt.LOG_LEVEL_ALL, (SnapshotMutationPolicy) null, 2, (Object) null);
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final String LogsScreen$lambda$81(MutableState<String> mutableState) {
                            return (String) ((State) mutableState).getValue();
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final MutableState LogsScreen$lambda$84$lambda$83() {
                            return SnapshotStateKt.mutableStateOf$default(ManagerLanguageKt.LOG_LEVEL_ALL, (SnapshotMutationPolicy) null, 2, (Object) null);
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final String LogsScreen$lambda$85(MutableState<String> mutableState) {
                            return (String) ((State) mutableState).getValue();
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final MutableState LogsScreen$lambda$88$lambda$87() {
                            return SnapshotStateKt.mutableStateOf$default(true, (SnapshotMutationPolicy) null, 2, (Object) null);
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final boolean LogsScreen$lambda$89(MutableState<Boolean> mutableState) {
                            return ((Boolean) ((State) mutableState).getValue()).booleanValue();
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final void LogsScreen$lambda$90(MutableState<Boolean> mutableState, boolean z) {
                            mutableState.setValue(Boolean.valueOf(z));
                        }

                        private static final boolean LogsScreen$lambda$92(MutableState<Boolean> mutableState) {
                            return ((Boolean) ((State) mutableState).getValue()).booleanValue();
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final void LogsScreen$lambda$93(MutableState<Boolean> mutableState, boolean z) {
                            mutableState.setValue(Boolean.valueOf(z));
                        }

                        private static final boolean LogsScreen$lambda$95(MutableState<Boolean> mutableState) {
                            return ((Boolean) ((State) mutableState).getValue()).booleanValue();
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final void LogsScreen$lambda$96(MutableState<Boolean> mutableState, boolean z) {
                            mutableState.setValue(Boolean.valueOf(z));
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final boolean LogsScreen$lambda$98(MutableState<Boolean> mutableState) {
                            return ((Boolean) ((State) mutableState).getValue()).booleanValue();
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final void LogsScreen$lambda$99(MutableState<Boolean> mutableState, boolean z) {
                            mutableState.setValue(Boolean.valueOf(z));
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final boolean LogsScreen$lambda$101(MutableState<Boolean> mutableState) {
                            return ((Boolean) ((State) mutableState).getValue()).booleanValue();
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final void LogsScreen$lambda$102(MutableState<Boolean> mutableState, boolean z) {
                            mutableState.setValue(Boolean.valueOf(z));
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final boolean LogsScreen$lambda$104(MutableState<Boolean> mutableState) {
                            return ((Boolean) ((State) mutableState).getValue()).booleanValue();
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final void LogsScreen$lambda$105(MutableState<Boolean> mutableState, boolean z) {
                            mutableState.setValue(Boolean.valueOf(z));
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final void LogsScreen$refresh(MutableIntState mutableIntState) {
                            mutableIntState.setIntValue(LogsScreen$lambda$68(mutableIntState) + 1);
                        }

                        /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$3, reason: invalid class name and case insensitive filesystem */
                        /* JADX INFO: compiled from: MainActivity.kt */
                        @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
                        static final class C01063 implements Function2<Composer, Integer, Unit> {
                            final /* synthetic */ LazyListState $activeScroll;
                            final /* synthetic */ MutableState<String> $assistantLevel$delegate;
                            final /* synthetic */ MutableState<List<DiagnosticRecord>> $assistantLines$delegate;
                            final /* synthetic */ MutableState<String> $assistantQuery$delegate;
                            final /* synthetic */ MutableState<Boolean> $clearAll$delegate;
                            final /* synthetic */ MutableState<Boolean> $clearBusy$delegate;
                            final /* synthetic */ MutableState<Boolean> $clearError$delegate;
                            final /* synthetic */ MutableState<Boolean> $followLatest$delegate;
                            final /* synthetic */ MutableState<String> $hookLevel$delegate;
                            final /* synthetic */ MutableState<List<DiagnosticRecord>> $hookLines$delegate;
                            final /* synthetic */ MutableState<String> $hookQuery$delegate;
                            final /* synthetic */ ManagerLanguage $language;
                            final /* synthetic */ List<DiagnosticRecord> $lines;
                            final /* synthetic */ MutableState<Boolean> $loading$delegate;
                            final /* synthetic */ String $query;
                            final /* synthetic */ MutableIntState $refreshVersion$delegate;
                            final /* synthetic */ MutableIntState $selectedTab$delegate;
                            final /* synthetic */ MutableState<Boolean> $showClear$delegate;
                            final /* synthetic */ MutableState<Boolean> $showExport$delegate;
                            final /* synthetic */ State<List<DiagnosticRecord>> $visible$delegate;

                            /* JADX WARN: Multi-variable type inference failed */
                            C01063(List<DiagnosticRecord> list, ManagerLanguage managerLanguage, LazyListState lazyListState, State<? extends List<DiagnosticRecord>> state, String str, MutableIntState mutableIntState, MutableState<String> mutableState, MutableState<String> mutableState2, MutableState<Boolean> mutableState3, MutableState<Boolean> mutableState4, MutableState<Boolean> mutableState5, MutableState<Boolean> mutableState6, MutableState<List<DiagnosticRecord>> mutableState7, MutableState<List<DiagnosticRecord>> mutableState8, MutableIntState mutableIntState2, MutableState<Boolean> mutableState9, MutableState<Boolean> mutableState10, MutableState<Boolean> mutableState11, MutableState<String> mutableState12, MutableState<String> mutableState13) {
                                this.$lines = list;
                                this.$language = managerLanguage;
                                this.$activeScroll = lazyListState;
                                this.$visible$delegate = state;
                                this.$query = str;
                                this.$selectedTab$delegate = mutableIntState;
                                this.$hookQuery$delegate = mutableState;
                                this.$assistantQuery$delegate = mutableState2;
                                this.$clearAll$delegate = mutableState3;
                                this.$clearError$delegate = mutableState4;
                                this.$showClear$delegate = mutableState5;
                                this.$loading$delegate = mutableState6;
                                this.$hookLines$delegate = mutableState7;
                                this.$assistantLines$delegate = mutableState8;
                                this.$refreshVersion$delegate = mutableIntState2;
                                this.$clearBusy$delegate = mutableState9;
                                this.$showExport$delegate = mutableState10;
                                this.$followLatest$delegate = mutableState11;
                                this.$hookLevel$delegate = mutableState12;
                                this.$assistantLevel$delegate = mutableState13;
                            }

                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                invoke((Composer) obj, ((Number) obj2).intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(Composer composer, int i) {
                                ManagerLanguage managerLanguage;
                                ManagerLanguage managerLanguage2;
                                Object obj;
                                float f;
                                int i2;
                                ManagerLanguage managerLanguage3;
                                String strTr;
                                if ((i & 3) == 2 && composer.getSkipping()) {
                                    composer.skipToGroupEnd();
                                    return;
                                }
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(651127413, i, -1, "com.yefeng.majmax.hookprobe.manager.LogsScreen.<anonymous> (MainActivity.kt:555)");
                                }
                                Modifier modifierFillMaxSize$default = SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, 1, (Object) null);
                                List<DiagnosticRecord> list = this.$lines;
                                ManagerLanguage managerLanguage4 = this.$language;
                                LazyListState lazyListState = this.$activeScroll;
                                final State<List<DiagnosticRecord>> state = this.$visible$delegate;
                                String str = this.$query;
                                MutableIntState mutableIntState = this.$selectedTab$delegate;
                                final MutableState<String> mutableState = this.$hookQuery$delegate;
                                final MutableState<String> mutableState2 = this.$assistantQuery$delegate;
                                final MutableState<Boolean> mutableState3 = this.$clearAll$delegate;
                                final MutableState<Boolean> mutableState4 = this.$clearError$delegate;
                                final MutableState<Boolean> mutableState5 = this.$showClear$delegate;
                                MutableState<Boolean> mutableState6 = this.$loading$delegate;
                                MutableState<List<DiagnosticRecord>> mutableState7 = this.$hookLines$delegate;
                                MutableState<List<DiagnosticRecord>> mutableState8 = this.$assistantLines$delegate;
                                MutableIntState mutableIntState2 = this.$refreshVersion$delegate;
                                MutableState<Boolean> mutableState9 = this.$clearBusy$delegate;
                                final MutableState<Boolean> mutableState10 = this.$showExport$delegate;
                                final MutableState<Boolean> mutableState11 = this.$followLatest$delegate;
                                MutableState<String> mutableState12 = this.$hookLevel$delegate;
                                MutableState<String> mutableState13 = this.$assistantLevel$delegate;
                                ComposerKt.sourceInformationMarkerStart(composer, -483455358, "CC(Column)P(2,3,1)86@4330L61,87@4396L133:Column.kt#2w3rfo");
                                MeasurePolicy measurePolicyColumnMeasurePolicy = ColumnKt.columnMeasurePolicy(Arrangement.INSTANCE.getTop(), Alignment.Companion.getStart(), composer, 0);
                                ComposerKt.sourceInformationMarkerStart(composer, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                                int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composer, 0);
                                CompositionLocalMap currentCompositionLocalMap = composer.getCurrentCompositionLocalMap();
                                Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composer, modifierFillMaxSize$default);
                                Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
                                ComposerKt.sourceInformationMarkerStart(composer, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                                if (!(composer.getApplier() instanceof Applier)) {
                                    ComposablesKt.invalidApplier();
                                }
                                composer.startReusableNode();
                                if (composer.getInserting()) {
                                    composer.createNode(constructor);
                                } else {
                                    composer.useNode();
                                }
                                Composer composer2 = Updater.constructor-impl(composer);
                                Updater.set-impl(composer2, measurePolicyColumnMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                                Updater.set-impl(composer2, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                                Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                                if (composer2.getInserting() || !Intrinsics.areEqual(composer2.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                                    composer2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                                    composer2.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                                }
                                Updater.set-impl(composer2, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
                                ComposerKt.sourceInformationMarkerStart(composer, -384784025, "C88@4444L9:Column.kt#2w3rfo");
                                ColumnScope columnScope = ColumnScopeInstance.INSTANCE;
                                float f2 = 8;
                                Modifier modifier = PaddingKt.padding-VpY3zN4(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), ManagerLayout.INSTANCE.m3554getPagePaddingD9Ej5fM(), Dp.m2987constructorimpl(f2));
                                Arrangement.Vertical vertical = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(f2));
                                ComposerKt.sourceInformationMarkerStart(composer, -483455358, "CC(Column)P(2,3,1)86@4330L61,87@4396L133:Column.kt#2w3rfo");
                                MeasurePolicy measurePolicyColumnMeasurePolicy2 = ColumnKt.columnMeasurePolicy(vertical, Alignment.Companion.getStart(), composer, 6);
                                ComposerKt.sourceInformationMarkerStart(composer, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                                int currentCompositeKeyHash2 = ComposablesKt.getCurrentCompositeKeyHash(composer, 0);
                                CompositionLocalMap currentCompositionLocalMap2 = composer.getCurrentCompositionLocalMap();
                                Modifier modifierMaterializeModifier2 = ComposedModifierKt.materializeModifier(composer, modifier);
                                Function0<ComposeUiNode> constructor2 = ComposeUiNode.INSTANCE.getConstructor();
                                ComposerKt.sourceInformationMarkerStart(composer, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                                if (!(composer.getApplier() instanceof Applier)) {
                                    ComposablesKt.invalidApplier();
                                }
                                composer.startReusableNode();
                                if (composer.getInserting()) {
                                    composer.createNode(constructor2);
                                } else {
                                    composer.useNode();
                                }
                                Composer composer3 = Updater.constructor-impl(composer);
                                Updater.set-impl(composer3, measurePolicyColumnMeasurePolicy2, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                                Updater.set-impl(composer3, currentCompositionLocalMap2, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                                Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash2 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                                if (composer3.getInserting() || !Intrinsics.areEqual(composer3.rememberedValue(), Integer.valueOf(currentCompositeKeyHash2))) {
                                    composer3.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                                    composer3.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
                                }
                                Updater.set-impl(composer3, modifierMaterializeModifier2, ComposeUiNode.INSTANCE.getSetModifier());
                                ComposerKt.sourceInformationMarkerStart(composer, -384784025, "C88@4444L9:Column.kt#2w3rfo");
                                ColumnScope columnScope2 = ColumnScopeInstance.INSTANCE;
                                Alignment.Vertical centerVertically = Alignment.Companion.getCenterVertically();
                                ComposerKt.sourceInformationMarkerStart(composer, 693286680, "CC(Row)P(2,1,3)99@5018L58,100@5081L130:Row.kt#2w3rfo");
                                Modifier modifier2 = Modifier.Companion;
                                MeasurePolicy measurePolicyRowMeasurePolicy = RowKt.rowMeasurePolicy(Arrangement.INSTANCE.getStart(), centerVertically, composer, 48);
                                ComposerKt.sourceInformationMarkerStart(composer, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                                int currentCompositeKeyHash3 = ComposablesKt.getCurrentCompositeKeyHash(composer, 0);
                                CompositionLocalMap currentCompositionLocalMap3 = composer.getCurrentCompositionLocalMap();
                                Modifier modifierMaterializeModifier3 = ComposedModifierKt.materializeModifier(composer, modifier2);
                                Function0<ComposeUiNode> constructor3 = ComposeUiNode.INSTANCE.getConstructor();
                                ComposerKt.sourceInformationMarkerStart(composer, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                                if (!(composer.getApplier() instanceof Applier)) {
                                    ComposablesKt.invalidApplier();
                                }
                                composer.startReusableNode();
                                if (composer.getInserting()) {
                                    composer.createNode(constructor3);
                                } else {
                                    composer.useNode();
                                }
                                Composer composer4 = Updater.constructor-impl(composer);
                                Updater.set-impl(composer4, measurePolicyRowMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                                Updater.set-impl(composer4, currentCompositionLocalMap3, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                                Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash3 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                                if (composer4.getInserting() || !Intrinsics.areEqual(composer4.rememberedValue(), Integer.valueOf(currentCompositeKeyHash3))) {
                                    composer4.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash3));
                                    composer4.apply(Integer.valueOf(currentCompositeKeyHash3), setCompositeKeyHash3);
                                }
                                Updater.set-impl(composer4, modifierMaterializeModifier3, ComposeUiNode.INSTANCE.getSetModifier());
                                ComposerKt.sourceInformationMarkerStart(composer, -407840262, "C101@5126L9:Row.kt#2w3rfo");
                                MutableIntState mutableIntState3 = mutableIntState;
                                MutableState<String> mutableState14 = mutableState13;
                                MutableState<String> mutableState15 = mutableState12;
                                TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage4, "日志", "Logs", "ログ"), RowScope.weight$default(RowScopeInstance.INSTANCE, Modifier.Companion, 1.0f, false, 2, (Object) null), 0L, 0L, (FontStyle) null, FontWeight.INSTANCE.getSemiBold(), (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getHeadlineSmall(), composer, ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE, 0, 65500);
                                Composer composer5 = composer;
                                composer5.startReplaceGroup(-1640895920);
                                Object objRememberedValue = composer.rememberedValue();
                                if (objRememberedValue == Composer.Companion.getEmpty()) {
                                    objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$3$$ExternalSyntheticLambda0
                                        public final Object invoke() {
                                            return MainActivityKt.C01063.invoke$lambda$31$lambda$19$lambda$5$lambda$1$lambda$0(mutableState3, mutableState4, mutableState5);
                                        }
                                    };
                                    composer5.updateRememberedValue(objRememberedValue);
                                }
                                Function0 function0 = (Function0) objRememberedValue;
                                composer.endReplaceGroup();
                                final ManagerLanguage managerLanguage5 = managerLanguage4;
                                boolean z = true;
                                IconButtonKt.IconButton(function0, (Modifier) null, (MainActivityKt.LogsScreen$lambda$65(mutableState6) || (MainActivityKt.LogsScreen$lambda$59(mutableState7).isEmpty() && MainActivityKt.LogsScreen$lambda$62(mutableState8).isEmpty())) ? false : true, (IconButtonColors) null, (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(191742434, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$3$1$1$1$2
                                    public /* bridge */ /* synthetic */ Object invoke(Object obj2, Object obj3) {
                                        invoke((Composer) obj2, ((Number) obj3).intValue());
                                        return Unit.INSTANCE;
                                    }

                                    public final void invoke(Composer composer6, int i3) {
                                        if ((i3 & 3) == 2 && composer6.getSkipping()) {
                                            composer6.skipToGroupEnd();
                                            return;
                                        }
                                        if (ComposerKt.isTraceInProgress()) {
                                            ComposerKt.traceEventStart(191742434, i3, -1, "com.yefeng.majmax.hookprobe.manager.LogsScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:565)");
                                        }
                                        IconKt.Icon-ww6aTOc(DeleteKt.getDelete(Icons.INSTANCE.getDefault()), ManagerLanguageKt.tr(managerLanguage5, "清理日志", "Clear logs", "ログを消去"), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer6, MaterialTheme.$stable).getError-0d7_KjU(), composer6, 0, 4);
                                        if (ComposerKt.isTraceInProgress()) {
                                            ComposerKt.traceEventEnd();
                                        }
                                    }
                                }, composer5, 54), composer, 196614, 26);
                                composer5.startReplaceGroup(-1640881659);
                                Object objRememberedValue2 = composer.rememberedValue();
                                if (objRememberedValue2 == Composer.Companion.getEmpty()) {
                                    objRememberedValue2 = (KFunction) new MainActivityKt$LogsScreen$3$1$1$1$3$1(mutableIntState2);
                                    composer5.updateRememberedValue(objRememberedValue2);
                                }
                                composer.endReplaceGroup();
                                IconButtonKt.IconButton((KFunction) objRememberedValue2, (Modifier) null, (MainActivityKt.LogsScreen$lambda$65(mutableState6) || MainActivityKt.LogsScreen$lambda$101(mutableState9)) ? false : true, (IconButtonColors) null, (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(1144148121, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$3$1$1$1$4
                                    public /* bridge */ /* synthetic */ Object invoke(Object obj2, Object obj3) {
                                        invoke((Composer) obj2, ((Number) obj3).intValue());
                                        return Unit.INSTANCE;
                                    }

                                    public final void invoke(Composer composer6, int i3) {
                                        if ((i3 & 3) == 2 && composer6.getSkipping()) {
                                            composer6.skipToGroupEnd();
                                            return;
                                        }
                                        if (ComposerKt.isTraceInProgress()) {
                                            ComposerKt.traceEventStart(1144148121, i3, -1, "com.yefeng.majmax.hookprobe.manager.LogsScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:568)");
                                        }
                                        IconKt.Icon-ww6aTOc(RefreshKt.getRefresh(Icons.INSTANCE.getDefault()), ManagerLanguageKt.tr(managerLanguage5, "刷新", HttpHeaders.REFRESH, "更新"), (Modifier) null, 0L, composer6, 0, 12);
                                        if (ComposerKt.isTraceInProgress()) {
                                            ComposerKt.traceEventEnd();
                                        }
                                    }
                                }, composer5, 54), composer, 196614, 26);
                                composer5.startReplaceGroup(-1640875311);
                                Object objRememberedValue3 = composer.rememberedValue();
                                if (objRememberedValue3 == Composer.Companion.getEmpty()) {
                                    objRememberedValue3 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$3$$ExternalSyntheticLambda1
                                        public final Object invoke() {
                                            return MainActivityKt.C01063.invoke$lambda$31$lambda$19$lambda$5$lambda$4$lambda$3(mutableState10);
                                        }
                                    };
                                    composer5.updateRememberedValue(objRememberedValue3);
                                }
                                composer.endReplaceGroup();
                                IconButtonKt.IconButton((Function0) objRememberedValue3, (Modifier) null, false, (IconButtonColors) null, (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(-1061494246, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$3$1$1$1$6
                                    public /* bridge */ /* synthetic */ Object invoke(Object obj2, Object obj3) {
                                        invoke((Composer) obj2, ((Number) obj3).intValue());
                                        return Unit.INSTANCE;
                                    }

                                    public final void invoke(Composer composer6, int i3) {
                                        if ((i3 & 3) == 2 && composer6.getSkipping()) {
                                            composer6.skipToGroupEnd();
                                            return;
                                        }
                                        if (ComposerKt.isTraceInProgress()) {
                                            ComposerKt.traceEventStart(-1061494246, i3, -1, "com.yefeng.majmax.hookprobe.manager.LogsScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:571)");
                                        }
                                        IconKt.Icon-ww6aTOc(ShareKt.getShare(Icons.INSTANCE.getDefault()), ManagerLanguageKt.tr(managerLanguage5, "打包发送", "Package and send", "まとめて送信"), (Modifier) null, 0L, composer6, 0, 12);
                                        if (ComposerKt.isTraceInProgress()) {
                                            ComposerKt.traceEventEnd();
                                        }
                                    }
                                }, composer5, 54), composer, 196614, 30);
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                composer.endNode();
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                Modifier modifierFillMaxWidth$default = SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null);
                                Alignment.Vertical centerVertically2 = Alignment.Companion.getCenterVertically();
                                Arrangement.Horizontal horizontal = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(f2));
                                String str2 = "CC(Row)P(2,1,3)99@5018L58,100@5081L130:Row.kt#2w3rfo";
                                ComposerKt.sourceInformationMarkerStart(composer5, 693286680, str2);
                                MeasurePolicy measurePolicyRowMeasurePolicy2 = RowKt.rowMeasurePolicy(horizontal, centerVertically2, composer5, 54);
                                String str3 = "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh";
                                ComposerKt.sourceInformationMarkerStart(composer5, -1323940314, str3);
                                int currentCompositeKeyHash4 = ComposablesKt.getCurrentCompositeKeyHash(composer5, 0);
                                CompositionLocalMap currentCompositionLocalMap4 = composer.getCurrentCompositionLocalMap();
                                Modifier modifierMaterializeModifier4 = ComposedModifierKt.materializeModifier(composer5, modifierFillMaxWidth$default);
                                Function0<ComposeUiNode> constructor4 = ComposeUiNode.INSTANCE.getConstructor();
                                String str4 = "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp";
                                ComposerKt.sourceInformationMarkerStart(composer5, -692256719, str4);
                                if (!(composer.getApplier() instanceof Applier)) {
                                    ComposablesKt.invalidApplier();
                                }
                                composer.startReusableNode();
                                if (composer.getInserting()) {
                                    composer5.createNode(constructor4);
                                } else {
                                    composer.useNode();
                                }
                                Composer composer6 = Updater.constructor-impl(composer);
                                Updater.set-impl(composer6, measurePolicyRowMeasurePolicy2, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                                Updater.set-impl(composer6, currentCompositionLocalMap4, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                                Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash4 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                                if (composer6.getInserting() || !Intrinsics.areEqual(composer6.rememberedValue(), Integer.valueOf(currentCompositeKeyHash4))) {
                                    composer6.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash4));
                                    composer6.apply(Integer.valueOf(currentCompositeKeyHash4), setCompositeKeyHash4);
                                }
                                Updater.set-impl(composer6, modifierMaterializeModifier4, ComposeUiNode.INSTANCE.getSetModifier());
                                String str5 = "C101@5126L9:Row.kt#2w3rfo";
                                ComposerKt.sourceInformationMarkerStart(composer5, -407840262, str5);
                                Modifier modifierHorizontalScroll$default = ScrollKt.horizontalScroll$default(RowScope.weight$default(RowScopeInstance.INSTANCE, Modifier.Companion, 1.0f, false, 2, (Object) null), ScrollKt.rememberScrollState(0, composer5, 0, 1), false, (FlingBehavior) null, false, 14, (Object) null);
                                Arrangement.Horizontal horizontal2 = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(f2));
                                ComposerKt.sourceInformationMarkerStart(composer5, 693286680, str2);
                                MeasurePolicy measurePolicyRowMeasurePolicy3 = RowKt.rowMeasurePolicy(horizontal2, Alignment.Companion.getTop(), composer5, 6);
                                ComposerKt.sourceInformationMarkerStart(composer5, -1323940314, str3);
                                int currentCompositeKeyHash5 = ComposablesKt.getCurrentCompositeKeyHash(composer5, 0);
                                CompositionLocalMap currentCompositionLocalMap5 = composer.getCurrentCompositionLocalMap();
                                Modifier modifierMaterializeModifier5 = ComposedModifierKt.materializeModifier(composer5, modifierHorizontalScroll$default);
                                Function0<ComposeUiNode> constructor5 = ComposeUiNode.INSTANCE.getConstructor();
                                ComposerKt.sourceInformationMarkerStart(composer5, -692256719, str4);
                                if (!(composer.getApplier() instanceof Applier)) {
                                    ComposablesKt.invalidApplier();
                                }
                                composer.startReusableNode();
                                if (composer.getInserting()) {
                                    composer5.createNode(constructor5);
                                } else {
                                    composer.useNode();
                                }
                                Composer composer7 = Updater.constructor-impl(composer);
                                Updater.set-impl(composer7, measurePolicyRowMeasurePolicy3, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                                Updater.set-impl(composer7, currentCompositionLocalMap5, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                                Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash5 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                                if (composer7.getInserting() || !Intrinsics.areEqual(composer7.rememberedValue(), Integer.valueOf(currentCompositeKeyHash5))) {
                                    composer7.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash5));
                                    composer7.apply(Integer.valueOf(currentCompositeKeyHash5), setCompositeKeyHash5);
                                }
                                Updater.set-impl(composer7, modifierMaterializeModifier5, ComposeUiNode.INSTANCE.getSetModifier());
                                ComposerKt.sourceInformationMarkerStart(composer5, -407840262, str5);
                                RowScope rowScope = RowScopeInstance.INSTANCE;
                                composer5.startReplaceGroup(1015674553);
                                final int i3 = 0;
                                for (Object obj2 : ManagerLanguageKt.logTabs(managerLanguage5)) {
                                    int i4 = i3 + 1;
                                    if (i3 < 0) {
                                        CollectionsKt.throwIndexOverflow();
                                    }
                                    final String str6 = (String) obj2;
                                    boolean z2 = MainActivityKt.LogsScreen$lambda$56(mutableIntState3) == i3 ? z : false;
                                    composer5.startReplaceGroup(-1930791439);
                                    final MutableIntState mutableIntState4 = mutableIntState3;
                                    boolean zChanged = composer5.changed(mutableIntState4) | composer5.changed(i3);
                                    Object objRememberedValue4 = composer.rememberedValue();
                                    if (zChanged || objRememberedValue4 == Composer.Companion.getEmpty()) {
                                        objRememberedValue4 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$3$$ExternalSyntheticLambda2
                                            public final Object invoke() {
                                                return MainActivityKt.C01063.invoke$lambda$31$lambda$19$lambda$12$lambda$11$lambda$8$lambda$7$lambda$6(i3, mutableIntState4);
                                            }
                                        };
                                        composer5.updateRememberedValue(objRememberedValue4);
                                    }
                                    composer.endReplaceGroup();
                                    ChipKt.FilterChip(z2, (Function0) objRememberedValue4, ComposableLambdaKt.rememberComposableLambda(-225639047, z, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$3$1$1$2$1$1$2
                                        public /* bridge */ /* synthetic */ Object invoke(Object obj3, Object obj4) {
                                            invoke((Composer) obj3, ((Number) obj4).intValue());
                                            return Unit.INSTANCE;
                                        }

                                        public final void invoke(Composer composer8, int i5) {
                                            if ((i5 & 3) == 2 && composer8.getSkipping()) {
                                                composer8.skipToGroupEnd();
                                                return;
                                            }
                                            if (ComposerKt.isTraceInProgress()) {
                                                ComposerKt.traceEventStart(-225639047, i5, -1, "com.yefeng.majmax.hookprobe.manager.LogsScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:579)");
                                            }
                                            TextKt.Text--4IGK_g(str6, (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer8, 0, 0, 131070);
                                            if (ComposerKt.isTraceInProgress()) {
                                                ComposerKt.traceEventEnd();
                                            }
                                        }
                                    }, composer5, 54), (Modifier) null, false, (Function2) null, (Function2) null, (Shape) null, (SelectableChipColors) null, (SelectableChipElevation) null, (BorderStroke) null, (MutableInteractionSource) null, composer, AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP, 0, 4088);
                                    composer5 = composer;
                                    i3 = i4;
                                    mutableIntState3 = mutableIntState4;
                                    str3 = str3;
                                    str2 = str2;
                                    str4 = str4;
                                    str5 = str5;
                                    managerLanguage5 = managerLanguage5;
                                    z = true;
                                }
                                String str7 = str3;
                                String str8 = str2;
                                String str9 = str4;
                                String str10 = str5;
                                final ManagerLanguage managerLanguage6 = managerLanguage5;
                                final MutableIntState mutableIntState5 = mutableIntState3;
                                composer.endReplaceGroup();
                                boolean zLogsScreen$lambda$89 = MainActivityKt.LogsScreen$lambda$89(mutableState11);
                                composer.startReplaceGroup(1015682747);
                                boolean zChanged2 = composer.changed(mutableState11);
                                Object objRememberedValue5 = composer.rememberedValue();
                                if (zChanged2 || objRememberedValue5 == Composer.Companion.getEmpty()) {
                                    objRememberedValue5 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$3$$ExternalSyntheticLambda3
                                        public final Object invoke() {
                                            return MainActivityKt.C01063.invoke$lambda$31$lambda$19$lambda$12$lambda$11$lambda$10$lambda$9(mutableState11);
                                        }
                                    };
                                    composer.updateRememberedValue(objRememberedValue5);
                                }
                                composer.endReplaceGroup();
                                ChipKt.FilterChip(zLogsScreen$lambda$89, (Function0) objRememberedValue5, ComposableLambdaKt.rememberComposableLambda(1490291027, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$3$1$1$2$1$3
                                    public /* bridge */ /* synthetic */ Object invoke(Object obj3, Object obj4) {
                                        invoke((Composer) obj3, ((Number) obj4).intValue());
                                        return Unit.INSTANCE;
                                    }

                                    public final void invoke(Composer composer8, int i5) {
                                        if ((i5 & 3) == 2 && composer8.getSkipping()) {
                                            composer8.skipToGroupEnd();
                                            return;
                                        }
                                        if (ComposerKt.isTraceInProgress()) {
                                            ComposerKt.traceEventStart(1490291027, i5, -1, "com.yefeng.majmax.hookprobe.manager.LogsScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:582)");
                                        }
                                        TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage6, "跟随最新", "Follow latest", "最新に追従"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer8, 0, 0, 131070);
                                        if (ComposerKt.isTraceInProgress()) {
                                            ComposerKt.traceEventEnd();
                                        }
                                    }
                                }, composer, 54), (Modifier) null, false, (Function2) null, (Function2) null, (Shape) null, (SelectableChipColors) null, (SelectableChipElevation) null, (BorderStroke) null, (MutableInteractionSource) null, composer, AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP, 0, 4088);
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                composer.endNode();
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                composer.startReplaceGroup(-1640843923);
                                if (list.isEmpty()) {
                                    managerLanguage = managerLanguage6;
                                } else {
                                    managerLanguage = managerLanguage6;
                                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage6, "已载入 " + MainActivityKt.LogsScreen$lambda$107(state).size() + " / " + list.size() + " 条", "Showing " + MainActivityKt.LogsScreen$lambda$107(state).size() + " of " + list.size(), list.size() + " 件中 " + MainActivityKt.LogsScreen$lambda$107(state).size() + " 件を表示"), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getLabelMedium(), composer, 0, 0, 65530);
                                }
                                composer.endReplaceGroup();
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                composer.endNode();
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                Modifier modifierFillMaxWidth$default2 = SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null);
                                KeyboardOptions keyboardOptions = new KeyboardOptions(0, (Boolean) null, KeyboardType.INSTANCE.m2703getTextPjHm6EE(), 0, (PlatformImeOptions) null, (Boolean) null, (LocaleList) null, 123, (DefaultConstructorMarker) null);
                                composer.startReplaceGroup(-2006009026);
                                boolean zChanged3 = composer.changed(mutableIntState5) | composer.changed(mutableState) | composer.changed(mutableState2);
                                Object objRememberedValue6 = composer.rememberedValue();
                                if (zChanged3 || objRememberedValue6 == Composer.Companion.getEmpty()) {
                                    objRememberedValue6 = new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$3$$ExternalSyntheticLambda4
                                        public final Object invoke(Object obj3) {
                                            return MainActivityKt.C01063.invoke$lambda$31$lambda$19$lambda$14$lambda$13(mutableIntState5, mutableState, mutableState2, (String) obj3);
                                        }
                                    };
                                    composer.updateRememberedValue(objRememberedValue6);
                                }
                                composer.endReplaceGroup();
                                final ManagerLanguage managerLanguage7 = managerLanguage;
                                MutableIntState mutableIntState6 = mutableIntState5;
                                OutlinedTextFieldKt.OutlinedTextField(str, (Function1) objRememberedValue6, modifierFillMaxWidth$default2, false, false, (TextStyle) null, ComposableLambdaKt.rememberComposableLambda(-141954181, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$3$1$1$4
                                    public /* bridge */ /* synthetic */ Object invoke(Object obj3, Object obj4) {
                                        invoke((Composer) obj3, ((Number) obj4).intValue());
                                        return Unit.INSTANCE;
                                    }

                                    public final void invoke(Composer composer8, int i5) {
                                        if ((i5 & 3) != 2 || !composer8.getSkipping()) {
                                            if (ComposerKt.isTraceInProgress()) {
                                                ComposerKt.traceEventStart(-141954181, i5, -1, "com.yefeng.majmax.hookprobe.manager.LogsScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:598)");
                                            }
                                            TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage7, "搜索消息或事件", "Search messages or events", "メッセージやイベントを検索"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer8, 0, 0, 131070);
                                            if (ComposerKt.isTraceInProgress()) {
                                                ComposerKt.traceEventEnd();
                                                return;
                                            }
                                            return;
                                        }
                                        composer8.skipToGroupEnd();
                                    }
                                }, composer, 54), (Function2) null, (Function2) null, (Function2) null, (Function2) null, (Function2) null, (Function2) null, false, (VisualTransformation) null, keyboardOptions, (KeyboardActions) null, true, 0, 0, (MutableInteractionSource) null, (Shape) null, (TextFieldColors) null, composer, 1573248, 12779520, 0, 8224696);
                                Composer composer8 = composer;
                                boolean z3 = true;
                                Modifier modifierHorizontalScroll$default2 = ScrollKt.horizontalScroll$default(Modifier.Companion, ScrollKt.rememberScrollState(0, composer8, 0, 1), false, (FlingBehavior) null, false, 14, (Object) null);
                                Arrangement.Horizontal horizontal3 = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(f2));
                                ComposerKt.sourceInformationMarkerStart(composer8, 693286680, str8);
                                MeasurePolicy measurePolicyRowMeasurePolicy4 = RowKt.rowMeasurePolicy(horizontal3, Alignment.Companion.getTop(), composer8, 6);
                                ComposerKt.sourceInformationMarkerStart(composer8, -1323940314, str7);
                                int currentCompositeKeyHash6 = ComposablesKt.getCurrentCompositeKeyHash(composer8, 0);
                                CompositionLocalMap currentCompositionLocalMap6 = composer.getCurrentCompositionLocalMap();
                                Modifier modifierMaterializeModifier6 = ComposedModifierKt.materializeModifier(composer8, modifierHorizontalScroll$default2);
                                Function0<ComposeUiNode> constructor6 = ComposeUiNode.INSTANCE.getConstructor();
                                ComposerKt.sourceInformationMarkerStart(composer8, -692256719, str9);
                                if (!(composer.getApplier() instanceof Applier)) {
                                    ComposablesKt.invalidApplier();
                                }
                                composer.startReusableNode();
                                if (composer.getInserting()) {
                                    composer8.createNode(constructor6);
                                } else {
                                    composer.useNode();
                                }
                                Composer composer9 = Updater.constructor-impl(composer);
                                Updater.set-impl(composer9, measurePolicyRowMeasurePolicy4, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                                Updater.set-impl(composer9, currentCompositionLocalMap6, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                                Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash6 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                                if (composer9.getInserting() || !Intrinsics.areEqual(composer9.rememberedValue(), Integer.valueOf(currentCompositeKeyHash6))) {
                                    composer9.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash6));
                                    composer9.apply(Integer.valueOf(currentCompositeKeyHash6), setCompositeKeyHash6);
                                }
                                Updater.set-impl(composer9, modifierMaterializeModifier6, ComposeUiNode.INSTANCE.getSetModifier());
                                ComposerKt.sourceInformationMarkerStart(composer8, -407840262, str10);
                                RowScope rowScope2 = RowScopeInstance.INSTANCE;
                                composer8.startReplaceGroup(-1640801641);
                                Iterator<T> it = ManagerLanguageKt.logLevelFilters(managerLanguage7).iterator();
                                while (it.hasNext()) {
                                    Pair pair = (Pair) it.next();
                                    final String str11 = (String) pair.component1();
                                    final String str12 = (String) pair.component2();
                                    boolean zAreEqual = Intrinsics.areEqual(str11, MainActivityKt.LogsScreen$lambda$56(mutableIntState6) == 0 ? MainActivityKt.LogsScreen$lambda$81(mutableState15) : MainActivityKt.LogsScreen$lambda$85(mutableState14));
                                    composer8.startReplaceGroup(1015736094);
                                    final MutableIntState mutableIntState7 = mutableIntState6;
                                    final MutableState<String> mutableState16 = mutableState15;
                                    final MutableState<String> mutableState17 = mutableState14;
                                    boolean zChanged4 = composer8.changed(mutableIntState7) | composer8.changed(mutableState16) | composer8.changed(str11) | composer8.changed(mutableState17);
                                    Object objRememberedValue7 = composer.rememberedValue();
                                    if (zChanged4 || objRememberedValue7 == Composer.Companion.getEmpty()) {
                                        objRememberedValue7 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$3$$ExternalSyntheticLambda5
                                            public final Object invoke() {
                                                return MainActivityKt.C01063.invoke$lambda$31$lambda$19$lambda$18$lambda$17$lambda$16$lambda$15(str11, mutableIntState7, mutableState16, mutableState17);
                                            }
                                        };
                                        composer8.updateRememberedValue(objRememberedValue7);
                                    }
                                    composer.endReplaceGroup();
                                    ChipKt.FilterChip(zAreEqual, (Function0) objRememberedValue7, ComposableLambdaKt.rememberComposableLambda(-674673661, z3, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$3$1$1$5$1$2
                                        public /* bridge */ /* synthetic */ Object invoke(Object obj3, Object obj4) {
                                            invoke((Composer) obj3, ((Number) obj4).intValue());
                                            return Unit.INSTANCE;
                                        }

                                        public final void invoke(Composer composer10, int i5) {
                                            if ((i5 & 3) == 2 && composer10.getSkipping()) {
                                                composer10.skipToGroupEnd();
                                                return;
                                            }
                                            if (ComposerKt.isTraceInProgress()) {
                                                ComposerKt.traceEventStart(-674673661, i5, -1, "com.yefeng.majmax.hookprobe.manager.LogsScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:607)");
                                            }
                                            TextKt.Text--4IGK_g(str12, (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer10, 0, 0, 131070);
                                            if (ComposerKt.isTraceInProgress()) {
                                                ComposerKt.traceEventEnd();
                                            }
                                        }
                                    }, composer8, 54), (Modifier) null, false, (Function2) null, (Function2) null, (Shape) null, (SelectableChipColors) null, (SelectableChipElevation) null, (BorderStroke) null, (MutableInteractionSource) null, composer, AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP, 0, 4088);
                                    composer8 = composer;
                                    mutableState14 = mutableState17;
                                    mutableState15 = mutableState16;
                                    mutableIntState6 = mutableIntState7;
                                    z3 = true;
                                }
                                MutableIntState mutableIntState8 = mutableIntState6;
                                composer.endReplaceGroup();
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                composer.endNode();
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                composer.startReplaceGroup(-2005972514);
                                if (list.isEmpty()) {
                                    if (MainActivityKt.LogsScreen$lambda$56(mutableIntState8) == 0) {
                                        managerLanguage3 = managerLanguage7;
                                        strTr = ManagerLanguageKt.tr(managerLanguage3, "尚未收到游戏 Hook 事件；请确认 LSPosed 已启用模块并重启游戏", "No hook events received yet. Check that the module is enabled in LSPosed, then restart the game.", "ゲームの Hook イベントはまだ届いていません。LSPosed でモジュールを有効にしてゲームを再起動してください。");
                                    } else {
                                        managerLanguage3 = managerLanguage7;
                                        strTr = ManagerLanguageKt.tr(managerLanguage3, "助手尚未运行，或还没有产生诊断事件", "The assistant has not run yet, or has produced no diagnostic events.", "アシストはまだ実行されていないか、診断イベントがありません。");
                                    }
                                    managerLanguage2 = managerLanguage3;
                                    TextKt.Text--4IGK_g(strTr, (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getBodySmall(), composer, 0, 0, 65530);
                                } else {
                                    managerLanguage2 = managerLanguage7;
                                }
                                composer.endReplaceGroup();
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                composer.endNode();
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                composer.startReplaceGroup(-1624707749);
                                if (MainActivityKt.LogsScreen$lambda$65(mutableState6)) {
                                    obj = null;
                                    f = 0.0f;
                                    i2 = 1;
                                    ProgressIndicatorKt.LinearProgressIndicator-rIrjwxo(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), 0L, 0L, 0, 0.0f, composer, 6, 30);
                                } else {
                                    obj = null;
                                    f = 0.0f;
                                    i2 = 1;
                                }
                                composer.endReplaceGroup();
                                if (MainActivityKt.LogsScreen$lambda$65(mutableState6) && list.isEmpty()) {
                                    composer.startReplaceGroup(1173777385);
                                    ManagerLanguage managerLanguage8 = managerLanguage2;
                                    MainActivityKt.EmptyState(ManagerLanguageKt.tr(managerLanguage8, "正在读取日志…", "Loading logs…", "ログを読み込み中…"), ManagerLanguageKt.tr(managerLanguage8, "页面已就绪，日志将在读取完成后显示。", "Entries will appear when loading finishes.", "読み込みが終わるとログを表示します。"), composer, 0);
                                    composer.endReplaceGroup();
                                } else {
                                    final ManagerLanguage managerLanguage9 = managerLanguage2;
                                    if (MainActivityKt.LogsScreen$lambda$107(state).isEmpty()) {
                                        composer.startReplaceGroup(1174035367);
                                        MainActivityKt.EmptyState(ManagerLanguageKt.tr(managerLanguage9, "暂无匹配日志", "No matching entries", "一致するログはありません"), list.isEmpty() ? ManagerLanguageKt.tr(managerLanguage9, "可刷新页面，或在游戏/助手运行后再次查看。", "Refresh the page, or look again once the game or the assistant has run.", "ページを更新するか、ゲームやアシストの実行後に再度ご確認ください。") : ManagerLanguageKt.tr(managerLanguage9, "调整搜索内容或级别筛选。", "Adjust the search text or the level filter.", "検索語やレベル絞り込みを変更してください。"), composer, 0);
                                        composer.endReplaceGroup();
                                    } else {
                                        composer.startReplaceGroup(1174749700);
                                        Modifier modifierFillMaxWidth$default3 = SizeKt.fillMaxWidth$default(ColumnScope.weight$default(columnScope, Modifier.Companion, 1.0f, false, 2, (Object) null), f, i2, obj);
                                        PaddingValues paddingValues = PaddingKt.PaddingValues-YgX7TsA(ManagerLayout.INSTANCE.m3554getPagePaddingD9Ej5fM(), Dp.m2987constructorimpl(f2));
                                        Arrangement.Vertical vertical2 = Arrangement.INSTANCE.spacedBy-0680j_4(ManagerLayout.INSTANCE.m3552getContentGapD9Ej5fM());
                                        composer.startReplaceGroup(-1624661812);
                                        boolean zChanged5 = composer.changed(state) | composer.changed(managerLanguage9);
                                        Object objRememberedValue8 = composer.rememberedValue();
                                        if (zChanged5 || objRememberedValue8 == Composer.Companion.getEmpty()) {
                                            objRememberedValue8 = new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$3$$ExternalSyntheticLambda6
                                                public final Object invoke(Object obj3) {
                                                    return MainActivityKt.C01063.invoke$lambda$31$lambda$30$lambda$29(state, managerLanguage9, (LazyListScope) obj3);
                                                }
                                            };
                                            composer.updateRememberedValue(objRememberedValue8);
                                        }
                                        composer.endReplaceGroup();
                                        LazyDslKt.LazyColumn(modifierFillMaxWidth$default3, lazyListState, paddingValues, false, vertical2, (Alignment.Horizontal) null, (FlingBehavior) null, false, (Function1) objRememberedValue8, composer, 24960, 232);
                                        composer.endReplaceGroup();
                                    }
                                }
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                composer.endNode();
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            }

                            /* JADX INFO: Access modifiers changed from: private */
                            public static final Unit invoke$lambda$31$lambda$19$lambda$5$lambda$1$lambda$0(MutableState mutableState, MutableState mutableState2, MutableState mutableState3) {
                                MainActivityKt.LogsScreen$lambda$99(mutableState, false);
                                MainActivityKt.LogsScreen$lambda$105(mutableState2, false);
                                MainActivityKt.LogsScreen$lambda$96(mutableState3, true);
                                return Unit.INSTANCE;
                            }

                            /* JADX INFO: Access modifiers changed from: private */
                            public static final Unit invoke$lambda$31$lambda$19$lambda$5$lambda$4$lambda$3(MutableState mutableState) {
                                MainActivityKt.LogsScreen$lambda$93(mutableState, true);
                                return Unit.INSTANCE;
                            }

                            /* JADX INFO: Access modifiers changed from: private */
                            public static final Unit invoke$lambda$31$lambda$19$lambda$12$lambda$11$lambda$8$lambda$7$lambda$6(int i, MutableIntState mutableIntState) {
                                MainActivityKt.LogsScreen$lambda$57(mutableIntState, i);
                                return Unit.INSTANCE;
                            }

                            /* JADX INFO: Access modifiers changed from: private */
                            public static final Unit invoke$lambda$31$lambda$19$lambda$12$lambda$11$lambda$10$lambda$9(MutableState mutableState) {
                                MainActivityKt.LogsScreen$lambda$90(mutableState, !MainActivityKt.LogsScreen$lambda$89(mutableState));
                                return Unit.INSTANCE;
                            }

                            /* JADX INFO: Access modifiers changed from: private */
                            public static final Unit invoke$lambda$31$lambda$19$lambda$14$lambda$13(MutableIntState mutableIntState, MutableState mutableState, MutableState mutableState2, String str) {
                                Intrinsics.checkNotNullParameter(str, "it");
                                if (MainActivityKt.LogsScreen$lambda$56(mutableIntState) == 0) {
                                    MainActivityKt.LogsScreen$lambda$74(mutableState, str);
                                } else {
                                    MainActivityKt.LogsScreen$lambda$78(mutableState2, str);
                                }
                                return Unit.INSTANCE;
                            }

                            /* JADX INFO: Access modifiers changed from: private */
                            public static final Unit invoke$lambda$31$lambda$19$lambda$18$lambda$17$lambda$16$lambda$15(String str, MutableIntState mutableIntState, MutableState mutableState, MutableState mutableState2) {
                                if (MainActivityKt.LogsScreen$lambda$56(mutableIntState) == 0) {
                                    MainActivityKt.LogsScreen$lambda$82(mutableState, str);
                                } else {
                                    MainActivityKt.LogsScreen$lambda$86(mutableState2, str);
                                }
                                return Unit.INSTANCE;
                            }

                            /* JADX INFO: Access modifiers changed from: private */
                            public static final Unit invoke$lambda$31$lambda$30$lambda$29(State state, final ManagerLanguage managerLanguage, LazyListScope lazyListScope) {
                                Intrinsics.checkNotNullParameter(lazyListScope, "$this$LazyColumn");
                                final List listLogsScreen$lambda$107 = MainActivityKt.LogsScreen$lambda$107(state);
                                final Function1 function1 = new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$3$$ExternalSyntheticLambda7
                                    public final Object invoke(Object obj) {
                                        return MainActivityKt.C01063.invoke$lambda$31$lambda$30$lambda$29$lambda$20((DiagnosticRecord) obj);
                                    }
                                };
                                final Function1 function2 = new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$3$$ExternalSyntheticLambda8
                                    public final Object invoke(Object obj) {
                                        return MainActivityKt.C01063.invoke$lambda$31$lambda$30$lambda$29$lambda$21((DiagnosticRecord) obj);
                                    }
                                };
                                lazyListScope.items(listLogsScreen$lambda$107.size(), new Function1<Integer, Object>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$3$invoke$lambda$31$lambda$30$lambda$29$$inlined$items$1
                                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                    {
                                        super(1);
                                    }

                                    public /* bridge */ /* synthetic */ Object invoke(Object obj) {
                                        return invoke(((Number) obj).intValue());
                                    }

                                    public final Object invoke(int i) {
                                        return function1.invoke(listLogsScreen$lambda$107.get(i));
                                    }
                                }, new Function1<Integer, Object>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$3$invoke$lambda$31$lambda$30$lambda$29$$inlined$items$2
                                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                    {
                                        super(1);
                                    }

                                    public /* bridge */ /* synthetic */ Object invoke(Object obj) {
                                        return invoke(((Number) obj).intValue());
                                    }

                                    public final Object invoke(int i) {
                                        return function2.invoke(listLogsScreen$lambda$107.get(i));
                                    }
                                }, ComposableLambdaKt.composableLambdaInstance(-632812321, true, new Function4<LazyItemScope, Integer, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$3$invoke$lambda$31$lambda$30$lambda$29$$inlined$items$3
                                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                    {
                                        super(4);
                                    }

                                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3, Object obj4) {
                                        invoke((LazyItemScope) obj, ((Number) obj2).intValue(), (Composer) obj3, ((Number) obj4).intValue());
                                        return Unit.INSTANCE;
                                    }

                                    public final void invoke(LazyItemScope lazyItemScope, int i, Composer composer, int i2) {
                                        int i3;
                                        final long j;
                                        ComposerKt.sourceInformation(composer, "C152@7074L22:LazyDsl.kt#428nma");
                                        if ((i2 & 6) == 0) {
                                            i3 = (composer.changed(lazyItemScope) ? 4 : 2) | i2;
                                        } else {
                                            i3 = i2;
                                        }
                                        if ((i2 & 48) == 0) {
                                            i3 |= composer.changed(i) ? 32 : 16;
                                        }
                                        if ((i3 & 147) == 146 && composer.getSkipping()) {
                                            composer.skipToGroupEnd();
                                            return;
                                        }
                                        if (ComposerKt.isTraceInProgress()) {
                                            ComposerKt.traceEventStart(-632812321, i3, -1, "androidx.compose.foundation.lazy.items.<anonymous> (LazyDsl.kt:152)");
                                        }
                                        final DiagnosticRecord diagnosticRecord = (DiagnosticRecord) listLogsScreen$lambda$107.get(i);
                                        composer.startReplaceGroup(1425633741);
                                        Object[] objArr = {diagnosticRecord.getSession(), Long.valueOf(diagnosticRecord.getSeq()), diagnosticRecord.getCode()};
                                        composer.startReplaceGroup(1015818068);
                                        MainActivityKt$LogsScreen$3$1$2$1$3$expanded$2$1 mainActivityKt$LogsScreen$3$1$2$1$3$expanded$2$1RememberedValue = composer.rememberedValue();
                                        if (mainActivityKt$LogsScreen$3$1$2$1$3$expanded$2$1RememberedValue == Composer.Companion.getEmpty()) {
                                            mainActivityKt$LogsScreen$3$1$2$1$3$expanded$2$1RememberedValue = new Function0<MutableState<Boolean>>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$3$1$2$1$3$expanded$2$1
                                                /* JADX INFO: renamed from: invoke, reason: merged with bridge method [inline-methods] */
                                                public final MutableState<Boolean> m3542invoke() {
                                                    return SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                                                }
                                            };
                                            composer.updateRememberedValue(mainActivityKt$LogsScreen$3$1$2$1$3$expanded$2$1RememberedValue);
                                        }
                                        composer.endReplaceGroup();
                                        final MutableState mutableState = (MutableState) RememberSaveableKt.rememberSaveable(objArr, (Saver) null, (String) null, (Function0) mainActivityKt$LogsScreen$3$1$2$1$3$expanded$2$1RememberedValue, composer, 3072, 6);
                                        long timeUtcMs = diagnosticRecord.getTimeUtcMs();
                                        composer.startReplaceGroup(1015820303);
                                        boolean zChanged = composer.changed(timeUtcMs) | composer.changed(managerLanguage);
                                        Object objRememberedValue = composer.rememberedValue();
                                        if (zChanged || objRememberedValue == Composer.Companion.getEmpty()) {
                                            objRememberedValue = ManagerLanguageKt.formatManagerDateTime(diagnosticRecord.getTimeUtcMs(), managerLanguage);
                                            composer.updateRememberedValue(objRememberedValue);
                                        }
                                        final String str = (String) objRememberedValue;
                                        composer.endReplaceGroup();
                                        String level = diagnosticRecord.getLevel();
                                        if (Intrinsics.areEqual(level, "ERROR")) {
                                            composer.startReplaceGroup(1015826816);
                                            j = MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getError-0d7_KjU();
                                            composer.endReplaceGroup();
                                        } else if (Intrinsics.areEqual(level, "WARN")) {
                                            composer.startReplaceGroup(1015829059);
                                            j = MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getTertiary-0d7_KjU();
                                            composer.endReplaceGroup();
                                        } else {
                                            composer.startReplaceGroup(1015831330);
                                            j = MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getOutline-0d7_KjU();
                                            composer.endReplaceGroup();
                                        }
                                        Modifier modifierClip = ClipKt.clip(Modifier.Companion, ManagerLayout.INSTANCE.getCardShape());
                                        composer.startReplaceGroup(1015835828);
                                        boolean zChanged2 = composer.changed(j);
                                        Object objRememberedValue2 = composer.rememberedValue();
                                        if (zChanged2 || objRememberedValue2 == Composer.Companion.getEmpty()) {
                                            objRememberedValue2 = (Function1) new Function1<ContentDrawScope, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$3$1$2$1$3$1$1
                                                public /* bridge */ /* synthetic */ Object invoke(Object obj) {
                                                    invoke((ContentDrawScope) obj);
                                                    return Unit.INSTANCE;
                                                }

                                                public final void invoke(ContentDrawScope contentDrawScope) {
                                                    Intrinsics.checkNotNullParameter(contentDrawScope, "$this$drawWithContent");
                                                    contentDrawScope.drawContent();
                                                    DrawScope.m928drawRectnJ9OG0$default(contentDrawScope, j, 0L, androidx.compose.ui.geometry.SizeKt.Size(contentDrawScope.mo1701toPx0680j_4(Dp.m2987constructorimpl(3)), Size.m201getHeightimpl(contentDrawScope.mo934getSizeNHjbRc())), 0.0f, null, null, 0, 122, null);
                                                }
                                            };
                                            composer.updateRememberedValue(objRememberedValue2);
                                        }
                                        composer.endReplaceGroup();
                                        Modifier modifierDrawWithContent = DrawModifierKt.drawWithContent(modifierClip, (Function1) objRememberedValue2);
                                        composer.startReplaceGroup(1015840979);
                                        boolean zChanged3 = composer.changed(mutableState);
                                        Object objRememberedValue3 = composer.rememberedValue();
                                        if (zChanged3 || objRememberedValue3 == Composer.Companion.getEmpty()) {
                                            objRememberedValue3 = (Function0) new Function0<Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$3$1$2$1$3$2$1
                                                public /* bridge */ /* synthetic */ Object invoke() {
                                                    m3541invoke();
                                                    return Unit.INSTANCE;
                                                }

                                                /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
                                                public final void m3541invoke() {
                                                    MutableState<Boolean> mutableState2 = mutableState;
                                                    MainActivityKt.C01063.invoke$lambda$31$lambda$30$lambda$29$lambda$28$lambda$24(mutableState2, !MainActivityKt.C01063.invoke$lambda$31$lambda$30$lambda$29$lambda$28$lambda$23(mutableState2));
                                                }
                                            };
                                            composer.updateRememberedValue(objRememberedValue3);
                                        }
                                        composer.endReplaceGroup();
                                        final ManagerLanguage managerLanguage2 = managerLanguage;
                                        ManagerLayoutKt.ManagerCard(modifierDrawWithContent, null, (Function0) objRememberedValue3, ComposableLambdaKt.rememberComposableLambda(-1324582299, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$3$1$2$1$3$3
                                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                                invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                                return Unit.INSTANCE;
                                            }

                                            public final void invoke(ColumnScope columnScope, Composer composer2, int i4) {
                                                Intrinsics.checkNotNullParameter(columnScope, "$this$ManagerCard");
                                                if ((i4 & 17) == 16 && composer2.getSkipping()) {
                                                    composer2.skipToGroupEnd();
                                                    return;
                                                }
                                                if (ComposerKt.isTraceInProgress()) {
                                                    ComposerKt.traceEventStart(-1324582299, i4, -1, "com.yefeng.majmax.hookprobe.manager.LogsScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:660)");
                                                }
                                                Arrangement.Horizontal horizontal = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(8));
                                                Arrangement.Vertical vertical = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(4));
                                                final String str2 = str;
                                                final DiagnosticRecord diagnosticRecord2 = diagnosticRecord;
                                                FlowLayoutKt.FlowRow((Modifier) null, horizontal, vertical, 0, 0, (FlowRowOverflow) null, ComposableLambdaKt.rememberComposableLambda(-1723726838, true, new Function3<FlowRowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$3$1$2$1$3$3.1
                                                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                                        invoke((FlowRowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                                        return Unit.INSTANCE;
                                                    }

                                                    public final void invoke(FlowRowScope flowRowScope, Composer composer3, int i5) {
                                                        BadgeTone badgeTone;
                                                        Intrinsics.checkNotNullParameter(flowRowScope, "$this$FlowRow");
                                                        if ((i5 & 17) != 16 || !composer3.getSkipping()) {
                                                            if (ComposerKt.isTraceInProgress()) {
                                                                ComposerKt.traceEventStart(-1723726838, i5, -1, "com.yefeng.majmax.hookprobe.manager.LogsScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:662)");
                                                            }
                                                            TextKt.Text--4IGK_g(str2, (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer3, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer3, MaterialTheme.$stable).getLabelSmall(), composer3, 0, 0, 65530);
                                                            String level2 = diagnosticRecord2.getLevel();
                                                            String level3 = diagnosticRecord2.getLevel();
                                                            if (Intrinsics.areEqual(level3, "ERROR")) {
                                                                badgeTone = BadgeTone.Error;
                                                            } else {
                                                                badgeTone = Intrinsics.areEqual(level3, "WARN") ? BadgeTone.Warning : BadgeTone.Neutral;
                                                            }
                                                            ManagerLayoutKt.ManagerBadge(level2, false, badgeTone, composer3, 0, 2);
                                                            TextKt.Text--4IGK_g(diagnosticRecord2.getComponent(), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer3, MaterialTheme.$stable).getPrimary-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer3, MaterialTheme.$stable).getLabelSmall(), composer3, 0, 0, 65530);
                                                            if (ComposerKt.isTraceInProgress()) {
                                                                ComposerKt.traceEventEnd();
                                                                return;
                                                            }
                                                            return;
                                                        }
                                                        composer3.skipToGroupEnd();
                                                    }
                                                }, composer2, 54), composer2, 1573296, 57);
                                                TextKt.Text--4IGK_g(ManagerLogQueryKt.summary(diagnosticRecord, managerLanguage2), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer2, 0, 0, 131070);
                                                if (MainActivityKt.C01063.invoke$lambda$31$lambda$30$lambda$29$lambda$28$lambda$23(mutableState)) {
                                                    composer2.startReplaceGroup(281063480);
                                                    final ManagerLanguage managerLanguage3 = managerLanguage2;
                                                    final DiagnosticRecord diagnosticRecord3 = diagnosticRecord;
                                                    SelectionContainerKt.SelectionContainer((Modifier) null, ComposableLambdaKt.rememberComposableLambda(-1862854621, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$3$1$2$1$3$3.2
                                                        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                                            invoke((Composer) obj, ((Number) obj2).intValue());
                                                            return Unit.INSTANCE;
                                                        }

                                                        public final void invoke(Composer composer3, int i5) {
                                                            if ((i5 & 3) != 2 || !composer3.getSkipping()) {
                                                                if (ComposerKt.isTraceInProgress()) {
                                                                    ComposerKt.traceEventStart(-1862854621, i5, -1, "com.yefeng.majmax.hookprobe.manager.LogsScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:671)");
                                                                }
                                                                ManagerLanguage managerLanguage4 = managerLanguage3;
                                                                DiagnosticRecord diagnosticRecord4 = diagnosticRecord3;
                                                                ComposerKt.sourceInformationMarkerStart(composer3, -483455358, "CC(Column)P(2,3,1)86@4330L61,87@4396L133:Column.kt#2w3rfo");
                                                                Modifier modifier = Modifier.Companion;
                                                                MeasurePolicy measurePolicyColumnMeasurePolicy = ColumnKt.columnMeasurePolicy(Arrangement.INSTANCE.getTop(), Alignment.Companion.getStart(), composer3, 0);
                                                                ComposerKt.sourceInformationMarkerStart(composer3, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                                                                int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composer3, 0);
                                                                CompositionLocalMap currentCompositionLocalMap = composer3.getCurrentCompositionLocalMap();
                                                                Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composer3, modifier);
                                                                Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
                                                                ComposerKt.sourceInformationMarkerStart(composer3, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                                                                if (!(composer3.getApplier() instanceof Applier)) {
                                                                    ComposablesKt.invalidApplier();
                                                                }
                                                                composer3.startReusableNode();
                                                                if (composer3.getInserting()) {
                                                                    composer3.createNode(constructor);
                                                                } else {
                                                                    composer3.useNode();
                                                                }
                                                                Composer composer4 = Updater.constructor-impl(composer3);
                                                                Updater.set-impl(composer4, measurePolicyColumnMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                                                                Updater.set-impl(composer4, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                                                                Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                                                                if (composer4.getInserting() || !Intrinsics.areEqual(composer4.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                                                                    composer4.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                                                                    composer4.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                                                                }
                                                                Updater.set-impl(composer4, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
                                                                ComposerKt.sourceInformationMarkerStart(composer3, -384784025, "C88@4444L9:Column.kt#2w3rfo");
                                                                ColumnScope columnScope2 = ColumnScopeInstance.INSTANCE;
                                                                TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage4, "事件：" + diagnosticRecord4.getCode() + " · 会话：" + diagnosticRecord4.getSession() + " · 序号：" + diagnosticRecord4.getSeq(), "Event: " + diagnosticRecord4.getCode() + " · Session: " + diagnosticRecord4.getSession() + " · Seq: " + diagnosticRecord4.getSeq(), "イベント: " + diagnosticRecord4.getCode() + " · セッション: " + diagnosticRecord4.getSession() + " · 連番: " + diagnosticRecord4.getSeq()), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer3, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, FontFamily.INSTANCE.getMonospace(), 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer3, MaterialTheme.$stable).getBodySmall(), composer3, 0, 0, 65466);
                                                                composer3.startReplaceGroup(-1937727323);
                                                                if (diagnosticRecord4.getFields().length() > 0) {
                                                                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage4, "诊断字段：" + diagnosticRecord4.getFields(), "Fields: " + diagnosticRecord4.getFields(), "診断フィールド: " + diagnosticRecord4.getFields()), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer3, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, FontFamily.INSTANCE.getMonospace(), 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer3, MaterialTheme.$stable).getBodySmall(), composer3, 0, 0, 65466);
                                                                }
                                                                composer3.endReplaceGroup();
                                                                ComposerKt.sourceInformationMarkerEnd(composer3);
                                                                composer3.endNode();
                                                                ComposerKt.sourceInformationMarkerEnd(composer3);
                                                                ComposerKt.sourceInformationMarkerEnd(composer3);
                                                                ComposerKt.sourceInformationMarkerEnd(composer3);
                                                                if (ComposerKt.isTraceInProgress()) {
                                                                    ComposerKt.traceEventEnd();
                                                                    return;
                                                                }
                                                                return;
                                                            }
                                                            composer3.skipToGroupEnd();
                                                        }
                                                    }, composer2, 54), composer2, 48, 1);
                                                    composer2.endReplaceGroup();
                                                } else {
                                                    composer2.startReplaceGroup(282448436);
                                                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage2, "点按查看诊断详情", "Tap to see details", "タップで診断の詳細を表示"), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer2, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer2, MaterialTheme.$stable).getLabelSmall(), composer2, 0, 0, 65530);
                                                    composer2.endReplaceGroup();
                                                }
                                                if (ComposerKt.isTraceInProgress()) {
                                                    ComposerKt.traceEventEnd();
                                                }
                                            }
                                        }, composer, 54), composer, 3072, 2);
                                        composer.endReplaceGroup();
                                        if (ComposerKt.isTraceInProgress()) {
                                            ComposerKt.traceEventEnd();
                                        }
                                    }
                                }));
                                return Unit.INSTANCE;
                            }

                            /* JADX INFO: Access modifiers changed from: private */
                            public static final Object invoke$lambda$31$lambda$30$lambda$29$lambda$20(DiagnosticRecord diagnosticRecord) {
                                Intrinsics.checkNotNullParameter(diagnosticRecord, "it");
                                return diagnosticRecord.getSession() + ":" + diagnosticRecord.getSeq();
                            }

                            /* JADX INFO: Access modifiers changed from: private */
                            public static final Object invoke$lambda$31$lambda$30$lambda$29$lambda$21(DiagnosticRecord diagnosticRecord) {
                                Intrinsics.checkNotNullParameter(diagnosticRecord, "it");
                                return "diagnostic";
                            }

                            /* JADX INFO: Access modifiers changed from: private */
                            public static final boolean invoke$lambda$31$lambda$30$lambda$29$lambda$28$lambda$23(MutableState<Boolean> mutableState) {
                                return ((Boolean) ((State) mutableState).getValue()).booleanValue();
                            }

                            /* JADX INFO: Access modifiers changed from: private */
                            public static final void invoke$lambda$31$lambda$30$lambda$29$lambda$28$lambda$24(MutableState<Boolean> mutableState, boolean z) {
                                mutableState.setValue(Boolean.valueOf(z));
                            }
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final Unit LogsScreen$lambda$110$lambda$109(MutableState mutableState, MutableState mutableState2) {
                            if (!LogsScreen$lambda$101(mutableState)) {
                                LogsScreen$lambda$96(mutableState2, false);
                            }
                            return Unit.INSTANCE;
                        }

                        /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$8, reason: invalid class name */
                        /* JADX INFO: compiled from: MainActivity.kt */
                        @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
                        static final class AnonymousClass8 implements Function2<Composer, Integer, Unit> {
                            final /* synthetic */ MutableState<List<DiagnosticRecord>> $assistantLines$delegate;
                            final /* synthetic */ MutableState<Boolean> $clearAll$delegate;
                            final /* synthetic */ MutableState<Boolean> $clearBusy$delegate;
                            final /* synthetic */ MutableState<Boolean> $clearError$delegate;
                            final /* synthetic */ String $currentLabel;
                            final /* synthetic */ MutableState<List<DiagnosticRecord>> $hookLines$delegate;
                            final /* synthetic */ ManagerLanguage $language;
                            final /* synthetic */ List<DiagnosticRecord> $lines;

                            AnonymousClass8(ManagerLanguage managerLanguage, MutableState<Boolean> mutableState, MutableState<Boolean> mutableState2, String str, List<DiagnosticRecord> list, MutableState<List<DiagnosticRecord>> mutableState3, MutableState<List<DiagnosticRecord>> mutableState4, MutableState<Boolean> mutableState5) {
                                this.$language = managerLanguage;
                                this.$clearAll$delegate = mutableState;
                                this.$clearBusy$delegate = mutableState2;
                                this.$currentLabel = str;
                                this.$lines = list;
                                this.$hookLines$delegate = mutableState3;
                                this.$assistantLines$delegate = mutableState4;
                                this.$clearError$delegate = mutableState5;
                            }

                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                invoke((Composer) obj, ((Number) obj2).intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(Composer composer, int i) {
                                if ((i & 3) == 2 && composer.getSkipping()) {
                                    composer.skipToGroupEnd();
                                    return;
                                }
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(-529305719, i, -1, "com.yefeng.majmax.hookprobe.manager.LogsScreen.<anonymous> (MainActivity.kt:710)");
                                }
                                Modifier modifierVerticalScroll$default = ScrollKt.verticalScroll$default(Modifier.Companion, ScrollKt.rememberScrollState(0, composer, 0, 1), false, (FlingBehavior) null, false, 14, (Object) null);
                                Arrangement.Vertical vertical = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(12));
                                final ManagerLanguage managerLanguage = this.$language;
                                final MutableState<Boolean> mutableState = this.$clearAll$delegate;
                                MutableState<Boolean> mutableState2 = this.$clearBusy$delegate;
                                final String str = this.$currentLabel;
                                final List<DiagnosticRecord> list = this.$lines;
                                final MutableState<List<DiagnosticRecord>> mutableState3 = this.$hookLines$delegate;
                                final MutableState<List<DiagnosticRecord>> mutableState4 = this.$assistantLines$delegate;
                                MutableState<Boolean> mutableState5 = this.$clearError$delegate;
                                ComposerKt.sourceInformationMarkerStart(composer, -483455358, "CC(Column)P(2,3,1)86@4330L61,87@4396L133:Column.kt#2w3rfo");
                                MeasurePolicy measurePolicyColumnMeasurePolicy = ColumnKt.columnMeasurePolicy(vertical, Alignment.Companion.getStart(), composer, 6);
                                ComposerKt.sourceInformationMarkerStart(composer, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                                int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composer, 0);
                                CompositionLocalMap currentCompositionLocalMap = composer.getCurrentCompositionLocalMap();
                                Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composer, modifierVerticalScroll$default);
                                Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
                                ComposerKt.sourceInformationMarkerStart(composer, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                                if (!(composer.getApplier() instanceof Applier)) {
                                    ComposablesKt.invalidApplier();
                                }
                                composer.startReusableNode();
                                if (composer.getInserting()) {
                                    composer.createNode(constructor);
                                } else {
                                    composer.useNode();
                                }
                                Composer composer2 = Updater.constructor-impl(composer);
                                Updater.set-impl(composer2, measurePolicyColumnMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                                Updater.set-impl(composer2, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                                Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                                if (composer2.getInserting() || !Intrinsics.areEqual(composer2.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                                    composer2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                                    composer2.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                                }
                                Updater.set-impl(composer2, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
                                ComposerKt.sourceInformationMarkerStart(composer, -384784025, "C88@4444L9:Column.kt#2w3rfo");
                                ColumnScope columnScope = ColumnScopeInstance.INSTANCE;
                                boolean z = !MainActivityKt.LogsScreen$lambda$98(mutableState);
                                boolean z2 = !MainActivityKt.LogsScreen$lambda$101(mutableState2);
                                Modifier modifierFillMaxWidth$default = SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null);
                                composer.startReplaceGroup(-1624527694);
                                Object objRememberedValue = composer.rememberedValue();
                                if (objRememberedValue == Composer.Companion.getEmpty()) {
                                    objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$8$$ExternalSyntheticLambda0
                                        public final Object invoke() {
                                            return MainActivityKt.AnonymousClass8.invoke$lambda$4$lambda$1$lambda$0(mutableState);
                                        }
                                    };
                                    composer.updateRememberedValue(objRememberedValue);
                                }
                                composer.endReplaceGroup();
                                ChipKt.FilterChip(z, (Function0) objRememberedValue, ComposableLambdaKt.rememberComposableLambda(796636992, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$8$1$2
                                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                        invoke((Composer) obj, ((Number) obj2).intValue());
                                        return Unit.INSTANCE;
                                    }

                                    public final void invoke(Composer composer3, int i2) {
                                        if ((i2 & 3) != 2 || !composer3.getSkipping()) {
                                            if (ComposerKt.isTraceInProgress()) {
                                                ComposerKt.traceEventStart(796636992, i2, -1, "com.yefeng.majmax.hookprobe.manager.LogsScreen.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:713)");
                                            }
                                            TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage, "当前分类：" + str + "（" + list.size() + " 条）", "This category: " + str + " (" + list.size() + ")", "この分類: " + str + "（" + list.size() + " 件）"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer3, 0, 0, 131070);
                                            if (ComposerKt.isTraceInProgress()) {
                                                ComposerKt.traceEventEnd();
                                                return;
                                            }
                                            return;
                                        }
                                        composer3.skipToGroupEnd();
                                    }
                                }, composer, 54), modifierFillMaxWidth$default, z2, (Function2) null, (Function2) null, (Shape) null, (SelectableChipColors) null, (SelectableChipElevation) null, (BorderStroke) null, (MutableInteractionSource) null, composer, 3504, 0, 4064);
                                boolean zLogsScreen$lambda$98 = MainActivityKt.LogsScreen$lambda$98(mutableState);
                                boolean z3 = !MainActivityKt.LogsScreen$lambda$101(mutableState2);
                                Modifier modifierFillMaxWidth$default2 = SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null);
                                composer.startReplaceGroup(-1624513615);
                                Object objRememberedValue2 = composer.rememberedValue();
                                if (objRememberedValue2 == Composer.Companion.getEmpty()) {
                                    objRememberedValue2 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$8$$ExternalSyntheticLambda1
                                        public final Object invoke() {
                                            return MainActivityKt.AnonymousClass8.invoke$lambda$4$lambda$3$lambda$2(mutableState);
                                        }
                                    };
                                    composer.updateRememberedValue(objRememberedValue2);
                                }
                                composer.endReplaceGroup();
                                ChipKt.FilterChip(zLogsScreen$lambda$98, (Function0) objRememberedValue2, ComposableLambdaKt.rememberComposableLambda(-522118039, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$8$1$4
                                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                        invoke((Composer) obj, ((Number) obj2).intValue());
                                        return Unit.INSTANCE;
                                    }

                                    public final void invoke(Composer composer3, int i2) {
                                        if ((i2 & 3) != 2 || !composer3.getSkipping()) {
                                            if (ComposerKt.isTraceInProgress()) {
                                                ComposerKt.traceEventStart(-522118039, i2, -1, "com.yefeng.majmax.hookprobe.manager.LogsScreen.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:719)");
                                            }
                                            TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage, "全部日志（" + (MainActivityKt.LogsScreen$lambda$59(mutableState3).size() + MainActivityKt.LogsScreen$lambda$62(mutableState4).size()) + " 条）", "All logs (" + (MainActivityKt.LogsScreen$lambda$59(mutableState3).size() + MainActivityKt.LogsScreen$lambda$62(mutableState4).size()) + ")", "すべてのログ（" + (MainActivityKt.LogsScreen$lambda$59(mutableState3).size() + MainActivityKt.LogsScreen$lambda$62(mutableState4).size()) + " 件）"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer3, 0, 0, 131070);
                                            if (ComposerKt.isTraceInProgress()) {
                                                ComposerKt.traceEventEnd();
                                                return;
                                            }
                                            return;
                                        }
                                        composer3.skipToGroupEnd();
                                    }
                                }, composer, 54), modifierFillMaxWidth$default2, z3, (Function2) null, (Function2) null, (Shape) null, (SelectableChipColors) null, (SelectableChipElevation) null, (BorderStroke) null, (MutableInteractionSource) null, composer, 3504, 0, 4064);
                                TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage, "将删除所选范围的全部历史日志，包括被搜索或级别筛选隐藏的记录。清理后无法恢复，新日志仍会正常记录。", "Every historical entry in the selected scope is deleted, including those hidden by the search or the level filter. This cannot be undone; new entries are still recorded normally.", "選択した範囲の過去ログをすべて削除します。検索やレベル絞り込みで非表示の記録も対象です。消去は元に戻せませんが、新しいログはこれまでどおり記録されます。"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer, 0, 0, 131070);
                                composer.startReplaceGroup(-1624484122);
                                if (MainActivityKt.LogsScreen$lambda$104(mutableState5)) {
                                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage, "清理失败，请重试。", "Clearing failed. Try again.", "消去に失敗しました。もう一度お試しください。"), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getError-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer, 0, 0, 131066);
                                }
                                composer.endReplaceGroup();
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                composer.endNode();
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            }

                            /* JADX INFO: Access modifiers changed from: private */
                            public static final Unit invoke$lambda$4$lambda$1$lambda$0(MutableState mutableState) {
                                MainActivityKt.LogsScreen$lambda$99(mutableState, false);
                                return Unit.INSTANCE;
                            }

                            /* JADX INFO: Access modifiers changed from: private */
                            public static final Unit invoke$lambda$4$lambda$3$lambda$2(MutableState mutableState) {
                                MainActivityKt.LogsScreen$lambda$99(mutableState, true);
                                return Unit.INSTANCE;
                            }
                        }

                        /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$5, reason: invalid class name */
                        /* JADX INFO: compiled from: MainActivity.kt */
                        @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
                        static final class AnonymousClass5 implements Function2<Composer, Integer, Unit> {
                            final /* synthetic */ MutableState<List<DiagnosticRecord>> $assistantLines$delegate;
                            final /* synthetic */ MutableState<Boolean> $clearAll$delegate;
                            final /* synthetic */ MutableState<Boolean> $clearBusy$delegate;
                            final /* synthetic */ MutableState<Boolean> $clearError$delegate;
                            final /* synthetic */ CoroutineScope $clearScope;
                            final /* synthetic */ Context $context;
                            final /* synthetic */ DiagnosticKind $currentKind;
                            final /* synthetic */ MutableState<List<DiagnosticRecord>> $hookLines$delegate;
                            final /* synthetic */ ManagerLanguage $language;
                            final /* synthetic */ MutableState<Boolean> $showClear$delegate;

                            AnonymousClass5(DiagnosticKind diagnosticKind, CoroutineScope coroutineScope, Context context, MutableState<Boolean> mutableState, MutableState<Boolean> mutableState2, MutableState<Boolean> mutableState3, MutableState<List<DiagnosticRecord>> mutableState4, MutableState<List<DiagnosticRecord>> mutableState5, MutableState<Boolean> mutableState6, ManagerLanguage managerLanguage) {
                                this.$currentKind = diagnosticKind;
                                this.$clearScope = coroutineScope;
                                this.$context = context;
                                this.$clearBusy$delegate = mutableState;
                                this.$clearAll$delegate = mutableState2;
                                this.$clearError$delegate = mutableState3;
                                this.$hookLines$delegate = mutableState4;
                                this.$assistantLines$delegate = mutableState5;
                                this.$showClear$delegate = mutableState6;
                                this.$language = managerLanguage;
                            }

                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                invoke((Composer) obj, ((Number) obj2).intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(Composer composer, int i) {
                                if ((i & 3) == 2 && composer.getSkipping()) {
                                    composer.skipToGroupEnd();
                                    return;
                                }
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(-1632048658, i, -1, "com.yefeng.majmax.hookprobe.manager.LogsScreen.<anonymous> (MainActivity.kt:734)");
                                }
                                boolean z = !MainActivityKt.LogsScreen$lambda$101(this.$clearBusy$delegate);
                                composer.startReplaceGroup(1672311516);
                                boolean zChanged = composer.changed(this.$currentKind) | composer.changedInstance(this.$clearScope) | composer.changedInstance(this.$context);
                                final DiagnosticKind diagnosticKind = this.$currentKind;
                                final CoroutineScope coroutineScope = this.$clearScope;
                                final MutableState<Boolean> mutableState = this.$clearAll$delegate;
                                final MutableState<Boolean> mutableState2 = this.$clearBusy$delegate;
                                final MutableState<Boolean> mutableState3 = this.$clearError$delegate;
                                final Context context = this.$context;
                                final MutableState<List<DiagnosticRecord>> mutableState4 = this.$hookLines$delegate;
                                final MutableState<List<DiagnosticRecord>> mutableState5 = this.$assistantLines$delegate;
                                final MutableState<Boolean> mutableState6 = this.$showClear$delegate;
                                Object objRememberedValue = composer.rememberedValue();
                                if (zChanged || objRememberedValue == Composer.Companion.getEmpty()) {
                                    objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$5$$ExternalSyntheticLambda0
                                        public final Object invoke() {
                                            return MainActivityKt.AnonymousClass5.invoke$lambda$1$lambda$0(diagnosticKind, coroutineScope, mutableState, mutableState2, mutableState3, context, mutableState4, mutableState5, mutableState6);
                                        }
                                    };
                                    composer.updateRememberedValue(objRememberedValue);
                                }
                                composer.endReplaceGroup();
                                final ManagerLanguage managerLanguage = this.$language;
                                final MutableState<Boolean> mutableState7 = this.$clearBusy$delegate;
                                ButtonKt.TextButton((Function0) objRememberedValue, (Modifier) null, z, (Shape) null, (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, (PaddingValues) null, (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(-2039692527, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt.LogsScreen.5.2
                                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                        invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                        return Unit.INSTANCE;
                                    }

                                    public final void invoke(RowScope rowScope, Composer composer2, int i2) {
                                        Intrinsics.checkNotNullParameter(rowScope, "$this$TextButton");
                                        if ((i2 & 17) != 16 || !composer2.getSkipping()) {
                                            if (ComposerKt.isTraceInProgress()) {
                                                ComposerKt.traceEventStart(-2039692527, i2, -1, "com.yefeng.majmax.hookprobe.manager.LogsScreen.<anonymous>.<anonymous> (MainActivity.kt:755)");
                                            }
                                            TextKt.Text--4IGK_g(MainActivityKt.LogsScreen$lambda$101(mutableState7) ? ManagerLanguageKt.tr(managerLanguage, "正在清理…", "Clearing…", "消去中…") : ManagerLanguageKt.tr(managerLanguage, "确认清理", "Clear", "消去する"), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer2, MaterialTheme.$stable).getError-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer2, 0, 0, 131066);
                                            if (ComposerKt.isTraceInProgress()) {
                                                ComposerKt.traceEventEnd();
                                                return;
                                            }
                                            return;
                                        }
                                        composer2.skipToGroupEnd();
                                    }
                                }, composer, 54), composer, 805306368, 506);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            }

                            /* JADX INFO: Access modifiers changed from: private */
                            public static final Unit invoke$lambda$1$lambda$0(DiagnosticKind diagnosticKind, CoroutineScope coroutineScope, MutableState mutableState, MutableState mutableState2, MutableState mutableState3, Context context, MutableState mutableState4, MutableState mutableState5, MutableState mutableState6) {
                                DiagnosticKind diagnosticKind2 = MainActivityKt.LogsScreen$lambda$98(mutableState) ? null : diagnosticKind;
                                MainActivityKt.LogsScreen$lambda$102(mutableState2, true);
                                MainActivityKt.LogsScreen$lambda$105(mutableState3, false);
                                BuildersKt.launch$default(coroutineScope, (CoroutineContext) null, (CoroutineStart) null, new MainActivityKt$LogsScreen$5$1$1$1(context, diagnosticKind2, mutableState4, mutableState5, mutableState6, mutableState3, mutableState2, null), 3, (Object) null);
                                return Unit.INSTANCE;
                            }
                        }

                        /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$6, reason: invalid class name */
                        /* JADX INFO: compiled from: MainActivity.kt */
                        @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
                        static final class AnonymousClass6 implements Function2<Composer, Integer, Unit> {
                            final /* synthetic */ MutableState<Boolean> $clearBusy$delegate;
                            final /* synthetic */ ManagerLanguage $language;
                            final /* synthetic */ MutableState<Boolean> $showClear$delegate;

                            AnonymousClass6(MutableState<Boolean> mutableState, MutableState<Boolean> mutableState2, ManagerLanguage managerLanguage) {
                                this.$clearBusy$delegate = mutableState;
                                this.$showClear$delegate = mutableState2;
                                this.$language = managerLanguage;
                            }

                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                invoke((Composer) obj, ((Number) obj2).intValue());
                                return Unit.INSTANCE;
                            }

                            /* JADX INFO: Access modifiers changed from: private */
                            public static final Unit invoke$lambda$1$lambda$0(MutableState mutableState) {
                                MainActivityKt.LogsScreen$lambda$96(mutableState, false);
                                return Unit.INSTANCE;
                            }

                            public final void invoke(Composer composer, int i) {
                                if ((i & 3) == 2 && composer.getSkipping()) {
                                    composer.skipToGroupEnd();
                                    return;
                                }
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(527035436, i, -1, "com.yefeng.majmax.hookprobe.manager.LogsScreen.<anonymous> (MainActivity.kt:763)");
                                }
                                boolean z = !MainActivityKt.LogsScreen$lambda$101(this.$clearBusy$delegate);
                                composer.startReplaceGroup(1672353588);
                                final MutableState<Boolean> mutableState = this.$showClear$delegate;
                                Object objRememberedValue = composer.rememberedValue();
                                if (objRememberedValue == Composer.Companion.getEmpty()) {
                                    objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$6$$ExternalSyntheticLambda0
                                        public final Object invoke() {
                                            return MainActivityKt.AnonymousClass6.invoke$lambda$1$lambda$0(mutableState);
                                        }
                                    };
                                    composer.updateRememberedValue(objRememberedValue);
                                }
                                composer.endReplaceGroup();
                                final ManagerLanguage managerLanguage = this.$language;
                                ButtonKt.TextButton((Function0) objRememberedValue, (Modifier) null, z, (Shape) null, (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, (PaddingValues) null, (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(119391567, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt.LogsScreen.6.2
                                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                        invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                        return Unit.INSTANCE;
                                    }

                                    public final void invoke(RowScope rowScope, Composer composer2, int i2) {
                                        Intrinsics.checkNotNullParameter(rowScope, "$this$TextButton");
                                        if ((i2 & 17) == 16 && composer2.getSkipping()) {
                                            composer2.skipToGroupEnd();
                                            return;
                                        }
                                        if (ComposerKt.isTraceInProgress()) {
                                            ComposerKt.traceEventStart(119391567, i2, -1, "com.yefeng.majmax.hookprobe.manager.LogsScreen.<anonymous>.<anonymous> (MainActivity.kt:764)");
                                        }
                                        TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage, "取消", "Cancel", "キャンセル"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer2, 0, 0, 131070);
                                        if (ComposerKt.isTraceInProgress()) {
                                            ComposerKt.traceEventEnd();
                                        }
                                    }
                                }, composer, 54), composer, 805306374, 506);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            }
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final boolean LogsScreen$lambda$112(MutableState<Boolean> mutableState) {
                            return ((Boolean) ((State) mutableState).getValue()).booleanValue();
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final void LogsScreen$lambda$113(MutableState<Boolean> mutableState, boolean z) {
                            mutableState.setValue(Boolean.valueOf(z));
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final String LogsScreen$lambda$115(MutableState<String> mutableState) {
                            return (String) ((State) mutableState).getValue();
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final ExportOutcome LogsScreen$lambda$118(MutableState<ExportOutcome> mutableState) {
                            return (ExportOutcome) ((State) mutableState).getValue();
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final int LogsScreen$lambda$121(MutableIntState mutableIntState) {
                            return ((IntState) mutableIntState).getIntValue();
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final Unit LogsScreen$lambda$127$lambda$126(MutableState mutableState, MutableState mutableState2, MutableState mutableState3) {
                            if (!LogsScreen$lambda$112(mutableState)) {
                                LogsScreen$lambda$93(mutableState2, false);
                                mutableState3.setValue(null);
                            }
                            return Unit.INSTANCE;
                        }

                        /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$13, reason: invalid class name */
                        /* JADX INFO: compiled from: MainActivity.kt */
                        @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
                        static final class AnonymousClass13 implements Function2<Composer, Integer, Unit> {
                            final /* synthetic */ List<DiagnosticRecord> $assistantExport;
                            final /* synthetic */ String $estimateLabel;
                            final /* synthetic */ MutableState<Boolean> $exportBusy$delegate;
                            final /* synthetic */ MutableState<String> $exportError$delegate;
                            final /* synthetic */ MutableState<ExportOutcome> $exportOutcome$delegate;
                            final /* synthetic */ List<DiagnosticRecord> $hookExport;
                            final /* synthetic */ ManagerLanguage $language;
                            final /* synthetic */ List<String> $options;
                            final /* synthetic */ MutableIntState $range$delegate;
                            final /* synthetic */ boolean $shareAvailable;

                            AnonymousClass13(List<String> list, ManagerLanguage managerLanguage, List<DiagnosticRecord> list2, List<DiagnosticRecord> list3, String str, boolean z, MutableIntState mutableIntState, MutableState<Boolean> mutableState, MutableState<String> mutableState2, MutableState<ExportOutcome> mutableState3) {
                                this.$options = list;
                                this.$language = managerLanguage;
                                this.$hookExport = list2;
                                this.$assistantExport = list3;
                                this.$estimateLabel = str;
                                this.$shareAvailable = z;
                                this.$range$delegate = mutableIntState;
                                this.$exportBusy$delegate = mutableState;
                                this.$exportError$delegate = mutableState2;
                                this.$exportOutcome$delegate = mutableState3;
                            }

                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                invoke((Composer) obj, ((Number) obj2).intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(Composer composer, int i) {
                                ManagerLanguage managerLanguage;
                                ManagerLanguage managerLanguage2;
                                String strTr;
                                Composer composer2 = composer;
                                if ((i & 3) == 2 && composer.getSkipping()) {
                                    composer.skipToGroupEnd();
                                    return;
                                }
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(-137278656, i, -1, "com.yefeng.majmax.hookprobe.manager.LogsScreen.<anonymous> (MainActivity.kt:797)");
                                }
                                Arrangement.Vertical vertical = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(8));
                                List<String> list = this.$options;
                                ManagerLanguage managerLanguage3 = this.$language;
                                List<DiagnosticRecord> list2 = this.$hookExport;
                                List<DiagnosticRecord> list3 = this.$assistantExport;
                                String str = this.$estimateLabel;
                                boolean z = this.$shareAvailable;
                                final MutableIntState mutableIntState = this.$range$delegate;
                                MutableState<Boolean> mutableState = this.$exportBusy$delegate;
                                MutableState<String> mutableState2 = this.$exportError$delegate;
                                MutableState<ExportOutcome> mutableState3 = this.$exportOutcome$delegate;
                                ComposerKt.sourceInformationMarkerStart(composer2, -483455358, "CC(Column)P(2,3,1)86@4330L61,87@4396L133:Column.kt#2w3rfo");
                                Modifier modifier = Modifier.Companion;
                                MeasurePolicy measurePolicyColumnMeasurePolicy = ColumnKt.columnMeasurePolicy(vertical, Alignment.Companion.getStart(), composer2, 6);
                                ComposerKt.sourceInformationMarkerStart(composer2, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                                int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composer2, 0);
                                CompositionLocalMap currentCompositionLocalMap = composer.getCurrentCompositionLocalMap();
                                Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composer2, modifier);
                                Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
                                MutableState<ExportOutcome> mutableState4 = mutableState3;
                                MutableState<String> mutableState5 = mutableState2;
                                ComposerKt.sourceInformationMarkerStart(composer2, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                                if (!(composer.getApplier() instanceof Applier)) {
                                    ComposablesKt.invalidApplier();
                                }
                                composer.startReusableNode();
                                if (composer.getInserting()) {
                                    composer2.createNode(constructor);
                                } else {
                                    composer.useNode();
                                }
                                Composer composer3 = Updater.constructor-impl(composer);
                                Updater.set-impl(composer3, measurePolicyColumnMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                                Updater.set-impl(composer3, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                                Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                                if (composer3.getInserting() || !Intrinsics.areEqual(composer3.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                                    composer3.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                                    composer3.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                                }
                                Updater.set-impl(composer3, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
                                ComposerKt.sourceInformationMarkerStart(composer2, -384784025, "C88@4444L9:Column.kt#2w3rfo");
                                ColumnScope columnScope = ColumnScopeInstance.INSTANCE;
                                composer2.startReplaceGroup(-1624364901);
                                final int i2 = 0;
                                for (Object obj : list) {
                                    int i3 = i2 + 1;
                                    if (i2 < 0) {
                                        CollectionsKt.throwIndexOverflow();
                                    }
                                    final String str2 = (String) obj;
                                    boolean z2 = MainActivityKt.LogsScreen$lambda$121(mutableIntState) == i2;
                                    boolean z3 = !MainActivityKt.LogsScreen$lambda$112(mutableState);
                                    composer2.startReplaceGroup(-2005599762);
                                    boolean zChanged = composer2.changed(i2);
                                    Object objRememberedValue = composer.rememberedValue();
                                    if (zChanged || objRememberedValue == Composer.Companion.getEmpty()) {
                                        objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$13$$ExternalSyntheticLambda0
                                            public final Object invoke() {
                                                return MainActivityKt.AnonymousClass13.invoke$lambda$5$lambda$2$lambda$1$lambda$0(i2, mutableIntState);
                                            }
                                        };
                                        composer2.updateRememberedValue(objRememberedValue);
                                    }
                                    composer.endReplaceGroup();
                                    ChipKt.FilterChip(z2, (Function0) objRememberedValue, ComposableLambdaKt.rememberComposableLambda(-1869364655, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$13$1$1$2
                                        public /* bridge */ /* synthetic */ Object invoke(Object obj2, Object obj3) {
                                            invoke((Composer) obj2, ((Number) obj3).intValue());
                                            return Unit.INSTANCE;
                                        }

                                        public final void invoke(Composer composer4, int i4) {
                                            if ((i4 & 3) == 2 && composer4.getSkipping()) {
                                                composer4.skipToGroupEnd();
                                                return;
                                            }
                                            if (ComposerKt.isTraceInProgress()) {
                                                ComposerKt.traceEventStart(-1869364655, i4, -1, "com.yefeng.majmax.hookprobe.manager.LogsScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:800)");
                                            }
                                            TextKt.Text--4IGK_g(str2, (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer4, 0, 0, 131070);
                                            if (ComposerKt.isTraceInProgress()) {
                                                ComposerKt.traceEventEnd();
                                            }
                                        }
                                    }, composer2, 54), (Modifier) null, z3, (Function2) null, (Function2) null, (Shape) null, (SelectableChipColors) null, (SelectableChipElevation) null, (BorderStroke) null, (MutableInteractionSource) null, composer, AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP, 0, 4072);
                                    composer2 = composer;
                                    mutableState = mutableState;
                                    mutableIntState = mutableIntState;
                                    i2 = i3;
                                    list3 = list3;
                                    list2 = list2;
                                    z = z;
                                    mutableState4 = mutableState4;
                                    mutableState5 = mutableState5;
                                    str = str;
                                    managerLanguage3 = managerLanguage3;
                                }
                                boolean z4 = z;
                                String str3 = str;
                                List<DiagnosticRecord> list4 = list3;
                                List<DiagnosticRecord> list5 = list2;
                                ManagerLanguage managerLanguage4 = managerLanguage3;
                                MutableState<ExportOutcome> mutableState6 = mutableState4;
                                MutableState<String> mutableState7 = mutableState5;
                                composer.endReplaceGroup();
                                TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage4, "故障包包含 Hook 日志 " + list5.size() + " 条、助手日志 " + list4.size() + " 条，与当前搜索筛选无关。", "The package contains " + list5.size() + " hook entries and " + list4.size() + " assistant entries; the current search filter does not apply.", "パッケージには Hook ログ " + list5.size() + " 件、アシストログ " + list4.size() + " 件が含まれます（現在の検索条件は適用されません）。"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer, 0, 0, 131070);
                                TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage4, "预计未压缩约 " + str3 + "；分享前会再次执行字段白名单检查，文件上限 8 MiB。", "About " + str3 + " before compression; the field allowlist is checked again before sharing, and the file is capped at 8 MiB.", "非圧縮で約 " + str3 + "。共有前にフィールドの許可リストを再確認し、ファイルは 8 MiB までです。"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getBodySmall(), composer, 0, 0, 65534);
                                composer.startReplaceGroup(-1624325330);
                                if (z4) {
                                    managerLanguage = managerLanguage4;
                                } else {
                                    managerLanguage = managerLanguage4;
                                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage4, "当前系统没有可接收 ZIP 的分享目标，将改为保存到系统“下载”目录。", "This system has no share target for ZIP files, so the package will be saved to the system Downloads folder instead.", "ZIP を受け取れる共有先がないため、システムの「ダウンロード」フォルダに保存します。"), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getError-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getBodySmall(), composer, 0, 0, 65530);
                                }
                                composer.endReplaceGroup();
                                String strLogsScreen$lambda$115 = MainActivityKt.LogsScreen$lambda$115(mutableState7);
                                composer.startReplaceGroup(-1624306468);
                                if (strLogsScreen$lambda$115 == null) {
                                    managerLanguage2 = managerLanguage;
                                } else {
                                    ManagerLanguage managerLanguage5 = managerLanguage;
                                    managerLanguage2 = managerLanguage5;
                                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage5, "打包失败：" + MainActivityKt.diagnosticExportFailure(strLogsScreen$lambda$115, managerLanguage5), "Packaging failed: " + MainActivityKt.diagnosticExportFailure(strLogsScreen$lambda$115, managerLanguage5), "パッケージ作成に失敗しました: " + MainActivityKt.diagnosticExportFailure(strLogsScreen$lambda$115, managerLanguage5)), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getError-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer, 0, 0, 131066);
                                }
                                composer.endReplaceGroup();
                                ExportOutcome exportOutcomeLogsScreen$lambda$118 = MainActivityKt.LogsScreen$lambda$118(mutableState6);
                                composer.startReplaceGroup(-1624291188);
                                if (exportOutcomeLogsScreen$lambda$118 != null) {
                                    if (Intrinsics.areEqual(exportOutcomeLogsScreen$lambda$118, ExportOutcome.Shared.INSTANCE)) {
                                        strTr = ManagerLanguageKt.tr(managerLanguage2, "已打开分享面板，请选择要发送的应用。", "The share sheet is open; choose the app to send it with.", "共有画面を開きました。送信先のアプリを選んでください。");
                                    } else {
                                        ManagerLanguage managerLanguage6 = managerLanguage2;
                                        if (exportOutcomeLogsScreen$lambda$118 instanceof ExportOutcome.Saved) {
                                            ExportOutcome.Saved saved = (ExportOutcome.Saved) exportOutcomeLogsScreen$lambda$118;
                                            strTr = ManagerLanguageKt.tr(managerLanguage6, "已保存到“下载”：" + saved.getName() + "。可自行转发给开发者。", "Saved to Downloads: " + saved.getName() + ". You can forward it to the developer yourself.", "「ダウンロード」に保存しました: " + saved.getName() + "。開発者へご自身で転送できます。");
                                        } else {
                                            if (!(exportOutcomeLogsScreen$lambda$118 instanceof ExportOutcome.Failed)) {
                                                throw new NoWhenBranchMatchedException();
                                            }
                                            ExportOutcome.Failed failed = (ExportOutcome.Failed) exportOutcomeLogsScreen$lambda$118;
                                            strTr = ManagerLanguageKt.tr(managerLanguage6, "打包或发送失败：" + MainActivityKt.diagnosticExportFailure(failed.getReason(), managerLanguage6), "Packaging or sending failed: " + MainActivityKt.diagnosticExportFailure(failed.getReason(), managerLanguage6), "パッケージ作成または送信に失敗しました: " + MainActivityKt.diagnosticExportFailure(failed.getReason(), managerLanguage6));
                                        }
                                    }
                                    TextKt.Text--4IGK_g(strTr, (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getBodySmall(), composer, 0, 0, 65534);
                                }
                                composer.endReplaceGroup();
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                composer.endNode();
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            }

                            /* JADX INFO: Access modifiers changed from: private */
                            public static final Unit invoke$lambda$5$lambda$2$lambda$1$lambda$0(int i, MutableIntState mutableIntState) {
                                MainActivityKt.LogsScreen$lambda$122(mutableIntState, i);
                                return Unit.INSTANCE;
                            }
                        }

                        /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$10, reason: invalid class name */
                        /* JADX INFO: compiled from: MainActivity.kt */
                        @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
                        static final class AnonymousClass10 implements Function2<Composer, Integer, Unit> {
                            final /* synthetic */ Context $appContext;
                            final /* synthetic */ Context $context;
                            final /* synthetic */ List<Long> $durations;
                            final /* synthetic */ MutableState<Boolean> $exportBusy$delegate;
                            final /* synthetic */ MutableState<String> $exportError$delegate;
                            final /* synthetic */ MutableState<ExportOutcome> $exportOutcome$delegate;
                            final /* synthetic */ CoroutineScope $exportScope;
                            final /* synthetic */ ManagerLanguage $language;
                            final /* synthetic */ MutableIntState $range$delegate;
                            final /* synthetic */ boolean $shareAvailable;

                            AnonymousClass10(Context context, CoroutineScope coroutineScope, Context context2, MutableState<Boolean> mutableState, MutableState<String> mutableState2, MutableState<ExportOutcome> mutableState3, List<Long> list, MutableIntState mutableIntState, ManagerLanguage managerLanguage, boolean z) {
                                this.$context = context;
                                this.$exportScope = coroutineScope;
                                this.$appContext = context2;
                                this.$exportBusy$delegate = mutableState;
                                this.$exportError$delegate = mutableState2;
                                this.$exportOutcome$delegate = mutableState3;
                                this.$durations = list;
                                this.$range$delegate = mutableIntState;
                                this.$language = managerLanguage;
                                this.$shareAvailable = z;
                            }

                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                invoke((Composer) obj, ((Number) obj2).intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(Composer composer, int i) {
                                if ((i & 3) == 2 && composer.getSkipping()) {
                                    composer.skipToGroupEnd();
                                    return;
                                }
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(983679077, i, -1, "com.yefeng.majmax.hookprobe.manager.LogsScreen.<anonymous> (MainActivity.kt:853)");
                                }
                                boolean z = !MainActivityKt.LogsScreen$lambda$112(this.$exportBusy$delegate);
                                composer.startReplaceGroup(1672540190);
                                boolean zChangedInstance = composer.changedInstance(this.$context) | composer.changedInstance(this.$exportScope) | composer.changedInstance(this.$appContext);
                                final Context context = this.$context;
                                final CoroutineScope coroutineScope = this.$exportScope;
                                final MutableState<Boolean> mutableState = this.$exportBusy$delegate;
                                final MutableState<String> mutableState2 = this.$exportError$delegate;
                                final MutableState<ExportOutcome> mutableState3 = this.$exportOutcome$delegate;
                                final Context context2 = this.$appContext;
                                final List<Long> list = this.$durations;
                                final MutableIntState mutableIntState = this.$range$delegate;
                                Object objRememberedValue = composer.rememberedValue();
                                if (zChangedInstance || objRememberedValue == Composer.Companion.getEmpty()) {
                                    objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$10$$ExternalSyntheticLambda0
                                        public final Object invoke() {
                                            return MainActivityKt.AnonymousClass10.invoke$lambda$1$lambda$0(context, coroutineScope, mutableState, mutableState2, mutableState3, context2, list, mutableIntState);
                                        }
                                    };
                                    composer.updateRememberedValue(objRememberedValue);
                                }
                                composer.endReplaceGroup();
                                final ManagerLanguage managerLanguage = this.$language;
                                final boolean z2 = this.$shareAvailable;
                                final MutableState<Boolean> mutableState4 = this.$exportBusy$delegate;
                                ButtonKt.TextButton((Function0) objRememberedValue, (Modifier) null, z, (Shape) null, (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, (PaddingValues) null, (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(79944904, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt.LogsScreen.10.2
                                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                        invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                        return Unit.INSTANCE;
                                    }

                                    public final void invoke(RowScope rowScope, Composer composer2, int i2) {
                                        String strTr;
                                        Intrinsics.checkNotNullParameter(rowScope, "$this$TextButton");
                                        if ((i2 & 17) != 16 || !composer2.getSkipping()) {
                                            if (ComposerKt.isTraceInProgress()) {
                                                ComposerKt.traceEventStart(79944904, i2, -1, "com.yefeng.majmax.hookprobe.manager.LogsScreen.<anonymous>.<anonymous> (MainActivity.kt:883)");
                                            }
                                            if (MainActivityKt.LogsScreen$lambda$112(mutableState4)) {
                                                strTr = ManagerLanguageKt.tr(managerLanguage, "正在打包…", "Packaging…", "パッケージ作成中…");
                                            } else {
                                                strTr = z2 ? ManagerLanguageKt.tr(managerLanguage, "创建并分享", "Create and share", "作成して共有") : ManagerLanguageKt.tr(managerLanguage, "创建并保存", "Create and save", "作成して保存");
                                            }
                                            TextKt.Text--4IGK_g(strTr, (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer2, 0, 0, 131070);
                                            if (ComposerKt.isTraceInProgress()) {
                                                ComposerKt.traceEventEnd();
                                                return;
                                            }
                                            return;
                                        }
                                        composer2.skipToGroupEnd();
                                    }
                                }, composer, 54), composer, 805306368, 506);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            }

                            /* JADX INFO: Access modifiers changed from: private */
                            public static final Unit invoke$lambda$1$lambda$0(Context context, CoroutineScope coroutineScope, MutableState mutableState, MutableState mutableState2, MutableState mutableState3, Context context2, List list, MutableIntState mutableIntState) {
                                MainActivityKt.LogsScreen$lambda$113(mutableState, true);
                                MainActivityKt.LogsScreen$lambda$116(mutableState2, null);
                                MainActivityKt.LogsScreen$lambda$119(mutableState3, null);
                                BuildersKt.launch$default(coroutineScope, (CoroutineContext) null, (CoroutineStart) null, new MainActivityKt$LogsScreen$10$1$1$1(ManagerDiagnostics.INSTANCE.append(context, "INFO", "diagnostics", "创建故障包", "EXPORT_STARTED"), context2, list, mutableIntState, mutableState3, mutableState2, mutableState, null), 3, (Object) null);
                                return Unit.INSTANCE;
                            }
                        }

                        /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$11, reason: invalid class name */
                        /* JADX INFO: compiled from: MainActivity.kt */
                        @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
                        static final class AnonymousClass11 implements Function2<Composer, Integer, Unit> {
                            final /* synthetic */ MutableState<Boolean> $exportBusy$delegate;
                            final /* synthetic */ MutableState<ExportOutcome> $exportOutcome$delegate;
                            final /* synthetic */ ManagerLanguage $language;
                            final /* synthetic */ MutableState<Boolean> $showExport$delegate;

                            AnonymousClass11(MutableState<Boolean> mutableState, MutableState<Boolean> mutableState2, MutableState<ExportOutcome> mutableState3, ManagerLanguage managerLanguage) {
                                this.$exportBusy$delegate = mutableState;
                                this.$showExport$delegate = mutableState2;
                                this.$exportOutcome$delegate = mutableState3;
                                this.$language = managerLanguage;
                            }

                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                invoke((Composer) obj, ((Number) obj2).intValue());
                                return Unit.INSTANCE;
                            }

                            /* JADX INFO: Access modifiers changed from: private */
                            public static final Unit invoke$lambda$1$lambda$0(MutableState mutableState, MutableState mutableState2) {
                                MainActivityKt.LogsScreen$lambda$93(mutableState, false);
                                MainActivityKt.LogsScreen$lambda$119(mutableState2, null);
                                return Unit.INSTANCE;
                            }

                            public final void invoke(Composer composer, int i) {
                                if ((i & 3) == 2 && composer.getSkipping()) {
                                    composer.skipToGroupEnd();
                                    return;
                                }
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(1394289443, i, -1, "com.yefeng.majmax.hookprobe.manager.LogsScreen.<anonymous> (MainActivity.kt:891)");
                                }
                                boolean z = !MainActivityKt.LogsScreen$lambda$112(this.$exportBusy$delegate);
                                composer.startReplaceGroup(1672608939);
                                final MutableState<Boolean> mutableState = this.$showExport$delegate;
                                final MutableState<ExportOutcome> mutableState2 = this.$exportOutcome$delegate;
                                Object objRememberedValue = composer.rememberedValue();
                                if (objRememberedValue == Composer.Companion.getEmpty()) {
                                    objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$11$$ExternalSyntheticLambda0
                                        public final Object invoke() {
                                            return MainActivityKt.AnonymousClass11.invoke$lambda$1$lambda$0(mutableState, mutableState2);
                                        }
                                    };
                                    composer.updateRememberedValue(objRememberedValue);
                                }
                                Function0 function0 = (Function0) objRememberedValue;
                                composer.endReplaceGroup();
                                final ManagerLanguage managerLanguage = this.$language;
                                final MutableState<ExportOutcome> mutableState3 = this.$exportOutcome$delegate;
                                ButtonKt.TextButton(function0, (Modifier) null, z, (Shape) null, (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, (PaddingValues) null, (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(490555270, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt.LogsScreen.11.2
                                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                        invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                        return Unit.INSTANCE;
                                    }

                                    public final void invoke(RowScope rowScope, Composer composer2, int i2) {
                                        Intrinsics.checkNotNullParameter(rowScope, "$this$TextButton");
                                        if ((i2 & 17) != 16 || !composer2.getSkipping()) {
                                            if (ComposerKt.isTraceInProgress()) {
                                                ComposerKt.traceEventStart(490555270, i2, -1, "com.yefeng.majmax.hookprobe.manager.LogsScreen.<anonymous>.<anonymous> (MainActivity.kt:892)");
                                            }
                                            TextKt.Text--4IGK_g(MainActivityKt.LogsScreen$lambda$118(mutableState3) == null ? ManagerLanguageKt.tr(managerLanguage, "取消", "Cancel", "キャンセル") : ManagerLanguageKt.tr(managerLanguage, "关闭", "Close", "閉じる"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer2, 0, 0, 131070);
                                            if (ComposerKt.isTraceInProgress()) {
                                                ComposerKt.traceEventEnd();
                                                return;
                                            }
                                            return;
                                        }
                                        composer2.skipToGroupEnd();
                                    }
                                }, composer, 54), composer, 805306374, 506);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            }
                        }

                        public static final String managerChannelLabel(String str, ManagerLanguage managerLanguage) {
                            Intrinsics.checkNotNullParameter(str, "channel");
                            Intrinsics.checkNotNullParameter(managerLanguage, "language");
                            return Intrinsics.areEqual(str, BuildConfig.UPDATE_CHANNEL) ? ManagerLanguageKt.tr(managerLanguage, "稳定版", BuildConfig.UPDATE_CHANNEL, "安定版") : str;
                        }

                        /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
                        public static final String diagnosticExportFailure(String str, ManagerLanguage managerLanguage) {
                            Intrinsics.checkNotNullParameter(str, "raw");
                            Intrinsics.checkNotNullParameter(managerLanguage, "language");
                            switch (str.hashCode()) {
                                case -1957949463:
                                    if (str.equals("故障包无法通过分享组件读取，请稍后重试或使用“保存到下载”")) {
                                        return ManagerLanguageKt.tr(managerLanguage, "故障包无法通过分享组件读取，请稍后重试或使用“保存到下载”", "The sharing component cannot read the package. Retry later or save it to Downloads.", "共有機能でパッケージを読み取れません。後でもう一度試すか、「ダウンロードに保存」を使用してください。");
                                    }
                                    break;
                                case 1009597482:
                                    if (str.equals("故障包超过 8 MiB，请缩短导出时间范围")) {
                                        return ManagerLanguageKt.tr(managerLanguage, "故障包超过 8 MiB，请缩短导出时间范围", "The diagnostic package exceeds 8 MiB. Choose a shorter export range.", "診断パッケージが 8 MiB を超えています。書き出す期間を短くしてください。");
                                    }
                                    break;
                                case 1727587478:
                                    if (str.equals("没有可接收 ZIP 的分享应用")) {
                                        return ManagerLanguageKt.tr(managerLanguage, "没有可接收 ZIP 的分享应用", "No app can receive ZIP files", "ZIP ファイルを受け取れるアプリがありません");
                                    }
                                    break;
                                case 2114992700:
                                    if (str.equals("系统无法打开分享面板，也没能写入下载目录")) {
                                        return ManagerLanguageKt.tr(managerLanguage, "系统无法打开分享面板，也没能写入下载目录", "The system could not open the share sheet, and the Downloads copy failed too.", "共有画面を開けず、「ダウンロード」への書き込みにも失敗しました。");
                                    }
                                    break;
                            }
                            MatchResult matchResultMatchEntire = new Regex("^故障包分享组件未就绪（(.+)），请重装模块$").matchEntire(str);
                            if (matchResultMatchEntire != null) {
                                String str2 = (String) matchResultMatchEntire.getGroupValues().get(1);
                                return ManagerLanguageKt.tr(managerLanguage, "故障包分享组件未就绪（" + str2 + "），请重装模块", "The diagnostic sharing component is not ready (" + str2 + "). Reinstall the module.", "診断の共有機能が準備できていません（" + str2 + "）。モジュールを再インストールしてください。");
                            }
                            if (!StringsKt.startsWith$default(str, "故障包 URI 指向了错误的组件：", false, 2, (Object) null)) {
                                return str;
                            }
                            String strRemovePrefix = StringsKt.removePrefix(str, "故障包 URI 指向了错误的组件：");
                            return ManagerLanguageKt.tr(managerLanguage, "故障包 URI 指向了错误的组件：" + strRemovePrefix, "The diagnostic package URI points to the wrong component: " + strRemovePrefix, "診断パッケージの URI が誤ったコンポーネントを指しています: " + strRemovePrefix);
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        /* JADX WARN: Code duplicated, block: B:37:0x010a  */
                        /* JADX WARN: Code duplicated, block: B:39:0x010d  */
                        /* JADX WARN: Code duplicated, block: B:41:0x0123  */
                        /* JADX WARN: Code duplicated, block: B:43:0x014e A[RETURN] */
                        /* JADX WARN: Code duplicated, block: B:44:0x014f  */
                        /* JADX WARN: Code duplicated, block: B:47:0x0156  */
                        /* JADX WARN: Code duplicated, block: B:48:0x016f  */
                        /* JADX WARN: Code duplicated, block: B:50:0x0186  */
                        /* JADX WARN: Code duplicated, block: B:54:0x00d1 A[EXC_TOP_SPLITTER, SYNTHETIC] */
                        /* JADX WARN: Code duplicated, block: B:7:0x001a  */
                        public static final Object deliverExport(Context context, File file, Function1<? super ExportOutcome, Unit> function1, Continuation<? super Unit> continuation) throws Throwable {
                            C01071 c01071;
                            String name;
                            Function1<? super ExportOutcome, Unit> function2;
                            Object objWithContext;
                            Pair pair;
                            String str;
                            File file2;
                            Context context2;
                            Intent intent;
                            Object objM3584constructorimpl;
                            boolean zM3591isSuccessimpl;
                            Context context3;
                            Pair pair2;
                            String str2;
                            String str3;
                            Context context4 = context;
                            File file3 = file;
                            if (continuation instanceof C01071) {
                                c01071 = (C01071) continuation;
                                if ((c01071.label & Integer.MIN_VALUE) != 0) {
                                    c01071.label -= Integer.MIN_VALUE;
                                } else {
                                    c01071 = new C01071(continuation);
                                }
                            } else {
                                c01071 = new C01071(continuation);
                            }
                            Object objWithContext2 = c01071.result;
                            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                            int i = c01071.label;
                            if (i != 0) {
                                if (i == 1) {
                                    String str4 = (String) c01071.L$3;
                                    Function1<? super ExportOutcome, Unit> function3 = (Function1) c01071.L$2;
                                    File file4 = (File) c01071.L$1;
                                    Context context5 = (Context) c01071.L$0;
                                    ResultKt.throwOnFailure(objWithContext2);
                                    function2 = function3;
                                    file3 = file4;
                                    objWithContext = objWithContext2;
                                    name = str4;
                                    context4 = context5;
                                } else {
                                    if (i != 2) {
                                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                                    }
                                    pair2 = (Pair) c01071.L$3;
                                    str2 = (String) c01071.L$2;
                                    Function1<? super ExportOutcome, Unit> function4 = (Function1) c01071.L$1;
                                    Context context6 = (Context) c01071.L$0;
                                    ResultKt.throwOnFailure(objWithContext2);
                                    function2 = function4;
                                    context3 = context6;
                                }
                                if (((Uri) objWithContext2) != null) {
                                    ManagerDiagnostics.INSTANCE.append(context3, "INFO", "diagnostics", "保存到下载目录", "EXPORT_SAVED");
                                    Intrinsics.checkNotNull(str2);
                                    function2.invoke(new ExportOutcome.Saved(str2));
                                } else {
                                    ManagerDiagnostics.INSTANCE.append(context3, "ERROR", "diagnostics", "无法交付故障包", "EXPORT_INTENT_UNAVAILABLE");
                                    str3 = (String) pair2.getSecond();
                                    if (str3 == null) {
                                        str3 = "系统无法打开分享面板，也没能写入下载目录";
                                    }
                                    function2.invoke(new ExportOutcome.Failed(str3));
                                }
                                return Unit.INSTANCE;
                            }
                            ResultKt.throwOnFailure(objWithContext2);
                            name = file.getName();
                            if (!DiagnosticsStore.INSTANCE.canShare(context4)) {
                                pair = TuplesKt.to(null, "没有可接收 ZIP 的分享应用");
                                function2 = function1;
                            } else {
                                CoroutineContext io = Dispatchers.getIO();
                                MainActivityKt$deliverExport$prepared$1 mainActivityKt$deliverExport$prepared$1 = new MainActivityKt$deliverExport$prepared$1(context4, file3, null);
                                c01071.L$0 = context4;
                                c01071.L$1 = file3;
                                function2 = function1;
                                c01071.L$2 = function2;
                                c01071.L$3 = name;
                                c01071.label = 1;
                                objWithContext = BuildersKt.withContext(io, mainActivityKt$deliverExport$prepared$1, c01071);
                                if (objWithContext == coroutine_suspended) {
                                    return coroutine_suspended;
                                }
                            }
                            str = name;
                            file2 = file3;
                            context2 = context4;
                            intent = (Intent) pair.getFirst();
                            if (intent != null) {
                                try {
                                    Result.Companion companion = Result.INSTANCE;
                                    context2.startActivity(Intent.createChooser(intent, ManagerLanguageKt.tr(ManagerLanguageState.INSTANCE.getCurrent(), "发送故障排查包", "Send diagnostic package", "診断パッケージを送信")).addFlags(268435457));
                                    objM3584constructorimpl = Result.m3584constructorimpl(Unit.INSTANCE);
                                } catch (Throwable th) {
                                    Result.Companion companion2 = Result.INSTANCE;
                                    objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
                                }
                                zM3591isSuccessimpl = Result.m3591isSuccessimpl(objM3584constructorimpl);
                            } else {
                                zM3591isSuccessimpl = false;
                            }
                            if (zM3591isSuccessimpl) {
                                ManagerDiagnostics.INSTANCE.append(context2, "INFO", "diagnostics", "打开分享面板", "EXPORT_SHARED");
                                function2.invoke(ExportOutcome.Shared.INSTANCE);
                                return Unit.INSTANCE;
                            }
                            ManagerDiagnostics.INSTANCE.append(context2, "ERROR", "diagnostics", "分享组件无法提供故障包", "EXPORT_URI_UNREADABLE");
                            CoroutineContext io2 = Dispatchers.getIO();
                            MainActivityKt$deliverExport$saved$1 mainActivityKt$deliverExport$saved$1 = new MainActivityKt$deliverExport$saved$1(context2, file2, str, null);
                            c01071.L$0 = context2;
                            c01071.L$1 = function2;
                            c01071.L$2 = str;
                            c01071.L$3 = pair;
                            c01071.label = 2;
                            objWithContext2 = BuildersKt.withContext(io2, mainActivityKt$deliverExport$saved$1, c01071);
                            if (objWithContext2 == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                            context3 = context2;
                            pair2 = pair;
                            str2 = str;
                            if (((Uri) objWithContext2) != null) {
                                ManagerDiagnostics.INSTANCE.append(context3, "INFO", "diagnostics", "保存到下载目录", "EXPORT_SAVED");
                                Intrinsics.checkNotNull(str2);
                                function2.invoke(new ExportOutcome.Saved(str2));
                            } else {
                                ManagerDiagnostics.INSTANCE.append(context3, "ERROR", "diagnostics", "无法交付故障包", "EXPORT_INTENT_UNAVAILABLE");
                                str3 = (String) pair2.getSecond();
                                if (str3 == null) {
                                    str3 = "系统无法打开分享面板，也没能写入下载目录";
                                }
                                function2.invoke(new ExportOutcome.Failed(str3));
                            }
                            return Unit.INSTANCE;
                            Object value = ((Result) objWithContext).getValue();
                            Throwable thM3587exceptionOrNullimpl = Result.m3587exceptionOrNullimpl(value);
                            if (thM3587exceptionOrNullimpl == null) {
                                pair = TuplesKt.to((Intent) value, null);
                            } else {
                                String message = thM3587exceptionOrNullimpl.getMessage();
                                if (message == null) {
                                    message = thM3587exceptionOrNullimpl.getClass().getSimpleName();
                                }
                                pair = TuplesKt.to(null, message);
                            }
                            str = name;
                            file2 = file3;
                            context2 = context4;
                            intent = (Intent) pair.getFirst();
                            if (intent != null) {
                                Result.Companion companion3 = Result.INSTANCE;
                                context2.startActivity(Intent.createChooser(intent, ManagerLanguageKt.tr(ManagerLanguageState.INSTANCE.getCurrent(), "发送故障排查包", "Send diagnostic package", "診断パッケージを送信")).addFlags(268435457));
                                objM3584constructorimpl = Result.m3584constructorimpl(Unit.INSTANCE);
                                zM3591isSuccessimpl = Result.m3591isSuccessimpl(objM3584constructorimpl);
                            } else {
                                zM3591isSuccessimpl = false;
                            }
                            if (zM3591isSuccessimpl) {
                                ManagerDiagnostics.INSTANCE.append(context2, "INFO", "diagnostics", "打开分享面板", "EXPORT_SHARED");
                                function2.invoke(ExportOutcome.Shared.INSTANCE);
                                return Unit.INSTANCE;
                            }
                            ManagerDiagnostics.INSTANCE.append(context2, "ERROR", "diagnostics", "分享组件无法提供故障包", "EXPORT_URI_UNREADABLE");
                            CoroutineContext io3 = Dispatchers.getIO();
                            MainActivityKt$deliverExport$saved$1 mainActivityKt$deliverExport$saved$2 = new MainActivityKt$deliverExport$saved$1(context2, file2, str, null);
                            c01071.L$0 = context2;
                            c01071.L$1 = function2;
                            c01071.L$2 = str;
                            c01071.L$3 = pair;
                            c01071.label = 2;
                            objWithContext2 = BuildersKt.withContext(io3, mainActivityKt$deliverExport$saved$2, c01071);
                            if (objWithContext2 == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                            context3 = context2;
                            pair2 = pair;
                            str2 = str;
                            if (((Uri) objWithContext2) != null) {
                                ManagerDiagnostics.INSTANCE.append(context3, "INFO", "diagnostics", "保存到下载目录", "EXPORT_SAVED");
                                Intrinsics.checkNotNull(str2);
                                function2.invoke(new ExportOutcome.Saved(str2));
                            } else {
                                ManagerDiagnostics.INSTANCE.append(context3, "ERROR", "diagnostics", "无法交付故障包", "EXPORT_INTENT_UNAVAILABLE");
                                str3 = (String) pair2.getSecond();
                                if (str3 == null) {
                                    str3 = "系统无法打开分享面板，也没能写入下载目录";
                                }
                                function2.invoke(new ExportOutcome.Failed(str3));
                            }
                            return Unit.INSTANCE;
                        }

                        public static final void AppUpdateCard(final UpdateState updateState, final Function0<Unit> function0, Composer composer, final int i) {
                            int i2;
                            Intrinsics.checkNotNullParameter(updateState, "updateState");
                            Intrinsics.checkNotNullParameter(function0, "onCheck");
                            Composer composerStartRestartGroup = composer.startRestartGroup(1545574783);
                            if ((i & 6) == 0) {
                                i2 = ((i & 8) == 0 ? composerStartRestartGroup.changed(updateState) : composerStartRestartGroup.changedInstance(updateState) ? 4 : 2) | i;
                            } else {
                                i2 = i;
                            }
                            if ((i & 48) == 0) {
                                i2 |= composerStartRestartGroup.changedInstance(function0) ? 32 : 16;
                            }
                            if ((i2 & 19) != 18 || !composerStartRestartGroup.getSkipping()) {
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(1545574783, i2, -1, "com.yefeng.majmax.hookprobe.manager.AppUpdateCard (MainActivity.kt:994)");
                                }
                                CompositionLocal localContext = AndroidCompositionLocals_androidKt.getLocalContext();
                                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC:CompositionLocal.kt#9igjgp");
                                Object objConsume = composerStartRestartGroup.consume(localContext);
                                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                                Context context = (Context) objConsume;
                                ManagerLayoutKt.ManagerCard(null, null, null, ComposableLambdaKt.rememberComposableLambda(307803838, true, new C01031((StringsKt.isBlank(BuildConfig.UPDATE_OWNER) || StringsKt.isBlank(BuildConfig.UPDATE_REPO)) ? false : true, updateState, ManagerLanguageKt.managerLanguage(), function0, context), composerStartRestartGroup, 54), composerStartRestartGroup, 3072, 7);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            } else {
                                composerStartRestartGroup.skipToGroupEnd();
                            }
                            ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                            if (scopeUpdateScopeEndRestartGroup != null) {
                                scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$$ExternalSyntheticLambda17
                                    public final Object invoke(Object obj, Object obj2) {
                                        return MainActivityKt.AppUpdateCard$lambda$134(updateState, function0, i, (Composer) obj, ((Integer) obj2).intValue());
                                    }
                                });
                            }
                        }

                        /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.MainActivityKt$AppUpdateCard$1, reason: invalid class name and case insensitive filesystem */
                        /* JADX INFO: compiled from: MainActivity.kt */
                        @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
                        static final class C01031 implements Function3<ColumnScope, Composer, Integer, Unit> {
                            final /* synthetic */ boolean $configured;
                            final /* synthetic */ Context $context;
                            final /* synthetic */ ManagerLanguage $language;
                            final /* synthetic */ Function0<Unit> $onCheck;
                            final /* synthetic */ UpdateState $updateState;

                            C01031(boolean z, UpdateState updateState, ManagerLanguage managerLanguage, Function0<Unit> function0, Context context) {
                                this.$configured = z;
                                this.$updateState = updateState;
                                this.$language = managerLanguage;
                                this.$onCheck = function0;
                                this.$context = context;
                            }

                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(ColumnScope columnScope, Composer composer, int i) {
                                Intrinsics.checkNotNullParameter(columnScope, "$this$ManagerCard");
                                if ((i & 17) != 16 || !composer.getSkipping()) {
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventStart(307803838, i, -1, "com.yefeng.majmax.hookprobe.manager.AppUpdateCard.<anonymous> (MainActivity.kt:999)");
                                    }
                                    Modifier modifierFillMaxWidth$default = SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null);
                                    Alignment.Vertical centerVertically = Alignment.Companion.getCenterVertically();
                                    Arrangement.Horizontal horizontal = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(8));
                                    ManagerLanguage managerLanguage = this.$language;
                                    ComposerKt.sourceInformationMarkerStart(composer, 693286680, "CC(Row)P(2,1,3)99@5018L58,100@5081L130:Row.kt#2w3rfo");
                                    MeasurePolicy measurePolicyRowMeasurePolicy = RowKt.rowMeasurePolicy(horizontal, centerVertically, composer, 54);
                                    ComposerKt.sourceInformationMarkerStart(composer, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                                    int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composer, 0);
                                    CompositionLocalMap currentCompositionLocalMap = composer.getCurrentCompositionLocalMap();
                                    Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composer, modifierFillMaxWidth$default);
                                    Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
                                    ComposerKt.sourceInformationMarkerStart(composer, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                                    if (!(composer.getApplier() instanceof Applier)) {
                                        ComposablesKt.invalidApplier();
                                    }
                                    composer.startReusableNode();
                                    if (composer.getInserting()) {
                                        composer.createNode(constructor);
                                    } else {
                                        composer.useNode();
                                    }
                                    Composer composer2 = Updater.constructor-impl(composer);
                                    Updater.set-impl(composer2, measurePolicyRowMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                                    Updater.set-impl(composer2, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                                    Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                                    if (composer2.getInserting() || !Intrinsics.areEqual(composer2.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                                        composer2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                                        composer2.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                                    }
                                    Updater.set-impl(composer2, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
                                    ComposerKt.sourceInformationMarkerStart(composer, -407840262, "C101@5126L9:Row.kt#2w3rfo");
                                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage, "应用更新", "App updates", "アプリの更新"), RowScope.weight$default(RowScopeInstance.INSTANCE, Modifier.Companion, 1.0f, false, 2, (Object) null), 0L, 0L, (FontStyle) null, FontWeight.INSTANCE.getSemiBold(), (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getTitleMedium(), composer, ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE, 0, 65500);
                                    ManagerLayoutKt.ManagerBadge("0.9.8 · " + MainActivityKt.managerChannelLabel(BuildConfig.UPDATE_CHANNEL, managerLanguage), false, null, composer, 0, 6);
                                    ComposerKt.sourceInformationMarkerEnd(composer);
                                    composer.endNode();
                                    ComposerKt.sourceInformationMarkerEnd(composer);
                                    ComposerKt.sourceInformationMarkerEnd(composer);
                                    ComposerKt.sourceInformationMarkerEnd(composer);
                                    if (this.$configured) {
                                        composer.startReplaceGroup(342715892);
                                        composer.startReplaceGroup(-1374419891);
                                        if (this.$updateState instanceof UpdateState.Checking) {
                                            ProgressIndicatorKt.LinearProgressIndicator-rIrjwxo(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), 0L, 0L, 0, 0.0f, composer, 6, 30);
                                        }
                                        composer.endReplaceGroup();
                                        TextKt.Text--4IGK_g(MainActivityKt.label(this.$updateState, this.$language), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getPrimary-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer, 0, 0, 131066);
                                        boolean z = !(this.$updateState instanceof UpdateState.Checking);
                                        Function0<Unit> function0 = this.$onCheck;
                                        final UpdateState updateState = this.$updateState;
                                        final ManagerLanguage managerLanguage2 = this.$language;
                                        ManagerLayoutKt.ManagerButton(function0, null, z, ComposableLambdaKt.rememberComposableLambda(1115243354, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt.AppUpdateCard.1.2
                                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                                invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                                return Unit.INSTANCE;
                                            }

                                            public final void invoke(RowScope rowScope, Composer composer3, int i2) {
                                                Intrinsics.checkNotNullParameter(rowScope, "$this$ManagerButton");
                                                if ((i2 & 17) != 16 || !composer3.getSkipping()) {
                                                    if (ComposerKt.isTraceInProgress()) {
                                                        ComposerKt.traceEventStart(1115243354, i2, -1, "com.yefeng.majmax.hookprobe.manager.AppUpdateCard.<anonymous>.<anonymous> (MainActivity.kt:1012)");
                                                    }
                                                    IconKt.Icon-ww6aTOc(SystemUpdateKt.getSystemUpdate(Icons.INSTANCE.getDefault()), (String) null, (Modifier) null, 0L, composer3, 48, 12);
                                                    SpacerKt.Spacer(SizeKt.width-3ABfNKs(Modifier.Companion, Dp.m2987constructorimpl(8)), composer3, 6);
                                                    TextKt.Text--4IGK_g(updateState instanceof UpdateState.Checking ? ManagerLanguageKt.tr(managerLanguage2, "检查中…", "Checking…", "確認中…") : ManagerLanguageKt.tr(managerLanguage2, "检查更新", "Check for updates", "更新を確認"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer3, 0, 0, 131070);
                                                    if (ComposerKt.isTraceInProgress()) {
                                                        ComposerKt.traceEventEnd();
                                                        return;
                                                    }
                                                    return;
                                                }
                                                composer3.skipToGroupEnd();
                                            }
                                        }, composer, 54), composer, 3072, 2);
                                        final UpdateState updateState2 = this.$updateState;
                                        if (updateState2 instanceof UpdateState.Available) {
                                            composer.startReplaceGroup(343441974);
                                            UpdateState.Available available = (UpdateState.Available) updateState2;
                                            TextKt.Text--4IGK_g(ManagerLanguageKt.tr(this.$language, "发现新版本 " + available.getVersionName(), "New version " + available.getVersionName() + " is available", "新しいバージョン " + available.getVersionName() + " があります"), (Modifier) null, 0L, 0L, (FontStyle) null, FontWeight.INSTANCE.getSemiBold(), (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getTitleMedium(), composer, ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE, 0, 65502);
                                            composer.startReplaceGroup(-1374377957);
                                            if (!StringsKt.isBlank(available.getNotes())) {
                                                TextKt.Text--4IGK_g(StringsKt.take(available.getNotes(), 500), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 6, 0, (Function1) null, (TextStyle) null, composer, 0, 3072, 122878);
                                            }
                                            composer.endReplaceGroup();
                                            composer.startReplaceGroup(-1374374930);
                                            if (!StringsKt.isBlank(available.getDownloadUrl())) {
                                                ApkUpdatesKt.ApkUpdateActions(new ApkRelease(available.getVersionCode(), available.getDownloadUrl(), available.getBytes(), available.getSha256()), composer, 0);
                                            }
                                            composer.endReplaceGroup();
                                            composer.startReplaceGroup(-1374368425);
                                            boolean zChangedInstance = composer.changedInstance(this.$context) | composer.changedInstance(updateState2);
                                            final Context context = this.$context;
                                            Object objRememberedValue = composer.rememberedValue();
                                            if (zChangedInstance || objRememberedValue == Composer.Companion.getEmpty()) {
                                                objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$AppUpdateCard$1$$ExternalSyntheticLambda0
                                                    public final Object invoke() {
                                                        return MainActivityKt.C01031.invoke$lambda$2$lambda$1(context, updateState2);
                                                    }
                                                };
                                                composer.updateRememberedValue(objRememberedValue);
                                            }
                                            composer.endReplaceGroup();
                                            final ManagerLanguage managerLanguage3 = this.$language;
                                            ManagerLayoutKt.ManagerOutlinedButton((Function0) objRememberedValue, null, false, false, ComposableLambdaKt.rememberComposableLambda(-1607890655, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt.AppUpdateCard.1.4
                                                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                                    invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                                    return Unit.INSTANCE;
                                                }

                                                public final void invoke(RowScope rowScope, Composer composer3, int i2) {
                                                    Intrinsics.checkNotNullParameter(rowScope, "$this$ManagerOutlinedButton");
                                                    if ((i2 & 17) == 16 && composer3.getSkipping()) {
                                                        composer3.skipToGroupEnd();
                                                        return;
                                                    }
                                                    if (ComposerKt.isTraceInProgress()) {
                                                        ComposerKt.traceEventStart(-1607890655, i2, -1, "com.yefeng.majmax.hookprobe.manager.AppUpdateCard.<anonymous>.<anonymous> (MainActivity.kt:1033)");
                                                    }
                                                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage3, "打开发布页面", "Open the release page", "リリースページを開く"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer3, 0, 0, 131070);
                                                    if (ComposerKt.isTraceInProgress()) {
                                                        ComposerKt.traceEventEnd();
                                                    }
                                                }
                                            }, composer, 54), composer, 24576, 14);
                                            composer.endReplaceGroup();
                                        } else if (updateState2 instanceof UpdateState.Error) {
                                            composer.startReplaceGroup(344675650);
                                            long j = MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getErrorContainer-0d7_KjU();
                                            Shape medium = MaterialTheme.INSTANCE.getShapes(composer, MaterialTheme.$stable).getMedium();
                                            final ManagerLanguage managerLanguage4 = this.$language;
                                            SurfaceKt.Surface-T9BRK9s((Modifier) null, medium, j, 0L, 0.0f, 0.0f, (BorderStroke) null, ComposableLambdaKt.rememberComposableLambda(-65863417, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt.AppUpdateCard.1.5
                                                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                                    invoke((Composer) obj, ((Number) obj2).intValue());
                                                    return Unit.INSTANCE;
                                                }

                                                public final void invoke(Composer composer3, int i2) {
                                                    if ((i2 & 3) == 2 && composer3.getSkipping()) {
                                                        composer3.skipToGroupEnd();
                                                        return;
                                                    }
                                                    if (ComposerKt.isTraceInProgress()) {
                                                        ComposerKt.traceEventStart(-65863417, i2, -1, "com.yefeng.majmax.hookprobe.manager.AppUpdateCard.<anonymous>.<anonymous> (MainActivity.kt:1041)");
                                                    }
                                                    TextKt.Text--4IGK_g(GitHubConnectionKt.localizedGitHubMessage(ManagerLanguageKt.localizedUpdateFailure(((UpdateState.Error) updateState2).getMessage(), managerLanguage4), managerLanguage4), PaddingKt.padding-3ABfNKs(Modifier.Companion, Dp.m2987constructorimpl(14)), MaterialTheme.INSTANCE.getColorScheme(composer3, MaterialTheme.$stable).getOnErrorContainer-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer3, 48, 0, 131064);
                                                    if (ComposerKt.isTraceInProgress()) {
                                                        ComposerKt.traceEventEnd();
                                                    }
                                                }
                                            }, composer, 54), composer, 12582912, 121);
                                            composer.endReplaceGroup();
                                        } else {
                                            composer.startReplaceGroup(-1374342664);
                                            composer.endReplaceGroup();
                                        }
                                        composer.endReplaceGroup();
                                    } else {
                                        composer.startReplaceGroup(345099420);
                                        TextKt.Text--4IGK_g(ManagerLanguageKt.tr(this.$language, "尚未配置更新仓库", "No update repository configured", "更新リポジトリは未設定です"), (Modifier) null, 0L, 0L, (FontStyle) null, FontWeight.INSTANCE.getSemiBold(), (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getTitleMedium(), composer, ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE, 0, 65502);
                                        TextKt.Text--4IGK_g(ManagerLanguageKt.tr(this.$language, "当前构建没有配置 GitHub Releases 更新源。", "This build has no GitHub Releases update source configured.", "このビルドには GitHub Releases の更新元が設定されていません。"), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer, 0, 0, 131066);
                                        composer.endReplaceGroup();
                                    }
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventEnd();
                                        return;
                                    }
                                    return;
                                }
                                composer.skipToGroupEnd();
                            }

                            /* JADX INFO: Access modifiers changed from: private */
                            public static final Unit invoke$lambda$2$lambda$1(Context context, UpdateState updateState) {
                                MainActivityKt.openUrl(context, ((UpdateState.Available) updateState).getPageUrl());
                                return Unit.INSTANCE;
                            }
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final String label(UpdateState updateState, ManagerLanguage managerLanguage) {
                            if (Intrinsics.areEqual(updateState, UpdateState.NotConfigured.INSTANCE)) {
                                return ManagerLanguageKt.tr(managerLanguage, "尚未配置更新仓库", "No update repository configured", "更新リポジトリは未設定です");
                            }
                            if (Intrinsics.areEqual(updateState, UpdateState.Idle.INSTANCE)) {
                                return ManagerLanguageKt.tr(managerLanguage, "更新源已配置，可以检查新版本。", "The update source is configured; you can check for a new version.", "更新元は設定済みです。新しいバージョンを確認できます。");
                            }
                            if (Intrinsics.areEqual(updateState, UpdateState.Checking.INSTANCE)) {
                                return ManagerLanguageKt.tr(managerLanguage, "正在检查更新仓库…", "Checking the repository…", "リポジトリを確認中…");
                            }
                            if (Intrinsics.areEqual(updateState, UpdateState.UpToDate.INSTANCE)) {
                                return ManagerLanguageKt.tr(managerLanguage, "当前已是最新稳定版。", "You are on the latest stable version.", "最新の安定版を使用中です。");
                            }
                            if (updateState instanceof UpdateState.Available) {
                                return ManagerLanguageKt.tr(managerLanguage, "发现可用更新。", "An update is available.", "利用可能な更新があります。");
                            }
                            if (updateState instanceof UpdateState.Error) {
                                return ManagerLanguageKt.tr(managerLanguage, "检查失败。", "The check failed.", "確認に失敗しました。");
                            }
                            throw new NoWhenBranchMatchedException();
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        /* JADX WARN: Code duplicated, block: B:134:0x03b4  */
                        /* JADX WARN: Code duplicated, block: B:135:0x03b8  */
                        /* JADX WARN: Code duplicated, block: B:138:0x03bf A[Catch: all -> 0x0486, TryCatch #0 {all -> 0x0486, blocks: (B:13:0x006c, B:15:0x008d, B:167:0x0449, B:19:0x00a9, B:21:0x00b1, B:24:0x00ba, B:26:0x00d2, B:30:0x00ea, B:35:0x00fb, B:43:0x0124, B:38:0x0106, B:40:0x0116, B:47:0x0136, B:50:0x0140, B:56:0x0179, B:58:0x018b, B:60:0x019e, B:62:0x01aa, B:64:0x01b3, B:66:0x01e4, B:68:0x01fb, B:69:0x0200, B:70:0x0216, B:72:0x021c, B:74:0x0229, B:75:0x022d, B:76:0x023c, B:78:0x0242, B:80:0x024f, B:82:0x0263, B:84:0x026d, B:87:0x0277, B:88:0x027b, B:90:0x0281, B:92:0x0298, B:95:0x02a4, B:96:0x02c8, B:99:0x02d0, B:100:0x02de, B:102:0x02e8, B:103:0x02ec, B:104:0x0302, B:106:0x0308, B:108:0x0315, B:109:0x0319, B:110:0x0321, B:112:0x0327, B:117:0x033f, B:119:0x0343, B:126:0x0351, B:128:0x037e, B:138:0x03bf, B:142:0x03d2, B:144:0x03da, B:146:0x03e4, B:153:0x03fd, B:155:0x040c, B:170:0x0462, B:176:0x0481, B:172:0x0469, B:174:0x0471, B:175:0x047c), top: B:195:0x006c }] */
                        /* JADX WARN: Code duplicated, block: B:139:0x03cc  */
                        /* JADX WARN: Code duplicated, block: B:149:0x03f5  */
                        /* JADX WARN: Code duplicated, block: B:151:0x03f8  */
                        /* JADX WARN: Code duplicated, block: B:152:0x03fb  */
                        public static final UpdateState checkForUpdate(Context context) {
                            UpdateState.Error errorM3584constructorimpl;
                            String strTake;
                            UpdateState.UpToDate error;
                            int i;
                            JSONArray jSONArray;
                            UpdateState.Available available;
                            String str;
                            String strOptString;
                            String str2;
                            String str3;
                            String str4;
                            String str5;
                            String strRequestJson$default;
                            Object next;
                            String str6;
                            String str7;
                            long jCoerceAtLeast;
                            String strRemovePrefix;
                            String str8;
                            UpdateState.Available available2;
                            String strOptString2;
                            int i2;
                            int length;
                            String str9 = "abis";
                            String str10 = "html_url";
                            String str11 = BuildConfig.UPDATE_CHANNEL;
                            String str12 = "v";
                            String string = StringsKt.trim(BuildConfig.UPDATE_OWNER).toString();
                            String string2 = StringsKt.trim(BuildConfig.UPDATE_REPO).toString();
                            String str13 = string;
                            if (!StringsKt.isBlank(str13)) {
                                String str14 = string2;
                                if (!StringsKt.isBlank(str14)) {
                                    Regex regex = new Regex("[A-Za-z0-9_.-]+");
                                    if (!regex.matches(str13) || !regex.matches(str14)) {
                                        return new UpdateState.Error("更新源配置无效。");
                                    }
                                    String str15 = "https://api.github.com/repos/" + string + "/" + string2 + "/releases?per_page=100";
                                    try {
                                        Result.Companion companion = Result.INSTANCE;
                                        JSONArray jSONArray2 = new JSONArray(GitHubConnection.requestJson$default(GitHubConnection.INSTANCE, context, str15, "application/vnd.github+json", 0, 8, null));
                                        int length2 = jSONArray2.length();
                                        int i3 = 0;
                                        UpdateState.Available available3 = null;
                                        boolean z = false;
                                        boolean z2 = false;
                                        while (i3 < length2) {
                                            JSONObject jSONObjectOptJSONObject = jSONArray2.optJSONObject(i3);
                                            if (jSONObjectOptJSONObject == null || jSONObjectOptJSONObject.optBoolean("draft") || jSONObjectOptJSONObject.optBoolean("prerelease")) {
                                                i = length2;
                                                jSONArray = jSONArray2;
                                            } else {
                                                String strOptString3 = jSONObjectOptJSONObject.optString("tag_name");
                                                Intrinsics.checkNotNull(strOptString3);
                                                i = length2;
                                                jSONArray = jSONArray2;
                                                if (StringsKt.startsWith$default(strOptString3, str12, false, 2, (Object) null)) {
                                                    JSONArray jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("assets");
                                                    if (jSONArrayOptJSONArray == null) {
                                                        str12 = str12;
                                                        i3 = i3;
                                                        available = available3;
                                                    } else {
                                                        int length3 = jSONArrayOptJSONArray.length();
                                                        i3 = i3;
                                                        int i4 = 0;
                                                        while (true) {
                                                            available = available3;
                                                            if (i4 < length3) {
                                                                int i5 = length3;
                                                                JSONObject jSONObjectOptJSONObject2 = jSONArrayOptJSONArray.optJSONObject(i4);
                                                                if (jSONObjectOptJSONObject2 == null) {
                                                                    str12 = str12;
                                                                    str = strOptString3;
                                                                } else {
                                                                    str = strOptString3;
                                                                    str12 = str12;
                                                                    if (Intrinsics.areEqual(jSONObjectOptJSONObject2.optString("name"), "hook-update.json")) {
                                                                        strOptString = jSONObjectOptJSONObject2.optString("browser_download_url");
                                                                        if (!StringsKt.isBlank(strOptString)) {
                                                                            break;
                                                                        }
                                                                        break;
                                                                    }
                                                                }
                                                                i4++;
                                                                available3 = available;
                                                                length3 = i5;
                                                                strOptString3 = str;
                                                                str12 = str12;
                                                            } else {
                                                                str12 = str12;
                                                                str = strOptString3;
                                                            }
                                                            strOptString = null;
                                                            break;
                                                        }
                                                        if (strOptString != null) {
                                                            if (isAllowedGitHubUrl(strOptString)) {
                                                                str2 = "/releases/download/";
                                                                str3 = "browser_download_url";
                                                                str4 = "name";
                                                                str5 = StringsKt.startsWith$default(strOptString, new StringBuilder().append("https://github.com/").append(string).append("/").append(string2).append("/releases/download/").toString(), false, 2, (Object) null) ? strOptString : null;
                                                                if (str5 == null && (strRequestJson$default = GitHubConnection.requestJson$default(GitHubConnection.INSTANCE, context, str5, "application/octet-stream", 0, 8, null)) != null) {
                                                                    JSONObject jSONObject = new JSONObject(strRequestJson$default);
                                                                    if (Intrinsics.areEqual(jSONObject.optString("applicationId"), BuildConfig.APPLICATION_ID) && Intrinsics.areEqual(jSONObject.optString("channel", str11), str11) && jSONObject.optInt(NodeValue.Manifest.VERSION_CODE, -1) > 79) {
                                                                        String strOptString4 = jSONObjectOptJSONObject.optString(str10);
                                                                        Intrinsics.checkNotNullExpressionValue(strOptString4, "optString(...)");
                                                                        str11 = str11;
                                                                        if (StringsKt.startsWith$default(strOptString4, "https://github.com/" + string + "/" + string2 + "/releases/tag/", false, 2, (Object) null)) {
                                                                            String[] strArr = Build.SUPPORTED_ABIS;
                                                                            Intrinsics.checkNotNullExpressionValue(strArr, "SUPPORTED_ABIS");
                                                                            String str16 = (String) ArraysKt.firstOrNull(strArr);
                                                                            JSONArray jSONArrayOptJSONArray2 = jSONObject.optJSONArray("variants");
                                                                            if (jSONArrayOptJSONArray2 == null) {
                                                                                jSONArrayOptJSONArray2 = new JSONArray();
                                                                            }
                                                                            Iterable iterableUntil = RangesKt.until(0, jSONArrayOptJSONArray2.length());
                                                                            ArrayList arrayList = new ArrayList();
                                                                            IntIterator it = iterableUntil.iterator();
                                                                            while (it.hasNext()) {
                                                                                JSONObject jSONObjectOptJSONObject3 = jSONArrayOptJSONArray2.optJSONObject(it.nextInt());
                                                                                if (jSONObjectOptJSONObject3 != null) {
                                                                                    arrayList.add(jSONObjectOptJSONObject3);
                                                                                }
                                                                            }
                                                                            ArrayList arrayList2 = new ArrayList();
                                                                            Iterator it2 = arrayList.iterator();
                                                                            while (it2.hasNext()) {
                                                                                Object next2 = it2.next();
                                                                                JSONObject jSONObject2 = (JSONObject) next2;
                                                                                JSONArray jSONArrayOptJSONArray3 = jSONObject2.optJSONArray(str9);
                                                                                if (jSONArrayOptJSONArray3 != null) {
                                                                                    i2 = 0;
                                                                                    length = jSONArrayOptJSONArray3.length();
                                                                                } else {
                                                                                    i2 = 0;
                                                                                    length = 0;
                                                                                }
                                                                                Iterable iterableUntil2 = RangesKt.until(i2, length);
                                                                                if (!(iterableUntil2 instanceof Collection) || !((Collection) iterableUntil2).isEmpty()) {
                                                                                    Iterator it3 = iterableUntil2.iterator();
                                                                                    while (it3.hasNext()) {
                                                                                        Iterator it4 = it3;
                                                                                        if (Intrinsics.areEqual(jSONObject2.getJSONArray(str9).optString(((IntIterator) it3).nextInt()), str16)) {
                                                                                            arrayList2.add(next2);
                                                                                            break;
                                                                                        }
                                                                                        it3 = it4;
                                                                                    }
                                                                                }
                                                                                it2 = it2;
                                                                                string2 = string2;
                                                                            }
                                                                            String str17 = string2;
                                                                            List listSortedWith = CollectionsKt.sortedWith(arrayList2, new Comparator() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$checkForUpdate$lambda$146$$inlined$sortedBy$1
                                                                                /* JADX WARN: Multi-variable type inference failed */
                                                                                @Override // java.util.Comparator
                                                                                public final int compare(T t, T t2) {
                                                                                    return ComparisonsKt.compareValues(Integer.valueOf(((JSONObject) t).getJSONArray("abis").length()), Integer.valueOf(((JSONObject) t2).getJSONArray("abis").length()));
                                                                                }
                                                                            });
                                                                            ArrayList arrayList3 = new ArrayList(CollectionsKt.collectionSizeOrDefault(listSortedWith, 10));
                                                                            Iterator it5 = listSortedWith.iterator();
                                                                            while (it5.hasNext()) {
                                                                                arrayList3.add(((JSONObject) it5.next()).optString("assetName"));
                                                                            }
                                                                            String strOptString5 = (String) CollectionsKt.firstOrNull(arrayList3);
                                                                            if (strOptString5 == null) {
                                                                                strOptString5 = jSONObject.optString("assetName");
                                                                            }
                                                                            Iterable iterableUntil3 = RangesKt.until(0, jSONArrayOptJSONArray.length());
                                                                            ArrayList arrayList4 = new ArrayList();
                                                                            IntIterator it6 = iterableUntil3.iterator();
                                                                            while (it6.hasNext()) {
                                                                                JSONObject jSONObjectOptJSONObject4 = jSONArrayOptJSONArray.optJSONObject(it6.nextInt());
                                                                                if (jSONObjectOptJSONObject4 != null) {
                                                                                    arrayList4.add(jSONObjectOptJSONObject4);
                                                                                }
                                                                            }
                                                                            Iterator it7 = arrayList4.iterator();
                                                                            while (true) {
                                                                                if (!it7.hasNext()) {
                                                                                    next = null;
                                                                                    break;
                                                                                }
                                                                                next = it7.next();
                                                                                String str18 = str4;
                                                                                if (Intrinsics.areEqual(((JSONObject) next).optString(str18), strOptString5)) {
                                                                                    break;
                                                                                }
                                                                                str4 = str18;
                                                                            }
                                                                            JSONObject jSONObject3 = (JSONObject) next;
                                                                            String strOptString6 = jSONObject3 != null ? jSONObject3.optString(str3) : null;
                                                                            if (strOptString6 == null) {
                                                                                strOptString6 = "";
                                                                            }
                                                                            int iOptInt = jSONObject.optInt(NodeValue.Manifest.VERSION_CODE, -1);
                                                                            String strOptString7 = jSONObject.optString(NodeValue.Manifest.VERSION_NAME, StringsKt.removePrefix(str, str12));
                                                                            Intrinsics.checkNotNullExpressionValue(strOptString7, "optString(...)");
                                                                            String strOptString8 = jSONObjectOptJSONObject.optString("body");
                                                                            Intrinsics.checkNotNullExpressionValue(strOptString8, "optString(...)");
                                                                            String strOptString9 = jSONObjectOptJSONObject.optString(str10);
                                                                            Intrinsics.checkNotNullExpressionValue(strOptString9, "optString(...)");
                                                                            if (isAllowedGitHubUrl(strOptString6)) {
                                                                                string2 = str17;
                                                                                str9 = str9;
                                                                                str6 = null;
                                                                                if (StringsKt.startsWith$default(strOptString6, "https://github.com/" + string + "/" + string2 + str2, false, 2, (Object) null)) {
                                                                                }
                                                                                if (strOptString6 == null) {
                                                                                    str7 = "";
                                                                                } else {
                                                                                    str7 = strOptString6;
                                                                                }
                                                                                jCoerceAtLeast = 0;
                                                                                if (jSONObject3 != null) {
                                                                                    jCoerceAtLeast = RangesKt.coerceAtLeast(jSONObject3.optLong("size", 0L), 0L);
                                                                                }
                                                                                long j = jCoerceAtLeast;
                                                                                if (jSONObject3 != null || (strOptString2 = jSONObject3.optString("digest")) == null || (strRemovePrefix = StringsKt.removePrefix(strOptString2, "sha256:")) == null) {
                                                                                    strRemovePrefix = str6;
                                                                                } else if (!new Regex("[a-fA-F0-9]{64}").matches(strRemovePrefix)) {
                                                                                    strRemovePrefix = str6;
                                                                                }
                                                                                if (strRemovePrefix == null) {
                                                                                    str8 = "";
                                                                                } else {
                                                                                    str8 = strRemovePrefix;
                                                                                }
                                                                                available2 = new UpdateState.Available(iOptInt, strOptString7, strOptString8, strOptString9, str7, j, str8);
                                                                                if (available != null || available2.getVersionCode() > available.getVersionCode()) {
                                                                                    available3 = available2;
                                                                                }
                                                                                z2 = true;
                                                                            } else {
                                                                                str9 = str9;
                                                                                string2 = str17;
                                                                                str6 = null;
                                                                            }
                                                                            strOptString6 = str6;
                                                                            if (strOptString6 == null) {
                                                                                str7 = "";
                                                                            } else {
                                                                                str7 = strOptString6;
                                                                            }
                                                                            jCoerceAtLeast = 0;
                                                                            if (jSONObject3 != null) {
                                                                                jCoerceAtLeast = RangesKt.coerceAtLeast(jSONObject3.optLong("size", 0L), 0L);
                                                                            }
                                                                            long j2 = jCoerceAtLeast;
                                                                            if (jSONObject3 != null) {
                                                                                strRemovePrefix = str6;
                                                                            } else {
                                                                                strRemovePrefix = str6;
                                                                            }
                                                                            if (strRemovePrefix == null) {
                                                                                str8 = "";
                                                                            } else {
                                                                                str8 = strRemovePrefix;
                                                                            }
                                                                            available2 = new UpdateState.Available(iOptInt, strOptString7, strOptString8, strOptString9, str7, j2, str8);
                                                                            if (available != null) {
                                                                            }
                                                                            available3 = available2;
                                                                            z2 = true;
                                                                        } else {
                                                                            str9 = str9;
                                                                            str10 = str10;
                                                                            string2 = string2;
                                                                        }
                                                                    } else {
                                                                        str9 = str9;
                                                                        str11 = str11;
                                                                        string2 = string2;
                                                                        str10 = str10;
                                                                    }
                                                                    available3 = available;
                                                                    z2 = true;
                                                                }
                                                                z = true;
                                                            } else {
                                                                str2 = "/releases/download/";
                                                                str3 = "browser_download_url";
                                                                str4 = "name";
                                                            }
                                                            if (str5 == null) {
                                                            }
                                                        }
                                                    }
                                                    str10 = str10;
                                                    available3 = available;
                                                    z = true;
                                                }
                                                i3++;
                                                str10 = str10;
                                                str9 = str9;
                                                length2 = i;
                                                jSONArray2 = jSONArray;
                                                z = z;
                                                str12 = str12;
                                                str11 = str11;
                                                string2 = string2;
                                            }
                                            str10 = str10;
                                            available3 = available3;
                                            i3++;
                                            str10 = str10;
                                            str9 = str9;
                                            length2 = i;
                                            jSONArray2 = jSONArray;
                                            z = z;
                                            str12 = str12;
                                            str11 = str11;
                                            string2 = string2;
                                        }
                                        UpdateState.Available available4 = available3;
                                        boolean z3 = z;
                                        if (available4 != null) {
                                            error = available4;
                                        } else if (z3 && !z2) {
                                            error = new UpdateState.Error("发布中没有符合协议的 hook-update.json。");
                                        } else {
                                            error = UpdateState.UpToDate.INSTANCE;
                                        }
                                        errorM3584constructorimpl = Result.m3584constructorimpl(error);
                                    } catch (Throwable th) {
                                        Result.Companion companion2 = Result.INSTANCE;
                                        errorM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
                                    }
                                    Throwable thM3587exceptionOrNullimpl = Result.m3587exceptionOrNullimpl(errorM3584constructorimpl);
                                    if (thM3587exceptionOrNullimpl != null) {
                                        String message = thM3587exceptionOrNullimpl.getMessage();
                                        if (message == null || (strTake = StringsKt.take(message, 160)) == null) {
                                            strTake = "无法连接更新源。";
                                        }
                                        errorM3584constructorimpl = new UpdateState.Error(strTake);
                                    }
                                    return (UpdateState) errorM3584constructorimpl;
                                }
                            }
                            return UpdateState.NotConfigured.INSTANCE;
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final void openUrl(Context context, String str) {
                            if (StringsKt.startsWith$default(str, "https://github.com/", false, 2, (Object) null)) {
                                try {
                                    Result.Companion companion = Result.INSTANCE;
                                    context.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(str)));
                                    Result.m3584constructorimpl(Unit.INSTANCE);
                                } catch (Throwable th) {
                                    Result.Companion companion2 = Result.INSTANCE;
                                    Result.m3584constructorimpl(ResultKt.createFailure(th));
                                }
                            }
                        }

                        private static final boolean isAllowedGitHubUrl(String str) {
                            return GitHubConnection.INSTANCE.isOrigin(str);
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final void EmptyState(final String str, final String str2, Composer composer, final int i) {
                            int i2;
                            Composer composer2;
                            Composer composerStartRestartGroup = composer.startRestartGroup(-48640579);
                            if ((i & 6) == 0) {
                                i2 = (composerStartRestartGroup.changed(str) ? 4 : 2) | i;
                            } else {
                                i2 = i;
                            }
                            if ((i & 48) == 0) {
                                i2 |= composerStartRestartGroup.changed(str2) ? 32 : 16;
                            }
                            int i3 = i2;
                            if ((i3 & 19) != 18 || !composerStartRestartGroup.getSkipping()) {
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(-48640579, i3, -1, "com.yefeng.majmax.hookprobe.manager.EmptyState (MainActivity.kt:1157)");
                                }
                                Modifier modifier = PaddingKt.padding-3ABfNKs(SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(24));
                                Alignment center = Alignment.Companion.getCenter();
                                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 733328855, "CC(Box)P(2,1,3)72@3384L130:Box.kt#2w3rfo");
                                MeasurePolicy measurePolicyMaybeCachedBoxMeasurePolicy = BoxKt.maybeCachedBoxMeasurePolicy(center, false);
                                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                                int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
                                CompositionLocalMap currentCompositionLocalMap = composerStartRestartGroup.getCurrentCompositionLocalMap();
                                Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifier);
                                Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
                                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                                if (!(composerStartRestartGroup.getApplier() instanceof Applier)) {
                                    ComposablesKt.invalidApplier();
                                }
                                composerStartRestartGroup.startReusableNode();
                                if (composerStartRestartGroup.getInserting()) {
                                    composerStartRestartGroup.createNode(constructor);
                                } else {
                                    composerStartRestartGroup.useNode();
                                }
                                Composer composer3 = Updater.constructor-impl(composerStartRestartGroup);
                                Updater.set-impl(composer3, measurePolicyMaybeCachedBoxMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                                Updater.set-impl(composer3, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                                Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                                if (composer3.getInserting() || !Intrinsics.areEqual(composer3.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                                    composer3.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                                    composer3.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                                }
                                Updater.set-impl(composer3, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
                                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -2146769399, "C73@3429L9:Box.kt#2w3rfo");
                                BoxScope boxScope = BoxScopeInstance.INSTANCE;
                                Alignment.Horizontal centerHorizontally = Alignment.Companion.getCenterHorizontally();
                                Arrangement.Vertical vertical = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(8));
                                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -483455358, "CC(Column)P(2,3,1)86@4330L61,87@4396L133:Column.kt#2w3rfo");
                                Modifier modifier2 = Modifier.Companion;
                                MeasurePolicy measurePolicyColumnMeasurePolicy = ColumnKt.columnMeasurePolicy(vertical, centerHorizontally, composerStartRestartGroup, 54);
                                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                                int currentCompositeKeyHash2 = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
                                CompositionLocalMap currentCompositionLocalMap2 = composerStartRestartGroup.getCurrentCompositionLocalMap();
                                Modifier modifierMaterializeModifier2 = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifier2);
                                Function0<ComposeUiNode> constructor2 = ComposeUiNode.INSTANCE.getConstructor();
                                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                                if (!(composerStartRestartGroup.getApplier() instanceof Applier)) {
                                    ComposablesKt.invalidApplier();
                                }
                                composerStartRestartGroup.startReusableNode();
                                if (composerStartRestartGroup.getInserting()) {
                                    composerStartRestartGroup.createNode(constructor2);
                                } else {
                                    composerStartRestartGroup.useNode();
                                }
                                Composer composer4 = Updater.constructor-impl(composerStartRestartGroup);
                                Updater.set-impl(composer4, measurePolicyColumnMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                                Updater.set-impl(composer4, currentCompositionLocalMap2, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                                Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash2 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                                if (composer4.getInserting() || !Intrinsics.areEqual(composer4.rememberedValue(), Integer.valueOf(currentCompositeKeyHash2))) {
                                    composer4.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                                    composer4.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
                                }
                                Updater.set-impl(composer4, modifierMaterializeModifier2, ComposeUiNode.INSTANCE.getSetModifier());
                                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -384784025, "C88@4444L9:Column.kt#2w3rfo");
                                ColumnScope columnScope = ColumnScopeInstance.INSTANCE;
                                IconKt.Icon-ww6aTOc(ArticleKt.getArticle(Icons.AutoMirrored.Filled.INSTANCE), (String) null, SizeKt.size-3ABfNKs(Modifier.Companion, Dp.m2987constructorimpl(40)), MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), composerStartRestartGroup, 432, 0);
                                TextKt.Text--4IGK_g(str, (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composerStartRestartGroup, MaterialTheme.$stable).getTitleMedium(), composerStartRestartGroup, i3 & 14, 0, 65534);
                                composer2 = composerStartRestartGroup;
                                TextKt.Text--4IGK_g(str2, (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composerStartRestartGroup, MaterialTheme.$stable).getBodySmall(), composer2, (i3 >> 3) & 14, 0, 65530);
                                ComposerKt.sourceInformationMarkerEnd(composer2);
                                composer2.endNode();
                                ComposerKt.sourceInformationMarkerEnd(composer2);
                                ComposerKt.sourceInformationMarkerEnd(composer2);
                                ComposerKt.sourceInformationMarkerEnd(composer2);
                                ComposerKt.sourceInformationMarkerEnd(composer2);
                                composer2.endNode();
                                ComposerKt.sourceInformationMarkerEnd(composer2);
                                ComposerKt.sourceInformationMarkerEnd(composer2);
                                ComposerKt.sourceInformationMarkerEnd(composer2);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            } else {
                                composerStartRestartGroup.skipToGroupEnd();
                                composer2 = composerStartRestartGroup;
                            }
                            ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
                            if (scopeUpdateScopeEndRestartGroup != null) {
                                scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$$ExternalSyntheticLambda16
                                    public final Object invoke(Object obj, Object obj2) {
                                        return MainActivityKt.EmptyState$lambda$151(str, str2, i, (Composer) obj, ((Integer) obj2).intValue());
                                    }
                                });
                            }
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        /* JADX INFO: renamed from: InfoRow-FNF3uiM, reason: not valid java name */
                        public static final void m3528InfoRowFNF3uiM(final String str, final String str2, long j, Composer composer, final int i, final int i2) {
                            int i3;
                            long j2;
                            final long j3;
                            Composer composerStartRestartGroup = composer.startRestartGroup(-431716224);
                            if ((i2 & 1) != 0) {
                                i3 = i | 6;
                            } else if ((i & 6) == 0) {
                                i3 = (composerStartRestartGroup.changed(str) ? 4 : 2) | i;
                            } else {
                                i3 = i;
                            }
                            if ((i2 & 2) != 0) {
                                i3 |= 48;
                            } else if ((i & 48) == 0) {
                                i3 |= composerStartRestartGroup.changed(str2) ? 32 : 16;
                            }
                            if ((i & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                                if ((i2 & 4) == 0) {
                                    j2 = j;
                                    int i4 = composerStartRestartGroup.changed(j2) ? 256 : 128;
                                    i3 |= i4;
                                } else {
                                    j2 = j;
                                }
                                i3 |= i4;
                            } else {
                                j2 = j;
                            }
                            if ((i3 & 147) != 146 || !composerStartRestartGroup.getSkipping()) {
                                composerStartRestartGroup.startDefaults();
                                if ((i & 1) != 0 && !composerStartRestartGroup.getDefaultsInvalid()) {
                                    composerStartRestartGroup.skipToGroupEnd();
                                    if ((i2 & 4) != 0) {
                                        i3 &= -897;
                                    }
                                } else if ((i2 & 4) != 0) {
                                    j2 = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU();
                                    i3 &= -897;
                                }
                                long j4 = j2;
                                composerStartRestartGroup.endDefaults();
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(-431716224, i3, -1, "com.yefeng.majmax.hookprobe.manager.InfoRow (MainActivity.kt:1168)");
                                }
                                Modifier modifierFillMaxWidth$default = SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null);
                                Arrangement.Vertical vertical = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(4));
                                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -483455358, "CC(Column)P(2,3,1)86@4330L61,87@4396L133:Column.kt#2w3rfo");
                                MeasurePolicy measurePolicyColumnMeasurePolicy = ColumnKt.columnMeasurePolicy(vertical, Alignment.Companion.getStart(), composerStartRestartGroup, 6);
                                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                                int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
                                CompositionLocalMap currentCompositionLocalMap = composerStartRestartGroup.getCurrentCompositionLocalMap();
                                Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifierFillMaxWidth$default);
                                Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
                                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                                if (!(composerStartRestartGroup.getApplier() instanceof Applier)) {
                                    ComposablesKt.invalidApplier();
                                }
                                composerStartRestartGroup.startReusableNode();
                                if (composerStartRestartGroup.getInserting()) {
                                    composerStartRestartGroup.createNode(constructor);
                                } else {
                                    composerStartRestartGroup.useNode();
                                }
                                Composer composer2 = Updater.constructor-impl(composerStartRestartGroup);
                                Updater.set-impl(composer2, measurePolicyColumnMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                                Updater.set-impl(composer2, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                                Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                                if (composer2.getInserting() || !Intrinsics.areEqual(composer2.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                                    composer2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                                    composer2.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                                }
                                Updater.set-impl(composer2, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
                                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -384784025, "C88@4444L9:Column.kt#2w3rfo");
                                ColumnScope columnScope = ColumnScopeInstance.INSTANCE;
                                TextKt.Text--4IGK_g(str, (Modifier) null, j4, 0L, (FontStyle) null, FontWeight.INSTANCE.getMedium(), (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composerStartRestartGroup, MaterialTheme.$stable).getLabelLarge(), composerStartRestartGroup, (i3 & 14) | ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE | (i3 & 896), 0, 65498);
                                TextKt.Text--4IGK_g(str2, (Modifier) null, 0L, 0L, (FontStyle) null, FontWeight.INSTANCE.getMedium(), (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composerStartRestartGroup, MaterialTheme.$stable).getBodyMedium(), composerStartRestartGroup, ((i3 >> 3) & 14) | ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE, 0, 65502);
                                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                                composerStartRestartGroup.endNode();
                                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                                j3 = j4;
                            } else {
                                composerStartRestartGroup.skipToGroupEnd();
                                j3 = j2;
                            }
                            ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                            if (scopeUpdateScopeEndRestartGroup != null) {
                                scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$$ExternalSyntheticLambda15
                                    public final Object invoke(Object obj, Object obj2) {
                                        return MainActivityKt.InfoRow_FNF3uiM$lambda$153(str, str2, j3, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                                    }
                                });
                            }
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final ModuleStatus readStatus(Context context) {
                            DiagnosticRecord diagnosticRecordLatest = DiagnosticsStore.INSTANCE.latest(context, DiagnosticKind.Hook);
                            return new ModuleStatus((diagnosticRecordLatest == null || Intrinsics.areEqual(diagnosticRecordLatest.getLevel(), "ERROR")) ? false : true, diagnosticRecordLatest, false, 4, null);
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final AiServiceStatus OverviewScreen$lambda$45(State<AiServiceStatus> state) {
                            return (AiServiceStatus) state.getValue();
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final AutoDiscardStatus OverviewScreen$lambda$46(State<AutoDiscardStatus> state) {
                            return (AutoDiscardStatus) state.getValue();
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final void LogsScreen$lambda$57(MutableIntState mutableIntState, int i) {
                            mutableIntState.setIntValue(i);
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final void LogsScreen$lambda$74(MutableState<String> mutableState, String str) {
                            mutableState.setValue(str);
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final void LogsScreen$lambda$78(MutableState<String> mutableState, String str) {
                            mutableState.setValue(str);
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final void LogsScreen$lambda$82(MutableState<String> mutableState, String str) {
                            mutableState.setValue(str);
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final void LogsScreen$lambda$86(MutableState<String> mutableState, String str) {
                            mutableState.setValue(str);
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final List<DiagnosticRecord> LogsScreen$lambda$107(State<? extends List<DiagnosticRecord>> state) {
                            return (List) state.getValue();
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final void LogsScreen$lambda$116(MutableState<String> mutableState, String str) {
                            mutableState.setValue(str);
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final void LogsScreen$lambda$119(MutableState<ExportOutcome> mutableState, ExportOutcome exportOutcome) {
                            mutableState.setValue(exportOutcome);
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final void LogsScreen$lambda$122(MutableIntState mutableIntState, int i) {
                            mutableIntState.setIntValue(i);
                        }
                    }
