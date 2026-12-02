package com.yefeng.majmax.hookprobe.manager;

import com.yefeng.majmax.hookprobe.BuildConfig;
import java.io.Closeable;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.util.Arrays;
import java.util.UUID;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: HostClients.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0012\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0005\b\u0001\u0018\u00002\u00020\u0001:\u0001\u001aB\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u0006\u0010\n\u001a\u00020\u000bJ\u0006\u0010\f\u001a\u00020\rJ\u0006\u0010\u000e\u001a\u00020\u000fJ\u0006\u0010\u0010\u001a\u00020\rJ\u001d\u0010\u0011\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0012\u001a\u00020\u00072\u0006\u0010\u0013\u001a\u00020\t¢\u0006\u0002\u0010\u0014J\u000e\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u0005J\u0016\u0010\u0018\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u00052\u0006\u0010\u0013\u001a\u00020\tJ\b\u0010\u0019\u001a\u00020\u0007H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\b\u001a\u0004\u0018\u00010\tX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u001b"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;", "", "<init>", "()V", "generation", "", "token", "", "connection", "Ljava/io/Closeable;", "geometryRevision", "", "resyncGeometry", "", "snapshot", "Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;", "rotate", "attach", "candidate", "socket", "([BLjava/io/Closeable;)Ljava/lang/Long;", "current", "", "stamp", BuildConfig.BUILD_TYPE, "freshToken", "Snapshot", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class HostCaptureLease {
    public static final int $stable = 8;
    private Closeable connection;
    private long generation;
    private String geometryRevision;
    private byte[] token = freshToken();

    /* JADX INFO: compiled from: HostClients.kt */
    @Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0012\n\u0002\b\n\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0087\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0005HÆ\u0003J\u001d\u0010\u000e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0015HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0016"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease$Snapshot;", "", "generation", "", "token", "", "<init>", "(J[B)V", "getGeneration", "()J", "getToken", "()[B", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final /* data */ class Snapshot {
        public static final int $stable = 8;
        private final long generation;
        private final byte[] token;

        public static /* synthetic */ Snapshot copy$default(Snapshot snapshot, long j, byte[] bArr, int i, Object obj) {
            if ((i & 1) != 0) {
                j = snapshot.generation;
            }
            if ((i & 2) != 0) {
                bArr = snapshot.token;
            }
            return snapshot.copy(j, bArr);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final long getGeneration() {
            return this.generation;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final byte[] getToken() {
            return this.token;
        }

        public final Snapshot copy(long generation, byte[] token) {
            Intrinsics.checkNotNullParameter(token, "token");
            return new Snapshot(generation, token);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Snapshot)) {
                return false;
            }
            Snapshot snapshot = (Snapshot) other;
            return this.generation == snapshot.generation && Intrinsics.areEqual(this.token, snapshot.token);
        }

        public int hashCode() {
            return (Long.hashCode(this.generation) * 31) + Arrays.hashCode(this.token);
        }

        public String toString() {
            return "Snapshot(generation=" + this.generation + ", token=" + Arrays.toString(this.token) + ")";
        }

        public Snapshot(long j, byte[] bArr) {
            Intrinsics.checkNotNullParameter(bArr, "token");
            this.generation = j;
            this.token = bArr;
        }

        public final long getGeneration() {
            return this.generation;
        }

        public final byte[] getToken() {
            return this.token;
        }
    }

    public HostCaptureLease() {
        String string = UUID.randomUUID().toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        this.geometryRevision = string;
    }

    public final synchronized String geometryRevision() {
        return this.geometryRevision;
    }

    public final synchronized void resyncGeometry() {
        this.geometryRevision = UUID.randomUUID().toString();
    }

    public final synchronized Snapshot snapshot() {
        long j;
        byte[] bArrCopyOf;
        j = this.generation;
        byte[] bArr = this.token;
        bArrCopyOf = Arrays.copyOf(bArr, bArr.length);
        Intrinsics.checkNotNullExpressionValue(bArrCopyOf, "copyOf(...)");
        return new Snapshot(j, bArrCopyOf);
    }

    public final synchronized void rotate() {
        this.generation++;
        resyncGeometry();
        this.token = freshToken();
        Closeable closeable = this.connection;
        Unit unit = null;
        this.connection = null;
        try {
            Result.Companion companion = Result.INSTANCE;
            HostCaptureLease hostCaptureLease = this;
            if (closeable != null) {
                closeable.close();
                unit = Unit.INSTANCE;
            }
            Result.m3584constructorimpl(unit);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
    }

    public final synchronized Long attach(byte[] candidate, Closeable socket) {
        Intrinsics.checkNotNullParameter(candidate, "candidate");
        Intrinsics.checkNotNullParameter(socket, "socket");
        if (this.connection == null && MessageDigest.isEqual(this.token, candidate)) {
            this.connection = socket;
            return Long.valueOf(this.generation);
        }
        return null;
    }

    public final synchronized boolean current(long stamp) {
        return this.generation == stamp;
    }

    public final synchronized boolean release(long stamp, Closeable socket) {
        Intrinsics.checkNotNullParameter(socket, "socket");
        if (this.generation == stamp && this.connection == socket) {
            this.connection = null;
            return true;
        }
        return false;
    }

    private final byte[] freshToken() {
        byte[] bArr = new byte[32];
        new SecureRandom().nextBytes(bArr);
        return bArr;
    }
}
