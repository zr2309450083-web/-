package com.yefeng.majmax.hookprobe.manager;

import androidx.compose.foundation.interaction.MutableInteractionSource;
import androidx.compose.foundation.layout.ColumnScope;
import androidx.compose.foundation.layout.PaddingValues;
import androidx.compose.material3.AndroidMenu_androidKt;
import androidx.compose.material3.MaterialTheme;
import androidx.compose.material3.MenuItemColors;
import androidx.compose.material3.TextKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.internal.ComposableLambdaKt;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.text.TextStyle;
import androidx.compose.ui.text.font.FontFamily;
import androidx.compose.ui.text.font.FontStyle;
import androidx.compose.ui.text.font.FontWeight;
import androidx.compose.ui.text.style.TextAlign;
import androidx.compose.ui.text.style.TextDecoration;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: AiScreen.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
final class AiScreenKt$PolicyModelCard$1$1$2$4 implements Function3<ColumnScope, Composer, Integer, Unit> {
    final /* synthetic */ ManagerLanguage $language;
    final /* synthetic */ MutableState<Boolean> $menu$delegate;
    final /* synthetic */ ImportedPolicy $model;
    final /* synthetic */ Function0<Unit> $onBuiltIn;
    final /* synthetic */ Function0<Unit> $onCustom;
    final /* synthetic */ Function0<Unit> $onDelete;
    final /* synthetic */ Function0<Unit> $onImport;
    final /* synthetic */ Function0<Unit> $onSelfTest;

    AiScreenKt$PolicyModelCard$1$1$2$4(Function0<Unit> function0, Function0<Unit> function1, ImportedPolicy importedPolicy, Function0<Unit> function2, Function0<Unit> function3, Function0<Unit> function4, ManagerLanguage managerLanguage, MutableState<Boolean> mutableState) {
        this.$onImport = function0;
        this.$onBuiltIn = function1;
        this.$model = importedPolicy;
        this.$onCustom = function2;
        this.$onSelfTest = function3;
        this.$onDelete = function4;
        this.$language = managerLanguage;
        this.$menu$delegate = mutableState;
    }

    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
        invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$1$lambda$0(Function0 function0, MutableState mutableState) {
        AiScreenKt.PolicyModelCard$lambda$81(mutableState, false);
        function0.invoke();
        return Unit.INSTANCE;
    }

    public final void invoke(ColumnScope columnScope, Composer composer, int i) {
        Intrinsics.checkNotNullParameter(columnScope, "$this$DropdownMenu");
        if ((i & 17) == 16 && composer.getSkipping()) {
            composer.skipToGroupEnd();
            return;
        }
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventStart(-1214158815, i, -1, "com.yefeng.majmax.hookprobe.manager.PolicyModelCard.<anonymous>.<anonymous>.<anonymous>.<anonymous> (AiScreen.kt:664)");
        }
        final ManagerLanguage managerLanguage = this.$language;
        Function2 function2RememberComposableLambda = ComposableLambdaKt.rememberComposableLambda(-1517684143, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$PolicyModelCard$1$1$2$4.1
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
                    ComposerKt.traceEventStart(-1517684143, i2, -1, "com.yefeng.majmax.hookprobe.manager.PolicyModelCard.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (AiScreen.kt:664)");
                }
                TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage, "导入", "Import", "読み込む"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer2, 0, 0, 131070);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
            }
        }, composer, 54);
        composer.startReplaceGroup(-587261574);
        boolean zChanged = composer.changed(this.$onImport);
        final Function0<Unit> function0 = this.$onImport;
        final MutableState<Boolean> mutableState = this.$menu$delegate;
        Object objRememberedValue = composer.rememberedValue();
        if (zChanged || objRememberedValue == Composer.Companion.getEmpty()) {
            objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$PolicyModelCard$1$1$2$4$$ExternalSyntheticLambda0
                public final Object invoke() {
                    return AiScreenKt$PolicyModelCard$1$1$2$4.invoke$lambda$1$lambda$0(function0, mutableState);
                }
            };
            composer.updateRememberedValue(objRememberedValue);
        }
        composer.endReplaceGroup();
        AndroidMenu_androidKt.DropdownMenuItem(function2RememberComposableLambda, (Function0) objRememberedValue, (Modifier) null, (Function2) null, (Function2) null, false, (MenuItemColors) null, (PaddingValues) null, (MutableInteractionSource) null, composer, 6, 508);
        final ManagerLanguage managerLanguage2 = this.$language;
        Function2 function2RememberComposableLambda2 = ComposableLambdaKt.rememberComposableLambda(-377803526, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$PolicyModelCard$1$1$2$4.3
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
                    ComposerKt.traceEventStart(-377803526, i2, -1, "com.yefeng.majmax.hookprobe.manager.PolicyModelCard.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (AiScreen.kt:665)");
                }
                TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage2, "切换内置", "Use built-in", "内蔵に切り替え"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer2, 0, 0, 131070);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
            }
        }, composer, 54);
        composer.startReplaceGroup(-587257029);
        boolean zChanged2 = composer.changed(this.$onBuiltIn);
        final Function0<Unit> function1 = this.$onBuiltIn;
        final MutableState<Boolean> mutableState2 = this.$menu$delegate;
        Object objRememberedValue2 = composer.rememberedValue();
        if (zChanged2 || objRememberedValue2 == Composer.Companion.getEmpty()) {
            objRememberedValue2 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$PolicyModelCard$1$1$2$4$$ExternalSyntheticLambda1
                public final Object invoke() {
                    return AiScreenKt$PolicyModelCard$1$1$2$4.invoke$lambda$3$lambda$2(function1, mutableState2);
                }
            };
            composer.updateRememberedValue(objRememberedValue2);
        }
        composer.endReplaceGroup();
        AndroidMenu_androidKt.DropdownMenuItem(function2RememberComposableLambda2, (Function0) objRememberedValue2, (Modifier) null, (Function2) null, (Function2) null, false, (MenuItemColors) null, (PaddingValues) null, (MutableInteractionSource) null, composer, 6, 508);
        if (this.$model != null) {
            final ManagerLanguage managerLanguage3 = this.$language;
            Function2 function2RememberComposableLambda3 = ComposableLambdaKt.rememberComposableLambda(-938882730, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$PolicyModelCard$1$1$2$4.5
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
                        ComposerKt.traceEventStart(-938882730, i2, -1, "com.yefeng.majmax.hookprobe.manager.PolicyModelCard.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (AiScreen.kt:667)");
                    }
                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage3, "使用自定义", "Use custom", "カスタムを使用"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer2, 0, 0, 131070);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                }
            }, composer, 54);
            composer.startReplaceGroup(-587251046);
            boolean zChanged3 = composer.changed(this.$onCustom);
            final Function0<Unit> function2 = this.$onCustom;
            final MutableState<Boolean> mutableState3 = this.$menu$delegate;
            Object objRememberedValue3 = composer.rememberedValue();
            if (zChanged3 || objRememberedValue3 == Composer.Companion.getEmpty()) {
                objRememberedValue3 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$PolicyModelCard$1$1$2$4$$ExternalSyntheticLambda2
                    public final Object invoke() {
                        return AiScreenKt$PolicyModelCard$1$1$2$4.invoke$lambda$5$lambda$4(function2, mutableState3);
                    }
                };
                composer.updateRememberedValue(objRememberedValue3);
            }
            composer.endReplaceGroup();
            AndroidMenu_androidKt.DropdownMenuItem(function2RememberComposableLambda3, (Function0) objRememberedValue3, (Modifier) null, (Function2) null, (Function2) null, false, (MenuItemColors) null, (PaddingValues) null, (MutableInteractionSource) null, composer, 6, 508);
            final ManagerLanguage managerLanguage4 = this.$language;
            Function2 function2RememberComposableLambda4 = ComposableLambdaKt.rememberComposableLambda(-2002879297, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$PolicyModelCard$1$1$2$4.7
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
                        ComposerKt.traceEventStart(-2002879297, i2, -1, "com.yefeng.majmax.hookprobe.manager.PolicyModelCard.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (AiScreen.kt:668)");
                    }
                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage4, "模型自检", "Model self-check", "モデル自己診断"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer2, 0, 0, 131070);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                }
            }, composer, 54);
            composer.startReplaceGroup(-587246244);
            boolean zChanged4 = composer.changed(this.$onSelfTest);
            final Function0<Unit> function3 = this.$onSelfTest;
            final MutableState<Boolean> mutableState4 = this.$menu$delegate;
            Object objRememberedValue4 = composer.rememberedValue();
            if (zChanged4 || objRememberedValue4 == Composer.Companion.getEmpty()) {
                objRememberedValue4 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$PolicyModelCard$1$1$2$4$$ExternalSyntheticLambda3
                    public final Object invoke() {
                        return AiScreenKt$PolicyModelCard$1$1$2$4.invoke$lambda$7$lambda$6(function3, mutableState4);
                    }
                };
                composer.updateRememberedValue(objRememberedValue4);
            }
            composer.endReplaceGroup();
            AndroidMenu_androidKt.DropdownMenuItem(function2RememberComposableLambda4, (Function0) objRememberedValue4, (Modifier) null, (Function2) null, (Function2) null, false, (MenuItemColors) null, (PaddingValues) null, (MutableInteractionSource) null, composer, 6, 508);
            final ManagerLanguage managerLanguage5 = this.$language;
            Function2 function2RememberComposableLambda5 = ComposableLambdaKt.rememberComposableLambda(1107012830, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$PolicyModelCard$1$1$2$4.9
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
                        ComposerKt.traceEventStart(1107012830, i2, -1, "com.yefeng.majmax.hookprobe.manager.PolicyModelCard.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (AiScreen.kt:669)");
                    }
                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage5, "删除模型", "Delete model", "モデルを削除"), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer2, MaterialTheme.$stable).getError-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer2, 0, 0, 131066);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                }
            }, composer, 54);
            composer.startReplaceGroup(-587239334);
            boolean zChanged5 = composer.changed(this.$onDelete);
            final Function0<Unit> function4 = this.$onDelete;
            final MutableState<Boolean> mutableState5 = this.$menu$delegate;
            Object objRememberedValue5 = composer.rememberedValue();
            if (zChanged5 || objRememberedValue5 == Composer.Companion.getEmpty()) {
                objRememberedValue5 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$PolicyModelCard$1$1$2$4$$ExternalSyntheticLambda4
                    public final Object invoke() {
                        return AiScreenKt$PolicyModelCard$1$1$2$4.invoke$lambda$9$lambda$8(function4, mutableState5);
                    }
                };
                composer.updateRememberedValue(objRememberedValue5);
            }
            composer.endReplaceGroup();
            AndroidMenu_androidKt.DropdownMenuItem(function2RememberComposableLambda5, (Function0) objRememberedValue5, (Modifier) null, (Function2) null, (Function2) null, false, (MenuItemColors) null, (PaddingValues) null, (MutableInteractionSource) null, composer, 6, 508);
        }
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventEnd();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$3$lambda$2(Function0 function0, MutableState mutableState) {
        AiScreenKt.PolicyModelCard$lambda$81(mutableState, false);
        function0.invoke();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$5$lambda$4(Function0 function0, MutableState mutableState) {
        AiScreenKt.PolicyModelCard$lambda$81(mutableState, false);
        function0.invoke();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$7$lambda$6(Function0 function0, MutableState mutableState) {
        AiScreenKt.PolicyModelCard$lambda$81(mutableState, false);
        function0.invoke();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$9$lambda$8(Function0 function0, MutableState mutableState) {
        AiScreenKt.PolicyModelCard$lambda$81(mutableState, false);
        function0.invoke();
        return Unit.INSTANCE;
    }
}
