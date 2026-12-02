package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.Build;
import android.provider.Settings;
import androidx.activity.compose.ActivityResultRegistryKt;
import androidx.activity.compose.ManagedActivityResultLauncher;
import androidx.activity.result.contract.ActivityResultContract;
import androidx.activity.result.contract.ActivityResultContracts;
import androidx.compose.foundation.BorderStroke;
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
import androidx.compose.foundation.layout.IntrinsicKt;
import androidx.compose.foundation.layout.IntrinsicSize;
import androidx.compose.foundation.layout.PaddingKt;
import androidx.compose.foundation.layout.PaddingValues;
import androidx.compose.foundation.layout.RowKt;
import androidx.compose.foundation.layout.RowScope;
import androidx.compose.foundation.layout.RowScopeInstance;
import androidx.compose.foundation.layout.SizeKt;
import androidx.compose.foundation.lazy.LazyListScope;
import androidx.compose.foundation.shape.CornerBasedShape;
import androidx.compose.material.icons.Icons;
import androidx.compose.material.icons.filled.MoreVertKt;
import androidx.compose.material3.AndroidAlertDialog_androidKt;
import androidx.compose.material3.AndroidMenu_androidKt;
import androidx.compose.material3.ButtonColors;
import androidx.compose.material3.ButtonElevation;
import androidx.compose.material3.ButtonKt;
import androidx.compose.material3.IconButtonColors;
import androidx.compose.material3.IconButtonKt;
import androidx.compose.material3.IconKt;
import androidx.compose.material3.MaterialTheme;
import androidx.compose.material3.SegmentedButtonDefaults;
import androidx.compose.material3.SegmentedButtonKt;
import androidx.compose.material3.SingleChoiceSegmentedButtonRowScope;
import androidx.compose.material3.SurfaceKt;
import androidx.compose.material3.TextKt;
import androidx.compose.runtime.Applier;
import androidx.compose.runtime.ComposablesKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.CompositionLocal;
import androidx.compose.runtime.CompositionLocalMap;
import androidx.compose.runtime.CompositionScopedCoroutineScopeCanceller;
import androidx.compose.runtime.DisposableEffectResult;
import androidx.compose.runtime.DisposableEffectScope;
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
import androidx.compose.runtime.saveable.Saver;
import androidx.compose.ui.Alignment;
import androidx.compose.ui.ComposedModifierKt;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.graphics.Shape;
import androidx.compose.ui.layout.MeasurePolicy;
import androidx.compose.ui.node.ComposeUiNode;
import androidx.compose.ui.platform.AndroidCompositionLocals_androidKt;
import androidx.compose.ui.semantics.SemanticsPropertiesKt;
import androidx.compose.ui.semantics.SemanticsPropertyReceiver;
import androidx.compose.ui.text.TextStyle;
import androidx.compose.ui.text.font.FontFamily;
import androidx.compose.ui.text.font.FontStyle;
import androidx.compose.ui.text.font.FontWeight;
import androidx.compose.ui.text.style.TextAlign;
import androidx.compose.ui.text.style.TextDecoration;
import androidx.compose.ui.unit.Dp;
import androidx.compose.ui.window.DialogProperties;
import androidx.compose.ui.window.PopupProperties;
import androidx.core.app.NotificationCompat;
import androidx.core.view.accessibility.AccessibilityEventCompat;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleEventObserver;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.compose.FlowExtKt;
import androidx.lifecycle.compose.LocalLifecycleOwnerKt;
import androidx.profileinstaller.ProfileVerifier;
import com.android.apksig.internal.apk.AndroidBinXmlParser;
import java.util.Arrays;
import java.util.List;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.EmptyCoroutineContext;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.math.MathKt;
import kotlin.ranges.ClosedFloatingPointRange;
import kotlin.ranges.RangesKt;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineStart;
import org.json.JSONException;

/* JADX INFO: compiled from: AiScreen.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000V\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u001a\u0015\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\u0001¢\u0006\u0002\u0010\u0004\u001a0\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\u00062\u0006\u0010\n\u001a\u00020\u00062\u0006\u0010\u000b\u001a\u00020\u00062\u0006\u0010\f\u001a\u00020\u0006H\u0002\u001a\u0010\u0010\r\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\bH\u0002\u001a\u0010\u0010\u000e\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\bH\u0002\u001a\u0018\u0010\u000f\u001a\u00020\u00062\u0006\u0010\u0010\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\bH\u0002\u001a\u0010\u0010\u0011\u001a\u00020\u00062\u0006\u0010\u0010\u001a\u00020\u0006H\u0000\u001a\u0018\u0010\u0012\u001a\u00020\u00062\u0006\u0010\u0010\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\bH\u0000\u001aw\u0010\u0013\u001a\u00020\u00012\u0006\u0010\u0014\u001a\u00020\u00152\b\u0010\u0016\u001a\u0004\u0018\u00010\u00172\u0006\u0010\u0018\u001a\u00020\u00192\b\b\u0002\u0010\u001a\u001a\u00020\u00192\f\u0010\u001b\u001a\b\u0012\u0004\u0012\u00020\u00010\u001c2\f\u0010\u001d\u001a\b\u0012\u0004\u0012\u00020\u00010\u001c2\f\u0010\u001e\u001a\b\u0012\u0004\u0012\u00020\u00010\u001c2\f\u0010\u001f\u001a\b\u0012\u0004\u0012\u00020\u00010\u001c2\f\u0010 \u001a\b\u0012\u0004\u0012\u00020\u00010\u001cH\u0003¢\u0006\u0002\u0010!¨\u0006\"²\u0006\n\u0010#\u001a\u00020\u0019X\u008a\u008e\u0002²\u0006\n\u0010$\u001a\u00020%X\u008a\u008e\u0002²\u0006\n\u0010&\u001a\u00020\u0019X\u008a\u008e\u0002²\u0006\n\u0010'\u001a\u00020\u0019X\u008a\u008e\u0002²\u0006\f\u0010(\u001a\u0004\u0018\u00010\u0015X\u008a\u008e\u0002²\u0006\n\u0010)\u001a\u00020\u0015X\u008a\u008e\u0002²\u0006\n\u0010*\u001a\u00020+X\u008a\u008e\u0002²\u0006\n\u0010,\u001a\u00020\u0019X\u008a\u0084\u0002²\u0006\f\u0010-\u001a\u0004\u0018\u00010\u0017X\u008a\u008e\u0002²\u0006\f\u0010.\u001a\u0004\u0018\u00010\u0017X\u008a\u008e\u0002²\u0006\n\u0010/\u001a\u00020\u0019X\u008a\u008e\u0002²\u0006\n\u00100\u001a\u00020\u0019X\u008a\u008e\u0002²\u0006\n\u00101\u001a\u00020\u0015X\u008a\u008e\u0002²\u0006\n\u00102\u001a\u00020\u0019X\u008a\u008e\u0002²\u0006\n\u00103\u001a\u00020\u0019X\u008a\u008e\u0002²\u0006\n\u00104\u001a\u00020\u0006X\u008a\u008e\u0002²\u0006\n\u00105\u001a\u000206X\u008a\u0084\u0002²\u0006\n\u00107\u001a\u000208X\u008a\u0084\u0002²\u0006\n\u00109\u001a\u00020\u0019X\u008a\u008e\u0002"}, d2 = {"AiScreen", "", "padding", "Landroidx/compose/foundation/layout/PaddingValues;", "(Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/runtime/Composer;I)V", "policyCopy", "", "language", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "zh", "tw", "en", "ja", "policyContractHint", "policyImportHint", "policyImportFailure", "raw", "traditionalModelMessage", "modelMessageText", "PolicyModelCard", "players", "", "model", "Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;", "selectedCustom", "", "enabled", "onImport", "Lkotlin/Function0;", "onBuiltIn", "onCustom", "onDelete", "onSelfTest", "(ILcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;ZZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;II)V", "MajsoulHookProbe_arm64Release", "overlayAllowed", "displayMode", "Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;", "showLicense", "showStop", "deleteModel", "modelTab", "autoDelay", "Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;", "autoRematch", "fourModel", "threeModel", "fourCustom", "threeCustom", "modelRefresh", "modelsLoading", "modelBusy", "modelMessage", NotificationCompat.CATEGORY_STATUS, "Lcom/yefeng/majmax/hookprobe/manager/AiServiceStatus;", "autoStatus", "Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardStatus;", "menu"}, k = 2, mv = {2, 0, 0}, xi = 48)
public final class AiScreenKt {
    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit AiScreen$lambda$74(PaddingValues paddingValues, int i, Composer composer, int i2) {
        AiScreen(paddingValues, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit PolicyModelCard$lambda$82(int i, ImportedPolicy importedPolicy, boolean z, boolean z2, Function0 function0, Function0 function1, Function0 function2, Function0 function3, Function0 function4, int i2, int i3, Composer composer, int i4) {
        PolicyModelCard(i, importedPolicy, z, z2, function0, function1, function2, function3, function4, composer, RecomposeScopeImplKt.updateChangedFlags(i2 | 1), i3);
        return Unit.INSTANCE;
    }

    /* JADX WARN: Type inference failed for: r0v24 */
    /* JADX WARN: Type inference failed for: r0v5 */
    /* JADX WARN: Type inference failed for: r0v6, types: [boolean] */
    public static final void AiScreen(PaddingValues paddingValues, Composer composer, final int i) {
        int i2;
        SnapshotMutationPolicy snapshotMutationPolicy;
        char c;
        final MutableState mutableState;
        final MutableState mutableState2;
        final PaddingValues paddingValues2;
        ?? r0;
        ManagerLanguage managerLanguage;
        Composer composer2;
        final MutableState mutableState3;
        final ManagerLanguage managerLanguage2;
        Composer composer3;
        Composer composer4;
        final MutableState mutableState4;
        Intrinsics.checkNotNullParameter(paddingValues, "padding");
        Composer composerStartRestartGroup = composer.startRestartGroup(197238152);
        if ((i & 6) == 0) {
            i2 = (composerStartRestartGroup.changed(paddingValues) ? 4 : 2) | i;
        } else {
            i2 = i;
        }
        if ((i2 & 3) == 2 && composerStartRestartGroup.getSkipping()) {
            composerStartRestartGroup.skipToGroupEnd();
            paddingValues2 = paddingValues;
            composer4 = composerStartRestartGroup;
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(197238152, i2, -1, "com.yefeng.majmax.hookprobe.manager.AiScreen (AiScreen.kt:78)");
            }
            CompositionLocal localContext = AndroidCompositionLocals_androidKt.getLocalContext();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC:CompositionLocal.kt#9igjgp");
            Object objConsume = composerStartRestartGroup.consume(localContext);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            final Context context = (Context) objConsume;
            CompositionLocal localLifecycleOwner = LocalLifecycleOwnerKt.getLocalLifecycleOwner();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC:CompositionLocal.kt#9igjgp");
            Object objConsume2 = composerStartRestartGroup.consume(localLifecycleOwner);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            final Lifecycle lifecycle = ((LifecycleOwner) objConsume2).getLifecycle();
            final ManagerLanguage managerLanguage3 = ManagerLanguageKt.managerLanguage();
            final List<MajsoulClient> listRememberLaunchableMajsoulClients = MajsoulLauncherKt.rememberLaunchableMajsoulClients(0, composerStartRestartGroup, 0, 1);
            composerStartRestartGroup.startReplaceGroup(-276954121);
            Object objRememberedValue = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue == Composer.Companion.getEmpty()) {
                objRememberedValue = SnapshotStateKt.mutableStateOf$default(Boolean.valueOf(Settings.canDrawOverlays(context)), (SnapshotMutationPolicy) null, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
            }
            MutableState mutableState5 = (MutableState) objRememberedValue;
            composerStartRestartGroup.endReplaceGroup();
            composerStartRestartGroup.startReplaceGroup(-276951360);
            Object objRememberedValue2 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue2 == Composer.Companion.getEmpty()) {
                objRememberedValue2 = SnapshotStateKt.mutableStateOf$default(AssistantDisplayModeSettings.INSTANCE.read(context), (SnapshotMutationPolicy) null, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue2);
            }
            MutableState mutableState6 = (MutableState) objRememberedValue2;
            composerStartRestartGroup.endReplaceGroup();
            composerStartRestartGroup.startReplaceGroup(-276948357);
            Object objRememberedValue3 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue3 == Composer.Companion.getEmpty()) {
                objRememberedValue3 = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue3);
            }
            final MutableState mutableState7 = (MutableState) objRememberedValue3;
            composerStartRestartGroup.endReplaceGroup();
            composerStartRestartGroup.startReplaceGroup(-276946597);
            Object objRememberedValue4 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue4 == Composer.Companion.getEmpty()) {
                objRememberedValue4 = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue4);
            }
            final MutableState mutableState8 = (MutableState) objRememberedValue4;
            composerStartRestartGroup.endReplaceGroup();
            composerStartRestartGroup.startReplaceGroup(-276944736);
            Object objRememberedValue5 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue5 == Composer.Companion.getEmpty()) {
                objRememberedValue5 = SnapshotStateKt.mutableStateOf$default((Object) null, (SnapshotMutationPolicy) null, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue5);
            }
            final MutableState mutableState9 = (MutableState) objRememberedValue5;
            composerStartRestartGroup.endReplaceGroup();
            Object[] objArr = new Object[0];
            composerStartRestartGroup.startReplaceGroup(-276942287);
            Object objRememberedValue6 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue6 == Composer.Companion.getEmpty()) {
                objRememberedValue6 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$$ExternalSyntheticLambda5
                    public final Object invoke() {
                        return AiScreenKt.AiScreen$lambda$16$lambda$15();
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue6);
            }
            composerStartRestartGroup.endReplaceGroup();
            final MutableIntState mutableIntState = (MutableIntState) RememberSaveableKt.rememberSaveable(objArr, (Saver) null, (String) null, (Function0) objRememberedValue6, composerStartRestartGroup, 3072, 6);
            composerStartRestartGroup.startReplaceGroup(-276940779);
            Object objRememberedValue7 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue7 == Composer.Companion.getEmpty()) {
                objRememberedValue7 = SnapshotStateKt.mutableStateOf$default(AutoDelaySettings.INSTANCE.read(context), (SnapshotMutationPolicy) null, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue7);
            }
            final MutableState mutableState10 = (MutableState) objRememberedValue7;
            composerStartRestartGroup.endReplaceGroup();
            final State stateCollectAsStateWithLifecycle = FlowExtKt.collectAsStateWithLifecycle(AutoRematchState.INSTANCE.getState(), (LifecycleOwner) null, (Lifecycle.State) null, (CoroutineContext) null, composerStartRestartGroup, 0, 7);
            Unit unit = Unit.INSTANCE;
            composerStartRestartGroup.startReplaceGroup(-276930271);
            boolean zChangedInstance = composerStartRestartGroup.changedInstance(context);
            Object objRememberedValue8 = composerStartRestartGroup.rememberedValue();
            if (zChangedInstance || objRememberedValue8 == Composer.Companion.getEmpty()) {
                objRememberedValue8 = new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$$ExternalSyntheticLambda7
                    public final Object invoke(Object obj) {
                        return AiScreenKt.AiScreen$lambda$25$lambda$24(context, (DisposableEffectScope) obj);
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue8);
            }
            composerStartRestartGroup.endReplaceGroup();
            EffectsKt.DisposableEffect(unit, (Function1) objRememberedValue8, composerStartRestartGroup, 6);
            composerStartRestartGroup.startReplaceGroup(-276926293);
            Object objRememberedValue9 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue9 == Composer.Companion.getEmpty()) {
                snapshotMutationPolicy = null;
                objRememberedValue9 = SnapshotStateKt.mutableStateOf$default((Object) null, (SnapshotMutationPolicy) null, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue9);
            } else {
                snapshotMutationPolicy = null;
            }
            final MutableState mutableState11 = (MutableState) objRememberedValue9;
            composerStartRestartGroup.endReplaceGroup();
            composerStartRestartGroup.startReplaceGroup(-276923957);
            Object objRememberedValue10 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue10 == Composer.Companion.getEmpty()) {
                objRememberedValue10 = SnapshotStateKt.mutableStateOf$default(snapshotMutationPolicy, snapshotMutationPolicy, 2, snapshotMutationPolicy);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue10);
            }
            final MutableState mutableState12 = (MutableState) objRememberedValue10;
            composerStartRestartGroup.endReplaceGroup();
            composerStartRestartGroup.startReplaceGroup(-276921637);
            Object objRememberedValue11 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue11 == Composer.Companion.getEmpty()) {
                objRememberedValue11 = SnapshotStateKt.mutableStateOf$default(false, snapshotMutationPolicy, 2, snapshotMutationPolicy);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue11);
            }
            final MutableState mutableState13 = (MutableState) objRememberedValue11;
            composerStartRestartGroup.endReplaceGroup();
            composerStartRestartGroup.startReplaceGroup(-276919781);
            Object objRememberedValue12 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue12 == Composer.Companion.getEmpty()) {
                objRememberedValue12 = SnapshotStateKt.mutableStateOf$default(false, snapshotMutationPolicy, 2, snapshotMutationPolicy);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue12);
            }
            final MutableState mutableState14 = (MutableState) objRememberedValue12;
            composerStartRestartGroup.endReplaceGroup();
            composerStartRestartGroup.startReplaceGroup(-276917894);
            Object objRememberedValue13 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue13 == Composer.Companion.getEmpty()) {
                objRememberedValue13 = SnapshotIntStateKt.mutableIntStateOf(0);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue13);
            }
            final MutableIntState mutableIntState2 = (MutableIntState) objRememberedValue13;
            composerStartRestartGroup.endReplaceGroup();
            composerStartRestartGroup.startReplaceGroup(-276916006);
            Object objRememberedValue14 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue14 == Composer.Companion.getEmpty()) {
                objRememberedValue14 = SnapshotStateKt.mutableStateOf$default(true, snapshotMutationPolicy, 2, snapshotMutationPolicy);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue14);
            }
            final MutableState mutableState15 = (MutableState) objRememberedValue14;
            composerStartRestartGroup.endReplaceGroup();
            composerStartRestartGroup.startReplaceGroup(-276914245);
            Object objRememberedValue15 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue15 == Composer.Companion.getEmpty()) {
                objRememberedValue15 = SnapshotStateKt.mutableStateOf$default(false, snapshotMutationPolicy, 2, snapshotMutationPolicy);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue15);
            }
            final MutableState mutableState16 = (MutableState) objRememberedValue15;
            composerStartRestartGroup.endReplaceGroup();
            composerStartRestartGroup.startReplaceGroup(-276911853);
            boolean zChangedInstance2 = composerStartRestartGroup.changedInstance(context);
            Object objRememberedValue16 = composerStartRestartGroup.rememberedValue();
            if (zChangedInstance2 || objRememberedValue16 == Composer.Companion.getEmpty()) {
                objRememberedValue16 = new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$$ExternalSyntheticLambda8
                    public final Object invoke(Object obj) {
                        return AiScreenKt.AiScreen$lambda$50$lambda$49(context, mutableIntState2, (DisposableEffectScope) obj);
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue16);
            }
            composerStartRestartGroup.endReplaceGroup();
            EffectsKt.DisposableEffect(context, (Function1) objRememberedValue16, composerStartRestartGroup, 0);
            Integer numValueOf = Integer.valueOf(AiScreen$lambda$39(mutableIntState2));
            composerStartRestartGroup.startReplaceGroup(-276899574);
            boolean zChangedInstance3 = composerStartRestartGroup.changedInstance(context);
            AiScreenKt$AiScreen$3$1 aiScreenKt$AiScreen$3$1RememberedValue = composerStartRestartGroup.rememberedValue();
            if (zChangedInstance3 || aiScreenKt$AiScreen$3$1RememberedValue == Composer.Companion.getEmpty()) {
                aiScreenKt$AiScreen$3$1RememberedValue = new AiScreenKt$AiScreen$3$1(mutableState15, context, mutableState11, mutableState12, mutableState13, mutableState14, null);
                composerStartRestartGroup.updateRememberedValue(aiScreenKt$AiScreen$3$1RememberedValue);
            }
            composerStartRestartGroup.endReplaceGroup();
            EffectsKt.LaunchedEffect(numValueOf, (Function2) aiScreenKt$AiScreen$3$1RememberedValue, composerStartRestartGroup, 0);
            composerStartRestartGroup.startReplaceGroup(-276878376);
            Object objRememberedValue17 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue17 == Composer.Companion.getEmpty()) {
                c = 2;
                objRememberedValue17 = SnapshotStateKt.mutableStateOf$default("", snapshotMutationPolicy, 2, snapshotMutationPolicy);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue17);
            } else {
                c = 2;
            }
            final MutableState mutableState17 = (MutableState) objRememberedValue17;
            composerStartRestartGroup.endReplaceGroup();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)482@20332L144:Effects.kt#9igjgp");
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954367824, "CC(remember):Effects.kt#9igjgp");
            Object objRememberedValue18 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue18 == Composer.Companion.getEmpty()) {
                CompositionScopedCoroutineScopeCanceller compositionScopedCoroutineScopeCanceller = new CompositionScopedCoroutineScopeCanceller(EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup));
                composerStartRestartGroup.updateRememberedValue(compositionScopedCoroutineScopeCanceller);
                objRememberedValue18 = compositionScopedCoroutineScopeCanceller;
            }
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            final CoroutineScope coroutineScope = ((CompositionScopedCoroutineScopeCanceller) objRememberedValue18).getCoroutineScope();
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            char c2 = c;
            final State stateCollectAsStateWithLifecycle2 = FlowExtKt.collectAsStateWithLifecycle(AiStatus.INSTANCE.getState(), (LifecycleOwner) null, (Lifecycle.State) null, (CoroutineContext) null, composerStartRestartGroup, 0, 7);
            int i3 = i2;
            final State stateCollectAsStateWithLifecycle3 = FlowExtKt.collectAsStateWithLifecycle(AutoDiscardState.INSTANCE.getState(), (LifecycleOwner) null, (Lifecycle.State) null, (CoroutineContext) null, composerStartRestartGroup, 0, 7);
            ActivityResultContract requestPermission = new ActivityResultContracts.RequestPermission();
            composerStartRestartGroup.startReplaceGroup(-276824485);
            Object objRememberedValue19 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue19 == Composer.Companion.getEmpty()) {
                objRememberedValue19 = new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$$ExternalSyntheticLambda9
                    public final Object invoke(Object obj) {
                        return AiScreenKt.AiScreen$lambda$58$lambda$57(((Boolean) obj).booleanValue());
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue19);
            }
            composerStartRestartGroup.endReplaceGroup();
            final ManagedActivityResultLauncher managedActivityResultLauncherRememberLauncherForActivityResult = ActivityResultRegistryKt.rememberLauncherForActivityResult(requestPermission, (Function1) objRememberedValue19, composerStartRestartGroup, 48);
            ActivityResultContract openDocument = new ActivityResultContracts.OpenDocument();
            composerStartRestartGroup.startReplaceGroup(-276820632);
            boolean zChangedInstance4 = composerStartRestartGroup.changedInstance(coroutineScope) | composerStartRestartGroup.changedInstance(context);
            Object objRememberedValue20 = composerStartRestartGroup.rememberedValue();
            if (zChangedInstance4 || objRememberedValue20 == Composer.Companion.getEmpty()) {
                objRememberedValue20 = new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$$ExternalSyntheticLambda10
                    public final Object invoke(Object obj) {
                        return AiScreenKt.AiScreen$lambda$60$lambda$59(coroutineScope, mutableState16, mutableState17, context, mutableIntState2, (Uri) obj);
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue20);
            }
            composerStartRestartGroup.endReplaceGroup();
            final ManagedActivityResultLauncher managedActivityResultLauncherRememberLauncherForActivityResult2 = ActivityResultRegistryKt.rememberLauncherForActivityResult(openDocument, (Function1) objRememberedValue20, composerStartRestartGroup, 0);
            composerStartRestartGroup.startReplaceGroup(-276797723);
            boolean zChangedInstance5 = composerStartRestartGroup.changedInstance(context) | composerStartRestartGroup.changedInstance(lifecycle);
            Object objRememberedValue21 = composerStartRestartGroup.rememberedValue();
            if (zChangedInstance5 || objRememberedValue21 == Composer.Companion.getEmpty()) {
                mutableState = mutableState5;
                mutableState2 = mutableState6;
                objRememberedValue21 = new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$$ExternalSyntheticLambda11
                    public final Object invoke(Object obj) {
                        return AiScreenKt.AiScreen$lambda$64$lambda$63(lifecycle, context, mutableState, mutableState2, (DisposableEffectScope) obj);
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue21);
            } else {
                mutableState = mutableState5;
                mutableState2 = mutableState6;
            }
            composerStartRestartGroup.endReplaceGroup();
            final MutableState mutableState18 = mutableState;
            EffectsKt.DisposableEffect(lifecycle, (Function1) objRememberedValue21, composerStartRestartGroup, 0);
            composerStartRestartGroup.startReplaceGroup(-276750450);
            boolean zChanged = composerStartRestartGroup.changed(managerLanguage3) | composerStartRestartGroup.changed(stateCollectAsStateWithLifecycle2) | composerStartRestartGroup.changedInstance(context) | composerStartRestartGroup.changedInstance(managedActivityResultLauncherRememberLauncherForActivityResult) | composerStartRestartGroup.changedInstance(listRememberLaunchableMajsoulClients) | composerStartRestartGroup.changed(stateCollectAsStateWithLifecycle3) | composerStartRestartGroup.changed(stateCollectAsStateWithLifecycle) | composerStartRestartGroup.changed(mutableIntState) | composerStartRestartGroup.changedInstance(managedActivityResultLauncherRememberLauncherForActivityResult2) | composerStartRestartGroup.changedInstance(coroutineScope);
            Object objRememberedValue22 = composerStartRestartGroup.rememberedValue();
            if (zChanged || objRememberedValue22 == Composer.Companion.getEmpty()) {
                final MutableState mutableState19 = mutableState2;
                objRememberedValue22 = new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$$ExternalSyntheticLambda12
                    public final Object invoke(Object obj) {
                        return AiScreenKt.AiScreen$lambda$66$lambda$65(managerLanguage3, stateCollectAsStateWithLifecycle2, mutableState19, mutableState13, mutableState14, context, managedActivityResultLauncherRememberLauncherForActivityResult, mutableState8, listRememberLaunchableMajsoulClients, mutableState18, stateCollectAsStateWithLifecycle3, mutableState10, stateCollectAsStateWithLifecycle, managedActivityResultLauncherRememberLauncherForActivityResult2, coroutineScope, mutableIntState, mutableState15, mutableState16, mutableState11, mutableState17, mutableIntState2, mutableState9, mutableState12, mutableState7, (LazyListScope) obj);
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue22);
            }
            composerStartRestartGroup.endReplaceGroup();
            paddingValues2 = paddingValues;
            ManagerLayoutKt.ManagerLazyPage(paddingValues2, (Function1) objRememberedValue22, composerStartRestartGroup, i3 & 14);
            composerStartRestartGroup.startReplaceGroup(-276040790);
            if (AiScreen$lambda$10(mutableState8)) {
                composerStartRestartGroup.startReplaceGroup(-276039891);
                Object objRememberedValue23 = composerStartRestartGroup.rememberedValue();
                if (objRememberedValue23 == Composer.Companion.getEmpty()) {
                    objRememberedValue23 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$$ExternalSyntheticLambda13
                        public final Object invoke() {
                            return AiScreenKt.AiScreen$lambda$68$lambda$67(mutableState8);
                        }
                    };
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue23);
                }
                composerStartRestartGroup.endReplaceGroup();
                r0 = 1;
                managerLanguage = managerLanguage3;
                composer2 = composerStartRestartGroup;
                AndroidAlertDialog_androidKt.AlertDialog-Oix01E0((Function0) objRememberedValue23, ComposableLambdaKt.rememberComposableLambda(1135118741, true, new AnonymousClass7(context, mutableState8, managerLanguage3), composerStartRestartGroup, 54), (Modifier) null, ComposableLambdaKt.rememberComposableLambda(-586883945, true, new AnonymousClass8(mutableState8, managerLanguage3), composerStartRestartGroup, 54), (Function2) null, ComposableLambdaKt.rememberComposableLambda(1986080665, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt.AiScreen.9
                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                        invoke((Composer) obj, ((Number) obj2).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(Composer composer5, int i4) {
                        if ((i4 & 3) == 2 && composer5.getSkipping()) {
                            composer5.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(1986080665, i4, -1, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous> (AiScreen.kt:496)");
                        }
                        TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage3, "停止助手", "Stop assistant", "アシストを停止"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer5, 0, 0, 131070);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composerStartRestartGroup, 54), ComposableLambdaKt.rememberComposableLambda(-1022404326, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt.AiScreen.10
                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                        invoke((Composer) obj, ((Number) obj2).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(Composer composer5, int i4) {
                        if ((i4 & 3) == 2 && composer5.getSkipping()) {
                            composer5.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(-1022404326, i4, -1, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous> (AiScreen.kt:497)");
                        }
                        TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage3, "确定停止实时助手？", "Stop the live assistant?", "リアルタイムアシストを停止しますか？"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer5, 0, 0, 131070);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composerStartRestartGroup, 54), (Shape) null, 0L, 0L, 0L, 0L, 0.0f, (DialogProperties) null, composer2, 1772598, 0, 16276);
            } else {
                r0 = 1;
                managerLanguage = managerLanguage3;
                composer2 = composerStartRestartGroup;
            }
            composer2.endReplaceGroup();
            Integer numAiScreen$lambda$13 = AiScreen$lambda$13(mutableState9);
            Composer composer5 = composer2;
            composer5.startReplaceGroup(-276022057);
            if (numAiScreen$lambda$13 == null) {
                managerLanguage2 = managerLanguage;
                composer3 = composer5;
            } else {
                int iIntValue = numAiScreen$lambda$13.intValue();
                composer5.startReplaceGroup(1491993966);
                Object objRememberedValue24 = composer5.rememberedValue();
                if (objRememberedValue24 == Composer.Companion.getEmpty()) {
                    mutableState3 = mutableState9;
                    objRememberedValue24 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$$ExternalSyntheticLambda1
                        public final Object invoke() {
                            return AiScreenKt.AiScreen$lambda$71$lambda$70$lambda$69(mutableState3);
                        }
                    };
                    composer5.updateRememberedValue(objRememberedValue24);
                } else {
                    mutableState3 = mutableState9;
                }
                composer5.endReplaceGroup();
                final ManagerLanguage managerLanguage4 = managerLanguage;
                managerLanguage2 = managerLanguage4;
                composer3 = composer5;
                AndroidAlertDialog_androidKt.AlertDialog-Oix01E0((Function0) objRememberedValue24, ComposableLambdaKt.rememberComposableLambda(-1988903226, (boolean) r0, new AiScreenKt$AiScreen$11$2(coroutineScope, context, iIntValue, mutableState3, mutableState16, mutableState17, mutableIntState2, managerLanguage), composer5, 54), (Modifier) null, ComposableLambdaKt.rememberComposableLambda(-1644075064, (boolean) r0, new AiScreenKt$AiScreen$11$3(mutableState3, managerLanguage4), composer5, 54), (Function2) null, ComposableLambdaKt.rememberComposableLambda(-1299246902, (boolean) r0, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$11$4
                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                        invoke((Composer) obj, ((Number) obj2).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(Composer composer6, int i4) {
                        if ((i4 & 3) == 2 && composer6.getSkipping()) {
                            composer6.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(-1299246902, i4, -1, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous>.<anonymous> (AiScreen.kt:503)");
                        }
                        TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage4, "删除模型", "Delete model", "モデルを削除"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer6, 0, 0, 131070);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composer5, 54), ComposableLambdaKt.rememberComposableLambda(-1126832821, (boolean) r0, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$11$5
                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                        invoke((Composer) obj, ((Number) obj2).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(Composer composer6, int i4) {
                        if ((i4 & 3) == 2 && composer6.getSkipping()) {
                            composer6.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(-1126832821, i4, -1, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous>.<anonymous> (AiScreen.kt:504)");
                        }
                        TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage4, "确定删除所选自定义模型？", "Delete the selected custom model?", "選択したカスタムモデルを削除しますか？"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer6, 0, 0, 131070);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composer5, 54), (Shape) null, 0L, 0L, 0L, 0L, 0.0f, (DialogProperties) null, composer3, 1772598, 0, 16276);
                Unit unit2 = Unit.INSTANCE;
                Unit unit3 = Unit.INSTANCE;
            }
            composer3.endReplaceGroup();
            if (AiScreen$lambda$7(mutableState7)) {
                String[] strArr = new String[4];
                strArr[0] = "licenses/Akagi-NOTICE.txt";
                strArr[r0] = "licenses/Akagi-LICENSE.txt";
                strArr[c2] = "licenses/Mortal-NOTICE.txt";
                strArr[3] = "licenses/Mortal-LICENSE.txt";
                Composer composer6 = composer3;
                final String strRememberManagerLicense = ManagerUiAssetsKt.rememberManagerLicense(strArr, composer6, 0);
                composer6.startReplaceGroup(-275990608);
                Object objRememberedValue25 = composer6.rememberedValue();
                if (objRememberedValue25 == Composer.Companion.getEmpty()) {
                    mutableState4 = mutableState7;
                    objRememberedValue25 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$$ExternalSyntheticLambda2
                        public final Object invoke() {
                            return AiScreenKt.AiScreen$lambda$73$lambda$72(mutableState4);
                        }
                    };
                    composer6.updateRememberedValue(objRememberedValue25);
                } else {
                    mutableState4 = mutableState7;
                }
                composer6.endReplaceGroup();
                Function2 function2RememberComposableLambda = ComposableLambdaKt.rememberComposableLambda(-419907906, (boolean) r0, new AnonymousClass13(mutableState4, managerLanguage2), composer6, 54);
                Function2 function2RememberComposableLambda2 = ComposableLambdaKt.rememberComposableLambda(1310714818, (boolean) r0, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt.AiScreen.14
                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                        invoke((Composer) obj, ((Number) obj2).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(Composer composer7, int i4) {
                        if ((i4 & 3) == 2 && composer7.getSkipping()) {
                            composer7.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(1310714818, i4, -1, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous> (AiScreen.kt:517)");
                        }
                        TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage2, "Akagi / Mortal 开源许可", "Akagi / Mortal licenses", "Akagi / Mortal のライセンス"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer7, 0, 0, 131070);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composer6, 54);
                Function2 function2RememberComposableLambda3 = ComposableLambdaKt.rememberComposableLambda(669628675, (boolean) r0, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt.AiScreen.15
                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                        invoke((Composer) obj, ((Number) obj2).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(Composer composer7, int i4) {
                        if ((i4 & 3) == 2 && composer7.getSkipping()) {
                            composer7.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(669628675, i4, -1, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous> (AiScreen.kt:518)");
                        }
                        TextKt.Text--4IGK_g(strRememberManagerLicense, ScrollKt.verticalScroll$default(Modifier.Companion, ScrollKt.rememberScrollState(0, composer7, 0, 1), false, (FlingBehavior) null, false, 14, (Object) null), 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer7, MaterialTheme.$stable).getBodySmall(), composer7, 0, 0, 65532);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composer6, 54);
                composer4 = composer6;
                AndroidAlertDialog_androidKt.AlertDialog-Oix01E0((Function0) objRememberedValue25, function2RememberComposableLambda, (Modifier) null, (Function2) null, (Function2) null, function2RememberComposableLambda2, function2RememberComposableLambda3, (Shape) null, 0L, 0L, 0L, 0L, 0.0f, (DialogProperties) null, composer4, 1769526, 0, 16284);
            } else {
                composer4 = composer3;
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composer4.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$$ExternalSyntheticLambda6
                public final Object invoke(Object obj, Object obj2) {
                    return AiScreenKt.AiScreen$lambda$74(paddingValues2, i, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean AiScreen$lambda$1(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    private static final void AiScreen$lambda$2(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final AssistantDisplayMode AiScreen$lambda$4(MutableState<AssistantDisplayMode> mutableState) {
        return (AssistantDisplayMode) ((State) mutableState).getValue();
    }

    private static final boolean AiScreen$lambda$7(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void AiScreen$lambda$8(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    private static final boolean AiScreen$lambda$10(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void AiScreen$lambda$11(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    private static final Integer AiScreen$lambda$13(MutableState<Integer> mutableState) {
        return (Integer) ((State) mutableState).getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final MutableIntState AiScreen$lambda$16$lambda$15() {
        return SnapshotIntStateKt.mutableIntStateOf(0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int AiScreen$lambda$17(MutableIntState mutableIntState) {
        return ((IntState) mutableIntState).getIntValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final AutoDelayRange AiScreen$lambda$20(MutableState<AutoDelayRange> mutableState) {
        return (AutoDelayRange) ((State) mutableState).getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final DisposableEffectResult AiScreen$lambda$25$lambda$24(Context context, DisposableEffectScope disposableEffectScope) {
        Intrinsics.checkNotNullParameter(disposableEffectScope, "$this$DisposableEffect");
        AutoRematchState.INSTANCE.getMutable$MajsoulHookProbe_arm64Release().setValue(Boolean.valueOf(AutoRematchSettings.INSTANCE.read(context)));
        return new DisposableEffectResult() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$lambda$25$lambda$24$$inlined$onDispose$1
            public void dispose() {
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final ImportedPolicy AiScreen$lambda$27(MutableState<ImportedPolicy> mutableState) {
        return (ImportedPolicy) ((State) mutableState).getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final ImportedPolicy AiScreen$lambda$30(MutableState<ImportedPolicy> mutableState) {
        return (ImportedPolicy) ((State) mutableState).getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean AiScreen$lambda$33(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void AiScreen$lambda$34(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean AiScreen$lambda$36(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void AiScreen$lambda$37(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int AiScreen$lambda$39(MutableIntState mutableIntState) {
        return ((IntState) mutableIntState).getIntValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean AiScreen$lambda$42(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void AiScreen$lambda$43(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean AiScreen$lambda$45(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void AiScreen$lambda$46(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final DisposableEffectResult AiScreen$lambda$50$lambda$49(Context context, final MutableIntState mutableIntState, DisposableEffectScope disposableEffectScope) {
        Intrinsics.checkNotNullParameter(disposableEffectScope, "$this$DisposableEffect");
        final SharedPreferences sharedPreferences = context.getSharedPreferences("onnx-policy-models", 0);
        final SharedPreferences.OnSharedPreferenceChangeListener onSharedPreferenceChangeListener = new SharedPreferences.OnSharedPreferenceChangeListener() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$$ExternalSyntheticLambda3
            @Override // android.content.SharedPreferences.OnSharedPreferenceChangeListener
            public final void onSharedPreferenceChanged(SharedPreferences sharedPreferences2, String str) {
                AiScreenKt.AiScreen$lambda$50$lambda$49$lambda$47(mutableIntState, sharedPreferences2, str);
            }
        };
        sharedPreferences.registerOnSharedPreferenceChangeListener(onSharedPreferenceChangeListener);
        return new DisposableEffectResult() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$lambda$50$lambda$49$$inlined$onDispose$1
            public void dispose() {
                sharedPreferences.unregisterOnSharedPreferenceChangeListener(onSharedPreferenceChangeListener);
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void AiScreen$lambda$50$lambda$49$lambda$47(MutableIntState mutableIntState, SharedPreferences sharedPreferences, String str) {
        mutableIntState.setIntValue(AiScreen$lambda$39(mutableIntState) + 1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String AiScreen$lambda$53(MutableState<String> mutableState) {
        return (String) ((State) mutableState).getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void AiScreen$changeModel(CoroutineScope coroutineScope, MutableState<Boolean> mutableState, Context context, MutableState<String> mutableState2, MutableIntState mutableIntState, String str, boolean z, Function0<Unit> function0) {
        if (AiScreen$lambda$45(mutableState)) {
            return;
        }
        AiScreen$lambda$46(mutableState, true);
        BuildersKt.launch$default(coroutineScope, (CoroutineContext) null, (CoroutineStart) null, new AiScreenKt$AiScreen$changeModel$1(str, function0, z, context, mutableState2, mutableIntState, mutableState, null), 3, (Object) null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void AiScreen$selfTestModel(CoroutineScope coroutineScope, MutableState<Boolean> mutableState, MutableState<Boolean> mutableState2, Context context, MutableState<String> mutableState3, int i) {
        if (AiScreen$lambda$45(mutableState) || AiScreen$lambda$42(mutableState2)) {
            return;
        }
        AiScreen$lambda$46(mutableState, true);
        BuildersKt.launch$default(coroutineScope, (CoroutineContext) null, (CoroutineStart) null, new AiScreenKt$AiScreen$selfTestModel$1(context, i, mutableState3, mutableState, null), 3, (Object) null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit AiScreen$lambda$58$lambda$57(boolean z) {
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit AiScreen$lambda$60$lambda$59(CoroutineScope coroutineScope, MutableState mutableState, MutableState mutableState2, Context context, MutableIntState mutableIntState, Uri uri) {
        if (uri != null) {
            BuildersKt.launch$default(coroutineScope, (CoroutineContext) null, (CoroutineStart) null, new AiScreenKt$AiScreen$modelPicker$1$1$1(mutableState, mutableState2, context, uri, mutableIntState, null), 3, (Object) null);
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final DisposableEffectResult AiScreen$lambda$64$lambda$63(final Lifecycle lifecycle, final Context context, final MutableState mutableState, final MutableState mutableState2, DisposableEffectScope disposableEffectScope) {
        Intrinsics.checkNotNullParameter(disposableEffectScope, "$this$DisposableEffect");
        final LifecycleEventObserver lifecycleEventObserver = new LifecycleEventObserver() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$$ExternalSyntheticLambda4
            @Override // androidx.lifecycle.LifecycleEventObserver
            public final void onStateChanged(LifecycleOwner lifecycleOwner, Lifecycle.Event event) {
                AiScreenKt.AiScreen$lambda$64$lambda$63$lambda$61(context, mutableState, mutableState2, lifecycleOwner, event);
            }
        };
        lifecycle.addObserver(lifecycleEventObserver);
        return new DisposableEffectResult() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$lambda$64$lambda$63$$inlined$onDispose$1
            public void dispose() {
                lifecycle.removeObserver(lifecycleEventObserver);
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void AiScreen$lambda$64$lambda$63$lambda$61(Context context, MutableState mutableState, MutableState mutableState2, LifecycleOwner lifecycleOwner, Lifecycle.Event event) {
        Intrinsics.checkNotNullParameter(lifecycleOwner, "<unused var>");
        Intrinsics.checkNotNullParameter(event, NotificationCompat.CATEGORY_EVENT);
        if (event == Lifecycle.Event.ON_RESUME) {
            AiScreen$lambda$2(mutableState, Settings.canDrawOverlays(context));
            mutableState2.setValue(AssistantDisplayModeSettings.INSTANCE.read(context));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void AiScreen$start(Context context, ManagedActivityResultLauncher<String, Boolean> managedActivityResultLauncher, boolean z) {
        AiOverlayService.INSTANCE.start(context, z);
        if (Build.VERSION.SDK_INT >= 33) {
            managedActivityResultLauncher.launch("android.permission.POST_NOTIFICATIONS");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit AiScreen$lambda$66$lambda$65(final ManagerLanguage managerLanguage, final State state, final MutableState mutableState, final MutableState mutableState2, final MutableState mutableState3, final Context context, final ManagedActivityResultLauncher managedActivityResultLauncher, final MutableState mutableState4, final List list, final MutableState mutableState5, final State state2, final MutableState mutableState6, final State state3, ManagedActivityResultLauncher managedActivityResultLauncher2, CoroutineScope coroutineScope, MutableIntState mutableIntState, MutableState mutableState7, MutableState mutableState8, MutableState mutableState9, MutableState mutableState10, MutableIntState mutableIntState2, MutableState mutableState11, MutableState mutableState12, final MutableState mutableState13, LazyListScope lazyListScope) {
        Intrinsics.checkNotNullParameter(lazyListScope, "$this$ManagerLazyPage");
        ManagerLayoutKt.managerSection(lazyListScope, "intro", ComposableLambdaKt.composableLambdaInstance(-1192147378, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$1
            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                return Unit.INSTANCE;
            }

            public final void invoke(ColumnScope columnScope, Composer composer, int i) {
                Intrinsics.checkNotNullParameter(columnScope, "$this$managerSection");
                if ((i & 17) != 16 || !composer.getSkipping()) {
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(-1192147378, i, -1, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous>.<anonymous>.<anonymous> (AiScreen.kt:201)");
                    }
                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage, "本地牌局助手", "Local game assistant", "ローカル対局アシスト"), (Modifier) null, 0L, 0L, (FontStyle) null, FontWeight.INSTANCE.getSemiBold(), (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getHeadlineSmall(), composer, ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE, 0, 65502);
                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage, "在手机本地分析牌局并提供无人值守控制。", "Analyzes the match on this phone and runs the controls while you are away.", "端末内で対局を分析し、放置中の操作を自動で行います。"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getBodyMedium(), composer, 0, 0, 65534);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                        return;
                    }
                    return;
                }
                composer.skipToGroupEnd();
            }
        }));
        ManagerLayoutKt.managerSection(lazyListScope, "service", ComposableLambdaKt.composableLambdaInstance(-83018939, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$2
            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                return Unit.INSTANCE;
            }

            public final void invoke(ColumnScope columnScope, Composer composer, int i) {
                Intrinsics.checkNotNullParameter(columnScope, "$this$managerSection");
                if ((i & 17) != 16 || !composer.getSkipping()) {
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(-83018939, i, -1, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous>.<anonymous>.<anonymous> (AiScreen.kt:209)");
                    }
                    final ManagerLanguage managerLanguage2 = managerLanguage;
                    final State<AiServiceStatus> state4 = state;
                    final MutableState<AssistantDisplayMode> mutableState14 = mutableState;
                    final MutableState<Boolean> mutableState15 = mutableState2;
                    final MutableState<Boolean> mutableState16 = mutableState3;
                    final Context context2 = context;
                    final ManagedActivityResultLauncher<String, Boolean> managedActivityResultLauncher3 = managedActivityResultLauncher;
                    final MutableState<Boolean> mutableState17 = mutableState4;
                    final List<MajsoulClient> list2 = list;
                    ManagerLayoutKt.ManagerCard(null, null, null, ComposableLambdaKt.rememberComposableLambda(2087271940, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$2.1
                        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                            invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(ColumnScope columnScope2, Composer composer2, int i2) {
                            Intrinsics.checkNotNullParameter(columnScope2, "$this$ManagerCard");
                            if ((i2 & 17) != 16 || !composer2.getSkipping()) {
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(2087271940, i2, -1, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous> (AiScreen.kt:210)");
                                }
                                String strTr = AiScreenKt.AiScreen$lambda$55(state4).getRunning() ? ManagerLanguageKt.tr(managerLanguage2, "助手已开启", "Assistant is running", "アシストは起動中です") : ManagerLanguageKt.tr(managerLanguage2, "助手未开启", "Assistant is off", "アシストは停止中です");
                                Modifier modifierFillMaxWidth$default = SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null);
                                Alignment.Vertical centerVertically = Alignment.Companion.getCenterVertically();
                                Arrangement.Horizontal horizontal = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(8));
                                ManagerLanguage managerLanguage3 = managerLanguage2;
                                State<AiServiceStatus> state5 = state4;
                                ComposerKt.sourceInformationMarkerStart(composer2, 693286680, "CC(Row)P(2,1,3)99@5018L58,100@5081L130:Row.kt#2w3rfo");
                                MeasurePolicy measurePolicyRowMeasurePolicy = RowKt.rowMeasurePolicy(horizontal, centerVertically, composer2, 54);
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
                                TextKt.Text--4IGK_g(strTr, RowScope.weight$default(RowScopeInstance.INSTANCE, Modifier.Companion, 1.0f, false, 2, (Object) null), 0L, 0L, (FontStyle) null, FontWeight.INSTANCE.getSemiBold(), (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer2, MaterialTheme.$stable).getTitleMedium(), composer2, ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE, 0, 65500);
                                ManagerLayoutKt.ManagerBadge(AiScreenKt.AiScreen$lambda$55(state5).getRunning() ? ManagerLanguageKt.tr(managerLanguage3, "运行中", "Running", "実行中") : ManagerLanguageKt.tr(managerLanguage3, "未运行", "Not running", "停止中"), false, AiScreenKt.AiScreen$lambda$55(state5).getRunning() ? BadgeTone.Success : BadgeTone.Neutral, composer2, 0, 2);
                                ComposerKt.sourceInformationMarkerEnd(composer2);
                                composer2.endNode();
                                ComposerKt.sourceInformationMarkerEnd(composer2);
                                ComposerKt.sourceInformationMarkerEnd(composer2);
                                ComposerKt.sourceInformationMarkerEnd(composer2);
                                String strLocalizedTrimmed = ManagerLanguageKt.localizedTrimmed(AiScreenKt.AiScreen$lambda$55(state4).getMessage());
                                composer2.startReplaceGroup(-853744968);
                                if (!Intrinsics.areEqual(strLocalizedTrimmed, strTr)) {
                                    TextKt.Text--4IGK_g(strLocalizedTrimmed, (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer2, 0, 0, 131070);
                                }
                                composer2.endReplaceGroup();
                                TextKt.Text--4IGK_g(AiScreenKt.AiScreen$lambda$4(mutableState14) == AssistantDisplayMode.HOOK ? ManagerLanguageKt.tr(managerLanguage2, "当前模式：游戏内 Hook", "Mode: in-game hook", "モード：ゲーム内フック") : ManagerLanguageKt.tr(managerLanguage2, "当前模式：系统悬浮窗", "Mode: floating window", "モード：フローティング"), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer2, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer2, MaterialTheme.$stable).getBodySmall(), composer2, 0, 0, 65530);
                                TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage2, "当前模型：", "Models: ", "モデル：") + ManagerLanguageKt.tr(managerLanguage2, "四麻", "4P", "四人") + " · " + (AiScreenKt.AiScreen$lambda$33(mutableState15) ? ManagerLanguageKt.tr(managerLanguage2, "自定义", "Custom", "カスタム") : ManagerLanguageKt.tr(managerLanguage2, "内置 Akagi", "Built-in Akagi", "内蔵 Akagi")) + " / " + ManagerLanguageKt.tr(managerLanguage2, "三麻", "3P", "三人") + " · " + (AiScreenKt.AiScreen$lambda$36(mutableState16) ? ManagerLanguageKt.tr(managerLanguage2, "自定义", "Custom", "カスタム") : ManagerLanguageKt.tr(managerLanguage2, "内置 Akagi", "Built-in Akagi", "内蔵 Akagi")), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer2, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer2, MaterialTheme.$stable).getBodySmall(), composer2, 0, 0, 65530);
                                Function3 function3RememberComposableLambda = ComposableLambdaKt.rememberComposableLambda(1387751678, true, new AnonymousClass2(context2, managedActivityResultLauncher3, state4, mutableState17, managerLanguage2), composer2, 54);
                                final List<MajsoulClient> list3 = list2;
                                ManagerLayoutKt.ManagerActions(function3RememberComposableLambda, ComposableLambdaKt.rememberComposableLambda(-1230192291, true, new Function3<Modifier, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt.AiScreen.5.1.2.1.3
                                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                        invoke((Modifier) obj, (Composer) obj2, ((Number) obj3).intValue());
                                        return Unit.INSTANCE;
                                    }

                                    public final void invoke(Modifier modifier, Composer composer4, int i3) {
                                        Intrinsics.checkNotNullParameter(modifier, "modifier");
                                        if ((i3 & 6) == 0) {
                                            i3 |= composer4.changed(modifier) ? 4 : 2;
                                        }
                                        if ((i3 & 19) == 18 && composer4.getSkipping()) {
                                            composer4.skipToGroupEnd();
                                            return;
                                        }
                                        if (ComposerKt.isTraceInProgress()) {
                                            ComposerKt.traceEventStart(-1230192291, i3, -1, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (AiScreen.kt:240)");
                                        }
                                        List<MajsoulClient> listEmptyList = list3;
                                        if (listEmptyList == null) {
                                            listEmptyList = CollectionsKt.emptyList();
                                        }
                                        MajsoulLauncherKt.MajsoulLaunchButton(listEmptyList, modifier, false, null, composer4, (i3 << 3) & 112, 12);
                                        if (ComposerKt.isTraceInProgress()) {
                                            ComposerKt.traceEventEnd();
                                        }
                                    }
                                }, composer2, 54), composer2, 54);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                    return;
                                }
                                return;
                            }
                            composer2.skipToGroupEnd();
                        }

                        /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$2$1$2, reason: invalid class name */
                        /* JADX INFO: compiled from: AiScreen.kt */
                        @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
                        static final class AnonymousClass2 implements Function3<Modifier, Composer, Integer, Unit> {
                            final /* synthetic */ Context $context;
                            final /* synthetic */ ManagerLanguage $language;
                            final /* synthetic */ ManagedActivityResultLauncher<String, Boolean> $notificationPermission;
                            final /* synthetic */ MutableState<Boolean> $showStop$delegate;
                            final /* synthetic */ State<AiServiceStatus> $status$delegate;

                            AnonymousClass2(Context context, ManagedActivityResultLauncher<String, Boolean> managedActivityResultLauncher, State<AiServiceStatus> state, MutableState<Boolean> mutableState, ManagerLanguage managerLanguage) {
                                this.$context = context;
                                this.$notificationPermission = managedActivityResultLauncher;
                                this.$status$delegate = state;
                                this.$showStop$delegate = mutableState;
                                this.$language = managerLanguage;
                            }

                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                invoke((Modifier) obj, (Composer) obj2, ((Number) obj3).intValue());
                                return Unit.INSTANCE;
                            }

                            /* JADX INFO: Access modifiers changed from: private */
                            public static final Unit invoke$lambda$1$lambda$0(MutableState mutableState) {
                                AiScreenKt.AiScreen$lambda$11(mutableState, true);
                                return Unit.INSTANCE;
                            }

                            public final void invoke(Modifier modifier, Composer composer, int i) {
                                int i2;
                                Intrinsics.checkNotNullParameter(modifier, "modifier");
                                if ((i & 6) == 0) {
                                    i2 = (composer.changed(modifier) ? 4 : 2) | i;
                                } else {
                                    i2 = i;
                                }
                                if ((i2 & 19) == 18 && composer.getSkipping()) {
                                    composer.skipToGroupEnd();
                                    return;
                                }
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(1387751678, i2, -1, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (AiScreen.kt:233)");
                                }
                                if (AiScreenKt.AiScreen$lambda$55(this.$status$delegate).getRunning()) {
                                    composer.startReplaceGroup(-1347775424);
                                    composer.startReplaceGroup(-1347774585);
                                    final MutableState<Boolean> mutableState = this.$showStop$delegate;
                                    Object objRememberedValue = composer.rememberedValue();
                                    if (objRememberedValue == Composer.Companion.getEmpty()) {
                                        objRememberedValue = 
                                        /*  JADX ERROR: Method code generation error
                                            jadx.core.utils.exceptions.CodegenException: Error generate insn: 0x0061: CONSTRUCTOR (r6v9 'objRememberedValue' java.lang.Object) = (r3v17 'mutableState' androidx.compose.runtime.MutableState<java.lang.Boolean> A[DONT_INLINE]) A[MD:(androidx.compose.runtime.MutableState):void (m)] (LINE:234) call: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$2$1$2$$ExternalSyntheticLambda0.<init>(androidx.compose.runtime.MutableState):void type: CONSTRUCTOR in method: com.yefeng.majmax.hookprobe.manager.AiScreenKt.AiScreen.5.1.2.1.2.invoke(androidx.compose.ui.Modifier, androidx.compose.runtime.Composer, int):void, file: E:\xitongwenjianjitubiaoshipin\wendang\shipin\deepseek-harness\default-workspace\.recovery-tools\classes2.dex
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
                                            Caused by: jadx.core.utils.exceptions.JadxRuntimeException: Expected class to be processed at this point, class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$2$1$2$$ExternalSyntheticLambda0, state: NOT_LOADED
                                            	at jadx.core.dex.nodes.ClassNode.ensureProcessed(ClassNode.java:315)
                                            	at jadx.core.codegen.InsnGen.inlineAnonymousConstructor(InsnGen.java:807)
                                            	at jadx.core.codegen.InsnGen.makeConstructor(InsnGen.java:730)
                                            	at jadx.core.codegen.InsnGen.makeInsnBody(InsnGen.java:418)
                                            	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:303)
                                            	... 31 more
                                            */
                                        /*
                                            Method dump skipped, instruction units count: 248
                                            To view this dump add '--comments-level debug' option
                                        */
                                        throw new UnsupportedOperationException("Method not decompiled: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$2.AnonymousClass1.AnonymousClass2.invoke(androidx.compose.ui.Modifier, androidx.compose.runtime.Composer, int):void");
                                    }

                                    /* JADX INFO: Access modifiers changed from: private */
                                    public static final Unit invoke$lambda$3$lambda$2(Context context, ManagedActivityResultLauncher managedActivityResultLauncher) {
                                        AiScreenKt.AiScreen$start(context, managedActivityResultLauncher, false);
                                        return Unit.INSTANCE;
                                    }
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
                ManagerLayoutKt.managerSection(lazyListScope, "display", ComposableLambdaKt.composableLambdaInstance(-785614778, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$3
                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                        invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(ColumnScope columnScope, Composer composer, int i) {
                        Intrinsics.checkNotNullParameter(columnScope, "$this$managerSection");
                        if ((i & 17) != 16 || !composer.getSkipping()) {
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(-785614778, i, -1, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous>.<anonymous>.<anonymous> (AiScreen.kt:246)");
                            }
                            final ManagerLanguage managerLanguage2 = managerLanguage;
                            final State<AiServiceStatus> state4 = state;
                            final Context context2 = context;
                            final MutableState<AssistantDisplayMode> mutableState14 = mutableState;
                            final MutableState<Boolean> mutableState15 = mutableState5;
                            ManagerLayoutKt.ManagerCard(null, null, null, ComposableLambdaKt.rememberComposableLambda(1384676101, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$3.1
                                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                    invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                    return Unit.INSTANCE;
                                }

                                public final void invoke(ColumnScope columnScope2, Composer composer2, int i2) {
                                    Intrinsics.checkNotNullParameter(columnScope2, "$this$ManagerCard");
                                    if ((i2 & 17) != 16 || !composer2.getSkipping()) {
                                        if (ComposerKt.isTraceInProgress()) {
                                            ComposerKt.traceEventStart(1384676101, i2, -1, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous> (AiScreen.kt:247)");
                                        }
                                        TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage2, "显示与控制模式", "Display and control mode", "表示と操作のモード"), (Modifier) null, 0L, 0L, (FontStyle) null, FontWeight.INSTANCE.getSemiBold(), (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer2, MaterialTheme.$stable).getTitleMedium(), composer2, ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE, 0, 65502);
                                        TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage2, "提示和无人值守控制只用一套界面：游戏内 Hook 或系统悬浮窗，二选一，不会同时出现。", "Hints and unattended controls use exactly one surface: the in-game hook or the system floating window, never both.", "ヒントと放置操作の表示はどちらか一方のみです。ゲーム内フックとシステムのフローティングウィンドウが同時に出ることはありません。"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer2, MaterialTheme.$stable).getBodySmall(), composer2, 0, 0, 65534);
                                        boolean running = AiScreenKt.AiScreen$lambda$55(state4).getRunning();
                                        SegmentedButtonKt.SingleChoiceSegmentedButtonRow-uFdPcIQ(IntrinsicKt.height(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), IntrinsicSize.Min), 0.0f, ComposableLambdaKt.rememberComposableLambda(-1119494448, true, new C00291(running, context2, mutableState14, managerLanguage2), composer2, 54), composer2, 390, 2);
                                        if (running) {
                                            composer2.startReplaceGroup(-692674080);
                                            TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage2, "助手正在运行：以上选择将在下次开启助手时生效。本次运行固定使用启动时读取的模式，运行中不会切换，也不会重建界面。", "The assistant is running: the choice above takes effect the next time you start it. This run keeps the mode it read at startup; it never switches or rebuilds its UI while running.", "アシスト実行中です。上の選択は次回アシスト起動時に反映されます。実行中のモードは起動時に読み込んだものに固定され、切り替えや UI の再構築は行いません。"), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer2, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer2, MaterialTheme.$stable).getBodySmall(), composer2, 0, 0, 65530);
                                            composer2.endReplaceGroup();
                                        } else {
                                            composer2.startReplaceGroup(-692119769);
                                            TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage2, "当前选择将在下一次开启助手（以及随后启动的游戏）时生效。", "The current choice takes effect the next time the assistant starts (and in the game started afterwards).", "現在の選択は、次にアシストを起動したとき（およびその後に起動したゲーム）から反映されます。"), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer2, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer2, MaterialTheme.$stable).getBodySmall(), composer2, 0, 0, 65530);
                                            composer2.endReplaceGroup();
                                        }
                                        ManagerLayoutKt.m3560ManagerDisclosure3IgeMak(ManagerLanguageKt.tr(managerLanguage2, "两种模式的区别与权限", "Modes and permissions", "モードの違いと権限"), 0L, ComposableLambdaKt.rememberComposableLambda(-849861656, true, new AnonymousClass2(managerLanguage2, context2, mutableState14, mutableState15), composer2, 54), composer2, AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP, 2);
                                        if (ComposerKt.isTraceInProgress()) {
                                            ComposerKt.traceEventEnd();
                                            return;
                                        }
                                        return;
                                    }
                                    composer2.skipToGroupEnd();
                                }

                                /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$3$1$1, reason: invalid class name and collision with other inner class name */
                                /* JADX INFO: compiled from: AiScreen.kt */
                                @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
                                static final class C00291 implements Function3<SingleChoiceSegmentedButtonRowScope, Composer, Integer, Unit> {
                                    final /* synthetic */ Context $context;
                                    final /* synthetic */ MutableState<AssistantDisplayMode> $displayMode$delegate;
                                    final /* synthetic */ ManagerLanguage $language;
                                    final /* synthetic */ boolean $modeLocked;

                                    C00291(boolean z, Context context, MutableState<AssistantDisplayMode> mutableState, ManagerLanguage managerLanguage) {
                                        this.$modeLocked = z;
                                        this.$context = context;
                                        this.$displayMode$delegate = mutableState;
                                        this.$language = managerLanguage;
                                    }

                                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                        invoke((SingleChoiceSegmentedButtonRowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                        return Unit.INSTANCE;
                                    }

                                    public final void invoke(SingleChoiceSegmentedButtonRowScope singleChoiceSegmentedButtonRowScope, Composer composer, int i) {
                                        Composer composer2 = composer;
                                        Intrinsics.checkNotNullParameter(singleChoiceSegmentedButtonRowScope, "$this$SingleChoiceSegmentedButtonRow");
                                        int i2 = (i & 6) == 0 ? i | (composer2.changed(singleChoiceSegmentedButtonRowScope) ? 4 : 2) : i;
                                        if ((i2 & 19) != 18 || !composer.getSkipping()) {
                                            if (ComposerKt.isTraceInProgress()) {
                                                ComposerKt.traceEventStart(-1119494448, i2, -1, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (AiScreen.kt:258)");
                                            }
                                            Iterable entries = AssistantDisplayMode.getEntries();
                                            final boolean z = this.$modeLocked;
                                            final Context context = this.$context;
                                            final MutableState<AssistantDisplayMode> mutableState = this.$displayMode$delegate;
                                            final ManagerLanguage managerLanguage = this.$language;
                                            int i3 = 0;
                                            for (Object obj : entries) {
                                                int i4 = i3 + 1;
                                                if (i3 < 0) {
                                                    CollectionsKt.throwIndexOverflow();
                                                }
                                                final AssistantDisplayMode assistantDisplayMode = (AssistantDisplayMode) obj;
                                                boolean z2 = AiScreenKt.AiScreen$lambda$4(mutableState) == assistantDisplayMode;
                                                boolean z3 = !z;
                                                Modifier modifierFillMaxHeight$default = SizeKt.fillMaxHeight$default(Modifier.Companion, 0.0f, 1, (Object) null);
                                                Shape shapeItemShape = SegmentedButtonDefaults.INSTANCE.itemShape(i3, AssistantDisplayMode.getEntries().size(), (CornerBasedShape) null, composer, 3072, 4);
                                                composer2.startReplaceGroup(-120980692);
                                                boolean zChanged = composer2.changed(z) | composer2.changed(assistantDisplayMode) | composer2.changedInstance(context);
                                                Object objRememberedValue = composer.rememberedValue();
                                                if (zChanged || objRememberedValue == Composer.Companion.getEmpty()) {
                                                    objRememberedValue = 
                                                    /*  JADX ERROR: Method code generation error
                                                        jadx.core.utils.exceptions.CodegenException: Error generate insn: 0x00b8: CONSTRUCTOR (r1v11 'objRememberedValue' java.lang.Object) = 
                                                          (r12v1 'z' boolean A[DONT_INLINE])
                                                          (r7v1 'assistantDisplayMode' com.yefeng.majmax.hookprobe.manager.AssistantDisplayMode A[DONT_INLINE])
                                                          (r11v1 'context' android.content.Context A[DONT_INLINE])
                                                          (r10v1 'mutableState' androidx.compose.runtime.MutableState<com.yefeng.majmax.hookprobe.manager.AssistantDisplayMode> A[DONT_INLINE])
                                                         A[MD:(boolean, com.yefeng.majmax.hookprobe.manager.AssistantDisplayMode, android.content.Context, androidx.compose.runtime.MutableState):void (m)] (LINE:263) call: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$3$1$1$$ExternalSyntheticLambda0.<init>(boolean, com.yefeng.majmax.hookprobe.manager.AssistantDisplayMode, android.content.Context, androidx.compose.runtime.MutableState):void type: CONSTRUCTOR in method: com.yefeng.majmax.hookprobe.manager.AiScreenKt.AiScreen.5.1.3.1.1.invoke(androidx.compose.material3.SingleChoiceSegmentedButtonRowScope, androidx.compose.runtime.Composer, int):void, file: E:\xitongwenjianjitubiaoshipin\wendang\shipin\deepseek-harness\default-workspace\.recovery-tools\classes2.dex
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
                                                        	at jadx.core.codegen.RegionGen.makeLoop(RegionGen.java:207)
                                                        	at jadx.core.dex.regions.loops.LoopRegion.generate(LoopRegion.java:173)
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
                                                        Caused by: jadx.core.utils.exceptions.JadxRuntimeException: Expected class to be processed at this point, class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$3$1$1$$ExternalSyntheticLambda0, state: NOT_LOADED
                                                        	at jadx.core.dex.nodes.ClassNode.ensureProcessed(ClassNode.java:315)
                                                        	at jadx.core.codegen.InsnGen.inlineAnonymousConstructor(InsnGen.java:807)
                                                        	at jadx.core.codegen.InsnGen.makeConstructor(InsnGen.java:730)
                                                        	at jadx.core.codegen.InsnGen.makeInsnBody(InsnGen.java:418)
                                                        	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:303)
                                                        	... 35 more
                                                        */
                                                    /*
                                                        Method dump skipped, instruction units count: 291
                                                        To view this dump add '--comments-level debug' option
                                                    */
                                                    throw new UnsupportedOperationException("Method not decompiled: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$3.AnonymousClass1.C00291.invoke(androidx.compose.material3.SingleChoiceSegmentedButtonRowScope, androidx.compose.runtime.Composer, int):void");
                                                }

                                                /* JADX INFO: Access modifiers changed from: private */
                                                public static final Unit invoke$lambda$2$lambda$1$lambda$0(boolean z, AssistantDisplayMode assistantDisplayMode, Context context, MutableState mutableState) throws JSONException {
                                                    if (!z) {
                                                        mutableState.setValue(assistantDisplayMode);
                                                        AssistantDisplayModeSettings.INSTANCE.save(context, assistantDisplayMode);
                                                    }
                                                    return Unit.INSTANCE;
                                                }
                                            }

                                            /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$3$1$2, reason: invalid class name */
                                            /* JADX INFO: compiled from: AiScreen.kt */
                                            @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
                                            static final class AnonymousClass2 implements Function3<ColumnScope, Composer, Integer, Unit> {
                                                final /* synthetic */ Context $context;
                                                final /* synthetic */ MutableState<AssistantDisplayMode> $displayMode$delegate;
                                                final /* synthetic */ ManagerLanguage $language;
                                                final /* synthetic */ MutableState<Boolean> $overlayAllowed$delegate;

                                                /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$3$1$2$WhenMappings */
                                                /* JADX INFO: compiled from: AiScreen.kt */
                                                @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
                                                public /* synthetic */ class WhenMappings {
                                                    public static final /* synthetic */ int[] $EnumSwitchMapping$0;

                                                    static {
                                                        int[] iArr = new int[AssistantDisplayMode.values().length];
                                                        try {
                                                            iArr[AssistantDisplayMode.HOOK.ordinal()] = 1;
                                                        } catch (NoSuchFieldError unused) {
                                                        }
                                                        try {
                                                            iArr[AssistantDisplayMode.OVERLAY.ordinal()] = 2;
                                                        } catch (NoSuchFieldError unused2) {
                                                        }
                                                        $EnumSwitchMapping$0 = iArr;
                                                    }
                                                }

                                                AnonymousClass2(ManagerLanguage managerLanguage, Context context, MutableState<AssistantDisplayMode> mutableState, MutableState<Boolean> mutableState2) {
                                                    this.$language = managerLanguage;
                                                    this.$context = context;
                                                    this.$displayMode$delegate = mutableState;
                                                    this.$overlayAllowed$delegate = mutableState2;
                                                }

                                                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                                    invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                                    return Unit.INSTANCE;
                                                }

                                                public final void invoke(ColumnScope columnScope, Composer composer, int i) {
                                                    Intrinsics.checkNotNullParameter(columnScope, "$this$ManagerDisclosure");
                                                    if ((i & 17) == 16 && composer.getSkipping()) {
                                                        composer.skipToGroupEnd();
                                                        return;
                                                    }
                                                    if (ComposerKt.isTraceInProgress()) {
                                                        ComposerKt.traceEventStart(-849861656, i, -1, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (AiScreen.kt:282)");
                                                    }
                                                    int i2 = WhenMappings.$EnumSwitchMapping$0[AiScreenKt.AiScreen$lambda$4(this.$displayMode$delegate).ordinal()];
                                                    if (i2 == 1) {
                                                        composer.startReplaceGroup(1172342976);
                                                        TextKt.Text--4IGK_g(ManagerLanguageKt.tr(this.$language, "游戏内 Hook（默认）：侧边把手、抽屉菜单和牌面提示都画在游戏窗口内，不需要悬浮窗权限。改选后请完全重启游戏，游戏内界面才会按新选择创建。", "In-game hook (default): the edge grips, drawer menu and tile hints are drawn inside the game window, so no overlay permission is needed. After changing this, fully restart the game so its UI is created with the new choice.", "ゲーム内フック（既定）：サイドハンドル、ドロワーメニュー、牌のヒントはゲームウィンドウ内に描画されるため、フローティング権限は不要です。変更後はゲームを完全に再起動すると、新しい選択で UI が作成されます。"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer, 0, 0, 131070);
                                                        composer.endReplaceGroup();
                                                    } else {
                                                        if (i2 != 2) {
                                                            composer.startReplaceGroup(-1347656253);
                                                            composer.endReplaceGroup();
                                                            throw new NoWhenBranchMatchedException();
                                                        }
                                                        composer.startReplaceGroup(1172983002);
                                                        TextKt.Text--4IGK_g(ManagerLanguageKt.tr(this.$language, "系统悬浮窗：只使用独立的悬浮窗和牌面提示浮层，不会在游戏窗口内创建把手或提示。", "Floating window: only the standalone window and the hint overlay are used; no handle or hint is created inside the game window.", "フローティングウィンドウ：独立したウィンドウとヒントのオーバーレイのみを使用し、ゲームウィンドウ内にハンドルやヒントは作成しません。"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer, 0, 0, 131070);
                                                        if (AiScreenKt.AiScreen$lambda$1(this.$overlayAllowed$delegate)) {
                                                            composer.startReplaceGroup(1173354444);
                                                            TextKt.Text--4IGK_g(ManagerLanguageKt.tr(this.$language, "已获得悬浮窗权限，助手开启后悬浮窗即可显示。", "Overlay permission granted; the window appears as soon as the assistant starts.", "フローティング権限を取得済みです。アシストを起動するとウィンドウが表示されます。"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer, 0, 0, 131070);
                                                            composer.endReplaceGroup();
                                                        } else {
                                                            composer.startReplaceGroup(1173667513);
                                                            TextKt.Text--4IGK_g(ManagerLanguageKt.tr(this.$language, "尚未获得悬浮窗权限：助手仍按悬浮窗模式运行，但不会显示界面，也不会自动改用游戏内 Hook；日志会记录原因。", "Overlay permission is not granted: the assistant still runs in window mode but shows no UI, and it never falls back to the in-game hook on its own; the reason is recorded in the log.", "フローティング権限がありません。アシストはウィンドウモードのまま動作しますが UI は表示されず、自動でゲーム内フックに切り替わることもありません。理由はログに記録されます。"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer, 0, 0, 131070);
                                                            composer.startReplaceGroup(-1347596627);
                                                            boolean zChangedInstance = composer.changedInstance(this.$context);
                                                            final Context context = this.$context;
                                                            Object objRememberedValue = composer.rememberedValue();
                                                            if (zChangedInstance || objRememberedValue == Composer.Companion.getEmpty()) {
                                                                objRememberedValue = 
                                                                /*  JADX ERROR: Method code generation error
                                                                    jadx.core.utils.exceptions.CodegenException: Error generate insn: 0x0121: CONSTRUCTOR (r3v13 'objRememberedValue' java.lang.Object) = (r2v18 'context' android.content.Context A[DONT_INLINE]) A[MD:(android.content.Context):void (m)] (LINE:304) call: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$3$1$2$$ExternalSyntheticLambda0.<init>(android.content.Context):void type: CONSTRUCTOR in method: com.yefeng.majmax.hookprobe.manager.AiScreenKt.AiScreen.5.1.3.1.2.invoke(androidx.compose.foundation.layout.ColumnScope, androidx.compose.runtime.Composer, int):void, file: E:\xitongwenjianjitubiaoshipin\wendang\shipin\deepseek-harness\default-workspace\.recovery-tools\classes2.dex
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
                                                                    	at jadx.core.dex.regions.conditions.IfRegion.generate(IfRegion.java:90)
                                                                    	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                                                    	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                                                    	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                                                    	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                                                    	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                                                    	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                                                    	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                                                    	at jadx.core.codegen.RegionGen.makeRegionIndent(RegionGen.java:83)
                                                                    	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:140)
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
                                                                    Caused by: jadx.core.utils.exceptions.JadxRuntimeException: Expected class to be processed at this point, class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$3$1$2$$ExternalSyntheticLambda0, state: NOT_LOADED
                                                                    	at jadx.core.dex.nodes.ClassNode.ensureProcessed(ClassNode.java:315)
                                                                    	at jadx.core.codegen.InsnGen.inlineAnonymousConstructor(InsnGen.java:807)
                                                                    	at jadx.core.codegen.InsnGen.makeConstructor(InsnGen.java:730)
                                                                    	at jadx.core.codegen.InsnGen.makeInsnBody(InsnGen.java:418)
                                                                    	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:303)
                                                                    	... 41 more
                                                                    */
                                                                /*
                                                                    Method dump skipped, instruction units count: 537
                                                                    To view this dump add '--comments-level debug' option
                                                                */
                                                                throw new UnsupportedOperationException("Method not decompiled: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$3.AnonymousClass1.AnonymousClass2.invoke(androidx.compose.foundation.layout.ColumnScope, androidx.compose.runtime.Composer, int):void");
                                                            }

                                                            /* JADX INFO: Access modifiers changed from: private */
                                                            public static final Unit invoke$lambda$1$lambda$0(Context context) {
                                                                context.startActivity(new Intent("android.settings.action.MANAGE_OVERLAY_PERMISSION", Uri.parse("package:" + context.getPackageName())));
                                                                return Unit.INSTANCE;
                                                            }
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
                                        ManagerLayoutKt.managerSection(lazyListScope, "automation", ComposableLambdaKt.composableLambdaInstance(-1488210617, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$4

                                            /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$4$1, reason: invalid class name */
                                            /* JADX INFO: compiled from: AiScreen.kt */
                                            @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
                                            static final class AnonymousClass1 implements Function3<ColumnScope, Composer, Integer, Unit> {
                                                final /* synthetic */ MutableState<AutoDelayRange> $autoDelay$delegate;
                                                final /* synthetic */ State<Boolean> $autoRematch$delegate;
                                                final /* synthetic */ State<AutoDiscardStatus> $autoStatus$delegate;
                                                final /* synthetic */ Context $context;
                                                final /* synthetic */ ManagerLanguage $language;
                                                final /* synthetic */ State<AiServiceStatus> $status$delegate;

                                                AnonymousClass1(ManagerLanguage managerLanguage, Context context, State<AutoDiscardStatus> state, State<AiServiceStatus> state2, MutableState<AutoDelayRange> mutableState, State<Boolean> state3) {
                                                    this.$language = managerLanguage;
                                                    this.$context = context;
                                                    this.$autoStatus$delegate = state;
                                                    this.$status$delegate = state2;
                                                    this.$autoDelay$delegate = mutableState;
                                                    this.$autoRematch$delegate = state3;
                                                }

                                                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                                    invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                                    return Unit.INSTANCE;
                                                }

                                                public final void invoke(ColumnScope columnScope, Composer composer, int i) {
                                                    Intrinsics.checkNotNullParameter(columnScope, "$this$ManagerCard");
                                                    if ((i & 17) == 16 && composer.getSkipping()) {
                                                        composer.skipToGroupEnd();
                                                        return;
                                                    }
                                                    if (ComposerKt.isTraceInProgress()) {
                                                        ComposerKt.traceEventStart(682080262, i, -1, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous> (AiScreen.kt:327)");
                                                    }
                                                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(this.$language, "自动化", "Automation", "自動操作"), (Modifier) null, 0L, 0L, (FontStyle) null, FontWeight.INSTANCE.getSemiBold(), (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getTitleMedium(), composer, ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE, 0, 65502);
                                                    Alignment.Vertical centerVertically = Alignment.Companion.getCenterVertically();
                                                    float f = 12;
                                                    Arrangement.Horizontal horizontal = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(f));
                                                    ManagerLanguage managerLanguage = this.$language;
                                                    State<AutoDiscardStatus> state = this.$autoStatus$delegate;
                                                    State<AiServiceStatus> state2 = this.$status$delegate;
                                                    ComposerKt.sourceInformationMarkerStart(composer, 693286680, "CC(Row)P(2,1,3)99@5018L58,100@5081L130:Row.kt#2w3rfo");
                                                    Modifier modifier = Modifier.Companion;
                                                    MeasurePolicy measurePolicyRowMeasurePolicy = RowKt.rowMeasurePolicy(horizontal, centerVertically, composer, 54);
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
                                                    Updater.set-impl(composer2, measurePolicyRowMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                                                    Updater.set-impl(composer2, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                                                    Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                                                    if (composer2.getInserting() || !Intrinsics.areEqual(composer2.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                                                        composer2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                                                        composer2.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                                                    }
                                                    Updater.set-impl(composer2, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
                                                    ComposerKt.sourceInformationMarkerStart(composer, -407840262, "C101@5126L9:Row.kt#2w3rfo");
                                                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage, "无人值守模式", "Unattended mode", "放置モード"), RowScope.weight$default(RowScopeInstance.INSTANCE, Modifier.Companion, 1.0f, false, 2, (Object) null), 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getTitleMedium(), composer, 0, 0, 65532);
                                                    boolean enabled = AiScreenKt.AiScreen$lambda$56(state).getEnabled();
                                                    boolean running = AiScreenKt.AiScreen$lambda$55(state2).getRunning();
                                                    composer.startReplaceGroup(-1347523979);
                                                    Object objRememberedValue = composer.rememberedValue();
                                                    if (objRememberedValue == Composer.Companion.getEmpty()) {
                                                        objRememberedValue = 
                                                        /*  JADX ERROR: Method code generation error
                                                            jadx.core.utils.exceptions.CodegenException: Error generate insn: 0x01c4: CONSTRUCTOR (r2v103 'objRememberedValue' java.lang.Object) =  A[MD:():void (m)] (LINE:727) call: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$4$1$$ExternalSyntheticLambda0.<init>():void type: CONSTRUCTOR in method: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$4.1.invoke(androidx.compose.foundation.layout.ColumnScope, androidx.compose.runtime.Composer, int):void, file: E:\xitongwenjianjitubiaoshipin\wendang\shipin\deepseek-harness\default-workspace\.recovery-tools\classes2.dex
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
                                                            Caused by: jadx.core.utils.exceptions.JadxRuntimeException: Expected class to be processed at this point, class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$4$1$$ExternalSyntheticLambda0, state: NOT_LOADED
                                                            	at jadx.core.dex.nodes.ClassNode.ensureProcessed(ClassNode.java:315)
                                                            	at jadx.core.codegen.InsnGen.inlineAnonymousConstructor(InsnGen.java:807)
                                                            	at jadx.core.codegen.InsnGen.makeConstructor(InsnGen.java:730)
                                                            	at jadx.core.codegen.InsnGen.makeInsnBody(InsnGen.java:418)
                                                            	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:303)
                                                            	... 25 more
                                                            */
                                                        /*
                                                            Method dump skipped, instruction units count: 2137
                                                            To view this dump add '--comments-level debug' option
                                                        */
                                                        throw new UnsupportedOperationException("Method not decompiled: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$4.AnonymousClass1.invoke(androidx.compose.foundation.layout.ColumnScope, androidx.compose.runtime.Composer, int):void");
                                                    }

                                                    /* JADX INFO: Access modifiers changed from: private */
                                                    public static final Unit invoke$lambda$2$lambda$1$lambda$0(boolean z) {
                                                        AiOverlayService.INSTANCE.toggleAuto();
                                                        return Unit.INSTANCE;
                                                    }

                                                    /* JADX INFO: Access modifiers changed from: private */
                                                    public static final Unit invoke$lambda$7$lambda$6(MutableState mutableState, ClosedFloatingPointRange closedFloatingPointRange) {
                                                        Intrinsics.checkNotNullParameter(closedFloatingPointRange, "range");
                                                        int iCoerceIn = RangesKt.coerceIn(MathKt.roundToInt(((Number) closedFloatingPointRange.getStart()).floatValue()), 0, 50);
                                                        mutableState.setValue(AiScreenKt.AiScreen$lambda$20(mutableState).withMinimum(iCoerceIn).withMaximum(RangesKt.coerceIn(MathKt.roundToInt(((Number) closedFloatingPointRange.getEndInclusive()).floatValue()), iCoerceIn, 50)));
                                                        return Unit.INSTANCE;
                                                    }

                                                    /* JADX INFO: Access modifiers changed from: private */
                                                    public static final Unit invoke$lambda$9$lambda$8(Context context, MutableState mutableState) {
                                                        AutoDelaySettings.INSTANCE.save(context, AiScreenKt.AiScreen$lambda$20(mutableState));
                                                        return Unit.INSTANCE;
                                                    }

                                                    /* JADX INFO: Access modifiers changed from: private */
                                                    public static final Unit invoke$lambda$5$lambda$4(ManagerLanguage managerLanguage, SemanticsPropertyReceiver semanticsPropertyReceiver) {
                                                        Intrinsics.checkNotNullParameter(semanticsPropertyReceiver, "$this$semantics");
                                                        SemanticsPropertiesKt.setContentDescription(semanticsPropertyReceiver, ManagerLanguageKt.tr(managerLanguage, "操作延迟范围", "Move delay range", "打牌ディレイの範囲"));
                                                        return Unit.INSTANCE;
                                                    }

                                                    /* JADX INFO: Access modifiers changed from: private */
                                                    public static final Unit invoke$lambda$15$lambda$12$lambda$11(Context context, boolean z) throws JSONException {
                                                        AiOverlayService.INSTANCE.publishRematch$MajsoulHookProbe_arm64Release(context, z);
                                                        return Unit.INSTANCE;
                                                    }

                                                    /* JADX INFO: Access modifiers changed from: private */
                                                    public static final Unit invoke$lambda$15$lambda$14$lambda$13(ManagerLanguage managerLanguage, SemanticsPropertyReceiver semanticsPropertyReceiver) {
                                                        Intrinsics.checkNotNullParameter(semanticsPropertyReceiver, "$this$semantics");
                                                        SemanticsPropertiesKt.setContentDescription(semanticsPropertyReceiver, ManagerLanguageKt.tr(managerLanguage, "整场结束后自动匹配（实验性）", "Auto-match after the game ends (experimental)", "対局終了後に自動マッチング（試験的）"));
                                                        return Unit.INSTANCE;
                                                    }
                                                }

                                                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                                    invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                                    return Unit.INSTANCE;
                                                }

                                                public final void invoke(ColumnScope columnScope, Composer composer, int i) {
                                                    Intrinsics.checkNotNullParameter(columnScope, "$this$managerSection");
                                                    if ((i & 17) != 16 || !composer.getSkipping()) {
                                                        if (ComposerKt.isTraceInProgress()) {
                                                            ComposerKt.traceEventStart(-1488210617, i, -1, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous>.<anonymous>.<anonymous> (AiScreen.kt:326)");
                                                        }
                                                        ManagerLayoutKt.ManagerCard(null, null, null, ComposableLambdaKt.rememberComposableLambda(682080262, true, new AnonymousClass1(managerLanguage, context, state2, state, mutableState6, state3), composer, 54), composer, 3072, 7);
                                                        if (ComposerKt.isTraceInProgress()) {
                                                            ComposerKt.traceEventEnd();
                                                            return;
                                                        }
                                                        return;
                                                    }
                                                    composer.skipToGroupEnd();
                                                }
                                            }));
                                            ManagerLayoutKt.managerSection(lazyListScope, "models", ComposableLambdaKt.composableLambdaInstance(2104160840, true, new AiScreenKt$AiScreen$5$1$5(managedActivityResultLauncher2, coroutineScope, context, managerLanguage, managedActivityResultLauncher, mutableIntState, mutableState7, mutableState8, mutableState9, mutableState2, mutableState10, mutableIntState2, mutableState11, mutableState12, mutableState3)));
                                            ManagerLayoutKt.managerSection(lazyListScope, "help", ComposableLambdaKt.composableLambdaInstance(1401565001, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$6
                                                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                                    invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                                    return Unit.INSTANCE;
                                                }

                                                public final void invoke(ColumnScope columnScope, Composer composer, int i) {
                                                    Intrinsics.checkNotNullParameter(columnScope, "$this$managerSection");
                                                    if ((i & 17) != 16 || !composer.getSkipping()) {
                                                        if (ComposerKt.isTraceInProgress()) {
                                                            ComposerKt.traceEventStart(1401565001, i, -1, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous>.<anonymous>.<anonymous> (AiScreen.kt:465)");
                                                        }
                                                        final ManagerLanguage managerLanguage2 = managerLanguage;
                                                        final MutableState<Boolean> mutableState14 = mutableState13;
                                                        ManagerLayoutKt.ManagerCard(null, null, null, ComposableLambdaKt.rememberComposableLambda(-723111416, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$6.1
                                                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                                                invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                                                return Unit.INSTANCE;
                                                            }

                                                            public final void invoke(ColumnScope columnScope2, Composer composer2, int i2) {
                                                                Intrinsics.checkNotNullParameter(columnScope2, "$this$ManagerCard");
                                                                if ((i2 & 17) != 16 || !composer2.getSkipping()) {
                                                                    if (ComposerKt.isTraceInProgress()) {
                                                                        ComposerKt.traceEventStart(-723111416, i2, -1, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous> (AiScreen.kt:466)");
                                                                    }
                                                                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage2, "如何理解这些指标", "How to read these numbers", "これらの数値の見方"), (Modifier) null, 0L, 0L, (FontStyle) null, FontWeight.INSTANCE.getSemiBold(), (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer2, MaterialTheme.$stable).getTitleMedium(), composer2, ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE, 0, 65502);
                                                                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage2, "和牌率仅在听牌时显示；未听牌时显示向听数和进张。放铳风险指数包含打点权重，越低越好，并非实际放铳概率。分析只使用己方手牌与公开牌面。", "Win rate is shown only in tenpai. Otherwise, you’ll see shanten and tile acceptance. The deal-in risk score also factors in hand value: lower is better, but it is not a deal-in probability. Analysis uses only your hand and visible tiles.", "和了率はテンパイ時のみ表示されます。テンパイ前はシャンテン数と受け入れを表示します。放銃リスク指数は打点も加味した目安で、低いほど安全ですが、実際の放銃率ではありません。分析には自分の手牌と公開情報のみを使います。"), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer2, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer2, MaterialTheme.$stable).getBodySmall(), composer2, 0, 0, 65530);
                                                                    long j = MaterialTheme.INSTANCE.getColorScheme(composer2, MaterialTheme.$stable).getTertiaryContainer-0d7_KjU();
                                                                    Shape medium = MaterialTheme.INSTANCE.getShapes(composer2, MaterialTheme.$stable).getMedium();
                                                                    final ManagerLanguage managerLanguage3 = managerLanguage2;
                                                                    SurfaceKt.Surface-T9BRK9s((Modifier) null, medium, j, 0L, 0.0f, 0.0f, (BorderStroke) null, ComposableLambdaKt.rememberComposableLambda(-547417139, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt.AiScreen.5.1.6.1.1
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
                                                                                ComposerKt.traceEventStart(-547417139, i3, -1, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (AiScreen.kt:472)");
                                                                            }
                                                                            TextKt.Text--4IGK_g(AiScreenKt.policyCopy(managerLanguage3, "实验性 Mortal 支持四麻 v3（934×34 → 46）、四麻 v4（1012×34 → 46）及三麻 v4（775×34 → 44）。兼容模型可手动开启无人值守；特征含近似计算，尚未完成与上游的完整一致性验证。", "實驗性 Mortal 支援四麻 v3（934×34 → 46）、四麻 v4（1012×34 → 46）及三麻 v4（775×34 → 44）。相容模型可手動開啟無人值守；特徵含近似計算，尚未完成與上游的完整一致性驗證。", "Experimental Mortal supports four-player v3 (934×34 → 46), four-player v4 (1012×34 → 46) and sanma v4 (775×34 → 44). Compatible models can use unattended mode when enabled manually. Features include approximations and have not passed full upstream parity validation.", "試験的な Mortal は四人打ち v3（934×34 → 46）、四人打ち v4（1012×34 → 46）、三人打ち v4（775×34 → 44）に対応します。互換モデルでは放置モードを手動で有効にできます。特徴量には近似計算が含まれ、上流との完全な一致検証は未完了です。"), PaddingKt.padding-3ABfNKs(Modifier.Companion, Dp.m2987constructorimpl(16)), MaterialTheme.INSTANCE.getColorScheme(composer3, MaterialTheme.$stable).getOnTertiaryContainer-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer3, MaterialTheme.$stable).getBodySmall(), composer3, 48, 0, 65528);
                                                                            if (ComposerKt.isTraceInProgress()) {
                                                                                ComposerKt.traceEventEnd();
                                                                            }
                                                                        }
                                                                    }, composer2, 54), composer2, 12582912, 121);
                                                                    ManagerLayoutKt.m3560ManagerDisclosure3IgeMak(ManagerLanguageKt.tr(managerLanguage2, "帮助与开源许可", "Help and licenses", "ヘルプとライセンス"), 0L, ComposableLambdaKt.rememberComposableLambda(1337318123, true, new AnonymousClass2(managerLanguage2, mutableState14), composer2, 54), composer2, AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP, 2);
                                                                    if (ComposerKt.isTraceInProgress()) {
                                                                        ComposerKt.traceEventEnd();
                                                                        return;
                                                                    }
                                                                    return;
                                                                }
                                                                composer2.skipToGroupEnd();
                                                            }

                                                            /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$6$1$2, reason: invalid class name */
                                                            /* JADX INFO: compiled from: AiScreen.kt */
                                                            @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
                                                            static final class AnonymousClass2 implements Function3<ColumnScope, Composer, Integer, Unit> {
                                                                final /* synthetic */ ManagerLanguage $language;
                                                                final /* synthetic */ MutableState<Boolean> $showLicense$delegate;

                                                                AnonymousClass2(ManagerLanguage managerLanguage, MutableState<Boolean> mutableState) {
                                                                    this.$language = managerLanguage;
                                                                    this.$showLicense$delegate = mutableState;
                                                                }

                                                                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                                                    invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                                                    return Unit.INSTANCE;
                                                                }

                                                                public final void invoke(ColumnScope columnScope, Composer composer, int i) {
                                                                    Intrinsics.checkNotNullParameter(columnScope, "$this$ManagerDisclosure");
                                                                    if ((i & 17) == 16 && composer.getSkipping()) {
                                                                        composer.skipToGroupEnd();
                                                                        return;
                                                                    }
                                                                    if (ComposerKt.isTraceInProgress()) {
                                                                        ComposerKt.traceEventStart(1337318123, i, -1, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (AiScreen.kt:481)");
                                                                    }
                                                                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(this.$language, "使用 Akagi 的本地轻量模型，支持普通四麻和三麻。自检使用内置样例，窗口会明确标记“非当前牌局”。", "Uses Akagi's lightweight local models for standard four-player and three-player games. The self-check runs on a built-in sample and the window is clearly marked as not being your current match.", "Akagi の軽量ローカルモデルを使用し、通常の四人打ちと三人打ちに対応します。自己診断は内蔵サンプルで実行され、ウィンドウには「現在の対局ではない」ことが明示されます。"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getBodySmall(), composer, 0, 0, 65534);
                                                                    TextKt.Text--4IGK_g(AiScreenKt.policyImportHint(this.$language), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getBodySmall(), composer, 0, 0, 65530);
                                                                    composer.startReplaceGroup(-1347129590);
                                                                    final MutableState<Boolean> mutableState = this.$showLicense$delegate;
                                                                    Object objRememberedValue = composer.rememberedValue();
                                                                    if (objRememberedValue == Composer.Companion.getEmpty()) {
                                                                        objRememberedValue = 
                                                                        /*  JADX ERROR: Method code generation error
                                                                            jadx.core.utils.exceptions.CodegenException: Error generate insn: 0x00af: CONSTRUCTOR (r2v17 'objRememberedValue' java.lang.Object) = (r1v6 'mutableState' androidx.compose.runtime.MutableState<java.lang.Boolean> A[DONT_INLINE]) A[MD:(androidx.compose.runtime.MutableState):void (m)] (LINE:489) call: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$6$1$2$$ExternalSyntheticLambda0.<init>(androidx.compose.runtime.MutableState):void type: CONSTRUCTOR in method: com.yefeng.majmax.hookprobe.manager.AiScreenKt.AiScreen.5.1.6.1.2.invoke(androidx.compose.foundation.layout.ColumnScope, androidx.compose.runtime.Composer, int):void, file: E:\xitongwenjianjitubiaoshipin\wendang\shipin\deepseek-harness\default-workspace\.recovery-tools\classes2.dex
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
                                                                            Caused by: jadx.core.utils.exceptions.JadxRuntimeException: Expected class to be processed at this point, class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$6$1$2$$ExternalSyntheticLambda0, state: NOT_LOADED
                                                                            	at jadx.core.dex.nodes.ClassNode.ensureProcessed(ClassNode.java:315)
                                                                            	at jadx.core.codegen.InsnGen.inlineAnonymousConstructor(InsnGen.java:807)
                                                                            	at jadx.core.codegen.InsnGen.makeConstructor(InsnGen.java:730)
                                                                            	at jadx.core.codegen.InsnGen.makeInsnBody(InsnGen.java:418)
                                                                            	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:303)
                                                                            	... 25 more
                                                                            */
                                                                        /*
                                                                            Method dump skipped, instruction units count: 230
                                                                            To view this dump add '--comments-level debug' option
                                                                        */
                                                                        throw new UnsupportedOperationException("Method not decompiled: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$6.AnonymousClass1.AnonymousClass2.invoke(androidx.compose.foundation.layout.ColumnScope, androidx.compose.runtime.Composer, int):void");
                                                                    }

                                                                    /* JADX INFO: Access modifiers changed from: private */
                                                                    public static final Unit invoke$lambda$1$lambda$0(MutableState mutableState) {
                                                                        AiScreenKt.AiScreen$lambda$8(mutableState, true);
                                                                        return Unit.INSTANCE;
                                                                    }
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
                                                return Unit.INSTANCE;
                                            }

                                            /* JADX INFO: Access modifiers changed from: private */
                                            public static final Unit AiScreen$lambda$68$lambda$67(MutableState mutableState) {
                                                AiScreen$lambda$11(mutableState, false);
                                                return Unit.INSTANCE;
                                            }

                                            /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$7, reason: invalid class name */
                                            /* JADX INFO: compiled from: AiScreen.kt */
                                            @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
                                            static final class AnonymousClass7 implements Function2<Composer, Integer, Unit> {
                                                final /* synthetic */ Context $context;
                                                final /* synthetic */ ManagerLanguage $language;
                                                final /* synthetic */ MutableState<Boolean> $showStop$delegate;

                                                AnonymousClass7(Context context, MutableState<Boolean> mutableState, ManagerLanguage managerLanguage) {
                                                    this.$context = context;
                                                    this.$showStop$delegate = mutableState;
                                                    this.$language = managerLanguage;
                                                }

                                                /* JADX INFO: Access modifiers changed from: private */
                                                public static final Unit invoke$lambda$1$lambda$0(Context context, MutableState mutableState) {
                                                    AiScreenKt.AiScreen$lambda$11(mutableState, false);
                                                    AiOverlayService.INSTANCE.stop(context);
                                                    return Unit.INSTANCE;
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
                                                        ComposerKt.traceEventStart(1135118741, i, -1, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous> (AiScreen.kt:498)");
                                                    }
                                                    composer.startReplaceGroup(1491982988);
                                                    boolean zChangedInstance = composer.changedInstance(this.$context);
                                                    final Context context = this.$context;
                                                    final MutableState<Boolean> mutableState = this.$showStop$delegate;
                                                    Object objRememberedValue = composer.rememberedValue();
                                                    if (zChangedInstance || objRememberedValue == Composer.Companion.getEmpty()) {
                                                        objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$7$$ExternalSyntheticLambda0
                                                            public final Object invoke() {
                                                                return AiScreenKt.AnonymousClass7.invoke$lambda$1$lambda$0(context, mutableState);
                                                            }
                                                        };
                                                        composer.updateRememberedValue(objRememberedValue);
                                                    }
                                                    composer.endReplaceGroup();
                                                    final ManagerLanguage managerLanguage = this.$language;
                                                    ButtonKt.TextButton((Function0) objRememberedValue, (Modifier) null, false, (Shape) null, (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, (PaddingValues) null, (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(1160765586, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt.AiScreen.7.2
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
                                                                ComposerKt.traceEventStart(1160765586, i2, -1, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous>.<anonymous> (AiScreen.kt:499)");
                                                            }
                                                            TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage, "停止", "Stop", "停止"), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer2, MaterialTheme.$stable).getError-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer2, 0, 0, 131066);
                                                            if (ComposerKt.isTraceInProgress()) {
                                                                ComposerKt.traceEventEnd();
                                                            }
                                                        }
                                                    }, composer, 54), composer, 805306368, 510);
                                                    if (ComposerKt.isTraceInProgress()) {
                                                        ComposerKt.traceEventEnd();
                                                    }
                                                }
                                            }

                                            /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$8, reason: invalid class name */
                                            /* JADX INFO: compiled from: AiScreen.kt */
                                            @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
                                            static final class AnonymousClass8 implements Function2<Composer, Integer, Unit> {
                                                final /* synthetic */ ManagerLanguage $language;
                                                final /* synthetic */ MutableState<Boolean> $showStop$delegate;

                                                AnonymousClass8(MutableState<Boolean> mutableState, ManagerLanguage managerLanguage) {
                                                    this.$showStop$delegate = mutableState;
                                                    this.$language = managerLanguage;
                                                }

                                                /* JADX INFO: Access modifiers changed from: private */
                                                public static final Unit invoke$lambda$1$lambda$0(MutableState mutableState) {
                                                    AiScreenKt.AiScreen$lambda$11(mutableState, false);
                                                    return Unit.INSTANCE;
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
                                                        ComposerKt.traceEventStart(-586883945, i, -1, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous> (AiScreen.kt:500)");
                                                    }
                                                    composer.startReplaceGroup(1491989324);
                                                    final MutableState<Boolean> mutableState = this.$showStop$delegate;
                                                    Object objRememberedValue = composer.rememberedValue();
                                                    if (objRememberedValue == Composer.Companion.getEmpty()) {
                                                        objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$8$$ExternalSyntheticLambda0
                                                            public final Object invoke() {
                                                                return AiScreenKt.AnonymousClass8.invoke$lambda$1$lambda$0(mutableState);
                                                            }
                                                        };
                                                        composer.updateRememberedValue(objRememberedValue);
                                                    }
                                                    composer.endReplaceGroup();
                                                    final ManagerLanguage managerLanguage = this.$language;
                                                    ButtonKt.TextButton((Function0) objRememberedValue, (Modifier) null, false, (Shape) null, (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, (PaddingValues) null, (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(-561237100, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt.AiScreen.8.2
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
                                                                ComposerKt.traceEventStart(-561237100, i2, -1, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous>.<anonymous> (AiScreen.kt:500)");
                                                            }
                                                            TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage, "取消", "Cancel", "キャンセル"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer2, 0, 0, 131070);
                                                            if (ComposerKt.isTraceInProgress()) {
                                                                ComposerKt.traceEventEnd();
                                                            }
                                                        }
                                                    }, composer, 54), composer, 805306374, 510);
                                                    if (ComposerKt.isTraceInProgress()) {
                                                        ComposerKt.traceEventEnd();
                                                    }
                                                }
                                            }

                                            /* JADX INFO: Access modifiers changed from: private */
                                            public static final Unit AiScreen$lambda$71$lambda$70$lambda$69(MutableState mutableState) {
                                                mutableState.setValue(null);
                                                return Unit.INSTANCE;
                                            }

                                            /* JADX INFO: Access modifiers changed from: private */
                                            public static final Unit AiScreen$lambda$73$lambda$72(MutableState mutableState) {
                                                AiScreen$lambda$8(mutableState, false);
                                                return Unit.INSTANCE;
                                            }

                                            /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$13, reason: invalid class name */
                                            /* JADX INFO: compiled from: AiScreen.kt */
                                            @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
                                            static final class AnonymousClass13 implements Function2<Composer, Integer, Unit> {
                                                final /* synthetic */ ManagerLanguage $language;
                                                final /* synthetic */ MutableState<Boolean> $showLicense$delegate;

                                                AnonymousClass13(MutableState<Boolean> mutableState, ManagerLanguage managerLanguage) {
                                                    this.$showLicense$delegate = mutableState;
                                                    this.$language = managerLanguage;
                                                }

                                                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                                    invoke((Composer) obj, ((Number) obj2).intValue());
                                                    return Unit.INSTANCE;
                                                }

                                                /* JADX INFO: Access modifiers changed from: private */
                                                public static final Unit invoke$lambda$1$lambda$0(MutableState mutableState) {
                                                    AiScreenKt.AiScreen$lambda$8(mutableState, false);
                                                    return Unit.INSTANCE;
                                                }

                                                public final void invoke(Composer composer, int i) {
                                                    if ((i & 3) == 2 && composer.getSkipping()) {
                                                        composer.skipToGroupEnd();
                                                        return;
                                                    }
                                                    if (ComposerKt.isTraceInProgress()) {
                                                        ComposerKt.traceEventStart(-419907906, i, -1, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous> (AiScreen.kt:520)");
                                                    }
                                                    composer.startReplaceGroup(1492035247);
                                                    final MutableState<Boolean> mutableState = this.$showLicense$delegate;
                                                    Object objRememberedValue = composer.rememberedValue();
                                                    if (objRememberedValue == Composer.Companion.getEmpty()) {
                                                        objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$13$$ExternalSyntheticLambda0
                                                            public final Object invoke() {
                                                                return AiScreenKt.AnonymousClass13.invoke$lambda$1$lambda$0(mutableState);
                                                            }
                                                        };
                                                        composer.updateRememberedValue(objRememberedValue);
                                                    }
                                                    composer.endReplaceGroup();
                                                    final ManagerLanguage managerLanguage = this.$language;
                                                    ButtonKt.TextButton((Function0) objRememberedValue, (Modifier) null, false, (Shape) null, (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, (PaddingValues) null, (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(-1543093637, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt.AiScreen.13.2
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
                                                                ComposerKt.traceEventStart(-1543093637, i2, -1, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous>.<anonymous> (AiScreen.kt:521)");
                                                            }
                                                            TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage, "关闭", "Close", "閉じる"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer2, 0, 0, 131070);
                                                            if (ComposerKt.isTraceInProgress()) {
                                                                ComposerKt.traceEventEnd();
                                                            }
                                                        }
                                                    }, composer, 54), composer, 805306374, 510);
                                                    if (ComposerKt.isTraceInProgress()) {
                                                        ComposerKt.traceEventEnd();
                                                    }
                                                }
                                            }

                                            /* JADX INFO: Access modifiers changed from: private */
                                            public static final String policyCopy(ManagerLanguage managerLanguage, String str, String str2, String str3, String str4) {
                                                return managerLanguage == ManagerLanguage.TRADITIONAL ? str2 : ManagerLanguageKt.tr(managerLanguage, str, str3, str4);
                                            }

                                            /* JADX INFO: Access modifiers changed from: private */
                                            public static final String policyContractHint(ManagerLanguage managerLanguage) {
                                                return policyCopy(managerLanguage, "Mortal 仅支持四麻 v3（934×34 → 46）、四麻 v4（1012×34 → 46）及三麻 v4（775×34 → 44）的匹配结构。特殊联动三麻 622×27 → 36 缺失原始协议，暂不支持。扩展名不能决定兼容性。", "Mortal 僅支援四麻 v3（934×34 → 46）、四麻 v4（1012×34 → 46）及三麻 v4（775×34 → 44）的相符結構。特殊聯動三麻 622×27 → 36 缺少原始協定，暫不支援。副檔名不能決定相容性。", "Mortal requires matching four-player v3 (934×34 → 46), four-player v4 (1012×34 → 46) or sanma v4 (775×34 → 44) structures. The special collaboration sanma 622×27 → 36 is unsupported because its original protocol is missing. A file extension does not establish compatibility.", "Mortal は四人打ち v3（934×34 → 46）、四人打ち v4（1012×34 → 46）、三人打ち v4（775×34 → 44）の対応構造に限ります。特殊コラボ三人打ち 622×27 → 36 は元のプロトコルが不明なため未対応です。拡張子だけでは互換性を判断できません。");
                                            }

                                            /* JADX INFO: Access modifiers changed from: private */
                                            public static final String policyImportHint(ManagerLanguage managerLanguage) {
                                                return policyCopy(managerLanguage, "支持 Akagi ONNX，以及以下实验性 Mortal 契约（ONNX/PTH/PT，单文件上限 300 MiB）。自动识别人数并保存到对应槽位；兼容的自定义模型仍需手动开启无人值守。模型仅保存在本机。", "支援 Akagi ONNX，以及以下實驗性 Mortal 契約（ONNX/PTH/PT，單檔上限 300 MiB）。自動識別人數並儲存至對應欄位；相容的自訂模型仍須手動開啟無人值守。模型僅儲存在本機。", "Supports Akagi ONNX and the following experimental Mortal contracts (ONNX/PTH/PT, up to 300 MiB per file). The player count is detected and saved to its slot. Compatible custom models still require unattended mode to be enabled manually. Models stay on this device.", "Akagi ONNX と以下の試験的な Mortal 契約（ONNX/PTH/PT、1 ファイル最大 300 MiB）に対応します。人数を自動判別して対応する枠に保存します。互換カスタムモデルでも放置モードは手動で有効にする必要があります。モデルは端末内にのみ保存されます。") + " " + policyContractHint(managerLanguage);
                                            }

                                            private static final String policyImportFailure(String str, ManagerLanguage managerLanguage) {
                                                String strRemovePrefix = StringsKt.removePrefix(str, "模型导入失败：");
                                                return policyCopy(managerLanguage, "模型导入失败：", "模型匯入失敗：", "Model import failed: ", "モデルの取り込みに失敗しました：") + ManagerLanguageKt.localizedModelStoreFailure(strRemovePrefix, managerLanguage) + "\n" + policyContractHint(managerLanguage);
                                            }

                                            public static final String traditionalModelMessage(String str) {
                                                Intrinsics.checkNotNullParameter(str, "raw");
                                                return modelMessageText(str, ManagerLanguage.TRADITIONAL);
                                            }

                                            /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
                                            public static final String modelMessageText(String str, ManagerLanguage managerLanguage) {
                                                Intrinsics.checkNotNullParameter(str, "raw");
                                                Intrinsics.checkNotNullParameter(managerLanguage, "language");
                                                String string = StringsKt.trim(str).toString();
                                                if (StringsKt.startsWith$default(string, "支持 Akagi ONNX", false, 2, (Object) null)) {
                                                    return policyImportHint(managerLanguage);
                                                }
                                                if (StringsKt.startsWith$default(str, "模型导入失败：", false, 2, (Object) null)) {
                                                    return policyImportFailure(str, managerLanguage);
                                                }
                                                if (managerLanguage == ManagerLanguage.SIMPLIFIED) {
                                                    return str;
                                                }
                                                switch (string.hashCode()) {
                                                    case -43923816:
                                                        if (string.equals("无法启用模型")) {
                                                            return ManagerLanguageKt.tr(managerLanguage, string, "Cannot enable this model", "このモデルを有効にできません");
                                                        }
                                                        break;
                                                    case 864368911:
                                                        if (string.equals("正在复制并检查模型…")) {
                                                            return modelMessageText$shape(managerLanguage, ModelMessageShape.IMPORTING);
                                                        }
                                                        break;
                                                    case 1017303210:
                                                        if (string.equals("自检失败")) {
                                                            return ManagerLanguageKt.tr(managerLanguage, string, "Self-check failed", "自己診断に失敗しました");
                                                        }
                                                        break;
                                                    case 1220762619:
                                                        if (string.equals("模型导入失败，继续使用内置模型。")) {
                                                            return modelMessageText$shape(managerLanguage, ModelMessageShape.IMPORT_FAILED);
                                                        }
                                                        break;
                                                }
                                                String str2 = string;
                                                MatchResult matchResultMatchEntire = new Regex("^([0-9]+) 人模型已校验并暂存；下一次完整牌局同步时生效。$").matchEntire(str2);
                                                if (matchResultMatchEntire != null) {
                                                    String str3 = (String) matchResultMatchEntire.getGroupValues().get(1);
                                                    return managerLanguage == ManagerLanguage.TRADITIONAL ? str3 + " 人模型已校驗並暫存；下一次完整牌局同步時生效。" : ManagerLanguageKt.tr(managerLanguage, string, str3 + "-player model verified and staged; it applies at the next full game sync.", str3 + " 人用モデルを検証して保存しました。次回の対局状態の完全同期から適用されます。");
                                                }
                                                MatchResult matchResultMatchEntire2 = new Regex("^([0-9]+)人 (.+) 加载与推理自检通过（实验性）· ([0-9]+) ms$").matchEntire(str2);
                                                if (matchResultMatchEntire2 != null) {
                                                    MatchResult.Destructured destructured = matchResultMatchEntire2.getDestructured();
                                                    String str4 = (String) destructured.getMatch().getGroupValues().get(1);
                                                    String str5 = (String) destructured.getMatch().getGroupValues().get(2);
                                                    String str6 = (String) destructured.getMatch().getGroupValues().get(3);
                                                    return managerLanguage == ManagerLanguage.TRADITIONAL ? str4 + " 人 " + str5 + " 載入與推理自檢通過（實驗性）· " + str6 + " ms" : ManagerLanguageKt.tr(managerLanguage, string, str4 + "-player " + str5 + " loaded and passed the self-check (experimental) · " + str6 + " ms", str4 + " 人用 " + str5 + " の読み込みと推論の自己診断に成功しました（試験的）· " + str6 + " ms");
                                                }
                                                MatchResult matchResultMatchEntire3 = new Regex("^([0-9]+)人 (.+) 模型可用 · ([0-9]+) ms$").matchEntire(str2);
                                                if (matchResultMatchEntire3 != null) {
                                                    MatchResult.Destructured destructured2 = matchResultMatchEntire3.getDestructured();
                                                    String str7 = (String) destructured2.getMatch().getGroupValues().get(1);
                                                    String str8 = (String) destructured2.getMatch().getGroupValues().get(2);
                                                    String str9 = (String) destructured2.getMatch().getGroupValues().get(3);
                                                    return managerLanguage == ManagerLanguage.TRADITIONAL ? str7 + " 人 " + str8 + " 模型可用 · " + str9 + " ms" : ManagerLanguageKt.tr(managerLanguage, string, str7 + "-player " + str8 + " model is ready · " + str9 + " ms", str7 + " 人用 " + str8 + " モデルが使用できます · " + str9 + " ms");
                                                }
                                                MatchResult matchResultMatchEntire4 = new Regex("^(四麻|三麻)(.+)$").matchEntire(str2);
                                                if (matchResultMatchEntire4 != null) {
                                                    String str10 = Intrinsics.areEqual(matchResultMatchEntire4.getGroupValues().get(1), "四麻") ? "Four-player" : "Three-player";
                                                    String str11 = Intrinsics.areEqual(matchResultMatchEntire4.getGroupValues().get(1), "四麻") ? "四人打ち" : "三人打ち";
                                                    String str12 = (String) matchResultMatchEntire4.getGroupValues().get(1);
                                                    String str13 = (String) matchResultMatchEntire4.getGroupValues().get(2);
                                                    int iHashCode = str13.hashCode();
                                                    if (iHashCode != -1627677830) {
                                                        if (iHashCode != 420069584) {
                                                            if (iHashCode == 948469214 && str13.equals("已选择内置策略；当前牌局保持原模型，下一次完整牌局同步时生效。")) {
                                                                return policyCopy(managerLanguage, string, str12 + "已選擇內建策略；目前牌局維持原模型，下一次完整牌局同步時生效。", str10.concat(": built-in policy selected. The current match keeps its model; the change applies at the next full game sync."), str11.concat("：内蔵ポリシーを選択しました。現在の対局は元のモデルのままで、次回の完全同期から適用されます。"));
                                                            }
                                                        } else if (str13.equals("自定义模型已从可选槽位移除。")) {
                                                            return policyCopy(managerLanguage, string, str12 + "自訂模型已從可選欄位移除。", str10.concat(": the custom model was removed from its slot."), str11.concat("：カスタムモデルをスロットから削除しました。"));
                                                        }
                                                    } else if (str13.equals("自定义策略将在下一次完整牌局同步时生效。")) {
                                                        return policyCopy(managerLanguage, string, str12 + "自訂策略將在下一次完整牌局同步時生效。", str10.concat(": the custom policy applies at the next full game sync."), str11.concat("：カスタムポリシーは次回の対局状態の完全同期から適用されます。"));
                                                    }
                                                }
                                                return ManagerLanguageKt.localizedModelStoreFailure(str, managerLanguage);
                                            }

                                            private static final String modelMessageText$shape(ManagerLanguage managerLanguage, ModelMessageShape modelMessageShape) {
                                                return ManagerLanguageKt.tr(managerLanguage, modelMessageShape.getZh(), modelMessageShape.getEn(), modelMessageShape.getJa());
                                            }

                                            /* JADX INFO: Access modifiers changed from: private */
                                            /* JADX WARN: Code duplicated, block: B:102:0x011f  */
                                            /* JADX WARN: Code duplicated, block: B:104:0x0122  */
                                            /* JADX WARN: Code duplicated, block: B:105:0x0125  */
                                            /* JADX WARN: Code duplicated, block: B:108:0x012d  */
                                            /* JADX WARN: Code duplicated, block: B:111:0x014c  */
                                            /* JADX WARN: Code duplicated, block: B:114:0x0198  */
                                            /* JADX WARN: Code duplicated, block: B:118:0x01a3  */
                                            /* JADX WARN: Code duplicated, block: B:120:? A[RETURN, SYNTHETIC] */
                                            /* JADX WARN: Code duplicated, block: B:46:0x007e  */
                                            /* JADX WARN: Code duplicated, block: B:47:0x0081  */
                                            /* JADX WARN: Code duplicated, block: B:49:0x0085  */
                                            /* JADX WARN: Code duplicated, block: B:51:0x008d  */
                                            /* JADX WARN: Code duplicated, block: B:52:0x0090  */
                                            /* JADX WARN: Code duplicated, block: B:57:0x009c  */
                                            /* JADX WARN: Code duplicated, block: B:58:0x00a0  */
                                            /* JADX WARN: Code duplicated, block: B:60:0x00a6  */
                                            /* JADX WARN: Code duplicated, block: B:62:0x00ac  */
                                            /* JADX WARN: Code duplicated, block: B:63:0x00af  */
                                            /* JADX WARN: Code duplicated, block: B:67:0x00b8  */
                                            /* JADX WARN: Code duplicated, block: B:68:0x00bc  */
                                            /* JADX WARN: Code duplicated, block: B:70:0x00c2  */
                                            /* JADX WARN: Code duplicated, block: B:72:0x00c8  */
                                            /* JADX WARN: Code duplicated, block: B:73:0x00cb  */
                                            /* JADX WARN: Code duplicated, block: B:77:0x00d4  */
                                            /* JADX WARN: Code duplicated, block: B:78:0x00d8  */
                                            /* JADX WARN: Code duplicated, block: B:80:0x00de  */
                                            /* JADX WARN: Code duplicated, block: B:82:0x00e4  */
                                            /* JADX WARN: Code duplicated, block: B:83:0x00e7  */
                                            /* JADX WARN: Code duplicated, block: B:87:0x00f0  */
                                            /* JADX WARN: Code duplicated, block: B:88:0x00f3  */
                                            /* JADX WARN: Code duplicated, block: B:90:0x00f7  */
                                            /* JADX WARN: Code duplicated, block: B:92:0x00ff  */
                                            /* JADX WARN: Code duplicated, block: B:93:0x0102  */
                                            /* JADX WARN: Code duplicated, block: B:98:0x0113  */
                                            public static final void PolicyModelCard(final int i, final ImportedPolicy importedPolicy, final boolean z, boolean z2, final Function0<Unit> function0, final Function0<Unit> function1, final Function0<Unit> function2, final Function0<Unit> function3, final Function0<Unit> function4, Composer composer, final int i2, final int i3) {
                                                int i4;
                                                final boolean z3;
                                                int i5;
                                                int i6;
                                                int i7;
                                                int i8;
                                                int i9;
                                                boolean z4;
                                                Object objRememberedValue;
                                                ScopeUpdateScope scopeUpdateScopeEndRestartGroup;
                                                Composer composerStartRestartGroup = composer.startRestartGroup(-1408472143);
                                                if ((i3 & 1) != 0) {
                                                    i4 = i2 | 6;
                                                } else if ((i2 & 6) == 0) {
                                                    i4 = (composerStartRestartGroup.changed(i) ? 4 : 2) | i2;
                                                } else {
                                                    i4 = i2;
                                                }
                                                if ((i3 & 2) != 0) {
                                                    i4 |= 48;
                                                } else if ((i2 & 48) == 0) {
                                                    i4 |= composerStartRestartGroup.changed(importedPolicy) ? 32 : 16;
                                                }
                                                if ((i3 & 4) != 0) {
                                                    i4 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
                                                } else if ((i2 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                                                    i4 |= composerStartRestartGroup.changed(z) ? 256 : 128;
                                                }
                                                int i10 = i3 & 8;
                                                if (i10 == 0) {
                                                    if ((i2 & 3072) == 0) {
                                                        z3 = z2;
                                                        i4 |= composerStartRestartGroup.changed(z3) ? 2048 : 1024;
                                                    }
                                                    if ((i3 & 16) != 0) {
                                                        if ((i2 & 24576) == 0) {
                                                            if (composerStartRestartGroup.changedInstance(function0)) {
                                                                i5 = 16384;
                                                            } else {
                                                                i5 = 8192;
                                                            }
                                                            i4 |= i5;
                                                        }
                                                        if ((i3 & 32) != 0) {
                                                            i4 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
                                                        } else if ((i2 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                                                            if (composerStartRestartGroup.changedInstance(function1)) {
                                                                i6 = 131072;
                                                            } else {
                                                                i6 = 65536;
                                                            }
                                                            i4 |= i6;
                                                        }
                                                        if ((i3 & 64) != 0) {
                                                            i4 |= 1572864;
                                                        } else if ((i2 & 1572864) == 0) {
                                                            if (composerStartRestartGroup.changedInstance(function2)) {
                                                                i7 = 1048576;
                                                            } else {
                                                                i7 = 524288;
                                                            }
                                                            i4 |= i7;
                                                        }
                                                        if ((i3 & 128) != 0) {
                                                            i4 |= 12582912;
                                                        } else if ((i2 & 12582912) == 0) {
                                                            if (composerStartRestartGroup.changedInstance(function3)) {
                                                                i8 = 8388608;
                                                            } else {
                                                                i8 = 4194304;
                                                            }
                                                            i4 |= i8;
                                                        }
                                                        if ((i3 & 256) != 0) {
                                                            if ((i2 & 100663296) == 0) {
                                                                if (composerStartRestartGroup.changedInstance(function4)) {
                                                                    i9 = AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL;
                                                                } else {
                                                                    i9 = 33554432;
                                                                }
                                                                i4 |= i9;
                                                            }
                                                            if ((i4 & 38347923) == 38347922 || !composerStartRestartGroup.getSkipping()) {
                                                                if (i10 != 0) {
                                                                    z4 = true;
                                                                } else {
                                                                    z4 = z3;
                                                                }
                                                                if (ComposerKt.isTraceInProgress()) {
                                                                    ComposerKt.traceEventStart(-1408472143, i4, -1, "com.yefeng.majmax.hookprobe.manager.PolicyModelCard (AiScreen.kt:648)");
                                                                }
                                                                ManagerLanguage managerLanguage = ManagerLanguageKt.managerLanguage();
                                                                composerStartRestartGroup.startReplaceGroup(1902445188);
                                                                objRememberedValue = composerStartRestartGroup.rememberedValue();
                                                                if (objRememberedValue == Composer.Companion.getEmpty()) {
                                                                    objRememberedValue = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                                                                    composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                                                                }
                                                                composerStartRestartGroup.endReplaceGroup();
                                                                ManagerLayoutKt.ManagerCard(null, null, null, ComposableLambdaKt.rememberComposableLambda(511043282, true, new AnonymousClass1(importedPolicy, managerLanguage, i, z, z4, (MutableState) objRememberedValue, function0, function1, function2, function4, function3), composerStartRestartGroup, 54), composerStartRestartGroup, 3072, 7);
                                                                if (ComposerKt.isTraceInProgress()) {
                                                                    ComposerKt.traceEventEnd();
                                                                }
                                                                z3 = z4;
                                                            } else {
                                                                composerStartRestartGroup.skipToGroupEnd();
                                                            }
                                                            scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                                                            if (scopeUpdateScopeEndRestartGroup != null) {
                                                                scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$$ExternalSyntheticLambda0
                                                                    public final Object invoke(Object obj, Object obj2) {
                                                                        return AiScreenKt.PolicyModelCard$lambda$82(i, importedPolicy, z, z3, function0, function1, function2, function3, function4, i2, i3, (Composer) obj, ((Integer) obj2).intValue());
                                                                    }
                                                                });
                                                            }
                                                        }
                                                        i4 |= 100663296;
                                                        if ((i4 & 38347923) == 38347922) {
                                                            if (i10 != 0) {
                                                                z4 = true;
                                                            } else {
                                                                z4 = z3;
                                                            }
                                                            if (ComposerKt.isTraceInProgress()) {
                                                                ComposerKt.traceEventStart(-1408472143, i4, -1, "com.yefeng.majmax.hookprobe.manager.PolicyModelCard (AiScreen.kt:648)");
                                                            }
                                                            ManagerLanguage managerLanguage2 = ManagerLanguageKt.managerLanguage();
                                                            composerStartRestartGroup.startReplaceGroup(1902445188);
                                                            objRememberedValue = composerStartRestartGroup.rememberedValue();
                                                            if (objRememberedValue == Composer.Companion.getEmpty()) {
                                                                objRememberedValue = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                                                                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                                                            }
                                                            composerStartRestartGroup.endReplaceGroup();
                                                            ManagerLayoutKt.ManagerCard(null, null, null, ComposableLambdaKt.rememberComposableLambda(511043282, true, new AnonymousClass1(importedPolicy, managerLanguage2, i, z, z4, (MutableState) objRememberedValue, function0, function1, function2, function4, function3), composerStartRestartGroup, 54), composerStartRestartGroup, 3072, 7);
                                                            if (ComposerKt.isTraceInProgress()) {
                                                                ComposerKt.traceEventEnd();
                                                            }
                                                            z3 = z4;
                                                        } else {
                                                            if (i10 != 0) {
                                                                z4 = true;
                                                            } else {
                                                                z4 = z3;
                                                            }
                                                            if (ComposerKt.isTraceInProgress()) {
                                                                ComposerKt.traceEventStart(-1408472143, i4, -1, "com.yefeng.majmax.hookprobe.manager.PolicyModelCard (AiScreen.kt:648)");
                                                            }
                                                            ManagerLanguage managerLanguage3 = ManagerLanguageKt.managerLanguage();
                                                            composerStartRestartGroup.startReplaceGroup(1902445188);
                                                            objRememberedValue = composerStartRestartGroup.rememberedValue();
                                                            if (objRememberedValue == Composer.Companion.getEmpty()) {
                                                                objRememberedValue = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                                                                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                                                            }
                                                            composerStartRestartGroup.endReplaceGroup();
                                                            ManagerLayoutKt.ManagerCard(null, null, null, ComposableLambdaKt.rememberComposableLambda(511043282, true, new AnonymousClass1(importedPolicy, managerLanguage3, i, z, z4, (MutableState) objRememberedValue, function0, function1, function2, function4, function3), composerStartRestartGroup, 54), composerStartRestartGroup, 3072, 7);
                                                            if (ComposerKt.isTraceInProgress()) {
                                                                ComposerKt.traceEventEnd();
                                                            }
                                                            z3 = z4;
                                                        }
                                                        scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                                                        if (scopeUpdateScopeEndRestartGroup != null) {
                                                            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$$ExternalSyntheticLambda0
                                                                public final Object invoke(Object obj, Object obj2) {
                                                                    return AiScreenKt.PolicyModelCard$lambda$82(i, importedPolicy, z, z3, function0, function1, function2, function3, function4, i2, i3, (Composer) obj, ((Integer) obj2).intValue());
                                                                }
                                                            });
                                                        }
                                                    }
                                                    i4 |= 24576;
                                                    if ((i3 & 32) != 0) {
                                                        i4 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
                                                    } else if ((i2 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                                                        if (composerStartRestartGroup.changedInstance(function1)) {
                                                            i6 = 131072;
                                                        } else {
                                                            i6 = 65536;
                                                        }
                                                        i4 |= i6;
                                                    }
                                                    if ((i3 & 64) != 0) {
                                                        i4 |= 1572864;
                                                    } else if ((i2 & 1572864) == 0) {
                                                        if (composerStartRestartGroup.changedInstance(function2)) {
                                                            i7 = 1048576;
                                                        } else {
                                                            i7 = 524288;
                                                        }
                                                        i4 |= i7;
                                                    }
                                                    if ((i3 & 128) != 0) {
                                                        i4 |= 12582912;
                                                    } else if ((i2 & 12582912) == 0) {
                                                        if (composerStartRestartGroup.changedInstance(function3)) {
                                                            i8 = 8388608;
                                                        } else {
                                                            i8 = 4194304;
                                                        }
                                                        i4 |= i8;
                                                    }
                                                    if ((i3 & 256) != 0) {
                                                        if ((i2 & 100663296) == 0) {
                                                            if (composerStartRestartGroup.changedInstance(function4)) {
                                                                i9 = AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL;
                                                            } else {
                                                                i9 = 33554432;
                                                            }
                                                            i4 |= i9;
                                                        }
                                                        if ((i4 & 38347923) == 38347922) {
                                                            if (i10 != 0) {
                                                                z4 = true;
                                                            } else {
                                                                z4 = z3;
                                                            }
                                                            if (ComposerKt.isTraceInProgress()) {
                                                                ComposerKt.traceEventStart(-1408472143, i4, -1, "com.yefeng.majmax.hookprobe.manager.PolicyModelCard (AiScreen.kt:648)");
                                                            }
                                                            ManagerLanguage managerLanguage4 = ManagerLanguageKt.managerLanguage();
                                                            composerStartRestartGroup.startReplaceGroup(1902445188);
                                                            objRememberedValue = composerStartRestartGroup.rememberedValue();
                                                            if (objRememberedValue == Composer.Companion.getEmpty()) {
                                                                objRememberedValue = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                                                                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                                                            }
                                                            composerStartRestartGroup.endReplaceGroup();
                                                            ManagerLayoutKt.ManagerCard(null, null, null, ComposableLambdaKt.rememberComposableLambda(511043282, true, new AnonymousClass1(importedPolicy, managerLanguage4, i, z, z4, (MutableState) objRememberedValue, function0, function1, function2, function4, function3), composerStartRestartGroup, 54), composerStartRestartGroup, 3072, 7);
                                                            if (ComposerKt.isTraceInProgress()) {
                                                                ComposerKt.traceEventEnd();
                                                            }
                                                            z3 = z4;
                                                        } else {
                                                            if (i10 != 0) {
                                                                z4 = true;
                                                            } else {
                                                                z4 = z3;
                                                            }
                                                            if (ComposerKt.isTraceInProgress()) {
                                                                ComposerKt.traceEventStart(-1408472143, i4, -1, "com.yefeng.majmax.hookprobe.manager.PolicyModelCard (AiScreen.kt:648)");
                                                            }
                                                            ManagerLanguage managerLanguage5 = ManagerLanguageKt.managerLanguage();
                                                            composerStartRestartGroup.startReplaceGroup(1902445188);
                                                            objRememberedValue = composerStartRestartGroup.rememberedValue();
                                                            if (objRememberedValue == Composer.Companion.getEmpty()) {
                                                                objRememberedValue = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                                                                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                                                            }
                                                            composerStartRestartGroup.endReplaceGroup();
                                                            ManagerLayoutKt.ManagerCard(null, null, null, ComposableLambdaKt.rememberComposableLambda(511043282, true, new AnonymousClass1(importedPolicy, managerLanguage5, i, z, z4, (MutableState) objRememberedValue, function0, function1, function2, function4, function3), composerStartRestartGroup, 54), composerStartRestartGroup, 3072, 7);
                                                            if (ComposerKt.isTraceInProgress()) {
                                                                ComposerKt.traceEventEnd();
                                                            }
                                                            z3 = z4;
                                                        }
                                                        scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                                                        if (scopeUpdateScopeEndRestartGroup != null) {
                                                            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$$ExternalSyntheticLambda0
                                                                public final Object invoke(Object obj, Object obj2) {
                                                                    return AiScreenKt.PolicyModelCard$lambda$82(i, importedPolicy, z, z3, function0, function1, function2, function3, function4, i2, i3, (Composer) obj, ((Integer) obj2).intValue());
                                                                }
                                                            });
                                                        }
                                                    }
                                                    i4 |= 100663296;
                                                    if ((i4 & 38347923) == 38347922) {
                                                        if (i10 != 0) {
                                                            z4 = true;
                                                        } else {
                                                            z4 = z3;
                                                        }
                                                        if (ComposerKt.isTraceInProgress()) {
                                                            ComposerKt.traceEventStart(-1408472143, i4, -1, "com.yefeng.majmax.hookprobe.manager.PolicyModelCard (AiScreen.kt:648)");
                                                        }
                                                        ManagerLanguage managerLanguage6 = ManagerLanguageKt.managerLanguage();
                                                        composerStartRestartGroup.startReplaceGroup(1902445188);
                                                        objRememberedValue = composerStartRestartGroup.rememberedValue();
                                                        if (objRememberedValue == Composer.Companion.getEmpty()) {
                                                            objRememberedValue = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                                                            composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                                                        }
                                                        composerStartRestartGroup.endReplaceGroup();
                                                        ManagerLayoutKt.ManagerCard(null, null, null, ComposableLambdaKt.rememberComposableLambda(511043282, true, new AnonymousClass1(importedPolicy, managerLanguage6, i, z, z4, (MutableState) objRememberedValue, function0, function1, function2, function4, function3), composerStartRestartGroup, 54), composerStartRestartGroup, 3072, 7);
                                                        if (ComposerKt.isTraceInProgress()) {
                                                            ComposerKt.traceEventEnd();
                                                        }
                                                        z3 = z4;
                                                    } else {
                                                        if (i10 != 0) {
                                                            z4 = true;
                                                        } else {
                                                            z4 = z3;
                                                        }
                                                        if (ComposerKt.isTraceInProgress()) {
                                                            ComposerKt.traceEventStart(-1408472143, i4, -1, "com.yefeng.majmax.hookprobe.manager.PolicyModelCard (AiScreen.kt:648)");
                                                        }
                                                        ManagerLanguage managerLanguage7 = ManagerLanguageKt.managerLanguage();
                                                        composerStartRestartGroup.startReplaceGroup(1902445188);
                                                        objRememberedValue = composerStartRestartGroup.rememberedValue();
                                                        if (objRememberedValue == Composer.Companion.getEmpty()) {
                                                            objRememberedValue = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                                                            composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                                                        }
                                                        composerStartRestartGroup.endReplaceGroup();
                                                        ManagerLayoutKt.ManagerCard(null, null, null, ComposableLambdaKt.rememberComposableLambda(511043282, true, new AnonymousClass1(importedPolicy, managerLanguage7, i, z, z4, (MutableState) objRememberedValue, function0, function1, function2, function4, function3), composerStartRestartGroup, 54), composerStartRestartGroup, 3072, 7);
                                                        if (ComposerKt.isTraceInProgress()) {
                                                            ComposerKt.traceEventEnd();
                                                        }
                                                        z3 = z4;
                                                    }
                                                    scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                                                    if (scopeUpdateScopeEndRestartGroup != null) {
                                                        scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$$ExternalSyntheticLambda0
                                                            public final Object invoke(Object obj, Object obj2) {
                                                                return AiScreenKt.PolicyModelCard$lambda$82(i, importedPolicy, z, z3, function0, function1, function2, function3, function4, i2, i3, (Composer) obj, ((Integer) obj2).intValue());
                                                            }
                                                        });
                                                    }
                                                }
                                                i4 |= 3072;
                                                z3 = z2;
                                                if ((i3 & 16) != 0) {
                                                    if ((i2 & 24576) == 0) {
                                                        if (composerStartRestartGroup.changedInstance(function0)) {
                                                            i5 = 16384;
                                                        } else {
                                                            i5 = 8192;
                                                        }
                                                        i4 |= i5;
                                                    }
                                                    if ((i3 & 32) != 0) {
                                                        i4 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
                                                    } else if ((i2 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                                                        if (composerStartRestartGroup.changedInstance(function1)) {
                                                            i6 = 131072;
                                                        } else {
                                                            i6 = 65536;
                                                        }
                                                        i4 |= i6;
                                                    }
                                                    if ((i3 & 64) != 0) {
                                                        i4 |= 1572864;
                                                    } else if ((i2 & 1572864) == 0) {
                                                        if (composerStartRestartGroup.changedInstance(function2)) {
                                                            i7 = 1048576;
                                                        } else {
                                                            i7 = 524288;
                                                        }
                                                        i4 |= i7;
                                                    }
                                                    if ((i3 & 128) != 0) {
                                                        i4 |= 12582912;
                                                    } else if ((i2 & 12582912) == 0) {
                                                        if (composerStartRestartGroup.changedInstance(function3)) {
                                                            i8 = 8388608;
                                                        } else {
                                                            i8 = 4194304;
                                                        }
                                                        i4 |= i8;
                                                    }
                                                    if ((i3 & 256) != 0) {
                                                        if ((i2 & 100663296) == 0) {
                                                            if (composerStartRestartGroup.changedInstance(function4)) {
                                                                i9 = AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL;
                                                            } else {
                                                                i9 = 33554432;
                                                            }
                                                            i4 |= i9;
                                                        }
                                                        if ((i4 & 38347923) == 38347922) {
                                                            if (i10 != 0) {
                                                                z4 = true;
                                                            } else {
                                                                z4 = z3;
                                                            }
                                                            if (ComposerKt.isTraceInProgress()) {
                                                                ComposerKt.traceEventStart(-1408472143, i4, -1, "com.yefeng.majmax.hookprobe.manager.PolicyModelCard (AiScreen.kt:648)");
                                                            }
                                                            ManagerLanguage managerLanguage8 = ManagerLanguageKt.managerLanguage();
                                                            composerStartRestartGroup.startReplaceGroup(1902445188);
                                                            objRememberedValue = composerStartRestartGroup.rememberedValue();
                                                            if (objRememberedValue == Composer.Companion.getEmpty()) {
                                                                objRememberedValue = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                                                                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                                                            }
                                                            composerStartRestartGroup.endReplaceGroup();
                                                            ManagerLayoutKt.ManagerCard(null, null, null, ComposableLambdaKt.rememberComposableLambda(511043282, true, new AnonymousClass1(importedPolicy, managerLanguage8, i, z, z4, (MutableState) objRememberedValue, function0, function1, function2, function4, function3), composerStartRestartGroup, 54), composerStartRestartGroup, 3072, 7);
                                                            if (ComposerKt.isTraceInProgress()) {
                                                                ComposerKt.traceEventEnd();
                                                            }
                                                            z3 = z4;
                                                        } else {
                                                            if (i10 != 0) {
                                                                z4 = true;
                                                            } else {
                                                                z4 = z3;
                                                            }
                                                            if (ComposerKt.isTraceInProgress()) {
                                                                ComposerKt.traceEventStart(-1408472143, i4, -1, "com.yefeng.majmax.hookprobe.manager.PolicyModelCard (AiScreen.kt:648)");
                                                            }
                                                            ManagerLanguage managerLanguage9 = ManagerLanguageKt.managerLanguage();
                                                            composerStartRestartGroup.startReplaceGroup(1902445188);
                                                            objRememberedValue = composerStartRestartGroup.rememberedValue();
                                                            if (objRememberedValue == Composer.Companion.getEmpty()) {
                                                                objRememberedValue = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                                                                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                                                            }
                                                            composerStartRestartGroup.endReplaceGroup();
                                                            ManagerLayoutKt.ManagerCard(null, null, null, ComposableLambdaKt.rememberComposableLambda(511043282, true, new AnonymousClass1(importedPolicy, managerLanguage9, i, z, z4, (MutableState) objRememberedValue, function0, function1, function2, function4, function3), composerStartRestartGroup, 54), composerStartRestartGroup, 3072, 7);
                                                            if (ComposerKt.isTraceInProgress()) {
                                                                ComposerKt.traceEventEnd();
                                                            }
                                                            z3 = z4;
                                                        }
                                                        scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                                                        if (scopeUpdateScopeEndRestartGroup != null) {
                                                            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$$ExternalSyntheticLambda0
                                                                public final Object invoke(Object obj, Object obj2) {
                                                                    return AiScreenKt.PolicyModelCard$lambda$82(i, importedPolicy, z, z3, function0, function1, function2, function3, function4, i2, i3, (Composer) obj, ((Integer) obj2).intValue());
                                                                }
                                                            });
                                                        }
                                                    }
                                                    i4 |= 100663296;
                                                    if ((i4 & 38347923) == 38347922) {
                                                        if (i10 != 0) {
                                                            z4 = true;
                                                        } else {
                                                            z4 = z3;
                                                        }
                                                        if (ComposerKt.isTraceInProgress()) {
                                                            ComposerKt.traceEventStart(-1408472143, i4, -1, "com.yefeng.majmax.hookprobe.manager.PolicyModelCard (AiScreen.kt:648)");
                                                        }
                                                        ManagerLanguage managerLanguage10 = ManagerLanguageKt.managerLanguage();
                                                        composerStartRestartGroup.startReplaceGroup(1902445188);
                                                        objRememberedValue = composerStartRestartGroup.rememberedValue();
                                                        if (objRememberedValue == Composer.Companion.getEmpty()) {
                                                            objRememberedValue = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                                                            composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                                                        }
                                                        composerStartRestartGroup.endReplaceGroup();
                                                        ManagerLayoutKt.ManagerCard(null, null, null, ComposableLambdaKt.rememberComposableLambda(511043282, true, new AnonymousClass1(importedPolicy, managerLanguage10, i, z, z4, (MutableState) objRememberedValue, function0, function1, function2, function4, function3), composerStartRestartGroup, 54), composerStartRestartGroup, 3072, 7);
                                                        if (ComposerKt.isTraceInProgress()) {
                                                            ComposerKt.traceEventEnd();
                                                        }
                                                        z3 = z4;
                                                    } else {
                                                        if (i10 != 0) {
                                                            z4 = true;
                                                        } else {
                                                            z4 = z3;
                                                        }
                                                        if (ComposerKt.isTraceInProgress()) {
                                                            ComposerKt.traceEventStart(-1408472143, i4, -1, "com.yefeng.majmax.hookprobe.manager.PolicyModelCard (AiScreen.kt:648)");
                                                        }
                                                        ManagerLanguage managerLanguage11 = ManagerLanguageKt.managerLanguage();
                                                        composerStartRestartGroup.startReplaceGroup(1902445188);
                                                        objRememberedValue = composerStartRestartGroup.rememberedValue();
                                                        if (objRememberedValue == Composer.Companion.getEmpty()) {
                                                            objRememberedValue = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                                                            composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                                                        }
                                                        composerStartRestartGroup.endReplaceGroup();
                                                        ManagerLayoutKt.ManagerCard(null, null, null, ComposableLambdaKt.rememberComposableLambda(511043282, true, new AnonymousClass1(importedPolicy, managerLanguage11, i, z, z4, (MutableState) objRememberedValue, function0, function1, function2, function4, function3), composerStartRestartGroup, 54), composerStartRestartGroup, 3072, 7);
                                                        if (ComposerKt.isTraceInProgress()) {
                                                            ComposerKt.traceEventEnd();
                                                        }
                                                        z3 = z4;
                                                    }
                                                    scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                                                    if (scopeUpdateScopeEndRestartGroup != null) {
                                                        scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$$ExternalSyntheticLambda0
                                                            public final Object invoke(Object obj, Object obj2) {
                                                                return AiScreenKt.PolicyModelCard$lambda$82(i, importedPolicy, z, z3, function0, function1, function2, function3, function4, i2, i3, (Composer) obj, ((Integer) obj2).intValue());
                                                            }
                                                        });
                                                    }
                                                }
                                                i4 |= 24576;
                                                if ((i3 & 32) != 0) {
                                                    i4 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
                                                } else if ((i2 & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                                                    if (composerStartRestartGroup.changedInstance(function1)) {
                                                        i6 = 131072;
                                                    } else {
                                                        i6 = 65536;
                                                    }
                                                    i4 |= i6;
                                                }
                                                if ((i3 & 64) != 0) {
                                                    i4 |= 1572864;
                                                } else if ((i2 & 1572864) == 0) {
                                                    if (composerStartRestartGroup.changedInstance(function2)) {
                                                        i7 = 1048576;
                                                    } else {
                                                        i7 = 524288;
                                                    }
                                                    i4 |= i7;
                                                }
                                                if ((i3 & 128) != 0) {
                                                    i4 |= 12582912;
                                                } else if ((i2 & 12582912) == 0) {
                                                    if (composerStartRestartGroup.changedInstance(function3)) {
                                                        i8 = 8388608;
                                                    } else {
                                                        i8 = 4194304;
                                                    }
                                                    i4 |= i8;
                                                }
                                                if ((i3 & 256) != 0) {
                                                    if ((i2 & 100663296) == 0) {
                                                        if (composerStartRestartGroup.changedInstance(function4)) {
                                                            i9 = AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL;
                                                        } else {
                                                            i9 = 33554432;
                                                        }
                                                        i4 |= i9;
                                                    }
                                                    if ((i4 & 38347923) == 38347922) {
                                                        if (i10 != 0) {
                                                            z4 = true;
                                                        } else {
                                                            z4 = z3;
                                                        }
                                                        if (ComposerKt.isTraceInProgress()) {
                                                            ComposerKt.traceEventStart(-1408472143, i4, -1, "com.yefeng.majmax.hookprobe.manager.PolicyModelCard (AiScreen.kt:648)");
                                                        }
                                                        ManagerLanguage managerLanguage12 = ManagerLanguageKt.managerLanguage();
                                                        composerStartRestartGroup.startReplaceGroup(1902445188);
                                                        objRememberedValue = composerStartRestartGroup.rememberedValue();
                                                        if (objRememberedValue == Composer.Companion.getEmpty()) {
                                                            objRememberedValue = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                                                            composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                                                        }
                                                        composerStartRestartGroup.endReplaceGroup();
                                                        ManagerLayoutKt.ManagerCard(null, null, null, ComposableLambdaKt.rememberComposableLambda(511043282, true, new AnonymousClass1(importedPolicy, managerLanguage12, i, z, z4, (MutableState) objRememberedValue, function0, function1, function2, function4, function3), composerStartRestartGroup, 54), composerStartRestartGroup, 3072, 7);
                                                        if (ComposerKt.isTraceInProgress()) {
                                                            ComposerKt.traceEventEnd();
                                                        }
                                                        z3 = z4;
                                                    } else {
                                                        if (i10 != 0) {
                                                            z4 = true;
                                                        } else {
                                                            z4 = z3;
                                                        }
                                                        if (ComposerKt.isTraceInProgress()) {
                                                            ComposerKt.traceEventStart(-1408472143, i4, -1, "com.yefeng.majmax.hookprobe.manager.PolicyModelCard (AiScreen.kt:648)");
                                                        }
                                                        ManagerLanguage managerLanguage13 = ManagerLanguageKt.managerLanguage();
                                                        composerStartRestartGroup.startReplaceGroup(1902445188);
                                                        objRememberedValue = composerStartRestartGroup.rememberedValue();
                                                        if (objRememberedValue == Composer.Companion.getEmpty()) {
                                                            objRememberedValue = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                                                            composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                                                        }
                                                        composerStartRestartGroup.endReplaceGroup();
                                                        ManagerLayoutKt.ManagerCard(null, null, null, ComposableLambdaKt.rememberComposableLambda(511043282, true, new AnonymousClass1(importedPolicy, managerLanguage13, i, z, z4, (MutableState) objRememberedValue, function0, function1, function2, function4, function3), composerStartRestartGroup, 54), composerStartRestartGroup, 3072, 7);
                                                        if (ComposerKt.isTraceInProgress()) {
                                                            ComposerKt.traceEventEnd();
                                                        }
                                                        z3 = z4;
                                                    }
                                                    scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                                                    if (scopeUpdateScopeEndRestartGroup != null) {
                                                        scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$$ExternalSyntheticLambda0
                                                            public final Object invoke(Object obj, Object obj2) {
                                                                return AiScreenKt.PolicyModelCard$lambda$82(i, importedPolicy, z, z3, function0, function1, function2, function3, function4, i2, i3, (Composer) obj, ((Integer) obj2).intValue());
                                                            }
                                                        });
                                                    }
                                                }
                                                i4 |= 100663296;
                                                if ((i4 & 38347923) == 38347922) {
                                                    if (i10 != 0) {
                                                        z4 = true;
                                                    } else {
                                                        z4 = z3;
                                                    }
                                                    if (ComposerKt.isTraceInProgress()) {
                                                        ComposerKt.traceEventStart(-1408472143, i4, -1, "com.yefeng.majmax.hookprobe.manager.PolicyModelCard (AiScreen.kt:648)");
                                                    }
                                                    ManagerLanguage managerLanguage14 = ManagerLanguageKt.managerLanguage();
                                                    composerStartRestartGroup.startReplaceGroup(1902445188);
                                                    objRememberedValue = composerStartRestartGroup.rememberedValue();
                                                    if (objRememberedValue == Composer.Companion.getEmpty()) {
                                                        objRememberedValue = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                                                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                                                    }
                                                    composerStartRestartGroup.endReplaceGroup();
                                                    ManagerLayoutKt.ManagerCard(null, null, null, ComposableLambdaKt.rememberComposableLambda(511043282, true, new AnonymousClass1(importedPolicy, managerLanguage14, i, z, z4, (MutableState) objRememberedValue, function0, function1, function2, function4, function3), composerStartRestartGroup, 54), composerStartRestartGroup, 3072, 7);
                                                    if (ComposerKt.isTraceInProgress()) {
                                                        ComposerKt.traceEventEnd();
                                                    }
                                                    z3 = z4;
                                                } else {
                                                    if (i10 != 0) {
                                                        z4 = true;
                                                    } else {
                                                        z4 = z3;
                                                    }
                                                    if (ComposerKt.isTraceInProgress()) {
                                                        ComposerKt.traceEventStart(-1408472143, i4, -1, "com.yefeng.majmax.hookprobe.manager.PolicyModelCard (AiScreen.kt:648)");
                                                    }
                                                    ManagerLanguage managerLanguage15 = ManagerLanguageKt.managerLanguage();
                                                    composerStartRestartGroup.startReplaceGroup(1902445188);
                                                    objRememberedValue = composerStartRestartGroup.rememberedValue();
                                                    if (objRememberedValue == Composer.Companion.getEmpty()) {
                                                        objRememberedValue = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
                                                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                                                    }
                                                    composerStartRestartGroup.endReplaceGroup();
                                                    ManagerLayoutKt.ManagerCard(null, null, null, ComposableLambdaKt.rememberComposableLambda(511043282, true, new AnonymousClass1(importedPolicy, managerLanguage15, i, z, z4, (MutableState) objRememberedValue, function0, function1, function2, function4, function3), composerStartRestartGroup, 54), composerStartRestartGroup, 3072, 7);
                                                    if (ComposerKt.isTraceInProgress()) {
                                                        ComposerKt.traceEventEnd();
                                                    }
                                                    z3 = z4;
                                                }
                                                scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                                                if (scopeUpdateScopeEndRestartGroup != null) {
                                                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$$ExternalSyntheticLambda0
                                                        public final Object invoke(Object obj, Object obj2) {
                                                            return AiScreenKt.PolicyModelCard$lambda$82(i, importedPolicy, z, z3, function0, function1, function2, function3, function4, i2, i3, (Composer) obj, ((Integer) obj2).intValue());
                                                        }
                                                    });
                                                }
                                            }

                                            /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.AiScreenKt$PolicyModelCard$1, reason: invalid class name */
                                            /* JADX INFO: compiled from: AiScreen.kt */
                                            @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
                                            static final class AnonymousClass1 implements Function3<ColumnScope, Composer, Integer, Unit> {
                                                final /* synthetic */ boolean $enabled;
                                                final /* synthetic */ ManagerLanguage $language;
                                                final /* synthetic */ MutableState<Boolean> $menu$delegate;
                                                final /* synthetic */ ImportedPolicy $model;
                                                final /* synthetic */ Function0<Unit> $onBuiltIn;
                                                final /* synthetic */ Function0<Unit> $onCustom;
                                                final /* synthetic */ Function0<Unit> $onDelete;
                                                final /* synthetic */ Function0<Unit> $onImport;
                                                final /* synthetic */ Function0<Unit> $onSelfTest;
                                                final /* synthetic */ int $players;
                                                final /* synthetic */ boolean $selectedCustom;

                                                AnonymousClass1(ImportedPolicy importedPolicy, ManagerLanguage managerLanguage, int i, boolean z, boolean z2, MutableState<Boolean> mutableState, Function0<Unit> function0, Function0<Unit> function1, Function0<Unit> function2, Function0<Unit> function3, Function0<Unit> function4) {
                                                    this.$model = importedPolicy;
                                                    this.$language = managerLanguage;
                                                    this.$players = i;
                                                    this.$selectedCustom = z;
                                                    this.$enabled = z2;
                                                    this.$menu$delegate = mutableState;
                                                    this.$onImport = function0;
                                                    this.$onBuiltIn = function1;
                                                    this.$onCustom = function2;
                                                    this.$onSelfTest = function3;
                                                    this.$onDelete = function4;
                                                }

                                                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                                    invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                                    return Unit.INSTANCE;
                                                }

                                                public final void invoke(ColumnScope columnScope, Composer composer, int i) {
                                                    String strTr;
                                                    ManagerLanguage managerLanguage;
                                                    String strTr2;
                                                    final MutableState<Boolean> mutableState;
                                                    Intrinsics.checkNotNullParameter(columnScope, "$this$ManagerCard");
                                                    if ((i & 17) != 16 || !composer.getSkipping()) {
                                                        if (ComposerKt.isTraceInProgress()) {
                                                            ComposerKt.traceEventStart(511043282, i, -1, "com.yefeng.majmax.hookprobe.manager.PolicyModelCard.<anonymous> (AiScreen.kt:652)");
                                                        }
                                                        Modifier modifierFillMaxWidth$default = SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null);
                                                        Alignment.Vertical centerVertically = Alignment.Companion.getCenterVertically();
                                                        int i2 = this.$players;
                                                        ManagerLanguage managerLanguage2 = this.$language;
                                                        boolean z = this.$selectedCustom;
                                                        ImportedPolicy importedPolicy = this.$model;
                                                        boolean z2 = this.$enabled;
                                                        MutableState<Boolean> mutableState2 = this.$menu$delegate;
                                                        Function0<Unit> function0 = this.$onImport;
                                                        Function0<Unit> function1 = this.$onBuiltIn;
                                                        Function0<Unit> function2 = this.$onCustom;
                                                        Function0<Unit> function3 = this.$onSelfTest;
                                                        Function0<Unit> function4 = this.$onDelete;
                                                        ComposerKt.sourceInformationMarkerStart(composer, 693286680, "CC(Row)P(2,1,3)99@5018L58,100@5081L130:Row.kt#2w3rfo");
                                                        MeasurePolicy measurePolicyRowMeasurePolicy = RowKt.rowMeasurePolicy(Arrangement.INSTANCE.getStart(), centerVertically, composer, 48);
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
                                                        Modifier modifierWeight$default = RowScope.weight$default(RowScopeInstance.INSTANCE, Modifier.Companion, 1.0f, false, 2, (Object) null);
                                                        Arrangement.Vertical vertical = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(4));
                                                        ComposerKt.sourceInformationMarkerStart(composer, -483455358, "CC(Column)P(2,3,1)86@4330L61,87@4396L133:Column.kt#2w3rfo");
                                                        MeasurePolicy measurePolicyColumnMeasurePolicy = ColumnKt.columnMeasurePolicy(vertical, Alignment.Companion.getStart(), composer, 6);
                                                        ComposerKt.sourceInformationMarkerStart(composer, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                                                        int currentCompositeKeyHash2 = ComposablesKt.getCurrentCompositeKeyHash(composer, 0);
                                                        CompositionLocalMap currentCompositionLocalMap2 = composer.getCurrentCompositionLocalMap();
                                                        Modifier modifierMaterializeModifier2 = ComposedModifierKt.materializeModifier(composer, modifierWeight$default);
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
                                                        Updater.set-impl(composer3, measurePolicyColumnMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                                                        Updater.set-impl(composer3, currentCompositionLocalMap2, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                                                        Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash2 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                                                        if (composer3.getInserting() || !Intrinsics.areEqual(composer3.rememberedValue(), Integer.valueOf(currentCompositeKeyHash2))) {
                                                            composer3.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                                                            composer3.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
                                                        }
                                                        Updater.set-impl(composer3, modifierMaterializeModifier2, ComposeUiNode.INSTANCE.getSetModifier());
                                                        ComposerKt.sourceInformationMarkerStart(composer, -384784025, "C88@4444L9:Column.kt#2w3rfo");
                                                        ColumnScope columnScope2 = ColumnScopeInstance.INSTANCE;
                                                        if (i2 == 4) {
                                                            strTr = ManagerLanguageKt.tr(managerLanguage2, "四麻模型", "Four-player model", "四人打ちモデル");
                                                        } else {
                                                            strTr = ManagerLanguageKt.tr(managerLanguage2, "三麻模型", "Three-player model", "三人打ちモデル");
                                                        }
                                                        TextKt.Text--4IGK_g(strTr, (Modifier) null, 0L, 0L, (FontStyle) null, FontWeight.INSTANCE.getSemiBold(), (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getTitleMedium(), composer, ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE, 0, 65502);
                                                        if (!z || importedPolicy == null) {
                                                            managerLanguage = managerLanguage2;
                                                            strTr2 = ManagerLanguageKt.tr(managerLanguage, "内置 Akagi", "Built-in Akagi", "内蔵 Akagi");
                                                        } else {
                                                            strTr2 = importedPolicy.getFormat();
                                                            managerLanguage = managerLanguage2;
                                                        }
                                                        final ManagerLanguage managerLanguage3 = managerLanguage;
                                                        TextKt.Text--4IGK_g(strTr2, (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer, 0, 0, 131070);
                                                        ComposerKt.sourceInformationMarkerEnd(composer);
                                                        composer.endNode();
                                                        ComposerKt.sourceInformationMarkerEnd(composer);
                                                        ComposerKt.sourceInformationMarkerEnd(composer);
                                                        ComposerKt.sourceInformationMarkerEnd(composer);
                                                        ComposerKt.sourceInformationMarkerStart(composer, 733328855, "CC(Box)P(2,1,3)72@3384L130:Box.kt#2w3rfo");
                                                        Modifier modifier = Modifier.Companion;
                                                        MeasurePolicy measurePolicyMaybeCachedBoxMeasurePolicy = BoxKt.maybeCachedBoxMeasurePolicy(Alignment.Companion.getTopStart(), false);
                                                        ComposerKt.sourceInformationMarkerStart(composer, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                                                        int currentCompositeKeyHash3 = ComposablesKt.getCurrentCompositeKeyHash(composer, 0);
                                                        CompositionLocalMap currentCompositionLocalMap3 = composer.getCurrentCompositionLocalMap();
                                                        Modifier modifierMaterializeModifier3 = ComposedModifierKt.materializeModifier(composer, modifier);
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
                                                        Updater.set-impl(composer4, measurePolicyMaybeCachedBoxMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                                                        Updater.set-impl(composer4, currentCompositionLocalMap3, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                                                        Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash3 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                                                        if (composer4.getInserting() || !Intrinsics.areEqual(composer4.rememberedValue(), Integer.valueOf(currentCompositeKeyHash3))) {
                                                            composer4.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash3));
                                                            composer4.apply(Integer.valueOf(currentCompositeKeyHash3), setCompositeKeyHash3);
                                                        }
                                                        Updater.set-impl(composer4, modifierMaterializeModifier3, ComposeUiNode.INSTANCE.getSetModifier());
                                                        ComposerKt.sourceInformationMarkerStart(composer, -2146769399, "C73@3429L9:Box.kt#2w3rfo");
                                                        BoxScope boxScope = BoxScopeInstance.INSTANCE;
                                                        composer.startReplaceGroup(-1601219666);
                                                        Object objRememberedValue = composer.rememberedValue();
                                                        if (objRememberedValue == Composer.Companion.getEmpty()) {
                                                            mutableState = mutableState2;
                                                            objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$PolicyModelCard$1$$ExternalSyntheticLambda0
                                                                public final Object invoke() {
                                                                    return AiScreenKt.AnonymousClass1.invoke$lambda$6$lambda$5$lambda$2$lambda$1(mutableState);
                                                                }
                                                            };
                                                            composer.updateRememberedValue(objRememberedValue);
                                                        } else {
                                                            mutableState = mutableState2;
                                                        }
                                                        composer.endReplaceGroup();
                                                        IconButtonKt.IconButton((Function0) objRememberedValue, (Modifier) null, z2, (IconButtonColors) null, (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(111514713, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$PolicyModelCard$1$1$2$2
                                                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                                                invoke((Composer) obj, ((Number) obj2).intValue());
                                                                return Unit.INSTANCE;
                                                            }

                                                            public final void invoke(Composer composer5, int i3) {
                                                                if ((i3 & 3) == 2 && composer5.getSkipping()) {
                                                                    composer5.skipToGroupEnd();
                                                                    return;
                                                                }
                                                                if (ComposerKt.isTraceInProgress()) {
                                                                    ComposerKt.traceEventStart(111514713, i3, -1, "com.yefeng.majmax.hookprobe.manager.PolicyModelCard.<anonymous>.<anonymous>.<anonymous>.<anonymous> (AiScreen.kt:661)");
                                                                }
                                                                IconKt.Icon-ww6aTOc(MoreVertKt.getMoreVert(Icons.INSTANCE.getDefault()), ManagerLanguageKt.tr(managerLanguage3, "模型操作", "Model actions", "モデル操作"), (Modifier) null, 0L, composer5, 0, 12);
                                                                if (ComposerKt.isTraceInProgress()) {
                                                                    ComposerKt.traceEventEnd();
                                                                }
                                                            }
                                                        }, composer, 54), composer, 196614, 26);
                                                        boolean zPolicyModelCard$lambda$80 = AiScreenKt.PolicyModelCard$lambda$80(mutableState);
                                                        composer.startReplaceGroup(-1601212721);
                                                        Object objRememberedValue2 = composer.rememberedValue();
                                                        if (objRememberedValue2 == Composer.Companion.getEmpty()) {
                                                            objRememberedValue2 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$PolicyModelCard$1$$ExternalSyntheticLambda1
                                                                public final Object invoke() {
                                                                    return AiScreenKt.AnonymousClass1.invoke$lambda$6$lambda$5$lambda$4$lambda$3(mutableState);
                                                                }
                                                            };
                                                            composer.updateRememberedValue(objRememberedValue2);
                                                        }
                                                        composer.endReplaceGroup();
                                                        AndroidMenu_androidKt.DropdownMenu-IlH_yew(zPolicyModelCard$lambda$80, (Function0) objRememberedValue2, (Modifier) null, 0L, (ScrollState) null, (PopupProperties) null, (Shape) null, 0L, 0.0f, 0.0f, (BorderStroke) null, ComposableLambdaKt.rememberComposableLambda(-1214158815, true, new AiScreenKt$PolicyModelCard$1$1$2$4(function0, function1, importedPolicy, function2, function3, function4, managerLanguage3, mutableState), composer, 54), composer, 48, 48, 2044);
                                                        ComposerKt.sourceInformationMarkerEnd(composer);
                                                        composer.endNode();
                                                        ComposerKt.sourceInformationMarkerEnd(composer);
                                                        ComposerKt.sourceInformationMarkerEnd(composer);
                                                        ComposerKt.sourceInformationMarkerEnd(composer);
                                                        ComposerKt.sourceInformationMarkerEnd(composer);
                                                        composer.endNode();
                                                        ComposerKt.sourceInformationMarkerEnd(composer);
                                                        ComposerKt.sourceInformationMarkerEnd(composer);
                                                        ComposerKt.sourceInformationMarkerEnd(composer);
                                                        composer.startReplaceGroup(1007212551);
                                                        ImportedPolicy importedPolicy2 = this.$model;
                                                        if (importedPolicy2 != null) {
                                                            String name = importedPolicy2.getName();
                                                            StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
                                                            String str = String.format(this.$language.getLocale(), "%.1f", Arrays.copyOf(new Object[]{Float.valueOf(this.$model.getBytes() / 1048576.0f)}, 1));
                                                            Intrinsics.checkNotNullExpressionValue(str, "format(...)");
                                                            TextKt.Text--4IGK_g(name + " · " + str + " MiB · SHA-256 " + StringsKt.take(this.$model.getSha256(), 12), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getBodySmall(), composer, 0, 0, 65530);
                                                        }
                                                        composer.endReplaceGroup();
                                                        String strTr3 = ManagerLanguageKt.tr(this.$language, "模型选项、格式与限制", "Model options and limits", "モデル設定・形式と制限");
                                                        final ManagerLanguage managerLanguage4 = this.$language;
                                                        ManagerLayoutKt.m3560ManagerDisclosure3IgeMak(strTr3, 0L, ComposableLambdaKt.rememberComposableLambda(-1991169969, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt.PolicyModelCard.1.2
                                                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                                                invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                                                return Unit.INSTANCE;
                                                            }

                                                            public final void invoke(ColumnScope columnScope3, Composer composer5, int i3) {
                                                                Intrinsics.checkNotNullParameter(columnScope3, "$this$ManagerDisclosure");
                                                                if ((i3 & 17) != 16 || !composer5.getSkipping()) {
                                                                    if (ComposerKt.isTraceInProgress()) {
                                                                        ComposerKt.traceEventStart(-1991169969, i3, -1, "com.yefeng.majmax.hookprobe.manager.PolicyModelCard.<anonymous>.<anonymous> (AiScreen.kt:678)");
                                                                    }
                                                                    TextKt.Text--4IGK_g(AiScreenKt.policyContractHint(managerLanguage4), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer5, MaterialTheme.$stable).getBodySmall(), composer5, 0, 0, 65534);
                                                                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage4, "单文件上限 300 MiB；模型仅保存在本机。", "Up to 300 MiB per file. Models stay on this device.", "1ファイル最大 300 MiB。モデルは端末内にのみ保存されます。"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer5, MaterialTheme.$stable).getBodySmall(), composer5, 0, 0, 65534);
                                                                    if (ComposerKt.isTraceInProgress()) {
                                                                        ComposerKt.traceEventEnd();
                                                                        return;
                                                                    }
                                                                    return;
                                                                }
                                                                composer5.skipToGroupEnd();
                                                            }
                                                        }, composer, 54), composer, AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP, 2);
                                                        if (ComposerKt.isTraceInProgress()) {
                                                            ComposerKt.traceEventEnd();
                                                            return;
                                                        }
                                                        return;
                                                    }
                                                    composer.skipToGroupEnd();
                                                }

                                                /* JADX INFO: Access modifiers changed from: private */
                                                public static final Unit invoke$lambda$6$lambda$5$lambda$2$lambda$1(MutableState mutableState) {
                                                    AiScreenKt.PolicyModelCard$lambda$81(mutableState, true);
                                                    return Unit.INSTANCE;
                                                }

                                                /* JADX INFO: Access modifiers changed from: private */
                                                public static final Unit invoke$lambda$6$lambda$5$lambda$4$lambda$3(MutableState mutableState) {
                                                    AiScreenKt.PolicyModelCard$lambda$81(mutableState, false);
                                                    return Unit.INSTANCE;
                                                }
                                            }

                                            /* JADX INFO: Access modifiers changed from: private */
                                            public static final boolean PolicyModelCard$lambda$80(MutableState<Boolean> mutableState) {
                                                return ((Boolean) ((State) mutableState).getValue()).booleanValue();
                                            }

                                            /* JADX INFO: Access modifiers changed from: private */
                                            public static final void PolicyModelCard$lambda$81(MutableState<Boolean> mutableState, boolean z) {
                                                mutableState.setValue(Boolean.valueOf(z));
                                            }

                                            /* JADX INFO: Access modifiers changed from: private */
                                            public static final boolean AiScreen$lambda$22(State<Boolean> state) {
                                                return ((Boolean) state.getValue()).booleanValue();
                                            }

                                            /* JADX INFO: Access modifiers changed from: private */
                                            public static final AiServiceStatus AiScreen$lambda$55(State<AiServiceStatus> state) {
                                                return (AiServiceStatus) state.getValue();
                                            }

                                            /* JADX INFO: Access modifiers changed from: private */
                                            public static final AutoDiscardStatus AiScreen$lambda$56(State<AutoDiscardStatus> state) {
                                                return (AutoDiscardStatus) state.getValue();
                                            }
                                        }
