package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import androidx.compose.runtime.MutableState;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Triple;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: compiled from: AiScreen.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
@DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$3$1", f = "AiScreen.kt", i = {}, l = {116}, m = "invokeSuspend", n = {}, s = {})
final class AiScreenKt$AiScreen$3$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ Context $context;
    final /* synthetic */ MutableState<Boolean> $fourCustom$delegate;
    final /* synthetic */ MutableState<ImportedPolicy> $fourModel$delegate;
    final /* synthetic */ MutableState<Boolean> $modelsLoading$delegate;
    final /* synthetic */ MutableState<Boolean> $threeCustom$delegate;
    final /* synthetic */ MutableState<ImportedPolicy> $threeModel$delegate;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    AiScreenKt$AiScreen$3$1(MutableState<Boolean> mutableState, Context context, MutableState<ImportedPolicy> mutableState2, MutableState<ImportedPolicy> mutableState3, MutableState<Boolean> mutableState4, MutableState<Boolean> mutableState5, Continuation<? super AiScreenKt$AiScreen$3$1> continuation) {
        super(2, continuation);
        this.$modelsLoading$delegate = mutableState;
        this.$context = context;
        this.$fourModel$delegate = mutableState2;
        this.$threeModel$delegate = mutableState3;
        this.$fourCustom$delegate = mutableState4;
        this.$threeCustom$delegate = mutableState5;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new AiScreenKt$AiScreen$3$1(this.$modelsLoading$delegate, this.$context, this.$fourModel$delegate, this.$threeModel$delegate, this.$fourCustom$delegate, this.$threeCustom$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object obj) throws Throwable {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        boolean z = true;
        try {
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                AiScreenKt.AiScreen$lambda$43(this.$modelsLoading$delegate, true);
                this.label = 1;
                obj = BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass1(this.$context, null), (Continuation) this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            Triple triple = (Triple) obj;
            ImportedPolicy importedPolicy = (ImportedPolicy) triple.component1();
            ImportedPolicy importedPolicy2 = (ImportedPolicy) triple.component2();
            int iIntValue = ((Number) triple.component3()).intValue();
            this.$fourModel$delegate.setValue(importedPolicy);
            this.$threeModel$delegate.setValue(importedPolicy2);
            AiScreenKt.AiScreen$lambda$34(this.$fourCustom$delegate, (iIntValue & 1) != 0);
            MutableState<Boolean> mutableState = this.$threeCustom$delegate;
            if ((iIntValue & 2) == 0) {
                z = false;
            }
            AiScreenKt.AiScreen$lambda$37(mutableState, z);
            AiScreenKt.AiScreen$lambda$43(this.$modelsLoading$delegate, false);
            return Unit.INSTANCE;
        } catch (Throwable th) {
            AiScreenKt.AiScreen$lambda$43(this.$modelsLoading$delegate, false);
            throw th;
        }
    }

    /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$3$1$1, reason: invalid class name */
    /* JADX INFO: compiled from: AiScreen.kt */
    @Metadata(d1 = {"\u0000\u0012\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\b\n\u0002\u0018\u0002\u0010\u0000\u001a\u0018\u0012\u0006\u0012\u0004\u0018\u00010\u0002\u0012\u0006\u0012\u0004\u0018\u00010\u0002\u0012\u0004\u0012\u00020\u00030\u0001*\u00020\u0004H\n"}, d2 = {"<anonymous>", "Lkotlin/Triple;", "Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
    @DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$3$1$1", f = "AiScreen.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Triple<? extends ImportedPolicy, ? extends ImportedPolicy, ? extends Integer>>, Object> {
        final /* synthetic */ Context $context;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(Context context, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$context = context;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$context, continuation);
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Triple<ImportedPolicy, ImportedPolicy, Integer>> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        public final Object invokeSuspend(Object obj) throws Throwable {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            return new Triple(OnnxModelStore.INSTANCE.info(this.$context, 4), OnnxModelStore.INSTANCE.info(this.$context, 3), Boxing.boxInt(OnnxModelStore.INSTANCE.enabledMask(this.$context)));
        }
    }
}
