package com.yefeng.majmax.hookprobe.manager;

import java.util.Arrays;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: AiOverlayService.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0012\n\u0002\b\n\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\b\u0081\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0005HÆ\u0003J\u001d\u0010\u000e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0003HÖ\u0001J\t\u0010\u0013\u001a\u00020\u0014HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0015"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/CaptureEndpoint;", "", "port", "", "token", "", "<init>", "(I[B)V", "getPort", "()I", "getToken", "()[B", "component1", "component2", "copy", "equals", "", "other", "hashCode", "toString", "", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final /* data */ class CaptureEndpoint {
    public static final int $stable = 8;
    private final int port;
    private final byte[] token;

    public static /* synthetic */ CaptureEndpoint copy$default(CaptureEndpoint captureEndpoint, int i, byte[] bArr, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            i = captureEndpoint.port;
        }
        if ((i2 & 2) != 0) {
            bArr = captureEndpoint.token;
        }
        return captureEndpoint.copy(i, bArr);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final int getPort() {
        return this.port;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final byte[] getToken() {
        return this.token;
    }

    public final CaptureEndpoint copy(int port, byte[] token) {
        Intrinsics.checkNotNullParameter(token, "token");
        return new CaptureEndpoint(port, token);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof CaptureEndpoint)) {
            return false;
        }
        CaptureEndpoint captureEndpoint = (CaptureEndpoint) other;
        return this.port == captureEndpoint.port && Intrinsics.areEqual(this.token, captureEndpoint.token);
    }

    public int hashCode() {
        return (Integer.hashCode(this.port) * 31) + Arrays.hashCode(this.token);
    }

    public String toString() {
        return "CaptureEndpoint(port=" + this.port + ", token=" + Arrays.toString(this.token) + ")";
    }

    public CaptureEndpoint(int i, byte[] bArr) {
        Intrinsics.checkNotNullParameter(bArr, "token");
        this.port = i;
        this.token = bArr;
    }

    public final int getPort() {
        return this.port;
    }

    public final byte[] getToken() {
        return this.token;
    }
}
