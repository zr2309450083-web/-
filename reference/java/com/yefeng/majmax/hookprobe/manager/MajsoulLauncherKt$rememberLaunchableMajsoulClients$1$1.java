package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import android.content.pm.PackageManager;
import androidx.compose.runtime.ProduceStateScope;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.RepeatOnLifecycleKt;
import java.util.ArrayList;
import java.util.List;
import kotlin.KotlinNothingValueException;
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
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: compiled from: MajsoulLauncher.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\u0012\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u0010\u0012\f\u0012\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00030\u0002H\n"}, d2 = {"<anonymous>", "", "Landroidx/compose/runtime/ProduceStateScope;", "", "Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;"}, k = 3, mv = {2, 0, 0}, xi = 48)
@DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.MajsoulLauncherKt$rememberLaunchableMajsoulClients$1$1", f = "MajsoulLauncher.kt", i = {}, l = {48}, m = "invokeSuspend", n = {}, s = {})
final class MajsoulLauncherKt$rememberLaunchableMajsoulClients$1$1 extends SuspendLambda implements Function2<ProduceStateScope<List<? extends MajsoulClient>>, Continuation<? super Unit>, Object> {
    final /* synthetic */ Context $context;
    final /* synthetic */ Lifecycle $lifecycle;
    private /* synthetic */ Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    MajsoulLauncherKt$rememberLaunchableMajsoulClients$1$1(Lifecycle lifecycle, Context context, Continuation<? super MajsoulLauncherKt$rememberLaunchableMajsoulClients$1$1> continuation) {
        super(2, continuation);
        this.$lifecycle = lifecycle;
        this.$context = context;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        Continuation<Unit> majsoulLauncherKt$rememberLaunchableMajsoulClients$1$1 = new MajsoulLauncherKt$rememberLaunchableMajsoulClients$1$1(this.$lifecycle, this.$context, continuation);
        majsoulLauncherKt$rememberLaunchableMajsoulClients$1$1.L$0 = obj;
        return majsoulLauncherKt$rememberLaunchableMajsoulClients$1$1;
    }

    public final Object invoke(ProduceStateScope<List<MajsoulClient>> produceStateScope, Continuation<? super Unit> continuation) {
        return create(produceStateScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.MajsoulLauncherKt$rememberLaunchableMajsoulClients$1$1$1, reason: invalid class name */
    /* JADX INFO: compiled from: MajsoulLauncher.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
    @DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.MajsoulLauncherKt$rememberLaunchableMajsoulClients$1$1$1", f = "MajsoulLauncher.kt", i = {}, l = {49, 53}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ ProduceStateScope<List<MajsoulClient>> $$this$produceState;
        final /* synthetic */ Context $context;
        Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(ProduceStateScope<List<MajsoulClient>> produceStateScope, Context context, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$$this$produceState = produceStateScope;
            this.$context = context;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$$this$produceState, this.$context, continuation);
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.MajsoulLauncherKt$rememberLaunchableMajsoulClients$1$1$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: MajsoulLauncher.kt */
        @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
        @DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.MajsoulLauncherKt$rememberLaunchableMajsoulClients$1$1$1$1", f = "MajsoulLauncher.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        static final class C00381 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends MajsoulClient>>, Object> {
            final /* synthetic */ Context $context;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C00381(Context context, Continuation<? super C00381> continuation) {
                super(2, continuation);
                this.$context = context;
            }

            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C00381(this.$context, continuation);
            }

            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends MajsoulClient>> continuation) {
                return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
            }

            public final Object invokeSuspend(Object obj) throws Throwable {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                PackageManager packageManager = this.$context.getPackageManager();
                Iterable entries = MajsoulClient.getEntries();
                ArrayList arrayList = new ArrayList();
                for (Object obj2 : entries) {
                    if (packageManager.getLaunchIntentForPackage(((MajsoulClient) obj2).getPackageName()) != null) {
                        arrayList.add(obj2);
                    }
                }
                return arrayList;
            }
        }

        public final Object invokeSuspend(Object obj) throws Throwable {
            ProduceStateScope<List<MajsoulClient>> produceStateScope;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i != 0) {
                if (i == 1) {
                    produceStateScope = (ProduceStateScope) this.L$0;
                    ResultKt.throwOnFailure(obj);
                } else {
                    if (i != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    ResultKt.throwOnFailure(obj);
                }
                throw new KotlinNothingValueException();
            }
            ResultKt.throwOnFailure(obj);
            produceStateScope = this.$$this$produceState;
            this.L$0 = produceStateScope;
            this.label = 1;
            obj = BuildersKt.withContext(Dispatchers.getIO(), new C00381(this.$context, null), (Continuation) this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            produceStateScope.setValue(obj);
            this.L$0 = null;
            this.label = 2;
            if (DelayKt.awaitCancellation((Continuation) this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            throw new KotlinNothingValueException();
        }
    }

    public final Object invokeSuspend(Object obj) throws Throwable {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            ProduceStateScope produceStateScope = (ProduceStateScope) this.L$0;
            this.label = 1;
            if (RepeatOnLifecycleKt.repeatOnLifecycle(this.$lifecycle, Lifecycle.State.RESUMED, new AnonymousClass1(produceStateScope, this.$context, null), (Continuation<? super Unit>) this) == coroutine_suspended) {
                return coroutine_suspended;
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
