package com.yefeng.majmax.hookprobe.manager;

import androidx.compose.foundation.interaction.MutableInteractionSource;
import androidx.compose.foundation.layout.ColumnScope;
import androidx.compose.material3.NavigationRailItemColors;
import androidx.compose.material3.NavigationRailKt;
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
final class MainActivityKt$HookManagerApp$4$4$1$1 implements Function3<ColumnScope, Composer, Integer, Unit> {
    final /* synthetic */ Destination $destination;
    final /* synthetic */ MutableState<Boolean> $embedOpen$delegate;
    final /* synthetic */ boolean $hasUpdate;
    final /* synthetic */ ManagerLanguage $language;
    final /* synthetic */ MutableState<String> $selectedName$delegate;

    MainActivityKt$HookManagerApp$4$4$1$1(Destination destination, MutableState<String> mutableState, MutableState<Boolean> mutableState2, boolean z, ManagerLanguage managerLanguage) {
        this.$destination = destination;
        this.$selectedName$delegate = mutableState;
        this.$embedOpen$delegate = mutableState2;
        this.$hasUpdate = z;
        this.$language = managerLanguage;
    }

    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
        invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
        return Unit.INSTANCE;
    }

    public final void invoke(ColumnScope columnScope, Composer composer, int i) {
        Intrinsics.checkNotNullParameter(columnScope, "$this$NavigationRail");
        if ((i & 17) != 16 || !composer.getSkipping()) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(102019706, i, -1, "com.yefeng.majmax.hookprobe.manager.HookManagerApp.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:318)");
            }
            Iterable<Destination> entries = Destination.getEntries();
            Destination destination = this.$destination;
            final MutableState<String> mutableState = this.$selectedName$delegate;
            final MutableState<Boolean> mutableState2 = this.$embedOpen$delegate;
            final boolean z = this.$hasUpdate;
            final ManagerLanguage managerLanguage = this.$language;
            for (final Destination destination2 : entries) {
                boolean z2 = destination == destination2;
                composer.startReplaceGroup(-1677907639);
                boolean zChanged = composer.changed(mutableState) | composer.changed(mutableState2) | composer.changed(destination2);
                Object objRememberedValue = composer.rememberedValue();
                if (zChanged || objRememberedValue == Composer.Companion.getEmpty()) {
                    objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$HookManagerApp$4$4$1$1$$ExternalSyntheticLambda0
                        public final Object invoke() {
                            return MainActivityKt$HookManagerApp$4$4$1$1.invoke$lambda$2$lambda$1$lambda$0(destination2, mutableState, mutableState2);
                        }
                    };
                    composer.updateRememberedValue(objRememberedValue);
                }
                composer.endReplaceGroup();
                NavigationRailKt.NavigationRailItem(z2, (Function0) objRememberedValue, ComposableLambdaKt.rememberComposableLambda(-1295779685, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$HookManagerApp$4$4$1$1$1$2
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
                            ComposerKt.traceEventStart(-1295779685, i2, -1, "com.yefeng.majmax.hookprobe.manager.HookManagerApp.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:320)");
                        }
                        MainActivityKt.DestinationIcon(destination2, z, managerLanguage, composer2, 0);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composer, 54), (Modifier) null, false, ComposableLambdaKt.rememberComposableLambda(-845355656, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$HookManagerApp$4$4$1$1$1$3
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
                            ComposerKt.traceEventStart(-845355656, i2, -1, "com.yefeng.majmax.hookprobe.manager.HookManagerApp.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:321)");
                        }
                        TextKt.Text--4IGK_g(destination2.title(managerLanguage), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 2, 0, (Function1) null, (TextStyle) null, composer2, 0, 3072, 122878);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composer, 54), false, (NavigationRailItemColors) null, (MutableInteractionSource) null, composer, 196992, 472);
                z = z;
                managerLanguage = managerLanguage;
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
    public static final Unit invoke$lambda$2$lambda$1$lambda$0(Destination destination, MutableState mutableState, MutableState mutableState2) {
        MainActivityKt.HookManagerApp$navigate(mutableState, mutableState2, destination);
        return Unit.INSTANCE;
    }
}
