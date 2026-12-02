package com.yefeng.majmax.hookprobe.manager;

import androidx.compose.foundation.layout.ColumnScope;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.internal.ComposableLambdaKt;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: SettingsScreen.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
public final class ComposableSingletons$SettingsScreenKt {
    public static final ComposableSingletons$SettingsScreenKt INSTANCE = new ComposableSingletons$SettingsScreenKt();

    /* JADX INFO: renamed from: lambda-1, reason: not valid java name */
    public static Function3<ColumnScope, Composer, Integer, Unit> f4lambda1 = ComposableLambdaKt.composableLambdaInstance(-1456725740, false, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ComposableSingletons$SettingsScreenKt$lambda-1$1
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
                ComposerKt.traceEventStart(-1456725740, i, -1, "com.yefeng.majmax.hookprobe.manager.ComposableSingletons$SettingsScreenKt.lambda-1.<anonymous> (SettingsScreen.kt:102)");
            }
            CatalogSettingsKt.UnlockCatalogCard(composer, 0);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
    });

    /* JADX INFO: renamed from: lambda-2, reason: not valid java name */
    public static Function3<ColumnScope, Composer, Integer, Unit> f5lambda2 = ComposableLambdaKt.composableLambdaInstance(-190654955, false, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ComposableSingletons$SettingsScreenKt$lambda-2$1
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
                ComposerKt.traceEventStart(-190654955, i, -1, "com.yefeng.majmax.hookprobe.manager.ComposableSingletons$SettingsScreenKt.lambda-2.<anonymous> (SettingsScreen.kt:103)");
            }
            CatalogSettingsKt.GitHubConnectionCard(composer, 0);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
    });

    /* JADX INFO: renamed from: getLambda-1$MajsoulHookProbe_arm64Release, reason: not valid java name */
    public final Function3<ColumnScope, Composer, Integer, Unit> m3511getLambda1$MajsoulHookProbe_arm64Release() {
        return f4lambda1;
    }

    /* JADX INFO: renamed from: getLambda-2$MajsoulHookProbe_arm64Release, reason: not valid java name */
    public final Function3<ColumnScope, Composer, Integer, Unit> m3512getLambda2$MajsoulHookProbe_arm64Release() {
        return f5lambda2;
    }
}
