package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import androidx.compose.foundation.layout.PaddingKt;
import androidx.compose.foundation.layout.PaddingValues;
import androidx.compose.material3.SnackbarHostState;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.MutableState;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Unit;
import kotlin.coroutines.CoroutineContext;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineStart;

/* JADX INFO: compiled from: MainActivity.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
final class MainActivityKt$HookManagerApp$4$4$1$2$1 implements Function2<Composer, Integer, Unit> {
    final /* synthetic */ Context $context;
    final /* synthetic */ Destination $destination;
    final /* synthetic */ MutableState<Boolean> $embedOpen$delegate;
    final /* synthetic */ CoroutineScope $exportScope;
    final /* synthetic */ PaddingValues $padding;
    final /* synthetic */ boolean $secondary;
    final /* synthetic */ MutableState<String> $selectedName$delegate;
    final /* synthetic */ MutableState<Boolean> $showAbout$delegate;
    final /* synthetic */ MutableState<Boolean> $showLicenses$delegate;
    final /* synthetic */ SnackbarHostState $snackbars;
    final /* synthetic */ CoroutineScope $updateScope;
    final /* synthetic */ MutableState<UpdateState> $updateState$delegate;
    final /* synthetic */ boolean $wide;

    /* JADX INFO: compiled from: MainActivity.kt */
    @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[Destination.values().length];
            try {
                iArr[Destination.Overview.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[Destination.Assistant.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[Destination.Logs.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[Destination.Settings.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    MainActivityKt$HookManagerApp$4$4$1$2$1(boolean z, PaddingValues paddingValues, Destination destination, MutableState<String> mutableState, MutableState<Boolean> mutableState2, CoroutineScope coroutineScope, boolean z2, CoroutineScope coroutineScope2, MutableState<UpdateState> mutableState3, Context context, MutableState<Boolean> mutableState4, MutableState<Boolean> mutableState5, SnackbarHostState snackbarHostState) {
        this.$wide = z;
        this.$padding = paddingValues;
        this.$destination = destination;
        this.$selectedName$delegate = mutableState;
        this.$embedOpen$delegate = mutableState2;
        this.$exportScope = coroutineScope;
        this.$secondary = z2;
        this.$updateScope = coroutineScope2;
        this.$updateState$delegate = mutableState3;
        this.$context = context;
        this.$showAbout$delegate = mutableState4;
        this.$showLicenses$delegate = mutableState5;
        this.$snackbars = snackbarHostState;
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
            ComposerKt.traceEventStart(-1692122824, i, -1, "com.yefeng.majmax.hookprobe.manager.HookManagerApp.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:326)");
        }
        PaddingValues paddingValues = this.$wide ? PaddingKt.PaddingValues-YgX7TsA$default(0.0f, 0.0f, 3, (Object) null) : this.$padding;
        int i2 = WhenMappings.$EnumSwitchMapping$0[this.$destination.ordinal()];
        if (i2 == 1) {
            composer.startReplaceGroup(-1677890749);
            composer.startReplaceGroup(-1677889881);
            boolean zChanged = composer.changed(this.$selectedName$delegate) | composer.changed(this.$embedOpen$delegate);
            final MutableState<String> mutableState = this.$selectedName$delegate;
            final MutableState<Boolean> mutableState2 = this.$embedOpen$delegate;
            Object objRememberedValue = composer.rememberedValue();
            if (zChanged || objRememberedValue == Composer.Companion.getEmpty()) {
                objRememberedValue = new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$HookManagerApp$4$4$1$2$1$$ExternalSyntheticLambda0
                    public final Object invoke(Object obj) {
                        return MainActivityKt$HookManagerApp$4$4$1$2$1.invoke$lambda$1$lambda$0(mutableState, mutableState2, (Destination) obj);
                    }
                };
                composer.updateRememberedValue(objRememberedValue);
            }
            composer.endReplaceGroup();
            MainActivityKt.OverviewScreen(paddingValues, (Function1) objRememberedValue, composer, 0);
            composer.endReplaceGroup();
        } else if (i2 == 2) {
            composer.startReplaceGroup(-1677887636);
            AiScreenKt.AiScreen(paddingValues, composer, 0);
            composer.endReplaceGroup();
        } else if (i2 == 3) {
            composer.startReplaceGroup(-1677885381);
            MainActivityKt.LogsScreen(paddingValues, this.$exportScope, composer, 0);
            composer.endReplaceGroup();
        } else {
            if (i2 != 4) {
                composer.startReplaceGroup(-1677892198);
                composer.endReplaceGroup();
                throw new NoWhenBranchMatchedException();
            }
            composer.startReplaceGroup(-1677881994);
            if (this.$secondary) {
                composer.startReplaceGroup(-1677881940);
                composer.startReplaceGroup(-1677879492);
                boolean zChangedInstance = composer.changedInstance(this.$updateScope);
                final CoroutineScope coroutineScope = this.$updateScope;
                final SnackbarHostState snackbarHostState = this.$snackbars;
                Object objRememberedValue2 = composer.rememberedValue();
                if (zChangedInstance || objRememberedValue2 == Composer.Companion.getEmpty()) {
                    objRememberedValue2 = new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$HookManagerApp$4$4$1$2$1$$ExternalSyntheticLambda1
                        public final Object invoke(Object obj) {
                            return MainActivityKt$HookManagerApp$4$4$1$2$1.invoke$lambda$3$lambda$2(coroutineScope, snackbarHostState, (String) obj);
                        }
                    };
                    composer.updateRememberedValue(objRememberedValue2);
                }
                composer.endReplaceGroup();
                ModuleEmbeddingScreenKt.ModuleEmbeddingScreen(paddingValues, (Function1) objRememberedValue2, composer, 0, 0);
                composer.endReplaceGroup();
            } else {
                composer.startReplaceGroup(-1677875856);
                UpdateState updateStateHookManagerApp$lambda$24 = MainActivityKt.HookManagerApp$lambda$24(this.$updateState$delegate);
                composer.startReplaceGroup(-1677874378);
                boolean zChanged2 = composer.changed(this.$updateState$delegate) | composer.changedInstance(this.$updateScope) | composer.changedInstance(this.$context);
                final CoroutineScope coroutineScope2 = this.$updateScope;
                final MutableState<UpdateState> mutableState3 = this.$updateState$delegate;
                final Context context = this.$context;
                Object objRememberedValue3 = composer.rememberedValue();
                if (zChanged2 || objRememberedValue3 == Composer.Companion.getEmpty()) {
                    objRememberedValue3 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$HookManagerApp$4$4$1$2$1$$ExternalSyntheticLambda2
                        public final Object invoke() {
                            return MainActivityKt$HookManagerApp$4$4$1$2$1.invoke$lambda$5$lambda$4(coroutineScope2, mutableState3, context);
                        }
                    };
                    composer.updateRememberedValue(objRememberedValue3);
                }
                Function0 function0 = (Function0) objRememberedValue3;
                composer.endReplaceGroup();
                composer.startReplaceGroup(-1677867061);
                boolean zChanged3 = composer.changed(this.$embedOpen$delegate);
                final MutableState<Boolean> mutableState4 = this.$embedOpen$delegate;
                Object objRememberedValue4 = composer.rememberedValue();
                if (zChanged3 || objRememberedValue4 == Composer.Companion.getEmpty()) {
                    objRememberedValue4 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$HookManagerApp$4$4$1$2$1$$ExternalSyntheticLambda3
                        public final Object invoke() {
                            return MainActivityKt$HookManagerApp$4$4$1$2$1.invoke$lambda$7$lambda$6(mutableState4);
                        }
                    };
                    composer.updateRememberedValue(objRememberedValue4);
                }
                Function0 function1 = (Function0) objRememberedValue4;
                composer.endReplaceGroup();
                composer.startReplaceGroup(-1677866037);
                boolean zChanged4 = composer.changed(this.$showAbout$delegate);
                final MutableState<Boolean> mutableState5 = this.$showAbout$delegate;
                Object objRememberedValue5 = composer.rememberedValue();
                if (zChanged4 || objRememberedValue5 == Composer.Companion.getEmpty()) {
                    objRememberedValue5 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$HookManagerApp$4$4$1$2$1$$ExternalSyntheticLambda4
                        public final Object invoke() {
                            return MainActivityKt$HookManagerApp$4$4$1$2$1.invoke$lambda$9$lambda$8(mutableState5);
                        }
                    };
                    composer.updateRememberedValue(objRememberedValue5);
                }
                Function0 function2 = (Function0) objRememberedValue5;
                composer.endReplaceGroup();
                composer.startReplaceGroup(-1677864914);
                boolean zChanged5 = composer.changed(this.$showLicenses$delegate);
                final MutableState<Boolean> mutableState6 = this.$showLicenses$delegate;
                Object objRememberedValue6 = composer.rememberedValue();
                if (zChanged5 || objRememberedValue6 == Composer.Companion.getEmpty()) {
                    objRememberedValue6 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$HookManagerApp$4$4$1$2$1$$ExternalSyntheticLambda5
                        public final Object invoke() {
                            return MainActivityKt$HookManagerApp$4$4$1$2$1.invoke$lambda$11$lambda$10(mutableState6);
                        }
                    };
                    composer.updateRememberedValue(objRememberedValue6);
                }
                composer.endReplaceGroup();
                SettingsScreenKt.SettingsScreen(paddingValues, updateStateHookManagerApp$lambda$24, function0, function1, function2, (Function0) objRememberedValue6, composer, 0);
                composer.endReplaceGroup();
            }
            composer.endReplaceGroup();
        }
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventEnd();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$1$lambda$0(MutableState mutableState, MutableState mutableState2, Destination destination) {
        Intrinsics.checkNotNullParameter(destination, "it");
        MainActivityKt.HookManagerApp$navigate(mutableState, mutableState2, destination);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$3$lambda$2(CoroutineScope coroutineScope, SnackbarHostState snackbarHostState, String str) {
        Intrinsics.checkNotNullParameter(str, "message");
        BuildersKt.launch$default(coroutineScope, (CoroutineContext) null, (CoroutineStart) null, new MainActivityKt$HookManagerApp$4$4$1$2$1$2$1$1(snackbarHostState, str, null), 3, (Object) null);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$5$lambda$4(CoroutineScope coroutineScope, MutableState mutableState, Context context) {
        mutableState.setValue(UpdateState.Checking.INSTANCE);
        BuildersKt.launch$default(coroutineScope, (CoroutineContext) null, (CoroutineStart) null, new MainActivityKt$HookManagerApp$4$4$1$2$1$3$1$1(context, mutableState, null), 3, (Object) null);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$11$lambda$10(MutableState mutableState) {
        MainActivityKt.HookManagerApp$lambda$19(mutableState, true);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$7$lambda$6(MutableState mutableState) {
        MainActivityKt.HookManagerApp$lambda$11(mutableState, true);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$9$lambda$8(MutableState mutableState) {
        MainActivityKt.HookManagerApp$lambda$15(mutableState, true);
        return Unit.INSTANCE;
    }
}
