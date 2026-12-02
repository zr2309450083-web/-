package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import androidx.compose.foundation.interaction.MutableInteractionSource;
import androidx.compose.foundation.layout.ColumnScope;
import androidx.compose.foundation.layout.PaddingValues;
import androidx.compose.material3.AndroidMenu_androidKt;
import androidx.compose.material3.MenuItemColors;
import androidx.compose.material3.RadioButtonColors;
import androidx.compose.material3.RadioButtonKt;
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

/* JADX INFO: compiled from: MainActivity.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
final class MainActivityKt$HookManagerApp$4$1$3$1$4 implements Function3<ColumnScope, Composer, Integer, Unit> {
    final /* synthetic */ Context $context;
    final /* synthetic */ ManagerLanguage $language;
    final /* synthetic */ ManagerLanguageChoice $languageChoice;
    final /* synthetic */ MutableState<Boolean> $languageMenu$delegate;

    MainActivityKt$HookManagerApp$4$1$3$1$4(Context context, ManagerLanguage managerLanguage, MutableState<Boolean> mutableState, ManagerLanguageChoice managerLanguageChoice) {
        this.$context = context;
        this.$language = managerLanguage;
        this.$languageMenu$delegate = mutableState;
        this.$languageChoice = managerLanguageChoice;
    }

    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
        invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
        return Unit.INSTANCE;
    }

    public final void invoke(ColumnScope columnScope, Composer composer, int i) {
        Intrinsics.checkNotNullParameter(columnScope, "$this$DropdownMenu");
        if ((i & 17) != 16 || !composer.getSkipping()) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1203930706, i, -1, "com.yefeng.majmax.hookprobe.manager.HookManagerApp.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:293)");
            }
            Iterable<ManagerLanguageChoice> entries = ManagerLanguageChoice.getEntries();
            final Context context = this.$context;
            final ManagerLanguage managerLanguage = this.$language;
            final MutableState<Boolean> mutableState = this.$languageMenu$delegate;
            final ManagerLanguageChoice managerLanguageChoice = this.$languageChoice;
            for (final ManagerLanguageChoice managerLanguageChoice2 : entries) {
                Function2 function2RememberComposableLambda = ComposableLambdaKt.rememberComposableLambda(-1986680365, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$HookManagerApp$4$1$3$1$4$1$1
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
                            ComposerKt.traceEventStart(-1986680365, i2, -1, "com.yefeng.majmax.hookprobe.manager.HookManagerApp.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:294)");
                        }
                        TextKt.Text--4IGK_g(ManagerLanguageKt.describe(managerLanguageChoice2, managerLanguage), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer2, 0, 0, 131070);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composer, 54);
                composer.startReplaceGroup(1852013212);
                boolean zChangedInstance = composer.changedInstance(context) | composer.changed(managerLanguageChoice2);
                Object objRememberedValue = composer.rememberedValue();
                if (zChangedInstance || objRememberedValue == Composer.Companion.getEmpty()) {
                    objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$HookManagerApp$4$1$3$1$4$$ExternalSyntheticLambda0
                        public final Object invoke() {
                            return MainActivityKt$HookManagerApp$4$1$3$1$4.invoke$lambda$2$lambda$1$lambda$0(context, managerLanguageChoice2, mutableState);
                        }
                    };
                    composer.updateRememberedValue(objRememberedValue);
                }
                composer.endReplaceGroup();
                AndroidMenu_androidKt.DropdownMenuItem(function2RememberComposableLambda, (Function0) objRememberedValue, (Modifier) null, ComposableLambdaKt.rememberComposableLambda(-951440336, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$HookManagerApp$4$1$3$1$4$1$3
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
                            ComposerKt.traceEventStart(-951440336, i2, -1, "com.yefeng.majmax.hookprobe.manager.HookManagerApp.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:295)");
                        }
                        RadioButtonKt.RadioButton(managerLanguageChoice2 == managerLanguageChoice, (Function0) null, (Modifier) null, false, (RadioButtonColors) null, (MutableInteractionSource) null, composer2, 48, 60);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composer, 54), (Function2) null, false, (MenuItemColors) null, (PaddingValues) null, (MutableInteractionSource) null, composer, 3078, 500);
                managerLanguageChoice = managerLanguageChoice;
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
    public static final Unit invoke$lambda$2$lambda$1$lambda$0(Context context, ManagerLanguageChoice managerLanguageChoice, MutableState mutableState) {
        MainActivityKt.HookManagerApp$lambda$22(mutableState, false);
        ManagerLanguageState.INSTANCE.select(context, managerLanguageChoice);
        return Unit.INSTANCE;
    }
}
