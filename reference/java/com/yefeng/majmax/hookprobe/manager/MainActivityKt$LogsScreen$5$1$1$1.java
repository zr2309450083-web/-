package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import androidx.compose.runtime.MutableState;
import java.util.List;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: compiled from: MainActivity.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
@DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$5$1$1$1", f = "MainActivity.kt", i = {}, l = {741}, m = "invokeSuspend", n = {}, s = {})
final class MainActivityKt$LogsScreen$5$1$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ MutableState<List<DiagnosticRecord>> $assistantLines$delegate;
    final /* synthetic */ MutableState<Boolean> $clearBusy$delegate;
    final /* synthetic */ MutableState<Boolean> $clearError$delegate;
    final /* synthetic */ Context $context;
    final /* synthetic */ MutableState<List<DiagnosticRecord>> $hookLines$delegate;
    final /* synthetic */ DiagnosticKind $kind;
    final /* synthetic */ MutableState<Boolean> $showClear$delegate;
    private /* synthetic */ Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    MainActivityKt$LogsScreen$5$1$1$1(Context context, DiagnosticKind diagnosticKind, MutableState<List<DiagnosticRecord>> mutableState, MutableState<List<DiagnosticRecord>> mutableState2, MutableState<Boolean> mutableState3, MutableState<Boolean> mutableState4, MutableState<Boolean> mutableState5, Continuation<? super MainActivityKt$LogsScreen$5$1$1$1> continuation) {
        super(2, continuation);
        this.$context = context;
        this.$kind = diagnosticKind;
        this.$hookLines$delegate = mutableState;
        this.$assistantLines$delegate = mutableState2;
        this.$showClear$delegate = mutableState3;
        this.$clearError$delegate = mutableState4;
        this.$clearBusy$delegate = mutableState5;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        Continuation<Unit> mainActivityKt$LogsScreen$5$1$1$1 = new MainActivityKt$LogsScreen$5$1$1$1(this.$context, this.$kind, this.$hookLines$delegate, this.$assistantLines$delegate, this.$showClear$delegate, this.$clearError$delegate, this.$clearBusy$delegate, continuation);
        mainActivityKt$LogsScreen$5$1$1$1.L$0 = obj;
        return mainActivityKt$LogsScreen$5$1$1$1;
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object obj) throws Throwable {
        Object objM3584constructorimpl;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        try {
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                Context context = this.$context;
                DiagnosticKind diagnosticKind = this.$kind;
                Result.Companion companion = Result.INSTANCE;
                CoroutineContext io = Dispatchers.getIO();
                MainActivityKt$LogsScreen$5$1$1$1$1$1 mainActivityKt$LogsScreen$5$1$1$1$1$1 = new MainActivityKt$LogsScreen$5$1$1$1$1$1(context, diagnosticKind, null);
                this.label = 1;
                obj = BuildersKt.withContext(io, mainActivityKt$LogsScreen$5$1$1$1$1$1, this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            objM3584constructorimpl = Result.m3584constructorimpl((Pair) obj);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        MutableState<List<DiagnosticRecord>> mutableState = this.$hookLines$delegate;
        MutableState<List<DiagnosticRecord>> mutableState2 = this.$assistantLines$delegate;
        MutableState<Boolean> mutableState3 = this.$showClear$delegate;
        if (Result.m3591isSuccessimpl(objM3584constructorimpl)) {
            Pair pair = (Pair) objM3584constructorimpl;
            List list = (List) pair.component1();
            List list2 = (List) pair.component2();
            mutableState.setValue(list);
            mutableState2.setValue(list2);
            MainActivityKt.LogsScreen$lambda$96(mutableState3, false);
        }
        MutableState<Boolean> mutableState4 = this.$clearError$delegate;
        if (Result.m3587exceptionOrNullimpl(objM3584constructorimpl) != null) {
            MainActivityKt.LogsScreen$lambda$105(mutableState4, true);
        }
        MainActivityKt.LogsScreen$lambda$102(this.$clearBusy$delegate, false);
        return Unit.INSTANCE;
    }
}
