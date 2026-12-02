package com.yefeng.majmax.hookprobe.manager;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: AutoDiscardController.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\f\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u001b\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0005HÆ\u0003J\u001d\u0010\u000e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00032\b\u0010\u0010\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0011\u001a\u00020\u0012HÖ\u0001J\t\u0010\u0013\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0014"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardStatus;", "", "enabled", "", "message", "", "<init>", "(ZLjava/lang/String;)V", "getEnabled", "()Z", "getMessage", "()Ljava/lang/String;", "component1", "component2", "copy", "equals", "other", "hashCode", "", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final /* data */ class AutoDiscardStatus {
    public static final int $stable = 0;
    private final boolean enabled;
    private final String message;

    /* JADX WARN: Illegal instructions before constructor call */
    public AutoDiscardStatus() {
        String str = null;
        this(false, str, 3, str);
    }

    public static /* synthetic */ AutoDiscardStatus copy$default(AutoDiscardStatus autoDiscardStatus, boolean z, String str, int i, Object obj) {
        if ((i & 1) != 0) {
            z = autoDiscardStatus.enabled;
        }
        if ((i & 2) != 0) {
            str = autoDiscardStatus.message;
        }
        return autoDiscardStatus.copy(z, str);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final boolean getEnabled() {
        return this.enabled;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getMessage() {
        return this.message;
    }

    public final AutoDiscardStatus copy(boolean enabled, String message) {
        Intrinsics.checkNotNullParameter(message, "message");
        return new AutoDiscardStatus(enabled, message);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof AutoDiscardStatus)) {
            return false;
        }
        AutoDiscardStatus autoDiscardStatus = (AutoDiscardStatus) other;
        return this.enabled == autoDiscardStatus.enabled && Intrinsics.areEqual(this.message, autoDiscardStatus.message);
    }

    public int hashCode() {
        return (Boolean.hashCode(this.enabled) * 31) + this.message.hashCode();
    }

    public String toString() {
        return "AutoDiscardStatus(enabled=" + this.enabled + ", message=" + this.message + ")";
    }

    public AutoDiscardStatus(boolean z, String str) {
        Intrinsics.checkNotNullParameter(str, "message");
        this.enabled = z;
        this.message = str;
    }

    public /* synthetic */ AutoDiscardStatus(boolean z, String str, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this((i & 1) != 0 ? false : z, (i & 2) != 0 ? "无人值守模式已关闭" : str);
    }

    public final boolean getEnabled() {
        return this.enabled;
    }

    public final String getMessage() {
        return this.message;
    }
}
