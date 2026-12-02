package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import androidx.compose.foundation.BorderStroke;
import androidx.compose.foundation.DarkThemeKt;
import androidx.compose.foundation.ScrollKt;
import androidx.compose.foundation.gestures.FlingBehavior;
import androidx.compose.foundation.interaction.MutableInteractionSource;
import androidx.compose.foundation.layout.Arrangement;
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
import androidx.compose.foundation.selection.SelectableGroupKt;
import androidx.compose.foundation.selection.SelectableKt;
import androidx.compose.foundation.shape.CornerBasedShape;
import androidx.compose.material.icons.Icons;
import androidx.compose.material.icons.automirrored.filled.ArticleKt;
import androidx.compose.material.icons.filled.ExtensionKt;
import androidx.compose.material.icons.filled.InfoKt;
import androidx.compose.material.icons.filled.LanguageKt;
import androidx.compose.material3.AndroidAlertDialog_androidKt;
import androidx.compose.material3.ButtonColors;
import androidx.compose.material3.ButtonElevation;
import androidx.compose.material3.ButtonKt;
import androidx.compose.material3.DividerKt;
import androidx.compose.material3.MaterialTheme;
import androidx.compose.material3.RadioButtonColors;
import androidx.compose.material3.RadioButtonKt;
import androidx.compose.material3.SegmentedButtonDefaults;
import androidx.compose.material3.SegmentedButtonKt;
import androidx.compose.material3.SingleChoiceSegmentedButtonRowScope;
import androidx.compose.material3.TextKt;
import androidx.compose.runtime.Applier;
import androidx.compose.runtime.ComposablesKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.CompositionLocal;
import androidx.compose.runtime.CompositionLocalMap;
import androidx.compose.runtime.EffectsKt;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.RecomposeScopeImplKt;
import androidx.compose.runtime.ScopeUpdateScope;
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
import androidx.compose.ui.graphics.vector.ImageVector;
import androidx.compose.ui.layout.MeasurePolicy;
import androidx.compose.ui.node.ComposeUiNode;
import androidx.compose.ui.platform.AndroidCompositionLocals_androidKt;
import androidx.compose.ui.semantics.Role;
import androidx.compose.ui.text.TextStyle;
import androidx.compose.ui.text.font.FontFamily;
import androidx.compose.ui.text.font.FontStyle;
import androidx.compose.ui.text.font.FontWeight;
import androidx.compose.ui.text.style.TextAlign;
import androidx.compose.ui.text.style.TextDecoration;
import androidx.compose.ui.unit.Dp;
import androidx.compose.ui.window.DialogProperties;
import androidx.profileinstaller.ProfileVerifier;
import com.android.apksig.internal.apk.AndroidBinXmlParser;
import com.android.apksig.internal.apk.v4.V4Signature;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: SettingsScreen.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u00008\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0000\u001aU\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\f\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\u00010\u00072\f\u0010\b\u001a\b\u0012\u0004\u0012\u00020\u00010\u00072\f\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u00010\u00072\f\u0010\n\u001a\b\u0012\u0004\u0012\u00020\u00010\u0007H\u0001¢\u0006\u0002\u0010\u000b\u001a\u0015\u0010\f\u001a\u00020\u00012\u0006\u0010\r\u001a\u00020\u000eH\u0003¢\u0006\u0002\u0010\u000f\u001a\u001a\u0010\u0010\u001a\u00020\u000e2\b\u0010\u0011\u001a\u0004\u0018\u00010\u00122\u0006\u0010\u0013\u001a\u00020\u0014H\u0002\u001a\u001b\u0010\u0015\u001a\u00020\u00012\f\u0010\u0016\u001a\b\u0012\u0004\u0012\u00020\u00010\u0007H\u0001¢\u0006\u0002\u0010\u0017\u001a\u001b\u0010\u0018\u001a\u00020\u00012\f\u0010\u0016\u001a\b\u0012\u0004\u0012\u00020\u00010\u0007H\u0001¢\u0006\u0002\u0010\u0017¨\u0006\u0019²\u0006\n\u0010\u001a\u001a\u00020\u001bX\u008a\u008e\u0002²\u0006\f\u0010\u001c\u001a\u0004\u0018\u00010\u0012X\u008a\u008e\u0002"}, d2 = {"SettingsScreen", "", "padding", "Landroidx/compose/foundation/layout/PaddingValues;", "updateState", "Lcom/yefeng/majmax/hookprobe/manager/UpdateState;", "onCheck", "Lkotlin/Function0;", "onEmbed", "onAbout", "onLicenses", "(Landroidx/compose/foundation/layout/PaddingValues;Lcom/yefeng/majmax/hookprobe/manager/UpdateState;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V", "SettingsGroupTitle", "text", "", "(Ljava/lang/String;Landroidx/compose/runtime/Composer;I)V", "embeddedSummary", "inspection", "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;", "language", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "ManagerLanguageDialog", "onDismiss", "(Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V", "ManagerLicensesDialog", "MajsoulHookProbe_arm64Release", "showLanguage", "", "embedded"}, k = 2, mv = {2, 0, 0}, xi = 48)
public final class SettingsScreenKt {

    /* JADX INFO: compiled from: SettingsScreen.kt */
    @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[EmbeddedStatus.values().length];
            try {
                iArr[EmbeddedStatus.CURRENT_MODULE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[EmbeddedStatus.NOT_INSTALLED.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[EmbeddedStatus.NONE.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[EmbeddedStatus.UNREADABLE.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit ManagerLanguageDialog$lambda$14(Function0 function0, int i, Composer composer, int i2) {
        ManagerLanguageDialog(function0, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit ManagerLicensesDialog$lambda$15(Function0 function0, int i, Composer composer, int i2) {
        ManagerLicensesDialog(function0, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit SettingsGroupTitle$lambda$13(String str, int i, Composer composer, int i2) {
        SettingsGroupTitle(str, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit SettingsScreen$lambda$12(PaddingValues paddingValues, UpdateState updateState, Function0 function0, Function0 function1, Function0 function2, Function0 function3, int i, Composer composer, int i2) {
        SettingsScreen(paddingValues, updateState, function0, function1, function2, function3, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    public static final void SettingsScreen(final PaddingValues paddingValues, final UpdateState updateState, final Function0<Unit> function0, final Function0<Unit> function1, final Function0<Unit> function2, final Function0<Unit> function3, Composer composer, final int i) {
        int i2;
        Composer composer2;
        Intrinsics.checkNotNullParameter(paddingValues, "padding");
        Intrinsics.checkNotNullParameter(updateState, "updateState");
        Intrinsics.checkNotNullParameter(function0, "onCheck");
        Intrinsics.checkNotNullParameter(function1, "onEmbed");
        Intrinsics.checkNotNullParameter(function2, "onAbout");
        Intrinsics.checkNotNullParameter(function3, "onLicenses");
        Composer composerStartRestartGroup = composer.startRestartGroup(-595014572);
        if ((i & 6) == 0) {
            i2 = (composerStartRestartGroup.changed(paddingValues) ? 4 : 2) | i;
        } else {
            i2 = i;
        }
        if ((i & 48) == 0) {
            i2 |= (i & 64) == 0 ? composerStartRestartGroup.changed(updateState) : composerStartRestartGroup.changedInstance(updateState) ? 32 : 16;
        }
        if ((i & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
            i2 |= composerStartRestartGroup.changedInstance(function0) ? 256 : 128;
        }
        if ((i & 3072) == 0) {
            i2 |= composerStartRestartGroup.changedInstance(function1) ? 2048 : 1024;
        }
        if ((i & 24576) == 0) {
            i2 |= composerStartRestartGroup.changedInstance(function2) ? 16384 : 8192;
        }
        if ((196608 & i) == 0) {
            i2 |= composerStartRestartGroup.changedInstance(function3) ? 131072 : 65536;
        }
        int i3 = i2;
        if ((74899 & i3) != 74898 || !composerStartRestartGroup.getSkipping()) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-595014572, i3, -1, "com.yefeng.majmax.hookprobe.manager.SettingsScreen (SettingsScreen.kt:52)");
            }
            CompositionLocal localContext = AndroidCompositionLocals_androidKt.getLocalContext();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC:CompositionLocal.kt#9igjgp");
            Object objConsume = composerStartRestartGroup.consume(localContext);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            final Context context = (Context) objConsume;
            final ManagerLanguage managerLanguage = ManagerLanguageKt.managerLanguage();
            final ManagerLanguageChoice managerLanguageChoice = ManagerLanguageKt.managerLanguageChoice();
            final ManagerThemeChoice managerThemeChoice = (ManagerThemeChoice) ManagerThemeState.INSTANCE.getChoice().getValue();
            final boolean zIsSystemInDarkTheme = DarkThemeKt.isSystemInDarkTheme(composerStartRestartGroup, 0);
            Object[] objArr = new Object[0];
            composerStartRestartGroup.startReplaceGroup(-1233239155);
            Object objRememberedValue = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue == Composer.Companion.getEmpty()) {
                objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt$$ExternalSyntheticLambda3
                    public final Object invoke() {
                        return SettingsScreenKt.SettingsScreen$lambda$1$lambda$0();
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
            }
            composerStartRestartGroup.endReplaceGroup();
            final MutableState mutableState = (MutableState) RememberSaveableKt.rememberSaveable(objArr, (Saver) null, (String) null, (Function0) objRememberedValue, composerStartRestartGroup, 3072, 6);
            composerStartRestartGroup.startReplaceGroup(-1233237653);
            Object objRememberedValue2 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue2 == Composer.Companion.getEmpty()) {
                objRememberedValue2 = SnapshotStateKt.mutableStateOf$default((Object) null, (SnapshotMutationPolicy) null, 2, (Object) null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue2);
            }
            final MutableState mutableState2 = (MutableState) objRememberedValue2;
            composerStartRestartGroup.endReplaceGroup();
            Unit unit = Unit.INSTANCE;
            composerStartRestartGroup.startReplaceGroup(-1233234969);
            boolean zChangedInstance = composerStartRestartGroup.changedInstance(context);
            SettingsScreenKt$SettingsScreen$1$1 settingsScreenKt$SettingsScreen$1$1RememberedValue = composerStartRestartGroup.rememberedValue();
            if (zChangedInstance || settingsScreenKt$SettingsScreen$1$1RememberedValue == Composer.Companion.getEmpty()) {
                settingsScreenKt$SettingsScreen$1$1RememberedValue = new SettingsScreenKt$SettingsScreen$1$1(context, mutableState2, null);
                composerStartRestartGroup.updateRememberedValue(settingsScreenKt$SettingsScreen$1$1RememberedValue);
            }
            composerStartRestartGroup.endReplaceGroup();
            EffectsKt.LaunchedEffect(unit, (Function2) settingsScreenKt$SettingsScreen$1$1RememberedValue, composerStartRestartGroup, 6);
            composerStartRestartGroup.startReplaceGroup(-1233225806);
            boolean zChanged = ((i3 & 112) == 32 || ((i3 & 64) != 0 && composerStartRestartGroup.changedInstance(updateState))) | composerStartRestartGroup.changed(managerLanguage) | composerStartRestartGroup.changed(managerThemeChoice) | composerStartRestartGroup.changedInstance(context) | composerStartRestartGroup.changed(zIsSystemInDarkTheme) | composerStartRestartGroup.changed(managerLanguageChoice) | composerStartRestartGroup.changed(mutableState) | ((i3 & 896) == 256) | ((i3 & V4Signature.MAX_SIGNING_INFOS_SIZE) == 2048) | ((57344 & i3) == 16384) | ((458752 & i3) == 131072);
            Object objRememberedValue3 = composerStartRestartGroup.rememberedValue();
            if (zChanged || objRememberedValue3 == Composer.Companion.getEmpty()) {
                composer2 = composerStartRestartGroup;
                Function1 function4 = new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt$$ExternalSyntheticLambda4
                    public final Object invoke(Object obj) {
                        return SettingsScreenKt.SettingsScreen$lambda$9$lambda$8(managerLanguage, managerThemeChoice, zIsSystemInDarkTheme, managerLanguageChoice, mutableState, context, updateState, function0, function1, mutableState2, function2, function3, (LazyListScope) obj);
                    }
                };
                composer2.updateRememberedValue(function4);
                objRememberedValue3 = function4;
            } else {
                composer2 = composerStartRestartGroup;
            }
            composer2.endReplaceGroup();
            ManagerLayoutKt.ManagerLazyPage(paddingValues, (Function1) objRememberedValue3, composer2, i3 & 14);
            if (SettingsScreen$lambda$2(mutableState)) {
                composer2.startReplaceGroup(-1233111316);
                boolean zChanged2 = composer2.changed(mutableState);
                Object objRememberedValue4 = composer2.rememberedValue();
                if (zChanged2 || objRememberedValue4 == Composer.Companion.getEmpty()) {
                    objRememberedValue4 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt$$ExternalSyntheticLambda5
                        public final Object invoke() {
                            return SettingsScreenKt.SettingsScreen$lambda$11$lambda$10(mutableState);
                        }
                    };
                    composer2.updateRememberedValue(objRememberedValue4);
                }
                composer2.endReplaceGroup();
                ManagerLanguageDialog((Function0) objRememberedValue4, composer2, 0);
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
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt$$ExternalSyntheticLambda6
                public final Object invoke(Object obj, Object obj2) {
                    return SettingsScreenKt.SettingsScreen$lambda$12(paddingValues, updateState, function0, function1, function2, function3, i, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final MutableState SettingsScreen$lambda$1$lambda$0() {
        return SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
    }

    private static final boolean SettingsScreen$lambda$2(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void SettingsScreen$lambda$3(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final EmbeddingInspection SettingsScreen$lambda$5(MutableState<EmbeddingInspection> mutableState) {
        return (EmbeddingInspection) ((State) mutableState).getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit SettingsScreen$lambda$9$lambda$8(final ManagerLanguage managerLanguage, final ManagerThemeChoice managerThemeChoice, final boolean z, final ManagerLanguageChoice managerLanguageChoice, final MutableState mutableState, final Context context, final UpdateState updateState, final Function0 function0, final Function0 function1, final MutableState mutableState2, final Function0 function2, final Function0 function3, LazyListScope lazyListScope) {
        Intrinsics.checkNotNullParameter(lazyListScope, "$this$ManagerLazyPage");
        ManagerLayoutKt.managerSection(lazyListScope, "heading", ComposableLambdaKt.composableLambdaInstance(1519338778, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt$SettingsScreen$2$1$1
            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                return Unit.INSTANCE;
            }

            public final void invoke(ColumnScope columnScope, Composer composer, int i) {
                Intrinsics.checkNotNullParameter(columnScope, "$this$managerSection");
                if ((i & 17) != 16 || !composer.getSkipping()) {
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(1519338778, i, -1, "com.yefeng.majmax.hookprobe.manager.SettingsScreen.<anonymous>.<anonymous>.<anonymous> (SettingsScreen.kt:67)");
                    }
                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage, "设置", "Settings", "設定"), (Modifier) null, 0L, 0L, (FontStyle) null, FontWeight.INSTANCE.getSemiBold(), (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getHeadlineSmall(), composer, ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE, 0, 65502);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                        return;
                    }
                    return;
                }
                composer.skipToGroupEnd();
            }
        }));
        ManagerLayoutKt.managerSection(lazyListScope, "appearance", ComposableLambdaKt.composableLambdaInstance(-959970799, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt$SettingsScreen$2$1$2
            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                return Unit.INSTANCE;
            }

            /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt$SettingsScreen$2$1$2$1, reason: invalid class name */
            /* JADX INFO: compiled from: SettingsScreen.kt */
            @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
            static final class AnonymousClass1 implements Function3<ColumnScope, Composer, Integer, Unit> {
                final /* synthetic */ Context $context;
                final /* synthetic */ ManagerLanguage $language;
                final /* synthetic */ ManagerLanguageChoice $languageChoice;
                final /* synthetic */ MutableState<Boolean> $showLanguage$delegate;
                final /* synthetic */ boolean $systemDark;
                final /* synthetic */ ManagerThemeChoice $theme;

                AnonymousClass1(ManagerLanguage managerLanguage, ManagerThemeChoice managerThemeChoice, boolean z, ManagerLanguageChoice managerLanguageChoice, MutableState<Boolean> mutableState, Context context) {
                    this.$language = managerLanguage;
                    this.$theme = managerThemeChoice;
                    this.$systemDark = z;
                    this.$languageChoice = managerLanguageChoice;
                    this.$showLanguage$delegate = mutableState;
                    this.$context = context;
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                    invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                    return Unit.INSTANCE;
                }

                /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt$SettingsScreen$2$1$2$1$1, reason: invalid class name and collision with other inner class name */
                /* JADX INFO: compiled from: SettingsScreen.kt */
                @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
                static final class C00461 implements Function3<SingleChoiceSegmentedButtonRowScope, Composer, Integer, Unit> {
                    final /* synthetic */ Context $context;
                    final /* synthetic */ ManagerLanguage $language;
                    final /* synthetic */ ManagerThemeChoice $theme;

                    C00461(ManagerThemeChoice managerThemeChoice, Context context, ManagerLanguage managerLanguage) {
                        this.$theme = managerThemeChoice;
                        this.$context = context;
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
                                ComposerKt.traceEventStart(-1645733733, i2, -1, "com.yefeng.majmax.hookprobe.manager.SettingsScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (SettingsScreen.kt:75)");
                            }
                            Iterable entries = ManagerThemeChoice.getEntries();
                            ManagerThemeChoice managerThemeChoice = this.$theme;
                            final Context context = this.$context;
                            final ManagerLanguage managerLanguage = this.$language;
                            int i3 = 0;
                            for (Object obj : entries) {
                                int i4 = i3 + 1;
                                if (i3 < 0) {
                                    CollectionsKt.throwIndexOverflow();
                                }
                                final ManagerThemeChoice managerThemeChoice2 = (ManagerThemeChoice) obj;
                                boolean z = managerThemeChoice == managerThemeChoice2;
                                Modifier modifierFillMaxHeight$default = SizeKt.fillMaxHeight$default(Modifier.Companion, 0.0f, 1, (Object) null);
                                Shape shapeItemShape = SegmentedButtonDefaults.INSTANCE.itemShape(i3, ManagerThemeChoice.getEntries().size(), (CornerBasedShape) null, composer, 3072, 4);
                                composer2.startReplaceGroup(-2034827461);
                                boolean zChangedInstance = composer2.changedInstance(context) | composer2.changed(managerThemeChoice2);
                                Object objRememberedValue = composer.rememberedValue();
                                if (zChangedInstance || objRememberedValue == Composer.Companion.getEmpty()) {
                                    objRememberedValue = 
                                    /*  JADX ERROR: Method code generation error
                                        jadx.core.utils.exceptions.CodegenException: Error generate insn: 0x00aa: CONSTRUCTOR (r1v10 'objRememberedValue' java.lang.Object) = 
                                          (r11v1 'context' android.content.Context A[DONT_INLINE])
                                          (r7v1 'managerThemeChoice2' com.yefeng.majmax.hookprobe.manager.ManagerThemeChoice A[DONT_INLINE])
                                         A[MD:(android.content.Context, com.yefeng.majmax.hookprobe.manager.ManagerThemeChoice):void (m)] (LINE:78) call: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt$SettingsScreen$2$1$2$1$1$$ExternalSyntheticLambda0.<init>(android.content.Context, com.yefeng.majmax.hookprobe.manager.ManagerThemeChoice):void type: CONSTRUCTOR in method: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt.SettingsScreen.2.1.2.1.1.invoke(androidx.compose.material3.SingleChoiceSegmentedButtonRowScope, androidx.compose.runtime.Composer, int):void, file: E:\xitongwenjianjitubiaoshipin\wendang\shipin\deepseek-harness\default-workspace\.recovery-tools\classes2.dex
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
                                        Caused by: jadx.core.utils.exceptions.JadxRuntimeException: Expected class to be processed at this point, class: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt$SettingsScreen$2$1$2$1$1$$ExternalSyntheticLambda0, state: NOT_LOADED
                                        	at jadx.core.dex.nodes.ClassNode.ensureProcessed(ClassNode.java:315)
                                        	at jadx.core.codegen.InsnGen.inlineAnonymousConstructor(InsnGen.java:807)
                                        	at jadx.core.codegen.InsnGen.makeConstructor(InsnGen.java:730)
                                        	at jadx.core.codegen.InsnGen.makeInsnBody(InsnGen.java:418)
                                        	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:303)
                                        	... 35 more
                                        */
                                    /*
                                        Method dump skipped, instruction units count: 271
                                        To view this dump add '--comments-level debug' option
                                    */
                                    throw new UnsupportedOperationException("Method not decompiled: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt$SettingsScreen$2$1$2.AnonymousClass1.C00461.invoke(androidx.compose.material3.SingleChoiceSegmentedButtonRowScope, androidx.compose.runtime.Composer, int):void");
                                }

                                /* JADX INFO: Access modifiers changed from: private */
                                public static final Unit invoke$lambda$2$lambda$1$lambda$0(Context context, ManagerThemeChoice managerThemeChoice) {
                                    ManagerThemeState.INSTANCE.select(context, managerThemeChoice);
                                    return Unit.INSTANCE;
                                }
                            }

                            public final void invoke(ColumnScope columnScope, Composer composer, int i) {
                                Intrinsics.checkNotNullParameter(columnScope, "$this$ManagerCard");
                                if ((i & 17) == 16 && composer.getSkipping()) {
                                    composer.skipToGroupEnd();
                                    return;
                                }
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(-387019568, i, -1, "com.yefeng.majmax.hookprobe.manager.SettingsScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous> (SettingsScreen.kt:73)");
                                }
                                TextKt.Text--4IGK_g(ManagerLanguageKt.tr(this.$language, "主题", "Theme", "テーマ"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getTitleMedium(), composer, 0, 0, 65534);
                                SegmentedButtonKt.SingleChoiceSegmentedButtonRow-uFdPcIQ(IntrinsicKt.height(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), IntrinsicSize.Min), 0.0f, ComposableLambdaKt.rememberComposableLambda(-1645733733, true, new C00461(this.$theme, this.$context, this.$language), composer, 54), composer, 390, 2);
                                TextKt.Text--4IGK_g(ManagerLanguageKt.tr(this.$language, "当前：", "Current: ", "現在：") + this.$theme.describe(this.$language, this.$systemDark), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getBodySmall(), composer, 0, 0, 65530);
                                TextKt.Text--4IGK_g(ManagerLanguageKt.tr(this.$language, "仅影响本管理应用；悬浮窗与游戏内面板使用各自的深色主题。", "Affects this manager app only; the floating window and in-game panel keep their own dark themes.", "この管理アプリのみに適用されます。フローティングウィンドウとゲーム内パネルはそれぞれのダークテーマを使用します。"), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getBodySmall(), composer, 0, 0, 65530);
                                DividerKt.HorizontalDivider-9IZ8Weo((Modifier) null, 0.0f, 0L, composer, 0, 7);
                                String strTr = ManagerLanguageKt.tr(this.$language, "界面语言", "Interface language", "表示言語");
                                String strDescribe = ManagerLanguageKt.describe(this.$languageChoice, this.$language);
                                ImageVector language = LanguageKt.getLanguage(Icons.INSTANCE.getDefault());
                                composer.startReplaceGroup(-168607865);
                                boolean zChanged = composer.changed(this.$showLanguage$delegate);
                                final MutableState<Boolean> mutableState = this.$showLanguage$delegate;
                                Object objRememberedValue = composer.rememberedValue();
                                if (zChanged || objRememberedValue == Composer.Companion.getEmpty()) {
                                    objRememberedValue = 
                                    /*  JADX ERROR: Method code generation error
                                        jadx.core.utils.exceptions.CodegenException: Error generate insn: 0x0162: CONSTRUCTOR (r6v3 'objRememberedValue' java.lang.Object) = (r0v1 'mutableState' androidx.compose.runtime.MutableState<java.lang.Boolean> A[DONT_INLINE]) A[MD:(androidx.compose.runtime.MutableState):void (m)] (LINE:92) call: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt$SettingsScreen$2$1$2$1$$ExternalSyntheticLambda0.<init>(androidx.compose.runtime.MutableState):void type: CONSTRUCTOR in method: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt$SettingsScreen$2$1$2.1.invoke(androidx.compose.foundation.layout.ColumnScope, androidx.compose.runtime.Composer, int):void, file: E:\xitongwenjianjitubiaoshipin\wendang\shipin\deepseek-harness\default-workspace\.recovery-tools\classes2.dex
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
                                        Caused by: jadx.core.utils.exceptions.JadxRuntimeException: Expected class to be processed at this point, class: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt$SettingsScreen$2$1$2$1$$ExternalSyntheticLambda0, state: NOT_LOADED
                                        	at jadx.core.dex.nodes.ClassNode.ensureProcessed(ClassNode.java:315)
                                        	at jadx.core.codegen.InsnGen.inlineAnonymousConstructor(InsnGen.java:807)
                                        	at jadx.core.codegen.InsnGen.makeConstructor(InsnGen.java:730)
                                        	at jadx.core.codegen.InsnGen.makeInsnBody(InsnGen.java:418)
                                        	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:303)
                                        	... 25 more
                                        */
                                    /*
                                        Method dump skipped, instruction units count: 390
                                        To view this dump add '--comments-level debug' option
                                    */
                                    throw new UnsupportedOperationException("Method not decompiled: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt$SettingsScreen$2$1$2.AnonymousClass1.invoke(androidx.compose.foundation.layout.ColumnScope, androidx.compose.runtime.Composer, int):void");
                                }

                                /* JADX INFO: Access modifiers changed from: private */
                                public static final Unit invoke$lambda$1$lambda$0(MutableState mutableState) {
                                    SettingsScreenKt.SettingsScreen$lambda$3(mutableState, true);
                                    return Unit.INSTANCE;
                                }
                            }

                            public final void invoke(ColumnScope columnScope, Composer composer, int i) {
                                Intrinsics.checkNotNullParameter(columnScope, "$this$managerSection");
                                if ((i & 17) != 16 || !composer.getSkipping()) {
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventStart(-959970799, i, -1, "com.yefeng.majmax.hookprobe.manager.SettingsScreen.<anonymous>.<anonymous>.<anonymous> (SettingsScreen.kt:71)");
                                    }
                                    SettingsScreenKt.SettingsGroupTitle(ManagerLanguageKt.tr(managerLanguage, "外观", "Appearance", "外観"), composer, 0);
                                    ManagerLayoutKt.ManagerCard(null, null, null, ComposableLambdaKt.rememberComposableLambda(-387019568, true, new AnonymousClass1(managerLanguage, managerThemeChoice, z, managerLanguageChoice, mutableState, context), composer, 54), composer, 3072, 7);
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventEnd();
                                        return;
                                    }
                                    return;
                                }
                                composer.skipToGroupEnd();
                            }
                        }));
                        ManagerLayoutKt.managerSection(lazyListScope, "updates-heading", ComposableLambdaKt.composableLambdaInstance(306099986, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt$SettingsScreen$2$1$3
                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(ColumnScope columnScope, Composer composer, int i) {
                                Intrinsics.checkNotNullParameter(columnScope, "$this$managerSection");
                                if ((i & 17) != 16 || !composer.getSkipping()) {
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventStart(306099986, i, -1, "com.yefeng.majmax.hookprobe.manager.SettingsScreen.<anonymous>.<anonymous>.<anonymous> (SettingsScreen.kt:95)");
                                    }
                                    Alignment.Vertical centerVertically = Alignment.Companion.getCenterVertically();
                                    Arrangement.Horizontal horizontal = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(12));
                                    ManagerLanguage managerLanguage2 = managerLanguage;
                                    UpdateState updateState2 = updateState;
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
                                    RowScope rowScope = RowScopeInstance.INSTANCE;
                                    SettingsScreenKt.SettingsGroupTitle(ManagerLanguageKt.tr(managerLanguage2, "更新与下载", "Updates and downloads", "更新とダウンロード"), composer, 0);
                                    composer.startReplaceGroup(-168597402);
                                    if (updateState2 instanceof UpdateState.Available) {
                                        ManagerLayoutKt.ManagerBadge(ManagerLanguageKt.tr(managerLanguage2, "有新版本", "Update available", "更新あり"), false, BadgeTone.Warning, composer, AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP, 2);
                                    }
                                    composer.endReplaceGroup();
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
                        }));
                        ManagerLayoutKt.managerSection(lazyListScope, "application-update", ComposableLambdaKt.composableLambdaInstance(1572170771, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt$SettingsScreen$2$1$4
                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(ColumnScope columnScope, Composer composer, int i) {
                                Intrinsics.checkNotNullParameter(columnScope, "$this$managerSection");
                                if ((i & 17) == 16 && composer.getSkipping()) {
                                    composer.skipToGroupEnd();
                                    return;
                                }
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(1572170771, i, -1, "com.yefeng.majmax.hookprobe.manager.SettingsScreen.<anonymous>.<anonymous>.<anonymous> (SettingsScreen.kt:101)");
                                }
                                MainActivityKt.AppUpdateCard(updateState, function0, composer, 0);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            }
                        }));
                        ManagerLayoutKt.managerSection(lazyListScope, "catalog", ComposableSingletons$SettingsScreenKt.INSTANCE.m3511getLambda1$MajsoulHookProbe_arm64Release());
                        ManagerLayoutKt.managerSection(lazyListScope, "connection", ComposableSingletons$SettingsScreenKt.INSTANCE.m3512getLambda2$MajsoulHookProbe_arm64Release());
                        ManagerLayoutKt.managerSection(lazyListScope, "advanced", ComposableLambdaKt.composableLambdaInstance(1075415830, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt$SettingsScreen$2$1$5
                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(ColumnScope columnScope, Composer composer, int i) {
                                Intrinsics.checkNotNullParameter(columnScope, "$this$managerSection");
                                if ((i & 17) != 16 || !composer.getSkipping()) {
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventStart(1075415830, i, -1, "com.yefeng.majmax.hookprobe.manager.SettingsScreen.<anonymous>.<anonymous>.<anonymous> (SettingsScreen.kt:105)");
                                    }
                                    SettingsScreenKt.SettingsGroupTitle(ManagerLanguageKt.tr(managerLanguage, "高级工具", "Advanced tools", "高度なツール"), composer, 0);
                                    final ManagerLanguage managerLanguage2 = managerLanguage;
                                    final Function0<Unit> function4 = function1;
                                    final MutableState<EmbeddingInspection> mutableState3 = mutableState2;
                                    ManagerLayoutKt.ManagerCard(null, null, null, ComposableLambdaKt.rememberComposableLambda(1648367061, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt$SettingsScreen$2$1$5.1
                                        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                            invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                            return Unit.INSTANCE;
                                        }

                                        public final void invoke(ColumnScope columnScope2, Composer composer2, int i2) {
                                            Intrinsics.checkNotNullParameter(columnScope2, "$this$ManagerCard");
                                            if ((i2 & 17) != 16 || !composer2.getSkipping()) {
                                                if (ComposerKt.isTraceInProgress()) {
                                                    ComposerKt.traceEventStart(1648367061, i2, -1, "com.yefeng.majmax.hookprobe.manager.SettingsScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous> (SettingsScreen.kt:107)");
                                                }
                                                String strTr = ManagerLanguageKt.tr(managerLanguage2, "LSPatch 嵌入模块", "LSPatch module embedding", "LSPatch 埋め込み");
                                                String strEmbeddedSummary = SettingsScreenKt.embeddedSummary(SettingsScreenKt.SettingsScreen$lambda$5(mutableState3), managerLanguage2);
                                                ImageVector extension = ExtensionKt.getExtension(Icons.INSTANCE.getDefault());
                                                Function0<Unit> function5 = function4;
                                                final ManagerLanguage managerLanguage3 = managerLanguage2;
                                                ManagerLayoutKt.ManagerSettingRow(strTr, strEmbeddedSummary, extension, function5, ComposableLambdaKt.rememberComposableLambda(458565773, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt.SettingsScreen.2.1.5.1.1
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
                                                            ComposerKt.traceEventStart(458565773, i3, -1, "com.yefeng.majmax.hookprobe.manager.SettingsScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (SettingsScreen.kt:109)");
                                                        }
                                                        ManagerLayoutKt.ManagerBadge(ManagerLanguageKt.tr(managerLanguage3, "实验性", "Experimental", "試験的"), false, BadgeTone.Warning, composer3, AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP, 2);
                                                        if (ComposerKt.isTraceInProgress()) {
                                                            ComposerKt.traceEventEnd();
                                                        }
                                                    }
                                                }, composer2, 54), composer2, 24576, 0);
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
                        ManagerLayoutKt.managerSection(lazyListScope, "about", ComposableLambdaKt.composableLambdaInstance(-1953480681, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt$SettingsScreen$2$1$6
                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(ColumnScope columnScope, Composer composer, int i) {
                                Intrinsics.checkNotNullParameter(columnScope, "$this$managerSection");
                                if ((i & 17) != 16 || !composer.getSkipping()) {
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventStart(-1953480681, i, -1, "com.yefeng.majmax.hookprobe.manager.SettingsScreen.<anonymous>.<anonymous>.<anonymous> (SettingsScreen.kt:113)");
                                    }
                                    SettingsScreenKt.SettingsGroupTitle(ManagerLanguageKt.tr(managerLanguage, "关于", "About", "このアプリについて"), composer, 0);
                                    final ManagerLanguage managerLanguage2 = managerLanguage;
                                    final Function0<Unit> function4 = function2;
                                    final Function0<Unit> function5 = function3;
                                    ManagerLayoutKt.ManagerCard(null, null, null, ComposableLambdaKt.rememberComposableLambda(-1380529450, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt$SettingsScreen$2$1$6.1
                                        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                            invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                            return Unit.INSTANCE;
                                        }

                                        public final void invoke(ColumnScope columnScope2, Composer composer2, int i2) {
                                            Intrinsics.checkNotNullParameter(columnScope2, "$this$ManagerCard");
                                            if ((i2 & 17) != 16 || !composer2.getSkipping()) {
                                                if (ComposerKt.isTraceInProgress()) {
                                                    ComposerKt.traceEventStart(-1380529450, i2, -1, "com.yefeng.majmax.hookprobe.manager.SettingsScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous> (SettingsScreen.kt:115)");
                                                }
                                                ManagerLayoutKt.ManagerSettingRow(ManagerLanguageKt.tr(managerLanguage2, "关于雀魂 Max Hook", "About Majsoul Max Hook", "雀魂 Max Hook について"), null, InfoKt.getInfo(Icons.INSTANCE.getDefault()), function4, null, composer2, 0, 18);
                                                DividerKt.HorizontalDivider-9IZ8Weo((Modifier) null, 0.0f, 0L, composer2, 0, 7);
                                                ManagerLayoutKt.ManagerSettingRow(ManagerLanguageKt.tr(managerLanguage2, "开源许可", "Open-source licenses", "オープンソースライセンス"), null, ArticleKt.getArticle(Icons.AutoMirrored.Filled.INSTANCE), function5, null, composer2, 0, 18);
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
                        return Unit.INSTANCE;
                    }

                    /* JADX INFO: Access modifiers changed from: private */
                    public static final Unit SettingsScreen$lambda$11$lambda$10(MutableState mutableState) {
                        SettingsScreen$lambda$3(mutableState, false);
                        return Unit.INSTANCE;
                    }

                    /* JADX INFO: Access modifiers changed from: private */
                    public static final void SettingsGroupTitle(final String str, Composer composer, final int i) {
                        int i2;
                        Composer composer2;
                        Composer composerStartRestartGroup = composer.startRestartGroup(1139717711);
                        if ((i & 6) == 0) {
                            i2 = (composerStartRestartGroup.changed(str) ? 4 : 2) | i;
                        } else {
                            i2 = i;
                        }
                        if ((i2 & 3) != 2 || !composerStartRestartGroup.getSkipping()) {
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(1139717711, i2, -1, "com.yefeng.majmax.hookprobe.manager.SettingsGroupTitle (SettingsScreen.kt:127)");
                            }
                            composer2 = composerStartRestartGroup;
                            TextKt.Text--4IGK_g(str, (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getPrimary-0d7_KjU(), 0L, (FontStyle) null, FontWeight.INSTANCE.getSemiBold(), (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composerStartRestartGroup, MaterialTheme.$stable).getLabelLarge(), composer2, (i2 & 14) | ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE, 0, 65498);
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        } else {
                            composerStartRestartGroup.skipToGroupEnd();
                            composer2 = composerStartRestartGroup;
                        }
                        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
                        if (scopeUpdateScopeEndRestartGroup != null) {
                            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt$$ExternalSyntheticLambda0
                                public final Object invoke(Object obj, Object obj2) {
                                    return SettingsScreenKt.SettingsGroupTitle$lambda$13(str, i, (Composer) obj, ((Integer) obj2).intValue());
                                }
                            });
                        }
                    }

                    /* JADX INFO: Access modifiers changed from: private */
                    public static final String embeddedSummary(EmbeddingInspection embeddingInspection, ManagerLanguage managerLanguage) {
                        EmbeddedStatus status = embeddingInspection != null ? embeddingInspection.getStatus() : null;
                        int i = status == null ? -1 : WhenMappings.$EnumSwitchMapping$0[status.ordinal()];
                        if (i == -1) {
                            return ManagerLanguageKt.tr(managerLanguage, "正在检查嵌入状态…", "Checking embedding status…", "埋め込み状態を確認中…");
                        }
                        if (i == 1) {
                            return ManagerLanguageKt.tr(managerLanguage, "已嵌入雀魂 Max Hook", "Majsoul Max Hook is embedded", "雀魂 Max Hook 埋め込み済み");
                        }
                        if (i == 2) {
                            return ManagerLanguageKt.tr(managerLanguage, "未安装目标应用", "Target app not installed", "対象アプリがありません");
                        }
                        if (i == 3) {
                            return ManagerLanguageKt.tr(managerLanguage, "尚未嵌入模块", "No embedded module", "モジュール未埋め込み");
                        }
                        if (i == 4) {
                            return ManagerLanguageKt.tr(managerLanguage, "无法读取嵌入状态", "Unable to read embedding status", "埋め込み状態を読めません");
                        }
                        return ManagerLanguageKt.tr(managerLanguage, "已安装 LSPatch，可嵌入或更新模块", "LSPatch present; embed or update modules", "LSPatch あり、埋め込み・更新が可能");
                    }

                    public static final void ManagerLanguageDialog(final Function0<Unit> function0, Composer composer, final int i) {
                        int i2;
                        Composer composer2;
                        Intrinsics.checkNotNullParameter(function0, "onDismiss");
                        Composer composerStartRestartGroup = composer.startRestartGroup(1952440623);
                        if ((i & 6) == 0) {
                            i2 = (composerStartRestartGroup.changedInstance(function0) ? 4 : 2) | i;
                        } else {
                            i2 = i;
                        }
                        if ((i2 & 3) != 2 || !composerStartRestartGroup.getSkipping()) {
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(1952440623, i2, -1, "com.yefeng.majmax.hookprobe.manager.ManagerLanguageDialog (SettingsScreen.kt:142)");
                            }
                            CompositionLocal localContext = AndroidCompositionLocals_androidKt.getLocalContext();
                            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC:CompositionLocal.kt#9igjgp");
                            Object objConsume = composerStartRestartGroup.consume(localContext);
                            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                            final ManagerLanguage managerLanguage = ManagerLanguageKt.managerLanguage();
                            composer2 = composerStartRestartGroup;
                            AndroidAlertDialog_androidKt.AlertDialog-Oix01E0(function0, ComposableLambdaKt.rememberComposableLambda(601306087, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt.ManagerLanguageDialog.1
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
                                        ComposerKt.traceEventStart(601306087, i3, -1, "com.yefeng.majmax.hookprobe.manager.ManagerLanguageDialog.<anonymous> (SettingsScreen.kt:178)");
                                    }
                                    Function0<Unit> function1 = function0;
                                    final ManagerLanguage managerLanguage2 = managerLanguage;
                                    ButtonKt.TextButton(function1, (Modifier) null, false, (Shape) null, (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, (PaddingValues) null, (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(1865397002, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt.ManagerLanguageDialog.1.1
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
                                                ComposerKt.traceEventStart(1865397002, i4, -1, "com.yefeng.majmax.hookprobe.manager.ManagerLanguageDialog.<anonymous>.<anonymous> (SettingsScreen.kt:178)");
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
                            }, composerStartRestartGroup, 54), (Modifier) null, (Function2) null, (Function2) null, ComposableLambdaKt.rememberComposableLambda(795455587, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt.ManagerLanguageDialog.2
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
                                        ComposerKt.traceEventStart(795455587, i3, -1, "com.yefeng.majmax.hookprobe.manager.ManagerLanguageDialog.<anonymous> (SettingsScreen.kt:147)");
                                    }
                                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage, "界面语言", "Interface language", "表示言語"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer3, 0, 0, 131070);
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventEnd();
                                    }
                                }
                            }, composerStartRestartGroup, 54), ComposableLambdaKt.rememberComposableLambda(1917734786, true, new AnonymousClass3(ManagerLanguageKt.managerLanguageChoice(), managerLanguage, (Context) objConsume), composerStartRestartGroup, 54), (Shape) null, 0L, 0L, 0L, 0L, 0.0f, (DialogProperties) null, composer2, (i2 & 14) | 1769520, 0, 16284);
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        } else {
                            composerStartRestartGroup.skipToGroupEnd();
                            composer2 = composerStartRestartGroup;
                        }
                        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
                        if (scopeUpdateScopeEndRestartGroup != null) {
                            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt$$ExternalSyntheticLambda2
                                public final Object invoke(Object obj, Object obj2) {
                                    return SettingsScreenKt.ManagerLanguageDialog$lambda$14(function0, i, (Composer) obj, ((Integer) obj2).intValue());
                                }
                            });
                        }
                    }

                    /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt$ManagerLanguageDialog$3, reason: invalid class name */
                    /* JADX INFO: compiled from: SettingsScreen.kt */
                    @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
                    static final class AnonymousClass3 implements Function2<Composer, Integer, Unit> {
                        final /* synthetic */ Context $context;
                        final /* synthetic */ ManagerLanguage $language;
                        final /* synthetic */ ManagerLanguageChoice $selected;

                        AnonymousClass3(ManagerLanguageChoice managerLanguageChoice, ManagerLanguage managerLanguage, Context context) {
                            this.$selected = managerLanguageChoice;
                            this.$language = managerLanguage;
                            this.$context = context;
                        }

                        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                            invoke((Composer) obj, ((Number) obj2).intValue());
                            return Unit.INSTANCE;
                        }

                        /* JADX WARN: Multi-variable type inference failed */
                        public final void invoke(Composer composer, int i) {
                            ManagerLanguage managerLanguage;
                            Composer composer2 = composer;
                            int i2 = 2;
                            if ((i & 3) == 2 && composer.getSkipping()) {
                                composer.skipToGroupEnd();
                                return;
                            }
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(1917734786, i, -1, "com.yefeng.majmax.hookprobe.manager.ManagerLanguageDialog.<anonymous> (SettingsScreen.kt:149)");
                            }
                            int i3 = 0;
                            int i4 = 1;
                            Modifier modifierSelectableGroup = SelectableGroupKt.selectableGroup(ScrollKt.verticalScroll$default(Modifier.Companion, ScrollKt.rememberScrollState(0, composer2, 0, 1), false, (FlingBehavior) null, false, 14, (Object) null));
                            Arrangement.Vertical vertical = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(8));
                            ManagerLanguageChoice managerLanguageChoice = this.$selected;
                            ManagerLanguage managerLanguage2 = this.$language;
                            final Context context = this.$context;
                            ComposerKt.sourceInformationMarkerStart(composer2, -483455358, "CC(Column)P(2,3,1)86@4330L61,87@4396L133:Column.kt#2w3rfo");
                            MeasurePolicy measurePolicyColumnMeasurePolicy = ColumnKt.columnMeasurePolicy(vertical, Alignment.Companion.getStart(), composer2, 6);
                            int i5 = -1323940314;
                            String str = "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh";
                            ComposerKt.sourceInformationMarkerStart(composer2, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                            int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composer2, 0);
                            CompositionLocalMap currentCompositionLocalMap = composer.getCurrentCompositionLocalMap();
                            Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composer2, modifierSelectableGroup);
                            Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
                            String str2 = "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp";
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
                            composer2.startReplaceGroup(1640024852);
                            for (final ManagerLanguageChoice managerLanguageChoice2 : ManagerLanguageChoice.getEntries()) {
                                Modifier modifier = SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, i4, (Object) null), Dp.m2987constructorimpl(48), 0.0f, i2, (Object) null);
                                boolean z = managerLanguageChoice == managerLanguageChoice2 ? i4 : i3;
                                Role roleM2246boximpl = Role.m2246boximpl(Role.INSTANCE.m2257getRadioButtono7Vup1c());
                                composer2.startReplaceGroup(1518062773);
                                boolean zChangedInstance = composer2.changedInstance(context) | composer2.changed(managerLanguageChoice2);
                                Object objRememberedValue = composer.rememberedValue();
                                if (zChangedInstance || objRememberedValue == Composer.Companion.getEmpty()) {
                                    objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt$ManagerLanguageDialog$3$$ExternalSyntheticLambda0
                                        public final Object invoke() {
                                            return SettingsScreenKt.AnonymousClass3.invoke$lambda$4$lambda$3$lambda$1$lambda$0(context, managerLanguageChoice2);
                                        }
                                    };
                                    composer2.updateRememberedValue(objRememberedValue);
                                }
                                composer.endReplaceGroup();
                                Modifier modifier2 = PaddingKt.padding-VpY3zN4$default(SelectableKt.selectable-XHw0xAI$default(modifier, z, false, roleM2246boximpl, (Function0) objRememberedValue, 2, (Object) null), 0.0f, Dp.m2987constructorimpl(4), i4, (Object) null);
                                Alignment.Vertical centerVertically = Alignment.Companion.getCenterVertically();
                                Arrangement.Horizontal horizontal = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(12));
                                ComposerKt.sourceInformationMarkerStart(composer2, 693286680, "CC(Row)P(2,1,3)99@5018L58,100@5081L130:Row.kt#2w3rfo");
                                MeasurePolicy measurePolicyRowMeasurePolicy = RowKt.rowMeasurePolicy(horizontal, centerVertically, composer2, 54);
                                ComposerKt.sourceInformationMarkerStart(composer2, i5, str);
                                int currentCompositeKeyHash2 = ComposablesKt.getCurrentCompositeKeyHash(composer2, i3);
                                CompositionLocalMap currentCompositionLocalMap2 = composer.getCurrentCompositionLocalMap();
                                Modifier modifierMaterializeModifier2 = ComposedModifierKt.materializeModifier(composer2, modifier2);
                                Function0<ComposeUiNode> constructor2 = ComposeUiNode.INSTANCE.getConstructor();
                                ComposerKt.sourceInformationMarkerStart(composer2, -692256719, str2);
                                if (!(composer.getApplier() instanceof Applier)) {
                                    ComposablesKt.invalidApplier();
                                }
                                composer.startReusableNode();
                                if (composer.getInserting()) {
                                    composer2.createNode(constructor2);
                                } else {
                                    composer.useNode();
                                }
                                Composer composer4 = Updater.constructor-impl(composer);
                                Updater.set-impl(composer4, measurePolicyRowMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                                Updater.set-impl(composer4, currentCompositionLocalMap2, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                                Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash2 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                                if (composer4.getInserting() || !Intrinsics.areEqual(composer4.rememberedValue(), Integer.valueOf(currentCompositeKeyHash2))) {
                                    composer4.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                                    composer4.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
                                }
                                Updater.set-impl(composer4, modifierMaterializeModifier2, ComposeUiNode.INSTANCE.getSetModifier());
                                ComposerKt.sourceInformationMarkerStart(composer2, -407840262, "C101@5126L9:Row.kt#2w3rfo");
                                RowScope rowScope = RowScopeInstance.INSTANCE;
                                RadioButtonKt.RadioButton(managerLanguageChoice == managerLanguageChoice2 ? i4 : i3, (Function0) null, (Modifier) null, false, (RadioButtonColors) null, (MutableInteractionSource) null, composer, 48, 60);
                                TextKt.Text--4IGK_g(ManagerLanguageKt.describe(managerLanguageChoice2, managerLanguage2), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer2, MaterialTheme.$stable).getBodyLarge(), composer, 0, 0, 65534);
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                composer.endNode();
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                composer2 = composer;
                                str2 = str2;
                                str = str;
                                i5 = -1323940314;
                                context = context;
                                managerLanguageChoice = managerLanguageChoice;
                                managerLanguage2 = managerLanguage2;
                                i4 = 1;
                                i3 = i3;
                                i2 = i2;
                            }
                            ManagerLanguage managerLanguage3 = managerLanguage2;
                            ManagerLanguageChoice managerLanguageChoice3 = managerLanguageChoice;
                            composer.endReplaceGroup();
                            DividerKt.HorizontalDivider-9IZ8Weo((Modifier) null, 0.0f, 0L, composer, 0, 7);
                            composer.startReplaceGroup(1640047507);
                            if (managerLanguageChoice3 == ManagerLanguageChoice.SYSTEM) {
                                managerLanguage = managerLanguage3;
                                TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage3, "默认“跟随系统”，按系统语言自动选择：日语 → 日文，中文 → 简体或繁体中文（繁体地区用繁体），其他语言 → 英文。也可以手动固定为某一种语言，固定后不再跟随系统变化。", "The default is “Follow system”: Japanese → Japanese, Chinese → Simplified or Traditional (Traditional for Traditional regions), anything else → English. You can also pin one language; a pinned language stops following the system.", "初期値は「システムに従う」で、システム言語に応じて自動で選ばれます：日本語 → 日本語、中国語 → 簡体字または繁体字中国語（繁体字の地域では繁体字）、その他 → 英語。特定の言語に固定することもでき、固定後はシステムの変更に従いません。"), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getBodySmall(), composer, 0, 0, 65530);
                            } else {
                                managerLanguage = managerLanguage3;
                            }
                            composer.endReplaceGroup();
                            ManagerLanguage managerLanguage4 = managerLanguage;
                            TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage4, "管理应用、系统浮窗、推荐面板和游戏内助手菜单共用此语言；切换后自动保存，已显示的界面随即更新。助手行为、服务开关和显示模式不变。", "The manager, floating window, recommendation panel and in-game assistant menu share this language. The choice is saved automatically and visible interfaces update immediately. Assistant behaviour, service switches and display mode stay unchanged.", "管理アプリ、フローティングウィンドウ、推奨パネル、ゲーム内アシストメニューで共通の言語です。選択は自動保存され、表示中の画面にもすぐに反映されます。アシストの動作、サービスのオン・オフ、表示モードは変わりません。"), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getBodySmall(), composer, 0, 0, 65530);
                            TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage4, "游戏本体文字、牌面图形、模型文件名和未知诊断保留原文；助手生成的已知状态和提示会按所选语言显示。", "Game-owned text, tile graphics, model filenames and unknown diagnostics keep their original form. Known status messages and hints generated by the assistant use the selected language.", "ゲーム本体の文字、牌の画像、モデルのファイル名、未知の診断情報は原文を保持します。アシストが生成する既知の状態やヒントは選択した言語で表示されます。"), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getBodySmall(), composer, 0, 0, 65530);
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
                        public static final Unit invoke$lambda$4$lambda$3$lambda$1$lambda$0(Context context, ManagerLanguageChoice managerLanguageChoice) {
                            ManagerLanguageState.INSTANCE.select(context, managerLanguageChoice);
                            return Unit.INSTANCE;
                        }
                    }

                    public static final void ManagerLicensesDialog(final Function0<Unit> function0, Composer composer, final int i) {
                        int i2;
                        Composer composer2;
                        Intrinsics.checkNotNullParameter(function0, "onDismiss");
                        Composer composerStartRestartGroup = composer.startRestartGroup(83378473);
                        if ((i & 6) == 0) {
                            i2 = (composerStartRestartGroup.changedInstance(function0) ? 4 : 2) | i;
                        } else {
                            i2 = i;
                        }
                        if ((i2 & 3) != 2 || !composerStartRestartGroup.getSkipping()) {
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(83378473, i2, -1, "com.yefeng.majmax.hookprobe.manager.ManagerLicensesDialog (SettingsScreen.kt:182)");
                            }
                            final ManagerLanguage managerLanguage = ManagerLanguageKt.managerLanguage();
                            final String strRememberManagerLicense = ManagerUiAssetsKt.rememberManagerLicense(new String[]{"licenses/Akagi-NOTICE.txt", "licenses/Akagi-LICENSE.txt", "licenses/Mortal-NOTICE.txt", "licenses/Mortal-LICENSE.txt", "licenses/LSPatch-NOTICE.txt", "licenses/LSPatch-LICENSE.txt", "licenses/LSPatch-THIRD-PARTY-LICENSES.txt"}, composerStartRestartGroup, 0);
                            composer2 = composerStartRestartGroup;
                            AndroidAlertDialog_androidKt.AlertDialog-Oix01E0(function0, ComposableLambdaKt.rememberComposableLambda(-1267756063, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt.ManagerLicensesDialog.1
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
                                        ComposerKt.traceEventStart(-1267756063, i3, -1, "com.yefeng.majmax.hookprobe.manager.ManagerLicensesDialog.<anonymous> (SettingsScreen.kt:190)");
                                    }
                                    Function0<Unit> function1 = function0;
                                    final ManagerLanguage managerLanguage2 = managerLanguage;
                                    ButtonKt.TextButton(function1, (Modifier) null, false, (Shape) null, (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, (PaddingValues) null, (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(-3665148, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt.ManagerLicensesDialog.1.1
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
                                                ComposerKt.traceEventStart(-3665148, i4, -1, "com.yefeng.majmax.hookprobe.manager.ManagerLicensesDialog.<anonymous>.<anonymous> (SettingsScreen.kt:190)");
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
                            }, composerStartRestartGroup, 54), (Modifier) null, (Function2) null, (Function2) null, ComposableLambdaKt.rememberComposableLambda(-1073606563, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt.ManagerLicensesDialog.2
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
                                        ComposerKt.traceEventStart(-1073606563, i3, -1, "com.yefeng.majmax.hookprobe.manager.ManagerLicensesDialog.<anonymous> (SettingsScreen.kt:188)");
                                    }
                                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage, "开源许可", "Open-source licenses", "オープンソースライセンス"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer3, 0, 0, 131070);
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventEnd();
                                    }
                                }
                            }, composerStartRestartGroup, 54), ComposableLambdaKt.rememberComposableLambda(48672636, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt.ManagerLicensesDialog.3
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
                                        ComposerKt.traceEventStart(48672636, i3, -1, "com.yefeng.majmax.hookprobe.manager.ManagerLicensesDialog.<anonymous> (SettingsScreen.kt:189)");
                                    }
                                    TextKt.Text--4IGK_g(strRememberManagerLicense, ScrollKt.verticalScroll$default(Modifier.Companion, ScrollKt.rememberScrollState(0, composer3, 0, 1), false, (FlingBehavior) null, false, 14, (Object) null), 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer3, MaterialTheme.$stable).getBodySmall(), composer3, 0, 0, 65532);
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventEnd();
                                    }
                                }
                            }, composerStartRestartGroup, 54), (Shape) null, 0L, 0L, 0L, 0L, 0.0f, (DialogProperties) null, composer2, (i2 & 14) | 1769520, 0, 16284);
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        } else {
                            composerStartRestartGroup.skipToGroupEnd();
                            composer2 = composerStartRestartGroup;
                        }
                        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
                        if (scopeUpdateScopeEndRestartGroup != null) {
                            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.SettingsScreenKt$$ExternalSyntheticLambda1
                                public final Object invoke(Object obj, Object obj2) {
                                    return SettingsScreenKt.ManagerLicensesDialog$lambda$15(function0, i, (Composer) obj, ((Integer) obj2).intValue());
                                }
                            });
                        }
                    }
                }
