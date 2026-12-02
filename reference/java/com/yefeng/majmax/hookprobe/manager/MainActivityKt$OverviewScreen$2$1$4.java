package com.yefeng.majmax.hookprobe.manager;

import androidx.compose.foundation.layout.ColumnScope;
import androidx.compose.material3.MaterialTheme;
import androidx.compose.material3.TextKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.internal.ComposableLambdaKt;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.text.TextStyle;
import androidx.compose.ui.text.font.FontFamily;
import androidx.compose.ui.text.font.FontStyle;
import androidx.compose.ui.text.font.FontWeight;
import androidx.compose.ui.text.style.TextAlign;
import androidx.compose.ui.text.style.TextDecoration;
import androidx.profileinstaller.ProfileVerifier;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MainActivity.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
final class MainActivityKt$OverviewScreen$2$1$4 implements Function3<ColumnScope, Composer, Integer, Unit> {
    final /* synthetic */ ManagerLanguage $language;
    final /* synthetic */ Function1<Destination, Unit> $onNavigate;

    /* JADX WARN: Multi-variable type inference failed */
    MainActivityKt$OverviewScreen$2$1$4(Function1<? super Destination, Unit> function1, ManagerLanguage managerLanguage) {
        this.$onNavigate = function1;
        this.$language = managerLanguage;
    }

    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
        invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$1$lambda$0(Function1 function1) {
        function1.invoke(Destination.Assistant);
        return Unit.INSTANCE;
    }

    public final void invoke(ColumnScope columnScope, Composer composer, int i) {
        Intrinsics.checkNotNullParameter(columnScope, "$this$managerSection");
        if ((i & 17) == 16 && composer.getSkipping()) {
            composer.skipToGroupEnd();
            return;
        }
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventStart(-153442447, i, -1, "com.yefeng.majmax.hookprobe.manager.OverviewScreen.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:479)");
        }
        composer.startReplaceGroup(739005612);
        boolean zChanged = composer.changed(this.$onNavigate);
        final Function1<Destination, Unit> function1 = this.$onNavigate;
        Object objRememberedValue = composer.rememberedValue();
        if (zChanged || objRememberedValue == Composer.Companion.getEmpty()) {
            objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$OverviewScreen$2$1$4$$ExternalSyntheticLambda0
                public final Object invoke() {
                    return MainActivityKt$OverviewScreen$2$1$4.invoke$lambda$1$lambda$0(function1);
                }
            };
            composer.updateRememberedValue(objRememberedValue);
        }
        composer.endReplaceGroup();
        final ManagerLanguage managerLanguage = this.$language;
        ManagerLayoutKt.ManagerCard(null, null, (Function0) objRememberedValue, ComposableLambdaKt.rememberComposableLambda(-901720912, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$OverviewScreen$2$1$4.2
            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                return Unit.INSTANCE;
            }

            public final void invoke(ColumnScope columnScope2, Composer composer2, int i2) {
                Intrinsics.checkNotNullParameter(columnScope2, "$this$ManagerCard");
                if ((i2 & 17) != 16 || !composer2.getSkipping()) {
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(-901720912, i2, -1, "com.yefeng.majmax.hookprobe.manager.OverviewScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:480)");
                    }
                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage, "MOD 选项在游戏内设置中调整", "MOD options live in the in-game settings", "MOD の設定はゲーム内で行います"), (Modifier) null, 0L, 0L, (FontStyle) null, FontWeight.INSTANCE.getMedium(), (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer2, ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE, 0, 131038);
                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage, "打开雀魂后进入 设置 → MOD设置", "Open Majsoul, then Settings → MOD settings", "雀魂を開き、設定 → MOD 設定 の順に進みます"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer2, MaterialTheme.$stable).getBodySmall(), composer2, 0, 0, 65534);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                        return;
                    }
                    return;
                }
                composer2.skipToGroupEnd();
            }
        }, composer, 54), composer, 3072, 3);
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventEnd();
        }
    }
}
