package com.yefeng.majmax.hookprobe.manager;

import androidx.compose.runtime.MutableState;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: MainActivity.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
@DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.MainActivityKt$HookManagerApp$1$1", f = "MainActivity.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
final class MainActivityKt$HookManagerApp$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ Destination $destination;
    final /* synthetic */ MutableState<Boolean> $embedOpen$delegate;
    final /* synthetic */ ManagerRoute $restored;
    final /* synthetic */ MutableState<String> $selectedName$delegate;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    MainActivityKt$HookManagerApp$1$1(ManagerRoute managerRoute, Destination destination, MutableState<Boolean> mutableState, MutableState<String> mutableState2, Continuation<? super MainActivityKt$HookManagerApp$1$1> continuation) {
        super(2, continuation);
        this.$restored = managerRoute;
        this.$destination = destination;
        this.$embedOpen$delegate = mutableState;
        this.$selectedName$delegate = mutableState2;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new MainActivityKt$HookManagerApp$1$1(this.$restored, this.$destination, this.$embedOpen$delegate, this.$selectedName$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object obj) throws Throwable {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        ResultKt.throwOnFailure(obj);
        if (this.$restored.getEmbed()) {
            MainActivityKt.HookManagerApp$lambda$11(this.$embedOpen$delegate, true);
        }
        if (!Intrinsics.areEqual(MainActivityKt.HookManagerApp$lambda$6(this.$selectedName$delegate), this.$destination.name())) {
            this.$selectedName$delegate.setValue(this.$destination.name());
        }
        return Unit.INSTANCE;
    }
}
