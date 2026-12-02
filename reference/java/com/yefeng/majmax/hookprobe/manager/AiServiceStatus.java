package com.yefeng.majmax.hookprobe.manager;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: AiOverlayService.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u000e\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B%\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0005\u001a\u00020\u0006¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0006HÆ\u0003J'\u0010\u0011\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0006HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00032\b\u0010\u0013\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0014\u001a\u00020\u0015HÖ\u0001J\t\u0010\u0016\u001a\u00020\u0006HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\r¨\u0006\u0017"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/AiServiceStatus;", "", AssistLaunch.RUNNING, "", "connected", "message", "", "<init>", "(ZZLjava/lang/String;)V", "getRunning", "()Z", "getConnected", "getMessage", "()Ljava/lang/String;", "component1", "component2", "component3", "copy", "equals", "other", "hashCode", "", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final /* data */ class AiServiceStatus {
    public static final int $stable = 0;
    private final boolean connected;
    private final String message;
    private final boolean running;

    public AiServiceStatus() {
        this(false, false, null, 7, null);
    }

    public static /* synthetic */ AiServiceStatus copy$default(AiServiceStatus aiServiceStatus, boolean z, boolean z2, String str, int i, Object obj) {
        if ((i & 1) != 0) {
            z = aiServiceStatus.running;
        }
        if ((i & 2) != 0) {
            z2 = aiServiceStatus.connected;
        }
        if ((i & 4) != 0) {
            str = aiServiceStatus.message;
        }
        return aiServiceStatus.copy(z, z2, str);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final boolean getRunning() {
        return this.running;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final boolean getConnected() {
        return this.connected;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getMessage() {
        return this.message;
    }

    public final AiServiceStatus copy(boolean running, boolean connected, String message) {
        Intrinsics.checkNotNullParameter(message, "message");
        return new AiServiceStatus(running, connected, message);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof AiServiceStatus)) {
            return false;
        }
        AiServiceStatus aiServiceStatus = (AiServiceStatus) other;
        return this.running == aiServiceStatus.running && this.connected == aiServiceStatus.connected && Intrinsics.areEqual(this.message, aiServiceStatus.message);
    }

    public int hashCode() {
        return (((Boolean.hashCode(this.running) * 31) + Boolean.hashCode(this.connected)) * 31) + this.message.hashCode();
    }

    public String toString() {
        return "AiServiceStatus(running=" + this.running + ", connected=" + this.connected + ", message=" + this.message + ")";
    }

    public AiServiceStatus(boolean z, boolean z2, String str) {
        Intrinsics.checkNotNullParameter(str, "message");
        this.running = z;
        this.connected = z2;
        this.message = str;
    }

    public final boolean getConnected() {
        return this.connected;
    }

    public final boolean getRunning() {
        return this.running;
    }

    public /* synthetic */ AiServiceStatus(boolean z, boolean z2, String str, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this((i & 1) != 0 ? false : z, (i & 2) != 0 ? false : z2, (i & 4) != 0 ? "助手未开启" : str);
    }

    public final String getMessage() {
        return this.message;
    }
}
