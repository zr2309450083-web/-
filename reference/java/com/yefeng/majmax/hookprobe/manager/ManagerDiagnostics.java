package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import java.util.List;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.CoroutineStart;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.SupervisorKt;
import org.json.JSONObject;

/* JADX INFO: compiled from: MainActivity.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\bÂ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J2\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\u000b2\u0006\u0010\r\u001a\u00020\u000b2\n\b\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u000bJ\u0014\u0010\u000f\u001a\b\u0012\u0004\u0012\u00020\u00110\u00102\u0006\u0010\b\u001a\u00020\tR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0012"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/ManagerDiagnostics;", "", "<init>", "()V", "scope", "Lkotlinx/coroutines/CoroutineScope;", "append", "Lkotlinx/coroutines/Job;", "context", "Landroid/content/Context;", "level", "", "source", "message", "code", "read", "", "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
final class ManagerDiagnostics {
    public static final ManagerDiagnostics INSTANCE = new ManagerDiagnostics();
    private static final CoroutineScope scope = CoroutineScopeKt.CoroutineScope(SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null).plus(Dispatchers.getIO()));

    private ManagerDiagnostics() {
    }

    public static /* synthetic */ Job append$default(ManagerDiagnostics managerDiagnostics, Context context, String str, String str2, String str3, String str4, int i, Object obj) {
        if ((i & 16) != 0) {
            str4 = null;
        }
        return managerDiagnostics.append(context, str, str2, str3, str4);
    }

    public final Job append(Context context, String level, String source, String message, String code) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(level, "level");
        Intrinsics.checkNotNullParameter(source, "source");
        Intrinsics.checkNotNullParameter(message, "message");
        if (code == null) {
            if (Intrinsics.areEqual(source, "diagnostics")) {
                code = "EXPORT_FAILED";
            } else {
                String str = message;
                if (StringsKt.contains$default(str, "启动目标游戏", false, 2, (Object) null)) {
                    code = "GAME_LAUNCH_REQUESTED";
                } else if (StringsKt.contains$default(str, "刷新诊断状态", false, 2, (Object) null)) {
                    code = "DIAGNOSTICS_REFRESH";
                } else {
                    code = StringsKt.contains$default(str, "设置仍由游戏内页面管理", false, 2, (Object) null) ? "GAME_SETTINGS_OPENED" : "MANAGER_ACTION";
                }
            }
        }
        return BuildersKt.launch$default(scope, (CoroutineContext) null, (CoroutineStart) null, new AnonymousClass1(context.getApplicationContext(), level, code, source, null), 3, (Object) null);
    }

    /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.ManagerDiagnostics$append$1, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivity.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
    @DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.ManagerDiagnostics$append$1", f = "MainActivity.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Context $app;
        final /* synthetic */ String $level;
        final /* synthetic */ String $resolved;
        final /* synthetic */ String $source;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(Context context, String str, String str2, String str3, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$app = context;
            this.$level = str;
            this.$resolved = str2;
            this.$source = str3;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$app, this.$level, this.$resolved, this.$source, continuation);
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        public final Object invokeSuspend(Object obj) throws Throwable {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            DiagnosticsStore diagnosticsStore = DiagnosticsStore.INSTANCE;
            Context context = this.$app;
            Intrinsics.checkNotNull(context);
            String str = this.$level;
            String str2 = this.$resolved;
            JSONObject jSONObjectPut = new JSONObject().put("reason", StringsKt.take(this.$source, 24));
            Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
            diagnosticsStore.appendAssistant(context, str, "manager", str2, jSONObjectPut);
            return Unit.INSTANCE;
        }
    }

    public final List<DiagnosticRecord> read(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return DiagnosticsStore.INSTANCE.read(context, DiagnosticKind.Assistant);
    }
}
