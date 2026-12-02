package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import androidx.compose.runtime.MutableState;
import java.io.File;
import java.util.concurrent.CancellationException;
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
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: compiled from: ApkUpdates.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
@DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.ApkUpdatesKt$ApkUpdateActions$install$1", f = "ApkUpdates.kt", i = {0}, l = {183}, m = "invokeSuspend", n = {"$this$launch"}, s = {"L$0"})
final class ApkUpdatesKt$ApkUpdateActions$install$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ Context $context;
    final /* synthetic */ File $file;
    final /* synthetic */ MutableState<String> $installError$delegate;
    final /* synthetic */ MutableState<Boolean> $installing$delegate;
    final /* synthetic */ ApkRelease $release;
    private /* synthetic */ Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    ApkUpdatesKt$ApkUpdateActions$install$1(ApkRelease apkRelease, Context context, File file, MutableState<String> mutableState, MutableState<Boolean> mutableState2, Continuation<? super ApkUpdatesKt$ApkUpdateActions$install$1> continuation) {
        super(2, continuation);
        this.$release = apkRelease;
        this.$context = context;
        this.$file = file;
        this.$installError$delegate = mutableState;
        this.$installing$delegate = mutableState2;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        Continuation<Unit> apkUpdatesKt$ApkUpdateActions$install$1 = new ApkUpdatesKt$ApkUpdateActions$install$1(this.$release, this.$context, this.$file, this.$installError$delegate, this.$installing$delegate, continuation);
        apkUpdatesKt$ApkUpdateActions$install$1.L$0 = obj;
        return apkUpdatesKt$ApkUpdateActions$install$1;
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object obj) throws Throwable {
        Object objM3584constructorimpl;
        Object objM3584constructorimpl2;
        String message;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        try {
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
                Context context = this.$context;
                File file = this.$file;
                ApkRelease apkRelease = this.$release;
                Result.Companion companion = Result.INSTANCE;
                CoroutineContext io = Dispatchers.getIO();
                ApkUpdatesKt$ApkUpdateActions$install$1$verified$1$1 apkUpdatesKt$ApkUpdateActions$install$1$verified$1$1 = new ApkUpdatesKt$ApkUpdateActions$install$1$verified$1$1(context, file, apkRelease, null);
                this.L$0 = coroutineScope;
                this.label = 1;
                if (BuildersKt.withContext(io, apkUpdatesKt$ApkUpdateActions$install$1$verified$1$1, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            objM3584constructorimpl = Result.m3584constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        Throwable thM3587exceptionOrNullimpl = Result.m3587exceptionOrNullimpl(objM3584constructorimpl);
        CancellationException cancellationException = thM3587exceptionOrNullimpl instanceof CancellationException ? (CancellationException) thM3587exceptionOrNullimpl : null;
        if (cancellationException != null) {
            throw cancellationException;
        }
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            ApkUpdates.INSTANCE.discardInvalid(this.$release);
            MutableState<String> mutableState = this.$installError$delegate;
            Throwable thM3587exceptionOrNullimpl2 = Result.m3587exceptionOrNullimpl(objM3584constructorimpl);
            if (thM3587exceptionOrNullimpl2 == null || (message = thM3587exceptionOrNullimpl2.getMessage()) == null) {
                message = "安装包校验失败，请重新下载";
            }
            mutableState.setValue(message);
            ApkUpdatesKt.ApkUpdateActions$lambda$4(this.$installing$delegate, false);
            return Unit.INSTANCE;
        }
        Context context2 = this.$context;
        File file2 = this.$file;
        try {
            Result.Companion companion3 = Result.INSTANCE;
            context2.startActivity(ApkUpdates.INSTANCE.installIntent(context2, file2));
            objM3584constructorimpl2 = Result.m3584constructorimpl(Unit.INSTANCE);
        } catch (Throwable th2) {
            Result.Companion companion4 = Result.INSTANCE;
            objM3584constructorimpl2 = Result.m3584constructorimpl(ResultKt.createFailure(th2));
        }
        MutableState<String> mutableState2 = this.$installError$delegate;
        Throwable thM3587exceptionOrNullimpl3 = Result.m3587exceptionOrNullimpl(objM3584constructorimpl2);
        if (thM3587exceptionOrNullimpl3 != null) {
            String message2 = thM3587exceptionOrNullimpl3.getMessage();
            if (message2 == null) {
                message2 = "无法打开系统安装界面";
            }
            mutableState2.setValue(message2);
        }
        ApkUpdatesKt.ApkUpdateActions$lambda$4(this.$installing$delegate, false);
        return Unit.INSTANCE;
    }
}
