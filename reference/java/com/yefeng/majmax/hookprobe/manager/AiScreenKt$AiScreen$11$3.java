package com.yefeng.majmax.hookprobe.manager;

import androidx.compose.foundation.BorderStroke;
import androidx.compose.foundation.interaction.MutableInteractionSource;
import androidx.compose.foundation.layout.PaddingValues;
import androidx.compose.foundation.layout.RowScope;
import androidx.compose.material3.ButtonColors;
import androidx.compose.material3.ButtonElevation;
import androidx.compose.material3.ButtonKt;
import androidx.compose.material3.TextKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.internal.ComposableLambdaKt;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.graphics.Shape;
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
final class AiScreenKt$AiScreen$11$3 implements Function2<Composer, Integer, Unit> {
    final /* synthetic */ MutableState<Integer> $deleteModel$delegate;
    final /* synthetic */ ManagerLanguage $language;

    AiScreenKt$AiScreen$11$3(MutableState<Integer> mutableState, ManagerLanguage managerLanguage) {
        this.$deleteModel$delegate = mutableState;
        this.$language = managerLanguage;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$1$lambda$0(MutableState mutableState) {
        mutableState.setValue(null);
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
            ComposerKt.traceEventStart(-1644075064, i, -1, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous>.<anonymous> (AiScreen.kt:511)");
        }
        composer.startReplaceGroup(1556763213);
        final MutableState<Integer> mutableState = this.$deleteModel$delegate;
        Object objRememberedValue = composer.rememberedValue();
        if (objRememberedValue == Composer.Companion.getEmpty()) {
            objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$11$3$$ExternalSyntheticLambda0
                public final Object invoke() {
                    return AiScreenKt$AiScreen$11$3.invoke$lambda$1$lambda$0(mutableState);
                }
            };
            composer.updateRememberedValue(objRememberedValue);
        }
        composer.endReplaceGroup();
        final ManagerLanguage managerLanguage = this.$language;
        ButtonKt.TextButton((Function0) objRememberedValue, (Modifier) null, false, (Shape) null, (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, (PaddingValues) null, (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(356859333, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$11$3.2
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
                    ComposerKt.traceEventStart(356859333, i2, -1, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous>.<anonymous>.<anonymous> (AiScreen.kt:511)");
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
