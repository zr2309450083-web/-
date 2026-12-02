package com.yefeng.majmax.hookprobe.manager;

import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.IntentSender;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageInstaller;
import android.net.Uri;
import android.os.Build;
import android.util.AtomicFile;
import com.wind.meditor.utils.NodeValue;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.Reader;
import java.util.UUID;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.ByteStreamsKt;
import kotlin.io.CloseableKt;
import kotlin.io.TextStreamsKt;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.text.Charsets;
import kotlin.text.Regex;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.CoroutineStart;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.SupervisorKt;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import org.json.JSONObject;

/* JADX INFO: compiled from: EmbeddingInstaller.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000V\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\n\bÁ\u0002\u0018\u00002\u00020\u0001:\u0001+B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0013J\u0016\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0016\u001a\u00020\u0017J\u0016\u0010\u0018\u001a\u00020\u00152\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0019\u001a\u00020\u001aJ\u0006\u0010\u001b\u001a\u00020\u0015J\u0006\u0010\u001c\u001a\u00020\u0015J\u000e\u0010\u001d\u001a\u00020\u00152\u0006\u0010\u0012\u001a\u00020\u0013J\u0016\u0010\u001e\u001a\u00020\u00152\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0016\u001a\u00020\u0017J\u000e\u0010\u001f\u001a\u00020\u00152\u0006\u0010\u0012\u001a\u00020\u0013J\u0018\u0010 \u001a\u00020\u00152\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010!\u001a\u00020\"H\u0002J \u0010#\u001a\u00020\u00152\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010!\u001a\u00020\"2\u0006\u0010$\u001a\u00020\u000eH\u0002J\u001d\u0010%\u001a\u00020\u00152\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0016\u001a\u00020\u0017H\u0000¢\u0006\u0002\b&J\u001d\u0010'\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0016\u001a\u00020\u0017H\u0000¢\u0006\u0002\b(J\u0018\u0010)\u001a\u00020\u00152\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010!\u001a\u00020\"H\u0002J\u0012\u0010!\u001a\u0004\u0018\u00010\"2\u0006\u0010\u0012\u001a\u00020\u0013H\u0002J\u0010\u0010*\u001a\u00020\u00152\u0006\u0010\u0012\u001a\u00020\u0013H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\b0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u0017\u0010\t\u001a\b\u0012\u0004\u0012\u00020\b0\n¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u000e\u0010\r\u001a\u00020\u000eX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u000eX\u0082T¢\u0006\u0002\n\u0000¨\u0006,"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller;", "", "<init>", "()V", "scope", "Lkotlinx/coroutines/CoroutineScope;", "mutable", "Lkotlinx/coroutines/flow/MutableStateFlow;", "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;", "state", "Lkotlinx/coroutines/flow/StateFlow;", "getState", "()Lkotlinx/coroutines/flow/StateFlow;", "PREFS", "", "RECORD", "hasPending", "", "context", "Landroid/content/Context;", "install", "", "artifact", "Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;", "result", "intent", "Landroid/content/Intent;", "confirmationLaunched", "confirmationFailed", "cancel", "retry", "restore", "complete", EmbeddingInstaller.RECORD, "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;", "terminalFailure", "code", "validateArtifact", "validateArtifact$MajsoulHookProbe_arm64Release", "cleanupInstalledArtifact", "cleanupInstalledArtifact$MajsoulHookProbe_arm64Release", "persist", "clear", "Pending", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class EmbeddingInstaller {
    public static final int $stable;
    private static final String PREFS = "embedding-install-session";
    private static final String RECORD = "pending";
    private static final MutableStateFlow<EmbeddingInstallState> mutable;
    private static final StateFlow<EmbeddingInstallState> state;
    public static final EmbeddingInstaller INSTANCE = new EmbeddingInstaller();
    private static final CoroutineScope scope = CoroutineScopeKt.CoroutineScope(SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null).plus(Dispatchers.getIO()));

    private EmbeddingInstaller() {
    }

    static {
        MutableStateFlow<EmbeddingInstallState> MutableStateFlow = StateFlowKt.MutableStateFlow(new EmbeddingInstallState(null, false, false, null, false, null, 63, null));
        mutable = MutableStateFlow;
        state = FlowKt.asStateFlow(MutableStateFlow);
        $stable = 8;
    }

    public final StateFlow<EmbeddingInstallState> getState() {
        return state;
    }

    /* JADX INFO: compiled from: EmbeddingInstaller.kt */
    @Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u000b\n\u0002\u0018\u0002\n\u0002\b\f\b\u0082\b\u0018\u00002\u00020\u0001B)\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\b\b\u0002\u0010\b\u001a\u00020\t¢\u0006\u0004\b\n\u0010\u000bJ\t\u0010\u0018\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0019\u001a\u00020\u0005HÆ\u0003J\t\u0010\u001a\u001a\u00020\u0007HÆ\u0003J\t\u0010\u001b\u001a\u00020\tHÆ\u0003J1\u0010\u001c\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\tHÆ\u0001J\u0013\u0010\u001d\u001a\u00020\t2\b\u0010\u001e\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001f\u001a\u00020\u0003HÖ\u0001J\t\u0010 \u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0011\u0010\b\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u0011\u0010\u0014\u001a\u00020\u00158F¢\u0006\u0006\u001a\u0004\b\u0016\u0010\u0017¨\u0006!"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstaller$Pending;", "", "session", "", "token", "", "artifact", "Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;", "success", "", "<init>", "(ILjava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;Z)V", "getSession", "()I", "getToken", "()Ljava/lang/String;", "getArtifact", "()Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;", "getSuccess", "()Z", "uri", "Landroid/net/Uri;", "getUri", "()Landroid/net/Uri;", "component1", "component2", "component3", "component4", "copy", "equals", "other", "hashCode", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    private static final /* data */ class Pending {
        private final EmbeddedArtifact artifact;
        private final int session;
        private final boolean success;
        private final String token;

        public static /* synthetic */ Pending copy$default(Pending pending, int i, String str, EmbeddedArtifact embeddedArtifact, boolean z, int i2, Object obj) {
            if ((i2 & 1) != 0) {
                i = pending.session;
            }
            if ((i2 & 2) != 0) {
                str = pending.token;
            }
            if ((i2 & 4) != 0) {
                embeddedArtifact = pending.artifact;
            }
            if ((i2 & 8) != 0) {
                z = pending.success;
            }
            return pending.copy(i, str, embeddedArtifact, z);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final int getSession() {
            return this.session;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getToken() {
            return this.token;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final EmbeddedArtifact getArtifact() {
            return this.artifact;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final boolean getSuccess() {
            return this.success;
        }

        public final Pending copy(int session, String token, EmbeddedArtifact artifact, boolean success) {
            Intrinsics.checkNotNullParameter(token, "token");
            Intrinsics.checkNotNullParameter(artifact, "artifact");
            return new Pending(session, token, artifact, success);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Pending)) {
                return false;
            }
            Pending pending = (Pending) other;
            return this.session == pending.session && Intrinsics.areEqual(this.token, pending.token) && Intrinsics.areEqual(this.artifact, pending.artifact) && this.success == pending.success;
        }

        public int hashCode() {
            return (((((Integer.hashCode(this.session) * 31) + this.token.hashCode()) * 31) + this.artifact.hashCode()) * 31) + Boolean.hashCode(this.success);
        }

        public String toString() {
            return "Pending(session=" + this.session + ", token=" + this.token + ", artifact=" + this.artifact + ", success=" + this.success + ")";
        }

        public Pending(int i, String str, EmbeddedArtifact embeddedArtifact, boolean z) {
            Intrinsics.checkNotNullParameter(str, "token");
            Intrinsics.checkNotNullParameter(embeddedArtifact, "artifact");
            this.session = i;
            this.token = str;
            this.artifact = embeddedArtifact;
            this.success = z;
        }

        public /* synthetic */ Pending(int i, String str, EmbeddedArtifact embeddedArtifact, boolean z, int i2, DefaultConstructorMarker defaultConstructorMarker) {
            this(i, str, embeddedArtifact, (i2 & 8) != 0 ? false : z);
        }

        public final EmbeddedArtifact getArtifact() {
            return this.artifact;
        }

        public final int getSession() {
            return this.session;
        }

        public final boolean getSuccess() {
            return this.success;
        }

        public final String getToken() {
            return this.token;
        }

        public final Uri getUri() {
            Uri uri = Uri.parse("majsoul-max://embedding-install/" + this.session + "/" + this.token);
            Intrinsics.checkNotNullExpressionValue(uri, "parse(...)");
            return uri;
        }
    }

    public final boolean hasPending(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return context.getSharedPreferences(PREFS, 0).contains(RECORD);
    }

    public final synchronized void install(Context context, EmbeddedArtifact artifact) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(artifact, "artifact");
        if (!hasPending(context) && ModuleEmbedding.INSTANCE.beginInstallation$MajsoulHookProbe_arm64Release(artifact)) {
            Context applicationContext = context.getApplicationContext();
            mutable.setValue(new EmbeddingInstallState(artifact.getPackageName(), true, false, null, false, null, 60, null));
            BuildersKt.launch$default(scope, (CoroutineContext) null, (CoroutineStart) null, new AnonymousClass1(applicationContext, artifact, null), 3, (Object) null);
        }
    }

    /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.EmbeddingInstaller$install$1, reason: invalid class name */
    /* JADX INFO: compiled from: EmbeddingInstaller.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
    @DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.EmbeddingInstaller$install$1", f = "EmbeddingInstaller.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Context $app;
        final /* synthetic */ EmbeddedArtifact $artifact;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(Context context, EmbeddedArtifact embeddedArtifact, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$app = context;
            this.$artifact = embeddedArtifact;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            Continuation<Unit> anonymousClass1 = new AnonymousClass1(this.$app, this.$artifact, continuation);
            anonymousClass1.L$0 = obj;
            return anonymousClass1;
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        public final Object invokeSuspend(Object obj) throws Throwable {
            Exception exc;
            boolean z;
            String code;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            PackageInstaller packageInstaller = this.$app.getPackageManager().getPackageInstaller();
            Intrinsics.checkNotNullExpressionValue(packageInstaller, "getPackageInstaller(...)");
            Ref.IntRef intRef = new Ref.IntRef();
            intRef.element = -1;
            try {
                if (!this.$app.getPackageManager().canRequestPackageInstalls()) {
                    throw new EmbeddingFailure("install_permission", null, 2, null);
                }
                EmbeddingInstaller embeddingInstaller = EmbeddingInstaller.INSTANCE;
                Context context = this.$app;
                Intrinsics.checkNotNull(context);
                embeddingInstaller.validateArtifact$MajsoulHookProbe_arm64Release(context, this.$artifact);
                PackageInstaller.SessionParams sessionParams = new PackageInstaller.SessionParams(1);
                EmbeddedArtifact embeddedArtifact = this.$artifact;
                sessionParams.setAppPackageName(embeddedArtifact.getPackageName());
                sessionParams.setSize(embeddedArtifact.getBytes());
                sessionParams.setInstallReason(4);
                if (Build.VERSION.SDK_INT >= 31) {
                    sessionParams.setRequireUserAction(1);
                }
                intRef.element = packageInstaller.createSession(sessionParams);
                int i = intRef.element;
                String string = UUID.randomUUID().toString();
                Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
                Pending pending = new Pending(i, string, this.$artifact, false, 8, null);
                EmbeddingInstaller embeddingInstaller2 = EmbeddingInstaller.INSTANCE;
                Context context2 = this.$app;
                Intrinsics.checkNotNull(context2);
                embeddingInstaller2.persist(context2, pending);
                try {
                    PackageInstaller.Session sessionOpenSession = packageInstaller.openSession(intRef.element);
                    EmbeddedArtifact embeddedArtifact2 = this.$artifact;
                    Context context3 = this.$app;
                    try {
                        PackageInstaller.Session session = sessionOpenSession;
                        OutputStream outputStreamOpenWrite = session.openWrite("base.apk", 0L, embeddedArtifact2.getBytes());
                        try {
                            OutputStream outputStream = outputStreamOpenWrite;
                            FileInputStream fileInputStream = new FileInputStream(embeddedArtifact2.getFile());
                            try {
                                Intrinsics.checkNotNull(outputStream);
                                if (ByteStreamsKt.copyTo(fileInputStream, outputStream, 1048576) != embeddedArtifact2.getBytes()) {
                                    throw new EmbeddingFailure("artifact", null, 2, null);
                                }
                                Unit unit = Unit.INSTANCE;
                                CloseableKt.closeFinally(fileInputStream, (Throwable) null);
                                session.fsync(outputStream);
                                Unit unit2 = Unit.INSTANCE;
                                CloseableKt.closeFinally(outputStreamOpenWrite, (Throwable) null);
                                Intent data = new Intent(context3, (Class<?>) EmbeddingInstallReceiver.class).setData(pending.getUri());
                                Intrinsics.checkNotNullExpressionValue(data, "setData(...)");
                                IntentSender intentSender = PendingIntent.getBroadcast(context3, intRef.element, data, (Build.VERSION.SDK_INT >= 31 ? 33554432 : 0) | 134217728).getIntentSender();
                                Intrinsics.checkNotNullExpressionValue(intentSender, "getIntentSender(...)");
                                EmbeddingInstaller.mutable.setValue(new EmbeddingInstallState(embeddedArtifact2.getPackageName(), false, true, null, false, null, 58, null));
                                ModuleEmbedding.installationFinished$MajsoulHookProbe_arm64Release$default(ModuleEmbedding.INSTANCE, embeddedArtifact2, false, null, 4, null);
                                session.commit(intentSender);
                                Unit unit3 = Unit.INSTANCE;
                                CloseableKt.closeFinally(sessionOpenSession, (Throwable) null);
                                return Unit.INSTANCE;
                            } catch (Throwable th) {
                                try {
                                    throw th;
                                } catch (Throwable th2) {
                                    CloseableKt.closeFinally(fileInputStream, th);
                                    throw th2;
                                }
                            }
                        } catch (Throwable th3) {
                            try {
                                throw th3;
                            } catch (Throwable th4) {
                                CloseableKt.closeFinally(outputStreamOpenWrite, th3);
                                throw th4;
                            }
                        }
                    } catch (Throwable th5) {
                        try {
                            throw th5;
                        } catch (Throwable th6) {
                            CloseableKt.closeFinally(sessionOpenSession, th5);
                            throw th6;
                        }
                    }
                } catch (Exception e) {
                    exc = e;
                    z = true;
                    if (z) {
                        EmbeddingInstaller embeddingInstaller3 = EmbeddingInstaller.INSTANCE;
                        Context context4 = this.$app;
                        Intrinsics.checkNotNull(context4);
                        Pending pending2 = embeddingInstaller3.pending(context4);
                        if (pending2 == null || pending2.getSession() != intRef.element) {
                            return Unit.INSTANCE;
                        }
                    }
                    EmbeddingInstaller embeddingInstaller4 = EmbeddingInstaller.INSTANCE;
                    Context context5 = this.$app;
                    Intrinsics.checkNotNull(context5);
                    embeddingInstaller4.clear(context5);
                    if (intRef.element >= 0) {
                        try {
                            Result.Companion companion = Result.INSTANCE;
                            packageInstaller.abandonSession(intRef.element);
                            Result.m3584constructorimpl(Unit.INSTANCE);
                        } catch (Throwable th7) {
                            Result.Companion companion2 = Result.INSTANCE;
                            Result.m3584constructorimpl(ResultKt.createFailure(th7));
                        }
                    }
                    EmbeddingFailure embeddingFailure = exc instanceof EmbeddingFailure ? (EmbeddingFailure) exc : null;
                    if (embeddingFailure == null || (code = embeddingFailure.getCode()) == null) {
                        code = "install";
                    }
                    EmbeddingInstaller.mutable.setValue(new EmbeddingInstallState(this.$artifact.getPackageName(), false, false, null, false, code, 30, null));
                    ModuleEmbedding.INSTANCE.installationFinished$MajsoulHookProbe_arm64Release(this.$artifact, false, code);
                    return Unit.INSTANCE;
                }
            } catch (Exception e2) {
                exc = e2;
                z = false;
            }
        }
    }

    public final synchronized void result(Context context, Intent intent) {
        String str;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(intent, "intent");
        Pending pending = pending(context);
        if (pending == null) {
            return;
        }
        if (Intrinsics.areEqual(intent.getData(), pending.getUri()) && intent.getIntExtra("android.content.pm.extra.SESSION_ID", -1) == pending.getSession()) {
            EmbeddedArtifact artifact = pending.getArtifact();
            int intExtra = intent.getIntExtra("android.content.pm.extra.STATUS", 1);
            if (intExtra == -1) {
                Intent intent2 = (Intent) intent.getParcelableExtra("android.intent.extra.INTENT");
                if (intent2 == null) {
                    terminalFailure(context, pending, "install");
                } else {
                    mutable.setValue(new EmbeddingInstallState(artifact.getPackageName(), false, true, intent2, false, null, 50, null));
                }
            } else if (intExtra == 0) {
                String stringExtra = intent.getStringExtra("android.content.pm.extra.PACKAGE_NAME");
                if (stringExtra != null && !Intrinsics.areEqual(stringExtra, artifact.getPackageName())) {
                    return;
                }
                persist(context, Pending.copy$default(pending, 0, null, null, true, 7, null));
                complete(context, pending);
            } else {
                int intExtra2 = intent.getIntExtra("android.content.pm.extra.STATUS", 1);
                if (intExtra2 == 3) {
                    str = "install_cancelled";
                } else if (intExtra2 == 5) {
                    str = "install_conflict";
                } else if (intExtra2 == 6) {
                    str = "space";
                } else {
                    str = "install";
                }
                terminalFailure(context, pending, str);
            }
        }
    }

    public final void confirmationLaunched() {
        MutableStateFlow<EmbeddingInstallState> mutableStateFlow = mutable;
        mutableStateFlow.setValue(EmbeddingInstallState.copy$default((EmbeddingInstallState) mutableStateFlow.getValue(), null, false, false, null, false, null, 55, null));
    }

    public final void confirmationFailed() {
        MutableStateFlow<EmbeddingInstallState> mutableStateFlow = mutable;
        mutableStateFlow.setValue(EmbeddingInstallState.copy$default((EmbeddingInstallState) mutableStateFlow.getValue(), null, false, false, null, false, "install", 23, null));
    }

    public final synchronized void cancel(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        Pending pending = pending(context);
        if (pending == null) {
            return;
        }
        if (pending.getSuccess()) {
            complete(context, pending);
            return;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            EmbeddingInstaller embeddingInstaller = this;
            context.getPackageManager().getPackageInstaller().abandonSession(pending.getSession());
            Result.m3584constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        mutable.setValue(new EmbeddingInstallState(pending.getArtifact().getPackageName(), false, false, null, false, "install_cancelled", 30, null));
        ModuleEmbedding.INSTANCE.installationFinished$MajsoulHookProbe_arm64Release(pending.getArtifact(), false, "install_cancelled");
        clear(context);
    }

    public final void retry(Context context, EmbeddedArtifact artifact) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(artifact, "artifact");
        cancel(context);
        install(context, artifact);
    }

    public final void restore(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        MutableStateFlow<EmbeddingInstallState> mutableStateFlow = mutable;
        if (((EmbeddingInstallState) mutableStateFlow.getValue()).getPreparing()) {
            return;
        }
        Context applicationContext = context.getApplicationContext();
        Intrinsics.checkNotNull(applicationContext);
        Pending pending = pending(applicationContext);
        if (pending == null) {
            if (hasPending(applicationContext)) {
                clear(applicationContext);
            }
        } else if (pending.getSuccess()) {
            complete(applicationContext, pending);
        } else {
            if (applicationContext.getPackageManager().getPackageInstaller().getSessionInfo(pending.getSession()) != null) {
                if (((EmbeddingInstallState) mutableStateFlow.getValue()).getWaiting()) {
                    return;
                }
                mutableStateFlow.setValue(new EmbeddingInstallState(pending.getArtifact().getPackageName(), false, true, null, false, null, 58, null));
                return;
            }
            BuildersKt.launch$default(scope, (CoroutineContext) null, (CoroutineStart) null, new C01021(applicationContext, pending, null), 3, (Object) null);
        }
    }

    /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.EmbeddingInstaller$restore$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: EmbeddingInstaller.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
    @DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.EmbeddingInstaller$restore$1", f = "EmbeddingInstaller.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class C01021 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Context $app;
        final /* synthetic */ Pending $pending;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C01021(Context context, Pending pending, Continuation<? super C01021> continuation) {
            super(2, continuation);
            this.$app = context;
            this.$pending = pending;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            Continuation<Unit> c01021 = new C01021(this.$app, this.$pending, continuation);
            c01021.L$0 = obj;
            return c01021;
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        public final Object invokeSuspend(Object obj) throws Throwable {
            Object objM3584constructorimpl;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            Context context = this.$app;
            Pending pending = this.$pending;
            try {
                Result.Companion companion = Result.INSTANCE;
                ApplicationInfo applicationInfo = context.getPackageManager().getApplicationInfo(pending.getArtifact().getPackageName(), 0);
                Intrinsics.checkNotNullExpressionValue(applicationInfo, "getApplicationInfo(...)");
                File file = new File(applicationInfo.sourceDir);
                objM3584constructorimpl = Result.m3584constructorimpl(Boxing.boxBoolean(file.length() == pending.getArtifact().getBytes() && Intrinsics.areEqual(LspatchEmbeddingEngine.INSTANCE.sha256(new FileInputStream(file)), pending.getArtifact().getSha256())));
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
            }
            Boolean boolBoxBoolean = Boxing.boxBoolean(false);
            if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
                objM3584constructorimpl = boolBoxBoolean;
            }
            boolean zBooleanValue = ((Boolean) objM3584constructorimpl).booleanValue();
            EmbeddingInstaller embeddingInstaller = EmbeddingInstaller.INSTANCE;
            Context context2 = this.$app;
            Intrinsics.checkNotNull(context2);
            Pending pending2 = embeddingInstaller.pending(context2);
            if (!Intrinsics.areEqual(pending2 != null ? pending2.getToken() : null, this.$pending.getToken())) {
                return Unit.INSTANCE;
            }
            if (!zBooleanValue) {
                EmbeddingInstaller embeddingInstaller2 = EmbeddingInstaller.INSTANCE;
                Context context3 = this.$app;
                Intrinsics.checkNotNull(context3);
                embeddingInstaller2.terminalFailure(context3, this.$pending, "install");
            } else {
                EmbeddingInstaller embeddingInstaller3 = EmbeddingInstaller.INSTANCE;
                Context context4 = this.$app;
                Intrinsics.checkNotNull(context4);
                embeddingInstaller3.complete(context4, this.$pending);
            }
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final synchronized void complete(Context context, Pending pending) {
        Pending pending2 = pending(context);
        String str = null;
        if (Intrinsics.areEqual(pending2 != null ? pending2.getToken() : null, pending.getToken())) {
            if (!pending.getSuccess()) {
                persist(context, Pending.copy$default(pending, 0, null, null, true, 7, null));
            }
            boolean zCleanupInstalledArtifact$MajsoulHookProbe_arm64Release = cleanupInstalledArtifact$MajsoulHookProbe_arm64Release(context, pending.getArtifact());
            mutable.setValue(new EmbeddingInstallState(pending.getArtifact().getPackageName(), false, false, null, true, zCleanupInstalledArtifact$MajsoulHookProbe_arm64Release ? null : "cleanup", 14, null));
            ModuleEmbedding moduleEmbedding = ModuleEmbedding.INSTANCE;
            EmbeddedArtifact artifact = pending.getArtifact();
            if (!zCleanupInstalledArtifact$MajsoulHookProbe_arm64Release) {
                str = "cleanup";
            }
            moduleEmbedding.installationFinished$MajsoulHookProbe_arm64Release(artifact, zCleanupInstalledArtifact$MajsoulHookProbe_arm64Release, str);
            if (zCleanupInstalledArtifact$MajsoulHookProbe_arm64Release) {
                clear(context);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final synchronized void terminalFailure(Context context, Pending pending, String code) {
        Pending pending2 = pending(context);
        if (Intrinsics.areEqual(pending2 != null ? pending2.getToken() : null, pending.getToken())) {
            mutable.setValue(new EmbeddingInstallState(pending.getArtifact().getPackageName(), false, false, null, false, code, 30, null));
            ModuleEmbedding.INSTANCE.installationFinished$MajsoulHookProbe_arm64Release(pending.getArtifact(), false, code);
            clear(context);
        }
    }

    public final void validateArtifact$MajsoulHookProbe_arm64Release(Context context, EmbeddedArtifact artifact) throws EmbeddingFailure {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(artifact, "artifact");
        if (!Intrinsics.areEqual(artifact.getFile().getCanonicalFile().getParentFile(), ModuleEmbedding.INSTANCE.root$MajsoulHookProbe_arm64Release(context).getCanonicalFile()) || !artifact.getFile().isFile() || artifact.getFile().length() != artifact.getBytes() || !Intrinsics.areEqual(LspatchEmbeddingEngine.INSTANCE.sha256(new FileInputStream(artifact.getFile())), artifact.getSha256())) {
            throw new EmbeddingFailure("artifact", null, 2, null);
        }
        PackageInfo packageArchiveInfo = context.getPackageManager().getPackageArchiveInfo(artifact.getFile().getAbsolutePath(), 0);
        if (!Intrinsics.areEqual(packageArchiveInfo != null ? packageArchiveInfo.packageName : null, artifact.getPackageName())) {
            throw new EmbeddingFailure("artifact", null, 2, null);
        }
    }

    public final boolean cleanupInstalledArtifact$MajsoulHookProbe_arm64Release(Context context, EmbeddedArtifact artifact) throws IOException {
        Object objM3584constructorimpl;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(artifact, "artifact");
        File canonicalFile = ModuleEmbedding.INSTANCE.root$MajsoulHookProbe_arm64Release(context).getCanonicalFile();
        File canonicalFile2 = artifact.getFile().getCanonicalFile();
        if (Intrinsics.areEqual(canonicalFile2.getParentFile(), canonicalFile)) {
            Regex regex = new Regex(Regex.Companion.escape(artifact.getPackageName()) + "-[0-9a-f-]{36}-lspatched\\.apk");
            String name = canonicalFile2.getName();
            Intrinsics.checkNotNullExpressionValue(name, "getName(...)");
            if (regex.matches(name)) {
                if (canonicalFile2.exists() && !canonicalFile2.delete()) {
                    return false;
                }
                AtomicFile atomicFile = new AtomicFile(new File(canonicalFile, artifact.getPackageName() + ".json"));
                try {
                    Result.Companion companion = Result.INSTANCE;
                    EmbeddingInstaller embeddingInstaller = this;
                    FileInputStream fileInputStreamOpenRead = atomicFile.openRead();
                    Intrinsics.checkNotNullExpressionValue(fileInputStreamOpenRead, "openRead(...)");
                    Reader inputStreamReader = new InputStreamReader(fileInputStreamOpenRead, Charsets.UTF_8);
                    BufferedReader bufferedReader = inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, 8192);
                    try {
                        String string = new JSONObject(TextStreamsKt.readText(bufferedReader)).getString("file");
                        CloseableKt.closeFinally(bufferedReader, (Throwable) null);
                        objM3584constructorimpl = Result.m3584constructorimpl(string);
                    } catch (Throwable th) {
                        try {
                            throw th;
                        } catch (Throwable th2) {
                            CloseableKt.closeFinally(bufferedReader, th);
                            throw th2;
                        }
                    }
                } catch (Throwable th3) {
                    Result.Companion companion2 = Result.INSTANCE;
                    objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th3));
                }
                if (!Intrinsics.areEqual((String) (Result.m3590isFailureimpl(objM3584constructorimpl) ? null : objM3584constructorimpl), canonicalFile2.getName())) {
                    return true;
                }
                atomicFile.delete();
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final synchronized void persist(Context context, Pending pending) {
        EmbeddedArtifact artifact = pending.getArtifact();
        if (!context.getSharedPreferences(PREFS, 0).edit().putString(RECORD, new JSONObject().put("session", pending.getSession()).put("token", pending.getToken()).put("success", pending.getSuccess()).put(NodeValue.Manifest.PACKAGE, artifact.getPackageName()).put("file", artifact.getFile().getName()).put("bytes", artifact.getBytes()).put("sha256", artifact.getSha256()).put("moduleVersion", artifact.getModuleVersion()).put("mode", artifact.getMode().name()).toString()).commit()) {
            throw new IllegalStateException("Check failed.".toString());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Pending pending(Context context) {
        Object objM3584constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            EmbeddingInstaller embeddingInstaller = this;
            String string = context.getSharedPreferences(PREFS, 0).getString(RECORD, null);
            if (string == null) {
                return null;
            }
            JSONObject jSONObject = new JSONObject(string);
            File canonicalFile = ModuleEmbedding.INSTANCE.root$MajsoulHookProbe_arm64Release(context).getCanonicalFile();
            File canonicalFile2 = new File(canonicalFile, jSONObject.getString("file")).getCanonicalFile();
            String string2 = jSONObject.getString(NodeValue.Manifest.PACKAGE);
            if (Intrinsics.areEqual(canonicalFile2.getParentFile(), canonicalFile)) {
                Regex regex = new Regex("[A-Za-z][A-Za-z0-9_]*(\\.[A-Za-z0-9_]+)+");
                Intrinsics.checkNotNull(string2);
                if (regex.matches(string2)) {
                    Regex.Companion companion2 = Regex.Companion;
                    Intrinsics.checkNotNull(string2);
                    Regex regex2 = new Regex(companion2.escape(string2) + "-[0-9a-f-]{36}-lspatched\\.apk");
                    String name = canonicalFile2.getName();
                    Intrinsics.checkNotNullExpressionValue(name, "getName(...)");
                    if (regex2.matches(name)) {
                        int i = jSONObject.getInt("session");
                        String string3 = jSONObject.getString("token");
                        Intrinsics.checkNotNullExpressionValue(string3, "getString(...)");
                        Intrinsics.checkNotNull(canonicalFile2);
                        long j = jSONObject.getLong("bytes");
                        String string4 = jSONObject.getString("sha256");
                        Intrinsics.checkNotNullExpressionValue(string4, "getString(...)");
                        String string5 = jSONObject.getString("moduleVersion");
                        Intrinsics.checkNotNullExpressionValue(string5, "getString(...)");
                        String strOptString = jSONObject.optString("mode", "EMBED");
                        Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
                        objM3584constructorimpl = Result.m3584constructorimpl(new Pending(i, string3, new EmbeddedArtifact(string2, canonicalFile2, j, string4, string5, EmbeddingMode.valueOf(strOptString)), jSONObject.optBoolean("success")));
                        return (Pending) (Result.m3590isFailureimpl(objM3584constructorimpl) ? null : objM3584constructorimpl);
                    }
                    throw new IllegalArgumentException("Failed requirement.".toString());
                }
            }
            throw new IllegalArgumentException("Failed requirement.".toString());
        } catch (Throwable th) {
            Result.Companion companion3 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final synchronized void clear(Context context) {
        context.getSharedPreferences(PREFS, 0).edit().remove(RECORD).commit();
    }
}
