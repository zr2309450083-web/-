package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import androidx.compose.runtime.MutableState;
import java.util.concurrent.CancellationException;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: compiled from: AiScreen.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
@DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$selfTestModel$1", f = "AiScreen.kt", i = {}, l = {156}, m = "invokeSuspend", n = {}, s = {})
final class AiScreenKt$AiScreen$selfTestModel$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ Context $context;
    final /* synthetic */ MutableState<Boolean> $modelBusy$delegate;
    final /* synthetic */ MutableState<String> $modelMessage$delegate;
    final /* synthetic */ int $players;
    Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    AiScreenKt$AiScreen$selfTestModel$1(Context context, int i, MutableState<String> mutableState, MutableState<Boolean> mutableState2, Continuation<? super AiScreenKt$AiScreen$selfTestModel$1> continuation) {
        super(2, continuation);
        this.$context = context;
        this.$players = i;
        this.$modelMessage$delegate = mutableState;
        this.$modelBusy$delegate = mutableState2;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new AiScreenKt$AiScreen$selfTestModel$1(this.$context, this.$players, this.$modelMessage$delegate, this.$modelBusy$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object obj) throws Throwable {
        MutableState<String> mutableState;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        try {
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                MutableState<String> mutableState2 = this.$modelMessage$delegate;
                this.L$0 = mutableState2;
                this.label = 1;
                Object objWithContext = BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass1(this.$context, this.$players, null), (Continuation) this);
                if (objWithContext == coroutine_suspended) {
                    return coroutine_suspended;
                }
                mutableState = mutableState2;
                obj = objWithContext;
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                mutableState = (MutableState) this.L$0;
                try {
                    ResultKt.throwOnFailure(obj);
                } catch (Throwable th) {
                    AiScreenKt.AiScreen$lambda$46(this.$modelBusy$delegate, false);
                    throw th;
                }
            }
            mutableState.setValue((String) obj);
        } catch (CancellationException e) {
            throw e;
        } catch (Throwable th2) {
            MutableState<String> mutableState3 = this.$modelMessage$delegate;
            String message = th2.getMessage();
            if (message == null) {
                message = "自检失败";
            }
            mutableState3.setValue(message);
        }
        AiScreenKt.AiScreen$lambda$46(this.$modelBusy$delegate, false);
        return Unit.INSTANCE;
    }

    /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$selfTestModel$1$1, reason: invalid class name */
    /* JADX INFO: compiled from: AiScreen.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
    @DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$selfTestModel$1$1", f = "AiScreen.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super String>, Object> {
        final /* synthetic */ Context $context;
        final /* synthetic */ int $players;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(Context context, int i, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$context = context;
            this.$players = i;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$context, this.$players, continuation);
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super String> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        public final Object invokeSuspend(Object obj) throws Throwable {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            return OnnxModelStore.INSTANCE.selfTest(this.$context, this.$players);
        }
    }
}
