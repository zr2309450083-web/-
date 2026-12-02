package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import androidx.compose.foundation.interaction.MutableInteractionSource;
import androidx.compose.foundation.layout.Arrangement;
import androidx.compose.foundation.layout.ColumnKt;
import androidx.compose.foundation.layout.ColumnScope;
import androidx.compose.foundation.layout.ColumnScopeInstance;
import androidx.compose.foundation.layout.PaddingValues;
import androidx.compose.material3.AndroidMenu_androidKt;
import androidx.compose.material3.MaterialTheme;
import androidx.compose.material3.MenuItemColors;
import androidx.compose.material3.RadioButtonColors;
import androidx.compose.material3.RadioButtonKt;
import androidx.compose.material3.TextKt;
import androidx.compose.runtime.Applier;
import androidx.compose.runtime.ComposablesKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.CompositionLocalMap;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.Updater;
import androidx.compose.runtime.internal.ComposableLambdaKt;
import androidx.compose.ui.Alignment;
import androidx.compose.ui.ComposedModifierKt;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.layout.MeasurePolicy;
import androidx.compose.ui.node.ComposeUiNode;
import androidx.compose.ui.text.TextStyle;
import androidx.compose.ui.text.font.FontFamily;
import androidx.compose.ui.text.font.FontStyle;
import androidx.compose.ui.text.font.FontWeight;
import androidx.compose.ui.text.style.TextAlign;
import androidx.compose.ui.text.style.TextDecoration;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ModuleEmbeddingScreen.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
final class ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$2$4 implements Function3<ColumnScope, Composer, Integer, Unit> {
    final /* synthetic */ Context $context;
    final /* synthetic */ MutableState<Boolean> $exportLaunchError$delegate;
    final /* synthetic */ ManagerLanguage $language;
    final /* synthetic */ MutableState<String> $selected$delegate;
    final /* synthetic */ EmbeddingTarget $target;
    final /* synthetic */ MutableState<Boolean> $targetsOpen$delegate;

    ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$2$4(Context context, MutableState<String> mutableState, ManagerLanguage managerLanguage, MutableState<Boolean> mutableState2, MutableState<Boolean> mutableState3, EmbeddingTarget embeddingTarget) {
        this.$context = context;
        this.$selected$delegate = mutableState;
        this.$language = managerLanguage;
        this.$targetsOpen$delegate = mutableState2;
        this.$exportLaunchError$delegate = mutableState3;
        this.$target = embeddingTarget;
    }

    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
        invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
        return Unit.INSTANCE;
    }

    public final void invoke(ColumnScope columnScope, Composer composer, int i) {
        Intrinsics.checkNotNullParameter(columnScope, "$this$DropdownMenu");
        if ((i & 17) != 16 || !composer.getSkipping()) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(156923513, i, -1, "com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (ModuleEmbeddingScreen.kt:214)");
            }
            List<EmbeddingTarget> all = EmbeddingTargets.INSTANCE.getAll();
            final Context context = this.$context;
            final MutableState<String> mutableState = this.$selected$delegate;
            final ManagerLanguage managerLanguage = this.$language;
            MutableState<Boolean> mutableState2 = this.$targetsOpen$delegate;
            MutableState<Boolean> mutableState3 = this.$exportLaunchError$delegate;
            final EmbeddingTarget embeddingTarget = this.$target;
            for (final EmbeddingTarget embeddingTarget2 : all) {
                Function2 function2RememberComposableLambda = ComposableLambdaKt.rememberComposableLambda(1401026874, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$2$4$1$1
                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                        invoke((Composer) obj, ((Number) obj2).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(Composer composer2, int i2) {
                        if ((i2 & 3) != 2 || !composer2.getSkipping()) {
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(1401026874, i2, -1, "com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (ModuleEmbeddingScreen.kt:217)");
                            }
                            EmbeddingTarget embeddingTarget3 = embeddingTarget2;
                            ManagerLanguage managerLanguage2 = managerLanguage;
                            ComposerKt.sourceInformationMarkerStart(composer2, -483455358, "CC(Column)P(2,3,1)86@4330L61,87@4396L133:Column.kt#2w3rfo");
                            Modifier modifier = Modifier.Companion;
                            MeasurePolicy measurePolicyColumnMeasurePolicy = ColumnKt.columnMeasurePolicy(Arrangement.INSTANCE.getTop(), Alignment.Companion.getStart(), composer2, 0);
                            ComposerKt.sourceInformationMarkerStart(composer2, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                            int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composer2, 0);
                            CompositionLocalMap currentCompositionLocalMap = composer2.getCurrentCompositionLocalMap();
                            Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composer2, modifier);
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
                            Updater.set-impl(composer3, measurePolicyColumnMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                            Updater.set-impl(composer3, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                            Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                            if (composer3.getInserting() || !Intrinsics.areEqual(composer3.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                                composer3.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                                composer3.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                            }
                            Updater.set-impl(composer3, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
                            ComposerKt.sourceInformationMarkerStart(composer2, -384784025, "C88@4444L9:Column.kt#2w3rfo");
                            ColumnScope columnScope2 = ColumnScopeInstance.INSTANCE;
                            TextKt.Text--4IGK_g(ModuleEmbeddingScreenKt.title(embeddingTarget3, managerLanguage2), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer2, 0, 0, 131070);
                            TextKt.Text--4IGK_g(embeddingTarget3.getPackageName(), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer2, MaterialTheme.$stable).getBodySmall(), composer2, 0, 0, 65534);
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
                }, composer, 54);
                composer.startReplaceGroup(-464101681);
                boolean zChangedInstance = composer.changedInstance(context) | composer.changed(embeddingTarget2) | composer.changed(mutableState);
                Object objRememberedValue = composer.rememberedValue();
                if (zChangedInstance || objRememberedValue == Composer.Companion.getEmpty()) {
                    final MutableState<Boolean> mutableState4 = mutableState2;
                    final MutableState<Boolean> mutableState5 = mutableState3;
                    Function0 function0 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$2$4$$ExternalSyntheticLambda0
                        public final Object invoke() {
                            return ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$2$4.invoke$lambda$2$lambda$1$lambda$0(context, embeddingTarget2, mutableState4, mutableState, mutableState5);
                        }
                    };
                    composer.updateRememberedValue(function0);
                    objRememberedValue = function0;
                }
                composer.endReplaceGroup();
                AndroidMenu_androidKt.DropdownMenuItem(function2RememberComposableLambda, (Function0) objRememberedValue, (Modifier) null, ComposableLambdaKt.rememberComposableLambda(-1876091523, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$2$4$1$3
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
                            ComposerKt.traceEventStart(-1876091523, i2, -1, "com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (ModuleEmbeddingScreen.kt:222)");
                        }
                        RadioButtonKt.RadioButton(Intrinsics.areEqual(embeddingTarget2.getPackageName(), embeddingTarget.getPackageName()), (Function0) null, (Modifier) null, false, (RadioButtonColors) null, (MutableInteractionSource) null, composer2, 48, 60);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composer, 54), (Function2) null, false, (MenuItemColors) null, (PaddingValues) null, (MutableInteractionSource) null, composer, 3078, 500);
                embeddingTarget = embeddingTarget;
                mutableState3 = mutableState3;
                mutableState2 = mutableState2;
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
    public static final Unit invoke$lambda$2$lambda$1$lambda$0(Context context, EmbeddingTarget embeddingTarget, MutableState mutableState, MutableState mutableState2, MutableState mutableState3) {
        ModuleEmbeddingScreenKt.ModuleEmbeddingScreen$lambda$27(mutableState, false);
        EmbeddingTargets.INSTANCE.select(context, embeddingTarget);
        mutableState2.setValue(embeddingTarget.getPackageName());
        ModuleEmbeddingScreenKt.ModuleEmbeddingScreen$lambda$42(mutableState3, false);
        return Unit.INSTANCE;
    }
}
