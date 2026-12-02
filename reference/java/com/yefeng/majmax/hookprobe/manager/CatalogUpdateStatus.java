package com.yefeng.majmax.hookprobe.manager;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: UnlockCatalogStore.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\t\n\u0002\b\u001d\b\u0081\b\u0018\u00002\u00020\u0001BM\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0005\u0012\b\b\u0002\u0010\u0006\u001a\u00020\u0007\u0012\b\b\u0002\u0010\b\u001a\u00020\t\u0012\b\b\u0002\u0010\n\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u000b\u001a\u00020\u0005\u0012\b\b\u0002\u0010\f\u001a\u00020\u0003¢\u0006\u0004\b\r\u0010\u000eJ\t\u0010\u001a\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001b\u001a\u00020\u0005HÆ\u0003J\t\u0010\u001c\u001a\u00020\u0007HÆ\u0003J\t\u0010\u001d\u001a\u00020\tHÆ\u0003J\t\u0010\u001e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001f\u001a\u00020\u0005HÆ\u0003J\t\u0010 \u001a\u00020\u0003HÆ\u0003JO\u0010!\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\t2\b\b\u0002\u0010\n\u001a\u00020\u00032\b\b\u0002\u0010\u000b\u001a\u00020\u00052\b\b\u0002\u0010\f\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\"\u001a\u00020\u00032\b\u0010#\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010$\u001a\u00020\u0007HÖ\u0001J\t\u0010%\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0011\u0010\b\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0016R\u0011\u0010\n\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0010R\u0011\u0010\u000b\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0012R\u0011\u0010\f\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0010¨\u0006&"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;", "", "checking", "", "version", "", "skins", "", "checkedAt", "", "restartRequired", "message", "error", "<init>", "(ZLjava/lang/String;IJZLjava/lang/String;Z)V", "getChecking", "()Z", "getVersion", "()Ljava/lang/String;", "getSkins", "()I", "getCheckedAt", "()J", "getRestartRequired", "getMessage", "getError", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "copy", "equals", "other", "hashCode", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final /* data */ class CatalogUpdateStatus {
    public static final int $stable = 0;
    private final long checkedAt;
    private final boolean checking;
    private final boolean error;
    private final String message;
    private final boolean restartRequired;
    private final int skins;
    private final String version;

    public CatalogUpdateStatus() {
        this(false, null, 0, 0L, false, null, false, 127, null);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final boolean getChecking() {
        return this.checking;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getVersion() {
        return this.version;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final int getSkins() {
        return this.skins;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final long getCheckedAt() {
        return this.checkedAt;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final boolean getRestartRequired() {
        return this.restartRequired;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final String getMessage() {
        return this.message;
    }

    /* JADX INFO: renamed from: component7, reason: from getter */
    public final boolean getError() {
        return this.error;
    }

    public final CatalogUpdateStatus copy(boolean checking, String version, int skins, long checkedAt, boolean restartRequired, String message, boolean error) {
        Intrinsics.checkNotNullParameter(version, "version");
        Intrinsics.checkNotNullParameter(message, "message");
        return new CatalogUpdateStatus(checking, version, skins, checkedAt, restartRequired, message, error);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof CatalogUpdateStatus)) {
            return false;
        }
        CatalogUpdateStatus catalogUpdateStatus = (CatalogUpdateStatus) other;
        return this.checking == catalogUpdateStatus.checking && Intrinsics.areEqual(this.version, catalogUpdateStatus.version) && this.skins == catalogUpdateStatus.skins && this.checkedAt == catalogUpdateStatus.checkedAt && this.restartRequired == catalogUpdateStatus.restartRequired && Intrinsics.areEqual(this.message, catalogUpdateStatus.message) && this.error == catalogUpdateStatus.error;
    }

    public int hashCode() {
        return (((((((((((Boolean.hashCode(this.checking) * 31) + this.version.hashCode()) * 31) + Integer.hashCode(this.skins)) * 31) + Long.hashCode(this.checkedAt)) * 31) + Boolean.hashCode(this.restartRequired)) * 31) + this.message.hashCode()) * 31) + Boolean.hashCode(this.error);
    }

    public String toString() {
        return "CatalogUpdateStatus(checking=" + this.checking + ", version=" + this.version + ", skins=" + this.skins + ", checkedAt=" + this.checkedAt + ", restartRequired=" + this.restartRequired + ", message=" + this.message + ", error=" + this.error + ")";
    }

    public CatalogUpdateStatus(boolean z, String str, int i, long j, boolean z2, String str2, boolean z3) {
        Intrinsics.checkNotNullParameter(str, "version");
        Intrinsics.checkNotNullParameter(str2, "message");
        this.checking = z;
        this.version = str;
        this.skins = i;
        this.checkedAt = j;
        this.restartRequired = z2;
        this.message = str2;
        this.error = z3;
    }

    public /* synthetic */ CatalogUpdateStatus(boolean z, String str, int i, long j, boolean z2, String str2, boolean z3, int i2, DefaultConstructorMarker defaultConstructorMarker) {
        this((i2 & 1) != 0 ? false : z, (i2 & 2) != 0 ? "读取中…" : str, (i2 & 4) != 0 ? 0 : i, (i2 & 8) != 0 ? 0L : j, (i2 & 16) != 0 ? true : z2, (i2 & 32) != 0 ? "启动时会自动检查解锁清单" : str2, (i2 & 64) != 0 ? false : z3);
    }

    public final boolean getChecking() {
        return this.checking;
    }

    public final int getSkins() {
        return this.skins;
    }

    public final String getVersion() {
        return this.version;
    }

    public final long getCheckedAt() {
        return this.checkedAt;
    }

    public final boolean getRestartRequired() {
        return this.restartRequired;
    }

    public final boolean getError() {
        return this.error;
    }

    public final String getMessage() {
        return this.message;
    }
}
