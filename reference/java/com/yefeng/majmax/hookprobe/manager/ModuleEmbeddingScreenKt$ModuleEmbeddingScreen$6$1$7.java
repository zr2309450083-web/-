package com.yefeng.majmax.hookprobe.manager;

import androidx.compose.foundation.layout.ColumnScope;
import androidx.compose.foundation.layout.RowScope;
import androidx.compose.material3.MaterialTheme;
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
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ModuleEmbeddingScreen.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
final class ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$7 implements Function3<ColumnScope, Composer, Integer, Unit> {
    final /* synthetic */ ManagerLanguage $language;
    final /* synthetic */ MutableState<Boolean> $licenseOpen$delegate;

    ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$7(ManagerLanguage managerLanguage, MutableState<Boolean> mutableState) {
        this.$language = managerLanguage;
        this.$licenseOpen$delegate = mutableState;
    }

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
            ComposerKt.traceEventStart(-1372146361, i, -1, "com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreen.<anonymous>.<anonymous>.<anonymous> (ModuleEmbeddingScreen.kt:408)");
        }
        TextKt.Text--4IGK_g(ManagerLanguageKt.tr(this.$language, "安装提示：修改 APK 使用 LSPatch 签名。若系统提示签名不同，请先备份游戏数据。更新模块后，可使用“仅更新内嵌模块”生成新 APK，再点击安装。", "Patched APKs use LSPatch's signing key. Back up game data if a signature mismatch is reported. After a module update, use the module-only update and install the new APK.", "変更 APK は LSPatch の鍵で署名されます。署名不一致の場合は先にデータをバックアップしてください。更新後はモジュールのみ更新し、新しい APK をインストールできます。"), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getBodySmall(), composer, 0, 0, 65530);
        composer.startReplaceGroup(1083193797);
        boolean zChanged = composer.changed(this.$licenseOpen$delegate);
        final MutableState<Boolean> mutableState = this.$licenseOpen$delegate;
        Object objRememberedValue = composer.rememberedValue();
        if (zChanged || objRememberedValue == Composer.Companion.getEmpty()) {
            objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$7$$ExternalSyntheticLambda0
                public final Object invoke() {
                    return ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$7.invoke$lambda$1$lambda$0(mutableState);
                }
            };
            composer.updateRememberedValue(objRememberedValue);
        }
        composer.endReplaceGroup();
        final ManagerLanguage managerLanguage = this.$language;
        ManagerLayoutKt.ManagerTextButton((Function0) objRememberedValue, null, false, ComposableLambdaKt.rememberComposableLambda(191863773, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$7.2
            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                return Unit.INSTANCE;
            }

            public final void invoke(RowScope rowScope, Composer composer2, int i2) {
                Intrinsics.checkNotNullParameter(rowScope, "$this$ManagerTextButton");
                if ((i2 & 17) == 16 && composer2.getSkipping()) {
                    composer2.skipToGroupEnd();
                    return;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(191863773, i2, -1, "com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous> (ModuleEmbeddingScreen.kt:414)");
                }
                TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage, "LSPatch 来源与许可", "LSPatch source and licenses", "LSPatch の出典とライセンス"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer2, 0, 0, 131070);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
            }
        }, composer, 54), composer, 3072, 6);
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventEnd();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$1$lambda$0(MutableState mutableState) {
        ModuleEmbeddingScreenKt.ModuleEmbeddingScreen$lambda$31(mutableState, true);
        return Unit.INSTANCE;
    }
}
