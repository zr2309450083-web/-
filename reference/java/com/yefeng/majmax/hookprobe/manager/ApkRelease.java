package com.yefeng.majmax.hookprobe.manager;

import com.wind.meditor.utils.NodeValue;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ApkUpdates.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0002\b\u0010\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0081\b\u0018\u00002\u00020\u0001B+\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\b\b\u0002\u0010\u0006\u001a\u00020\u0007\u0012\b\b\u0002\u0010\b\u001a\u00020\u0005¢\u0006\u0004\b\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0014\u001a\u00020\u0007HÆ\u0003J\t\u0010\u0015\u001a\u00020\u0005HÆ\u0003J1\u0010\u0016\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u0017\u001a\u00020\u00182\b\u0010\u0019\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001a\u001a\u00020\u0003HÖ\u0001J\t\u0010\u001b\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\b\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u000e¨\u0006\u001c"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;", "", NodeValue.Manifest.VERSION_CODE, "", "url", "", "bytes", "", "sha256", "<init>", "(ILjava/lang/String;JLjava/lang/String;)V", "getVersionCode", "()I", "getUrl", "()Ljava/lang/String;", "getBytes", "()J", "getSha256", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final /* data */ class ApkRelease {
    public static final int $stable = 0;
    private final long bytes;
    private final String sha256;
    private final String url;
    private final int versionCode;

    public static /* synthetic */ ApkRelease copy$default(ApkRelease apkRelease, int i, String str, long j, String str2, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            i = apkRelease.versionCode;
        }
        if ((i2 & 2) != 0) {
            str = apkRelease.url;
        }
        String str3 = str;
        if ((i2 & 4) != 0) {
            j = apkRelease.bytes;
        }
        long j2 = j;
        if ((i2 & 8) != 0) {
            str2 = apkRelease.sha256;
        }
        return apkRelease.copy(i, str3, j2, str2);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final int getVersionCode() {
        return this.versionCode;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getUrl() {
        return this.url;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final long getBytes() {
        return this.bytes;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getSha256() {
        return this.sha256;
    }

    public final ApkRelease copy(int versionCode, String url, long bytes, String sha256) {
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(sha256, "sha256");
        return new ApkRelease(versionCode, url, bytes, sha256);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof ApkRelease)) {
            return false;
        }
        ApkRelease apkRelease = (ApkRelease) other;
        return this.versionCode == apkRelease.versionCode && Intrinsics.areEqual(this.url, apkRelease.url) && this.bytes == apkRelease.bytes && Intrinsics.areEqual(this.sha256, apkRelease.sha256);
    }

    public int hashCode() {
        return (((((Integer.hashCode(this.versionCode) * 31) + this.url.hashCode()) * 31) + Long.hashCode(this.bytes)) * 31) + this.sha256.hashCode();
    }

    public String toString() {
        return "ApkRelease(versionCode=" + this.versionCode + ", url=" + this.url + ", bytes=" + this.bytes + ", sha256=" + this.sha256 + ")";
    }

    public ApkRelease(int i, String str, long j, String str2) {
        Intrinsics.checkNotNullParameter(str, "url");
        Intrinsics.checkNotNullParameter(str2, "sha256");
        this.versionCode = i;
        this.url = str;
        this.bytes = j;
        this.sha256 = str2;
    }

    public /* synthetic */ ApkRelease(int i, String str, long j, String str2, int i2, DefaultConstructorMarker defaultConstructorMarker) {
        this(i, str, (i2 & 4) != 0 ? 0L : j, (i2 & 8) != 0 ? "" : str2);
    }

    public final long getBytes() {
        return this.bytes;
    }

    public final String getSha256() {
        return this.sha256;
    }

    public final String getUrl() {
        return this.url;
    }

    public final int getVersionCode() {
        return this.versionCode;
    }
}
