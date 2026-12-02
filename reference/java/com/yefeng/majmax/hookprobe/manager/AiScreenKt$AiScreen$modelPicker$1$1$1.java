package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import android.net.Uri;
import androidx.compose.runtime.MutableIntState;
import androidx.compose.runtime.MutableState;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: compiled from: AiScreen.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
@DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$modelPicker$1$1$1", f = "AiScreen.kt", i = {}, l = {171}, m = "invokeSuspend", n = {}, s = {})
final class AiScreenKt$AiScreen$modelPicker$1$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ Context $context;
    final /* synthetic */ MutableState<Boolean> $modelBusy$delegate;
    final /* synthetic */ MutableState<String> $modelMessage$delegate;
    final /* synthetic */ MutableIntState $modelRefresh$delegate;
    final /* synthetic */ Uri $uri;
    private /* synthetic */ Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    AiScreenKt$AiScreen$modelPicker$1$1$1(MutableState<Boolean> mutableState, MutableState<String> mutableState2, Context context, Uri uri, MutableIntState mutableIntState, Continuation<? super AiScreenKt$AiScreen$modelPicker$1$1$1> continuation) {
        super(2, continuation);
        this.$modelBusy$delegate = mutableState;
        this.$modelMessage$delegate = mutableState2;
        this.$context = context;
        this.$uri = uri;
        this.$modelRefresh$delegate = mutableIntState;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        Continuation<Unit> aiScreenKt$AiScreen$modelPicker$1$1$1 = new AiScreenKt$AiScreen$modelPicker$1$1$1(this.$modelBusy$delegate, this.$modelMessage$delegate, this.$context, this.$uri, this.$modelRefresh$delegate, continuation);
        aiScreenKt$AiScreen$modelPicker$1$1$1.L$0 = obj;
        return aiScreenKt$AiScreen$modelPicker$1$1$1;
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object obj) throws Throwable {
        Object objM3584constructorimpl;
        String strTake;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        try {
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                AiScreenKt.AiScreen$lambda$46(this.$modelBusy$delegate, true);
                this.$modelMessage$delegate.setValue("正在复制并检查模型…");
                Context context = this.$context;
                Uri uri = this.$uri;
                Result.Companion companion = Result.INSTANCE;
                CoroutineContext io = Dispatchers.getIO();
                AiScreenKt$AiScreen$modelPicker$1$1$1$1$1 aiScreenKt$AiScreen$modelPicker$1$1$1$1$1 = new AiScreenKt$AiScreen$modelPicker$1$1$1$1$1(context, uri, null);
                this.label = 1;
                obj = BuildersKt.withContext(io, aiScreenKt$AiScreen$modelPicker$1$1$1$1$1, this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            objM3584constructorimpl = Result.m3584constructorimpl((ImportedPolicy) obj);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        MutableIntState mutableIntState = this.$modelRefresh$delegate;
        MutableState<String> mutableState = this.$modelMessage$delegate;
        if (Result.m3591isSuccessimpl(objM3584constructorimpl)) {
            mutableIntState.setIntValue(AiScreenKt.AiScreen$lambda$39(mutableIntState) + 1);
            mutableState.setValue(((ImportedPolicy) objM3584constructorimpl).getPlayers() + " 人模型已校验并暂存；下一次完整牌局同步时生效。");
        }
        MutableState<String> mutableState2 = this.$modelMessage$delegate;
        Throwable thM3587exceptionOrNullimpl = Result.m3587exceptionOrNullimpl(objM3584constructorimpl);
        if (thM3587exceptionOrNullimpl != null) {
            String message = thM3587exceptionOrNullimpl.getMessage();
            if (message == null || (strTake = StringsKt.take(message, 160)) == null) {
                strTake = "未知错误";
            }
            mutableState2.setValue("模型导入失败：" + strTake);
        }
        AiScreenKt.AiScreen$lambda$46(this.$modelBusy$delegate, false);
        return Unit.INSTANCE;
    }
}
