package com.yefeng.majmax.hookprobe.manager;

import androidx.compose.runtime.MutableIntState;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.FunctionReferenceImpl;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MainActivity.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
/* synthetic */ class MainActivityKt$LogsScreen$3$1$1$1$3$1 extends FunctionReferenceImpl implements Function0<Unit> {
    final /* synthetic */ MutableIntState $refreshVersion$delegate;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    MainActivityKt$LogsScreen$3$1$1$1$3$1(MutableIntState mutableIntState) {
        super(0, Intrinsics.Kotlin.class, "refresh", "LogsScreen$refresh(Landroidx/compose/runtime/MutableIntState;)V", 0);
        this.$refreshVersion$delegate = mutableIntState;
    }

    public /* bridge */ /* synthetic */ Object invoke() {
        m3540invoke();
        return Unit.INSTANCE;
    }

    /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
    public final void m3540invoke() {
        MainActivityKt.LogsScreen$refresh(this.$refreshVersion$delegate);
    }
}
