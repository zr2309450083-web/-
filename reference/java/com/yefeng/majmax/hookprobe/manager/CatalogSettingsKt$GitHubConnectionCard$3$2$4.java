package com.yefeng.majmax.hookprobe.manager;

import androidx.compose.foundation.interaction.MutableInteractionSource;
import androidx.compose.foundation.layout.ColumnScope;
import androidx.compose.foundation.layout.PaddingValues;
import androidx.compose.material3.AndroidMenu_androidKt;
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
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: CatalogSettings.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
final class CatalogSettingsKt$GitHubConnectionCard$3$2$4 implements Function3<ColumnScope, Composer, Integer, Unit> {
    final /* synthetic */ MutableState<Boolean> $expanded$delegate;
    final /* synthetic */ ManagerLanguage $language;
    final /* synthetic */ MutableState<String> $source$delegate;

    CatalogSettingsKt$GitHubConnectionCard$3$2$4(ManagerLanguage managerLanguage, MutableState<String> mutableState, MutableState<Boolean> mutableState2) {
        this.$language = managerLanguage;
        this.$source$delegate = mutableState;
        this.$expanded$delegate = mutableState2;
    }

    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
        invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
        return Unit.INSTANCE;
    }

    public final void invoke(ColumnScope columnScope, Composer composer, int i) {
        Intrinsics.checkNotNullParameter(columnScope, "$this$DropdownMenu");
        if ((i & 17) != 16 || !composer.getSkipping()) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1544512186, i, -1, "com.yefeng.majmax.hookprobe.manager.GitHubConnectionCard.<anonymous>.<anonymous>.<anonymous> (CatalogSettings.kt:123)");
            }
            composer.startReplaceGroup(129522942);
            List<GitHubConnection.Preset> presets = GitHubConnection.INSTANCE.getPresets();
            final ManagerLanguage managerLanguage = this.$language;
            final MutableState<String> mutableState = this.$source$delegate;
            final MutableState<Boolean> mutableState2 = this.$expanded$delegate;
            for (final GitHubConnection.Preset preset : presets) {
                Function2 function2RememberComposableLambda = ComposableLambdaKt.rememberComposableLambda(-1085257800, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.CatalogSettingsKt$GitHubConnectionCard$3$2$4$1$1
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
                            ComposerKt.traceEventStart(-1085257800, i2, -1, "com.yefeng.majmax.hookprobe.manager.GitHubConnectionCard.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (CatalogSettings.kt:124)");
                        }
                        TextKt.Text--4IGK_g(preset.label(managerLanguage), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer2, 0, 0, 131070);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composer, 54);
                composer.startReplaceGroup(-772642946);
                boolean zChanged = composer.changed(preset);
                Object objRememberedValue = composer.rememberedValue();
                if (zChanged || objRememberedValue == Composer.Companion.getEmpty()) {
                    objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.CatalogSettingsKt$GitHubConnectionCard$3$2$4$$ExternalSyntheticLambda0
                        public final Object invoke() {
                            return CatalogSettingsKt$GitHubConnectionCard$3$2$4.invoke$lambda$2$lambda$1$lambda$0(preset, mutableState, mutableState2);
                        }
                    };
                    composer.updateRememberedValue(objRememberedValue);
                }
                composer.endReplaceGroup();
                AndroidMenu_androidKt.DropdownMenuItem(function2RememberComposableLambda, (Function0) objRememberedValue, (Modifier) null, (Function2) null, (Function2) null, false, (MenuItemColors) null, (PaddingValues) null, (MutableInteractionSource) null, composer, 6, 508);
                mutableState2 = mutableState2;
            }
            composer.endReplaceGroup();
            final ManagerLanguage managerLanguage2 = this.$language;
            Function2 function2RememberComposableLambda2 = ComposableLambdaKt.rememberComposableLambda(-197184650, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.CatalogSettingsKt$GitHubConnectionCard$3$2$4.2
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
                        ComposerKt.traceEventStart(-197184650, i2, -1, "com.yefeng.majmax.hookprobe.manager.GitHubConnectionCard.<anonymous>.<anonymous>.<anonymous>.<anonymous> (CatalogSettings.kt:127)");
                    }
                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage2, "自定义地址（备选）", "Custom address (fallback)", "カスタムアドレス（予備）"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer2, 0, 0, 131070);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                }
            }, composer, 54);
            composer.startReplaceGroup(129533812);
            final MutableState<String> mutableState3 = this.$source$delegate;
            final MutableState<Boolean> mutableState4 = this.$expanded$delegate;
            Object objRememberedValue2 = composer.rememberedValue();
            if (objRememberedValue2 == Composer.Companion.getEmpty()) {
                objRememberedValue2 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.CatalogSettingsKt$GitHubConnectionCard$3$2$4$$ExternalSyntheticLambda1
                    public final Object invoke() {
                        return CatalogSettingsKt$GitHubConnectionCard$3$2$4.invoke$lambda$4$lambda$3(mutableState3, mutableState4);
                    }
                };
                composer.updateRememberedValue(objRememberedValue2);
            }
            composer.endReplaceGroup();
            AndroidMenu_androidKt.DropdownMenuItem(function2RememberComposableLambda2, (Function0) objRememberedValue2, (Modifier) null, (Function2) null, (Function2) null, false, (MenuItemColors) null, (PaddingValues) null, (MutableInteractionSource) null, composer, 54, 508);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
                return;
            }
            return;
        }
        composer.skipToGroupEnd();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$2$lambda$1$lambda$0(GitHubConnection.Preset preset, MutableState mutableState, MutableState mutableState2) {
        mutableState.setValue(preset.getPrefix());
        CatalogSettingsKt.GitHubConnectionCard$lambda$18(mutableState2, false);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$4$lambda$3(MutableState mutableState, MutableState mutableState2) {
        mutableState.setValue("");
        CatalogSettingsKt.GitHubConnectionCard$lambda$18(mutableState2, false);
        return Unit.INSTANCE;
    }
}
