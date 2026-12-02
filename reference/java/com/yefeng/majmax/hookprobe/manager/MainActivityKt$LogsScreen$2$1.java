package com.yefeng.majmax.hookprobe.manager;

import androidx.compose.foundation.lazy.LazyListState;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.State;
import java.util.List;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: MainActivity.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
@DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$2$1", f = "MainActivity.kt", i = {}, l = {550}, m = "invokeSuspend", n = {}, s = {})
final class MainActivityKt$LogsScreen$2$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ LazyListState $activeScroll;
    final /* synthetic */ MutableState<Boolean> $followLatest$delegate;
    final /* synthetic */ State<List<DiagnosticRecord>> $visible$delegate;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    MainActivityKt$LogsScreen$2$1(LazyListState lazyListState, MutableState<Boolean> mutableState, State<? extends List<DiagnosticRecord>> state, Continuation<? super MainActivityKt$LogsScreen$2$1> continuation) {
        super(2, continuation);
        this.$activeScroll = lazyListState;
        this.$followLatest$delegate = mutableState;
        this.$visible$delegate = state;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new MainActivityKt$LogsScreen$2$1(this.$activeScroll, this.$followLatest$delegate, this.$visible$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object obj) throws Throwable {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            if (MainActivityKt.LogsScreen$lambda$89(this.$followLatest$delegate) && !MainActivityKt.LogsScreen$lambda$107(this.$visible$delegate).isEmpty()) {
                this.label = 1;
                if (LazyListState.scrollToItem$default(this.$activeScroll, CollectionsKt.getLastIndex(MainActivityKt.LogsScreen$lambda$107(this.$visible$delegate)), 0, (Continuation) this, 2, (Object) null) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
        }
        return Unit.INSTANCE;
    }
}
