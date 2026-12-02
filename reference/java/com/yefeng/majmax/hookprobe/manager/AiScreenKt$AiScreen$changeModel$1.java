package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import androidx.compose.runtime.MutableIntState;
import androidx.compose.runtime.MutableState;
import java.util.concurrent.CancellationException;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: compiled from: AiScreen.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
@DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$changeModel$1", f = "AiScreen.kt", i = {}, l = {137}, m = "invokeSuspend", n = {}, s = {})
final class AiScreenKt$AiScreen$changeModel$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ Function0<Unit> $action;
    final /* synthetic */ Context $context;
    final /* synthetic */ String $message;
    final /* synthetic */ MutableState<Boolean> $modelBusy$delegate;
    final /* synthetic */ MutableState<String> $modelMessage$delegate;
    final /* synthetic */ MutableIntState $modelRefresh$delegate;
    final /* synthetic */ boolean $requireConfigure;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    AiScreenKt$AiScreen$changeModel$1(String str, Function0<Unit> function0, boolean z, Context context, MutableState<String> mutableState, MutableIntState mutableIntState, MutableState<Boolean> mutableState2, Continuation<? super AiScreenKt$AiScreen$changeModel$1> continuation) {
        super(2, continuation);
        this.$message = str;
        this.$action = function0;
        this.$requireConfigure = z;
        this.$context = context;
        this.$modelMessage$delegate = mutableState;
        this.$modelRefresh$delegate = mutableIntState;
        this.$modelBusy$delegate = mutableState2;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new AiScreenKt$AiScreen$changeModel$1(this.$message, this.$action, this.$requireConfigure, this.$context, this.$modelMessage$delegate, this.$modelRefresh$delegate, this.$modelBusy$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object obj) throws Throwable {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        try {
            if (i != 0) {
                try {
                    if (i != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    ResultKt.throwOnFailure(obj);
                } catch (Throwable th) {
                    AiScreenKt.AiScreen$lambda$46(this.$modelBusy$delegate, false);
                    throw th;
                }
            } else {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                if (BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass1(this.$action, this.$requireConfigure, this.$context, null), (Continuation) this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            this.$modelMessage$delegate.setValue(this.$message);
            this.$modelRefresh$delegate.setIntValue(AiScreenKt.AiScreen$lambda$39(this.$modelRefresh$delegate) + 1);
        } catch (CancellationException e) {
            throw e;
        } catch (Throwable th2) {
            MutableState<String> mutableState = this.$modelMessage$delegate;
            String message = th2.getMessage();
            if (message == null) {
                message = "无法启用模型";
            }
            mutableState.setValue(message);
        }
        AiScreenKt.AiScreen$lambda$46(this.$modelBusy$delegate, false);
        return Unit.INSTANCE;
    }

    /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$changeModel$1$1, reason: invalid class name */
    /* JADX INFO: compiled from: AiScreen.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0000\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
    @DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$changeModel$1$1", f = "AiScreen.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Object>, Object> {
        final /* synthetic */ Function0<Unit> $action;
        final /* synthetic */ Context $context;
        final /* synthetic */ boolean $requireConfigure;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(Function0<Unit> function0, boolean z, Context context, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$action = function0;
            this.$requireConfigure = z;
            this.$context = context;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            Continuation<Unit> anonymousClass1 = new AnonymousClass1(this.$action, this.$requireConfigure, this.$context, continuation);
            anonymousClass1.L$0 = obj;
            return anonymousClass1;
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<Object> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        public final Object invokeSuspend(Object obj) throws Throwable {
            Object objM3584constructorimpl;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            this.$action.invoke();
            if (this.$requireConfigure) {
                AiNative.configurePolicy(OnnxModelStore.INSTANCE.enabledMask(this.$context));
                return Unit.INSTANCE;
            }
            Context context = this.$context;
            try {
                Result.Companion companion = Result.INSTANCE;
                AiNative.configurePolicy(OnnxModelStore.INSTANCE.enabledMask(context));
                objM3584constructorimpl = Result.m3584constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
            }
            return Result.m3583boximpl(objM3584constructorimpl);
        }
    }
}
