package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import androidx.compose.runtime.MutableIntState;
import androidx.compose.runtime.MutableState;
import java.io.File;
import java.util.List;
import java.util.concurrent.CancellationException;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;

/* JADX INFO: compiled from: MainActivity.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
@DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$10$1$1$1", f = "MainActivity.kt", i = {}, l = {866, 867, 870}, m = "invokeSuspend", n = {}, s = {})
final class MainActivityKt$LogsScreen$10$1$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ Context $appContext;
    final /* synthetic */ List<Long> $durations;
    final /* synthetic */ MutableState<Boolean> $exportBusy$delegate;
    final /* synthetic */ MutableState<String> $exportError$delegate;
    final /* synthetic */ MutableState<ExportOutcome> $exportOutcome$delegate;
    final /* synthetic */ MutableIntState $range$delegate;
    final /* synthetic */ Job $started;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    MainActivityKt$LogsScreen$10$1$1$1(Job job, Context context, List<Long> list, MutableIntState mutableIntState, MutableState<ExportOutcome> mutableState, MutableState<String> mutableState2, MutableState<Boolean> mutableState3, Continuation<? super MainActivityKt$LogsScreen$10$1$1$1> continuation) {
        super(2, continuation);
        this.$started = job;
        this.$appContext = context;
        this.$durations = list;
        this.$range$delegate = mutableIntState;
        this.$exportOutcome$delegate = mutableState;
        this.$exportError$delegate = mutableState2;
        this.$exportBusy$delegate = mutableState3;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new MainActivityKt$LogsScreen$10$1$1$1(this.$started, this.$appContext, this.$durations, this.$range$delegate, this.$exportOutcome$delegate, this.$exportError$delegate, this.$exportBusy$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Code duplicated, block: B:27:0x0075 A[RETURN] */
    public final Object invokeSuspend(Object obj) throws Throwable {
        String simpleName;
        Context context;
        final MutableState<ExportOutcome> mutableState;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        try {
            if (i != 0) {
                if (i == 1) {
                    ResultKt.throwOnFailure(obj);
                } else if (i != 2) {
                    try {
                        if (i != 3) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        ResultKt.throwOnFailure(obj);
                    } catch (Throwable th) {
                        MainActivityKt.LogsScreen$lambda$113(this.$exportBusy$delegate, false);
                        throw th;
                    }
                } else {
                    ResultKt.throwOnFailure(obj);
                    context = this.$appContext;
                    Intrinsics.checkNotNull(context);
                    mutableState = this.$exportOutcome$delegate;
                    this.label = 3;
                    if (MainActivityKt.deliverExport(context, (File) obj, new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$10$1$1$1$$ExternalSyntheticLambda0
                        public final Object invoke(Object obj2) {
                            return MainActivityKt$LogsScreen$10$1$1$1.invokeSuspend$lambda$0(mutableState, (ExportOutcome) obj2);
                        }
                    }, (Continuation) this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                MainActivityKt.LogsScreen$lambda$113(this.$exportBusy$delegate, false);
                return Unit.INSTANCE;
            }
            ResultKt.throwOnFailure(obj);
            this.label = 1;
            if (this.$started.join((Continuation) this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            this.label = 2;
            obj = BuildersKt.withContext(Dispatchers.getIO(), new MainActivityKt$LogsScreen$10$1$1$1$file$1(this.$appContext, this.$durations, this.$range$delegate, null), (Continuation) this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            context = this.$appContext;
            Intrinsics.checkNotNull(context);
            mutableState = this.$exportOutcome$delegate;
            this.label = 3;
            if (MainActivityKt.deliverExport(context, (File) obj, new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$10$1$1$1$$ExternalSyntheticLambda0
                public final Object invoke(Object obj2) {
                    return MainActivityKt$LogsScreen$10$1$1$1.invokeSuspend$lambda$0(mutableState, (ExportOutcome) obj2);
                }
            }, (Continuation) this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } catch (CancellationException e) {
            throw e;
        } catch (Throwable th2) {
            String message = th2.getMessage();
            if (message == null || (simpleName = StringsKt.take(message, 120)) == null) {
                simpleName = th2.getClass().getSimpleName();
            }
            MainActivityKt.LogsScreen$lambda$116(this.$exportError$delegate, simpleName);
            ManagerDiagnostics managerDiagnostics = ManagerDiagnostics.INSTANCE;
            Context context2 = this.$appContext;
            Intrinsics.checkNotNull(context2);
            managerDiagnostics.append(context2, "ERROR", "diagnostics", "故障包生成失败", "EXPORT_FAILED");
        }
        MainActivityKt.LogsScreen$lambda$113(this.$exportBusy$delegate, false);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invokeSuspend$lambda$0(MutableState mutableState, ExportOutcome exportOutcome) {
        MainActivityKt.LogsScreen$lambda$119(mutableState, exportOutcome);
        return Unit.INSTANCE;
    }
}
