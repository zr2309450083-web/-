package com.yefeng.majmax.hookprobe.manager;

import androidx.compose.runtime.ProduceStateScope;
import java.util.List;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: compiled from: MainActivity.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\u0012\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00040\u00030\u0002H\n"}, d2 = {"<anonymous>", "", "Landroidx/compose/runtime/ProduceStateScope;", "", "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;"}, k = 3, mv = {2, 0, 0}, xi = 48)
@DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$visible$2$1", f = "MainActivity.kt", i = {0}, l = {545, 546}, m = "invokeSuspend", n = {"$this$produceState"}, s = {"L$0"})
final class MainActivityKt$LogsScreen$visible$2$1 extends SuspendLambda implements Function2<ProduceStateScope<List<? extends DiagnosticRecord>>, Continuation<? super Unit>, Object> {
    final /* synthetic */ ManagerLanguage $language;
    final /* synthetic */ String $level;
    final /* synthetic */ List<DiagnosticRecord> $lines;
    final /* synthetic */ String $query;
    private /* synthetic */ Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    MainActivityKt$LogsScreen$visible$2$1(String str, List<DiagnosticRecord> list, String str2, ManagerLanguage managerLanguage, Continuation<? super MainActivityKt$LogsScreen$visible$2$1> continuation) {
        super(2, continuation);
        this.$query = str;
        this.$lines = list;
        this.$level = str2;
        this.$language = managerLanguage;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        Continuation<Unit> mainActivityKt$LogsScreen$visible$2$1 = new MainActivityKt$LogsScreen$visible$2$1(this.$query, this.$lines, this.$level, this.$language, continuation);
        mainActivityKt$LogsScreen$visible$2$1.L$0 = obj;
        return mainActivityKt$LogsScreen$visible$2$1;
    }

    public final Object invoke(ProduceStateScope<List<DiagnosticRecord>> produceStateScope, Continuation<? super Unit> continuation) {
        return create(produceStateScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object obj) throws Throwable {
        ProduceStateScope produceStateScope;
        ProduceStateScope produceStateScope2;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            produceStateScope = (ProduceStateScope) this.L$0;
            if (!StringsKt.isBlank(this.$query)) {
                this.L$0 = produceStateScope;
                this.label = 1;
                if (DelayKt.delay(120L, (Continuation) this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else {
            if (i == 1) {
                produceStateScope = (ProduceStateScope) this.L$0;
                ResultKt.throwOnFailure(obj);
            } else {
                if (i != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                produceStateScope2 = (ProduceStateScope) this.L$0;
                ResultKt.throwOnFailure(obj);
            }
            produceStateScope2.setValue(obj);
            return Unit.INSTANCE;
        }
        this.L$0 = produceStateScope;
        this.label = 2;
        obj = BuildersKt.withContext(Dispatchers.getDefault(), new AnonymousClass1(this.$lines, this.$query, this.$level, this.$language, null), (Continuation) this);
        if (obj == coroutine_suspended) {
            return coroutine_suspended;
        }
        produceStateScope2 = produceStateScope;
        produceStateScope2.setValue(obj);
        return Unit.INSTANCE;
    }

    /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$visible$2$1$1, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivity.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
    @DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.MainActivityKt$LogsScreen$visible$2$1$1", f = "MainActivity.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends DiagnosticRecord>>, Object> {
        final /* synthetic */ ManagerLanguage $language;
        final /* synthetic */ String $level;
        final /* synthetic */ List<DiagnosticRecord> $lines;
        final /* synthetic */ String $query;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(List<DiagnosticRecord> list, String str, String str2, ManagerLanguage managerLanguage, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$lines = list;
            this.$query = str;
            this.$level = str2;
            this.$language = managerLanguage;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$lines, this.$query, this.$level, this.$language, continuation);
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super List<DiagnosticRecord>> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        public final Object invokeSuspend(Object obj) throws Throwable {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            return ManagerLogQueryKt.filterManagerLogs(this.$lines, this.$query, this.$level, this.$language);
        }
    }
}
