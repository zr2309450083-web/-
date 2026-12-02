package com.yefeng.majmax.hookprobe.manager;

import com.yefeng.majmax.hookprobe.BuildConfig;
import java.io.File;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ApkUpdates.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0017\n\u0002\u0010\b\n\u0002\b\u0002\b\u0081\b\u0018\u00002\u00020\u0001BI\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0005\u0012\b\b\u0002\u0010\u0006\u001a\u00020\u0007\u0012\b\b\u0002\u0010\b\u001a\u00020\u0007\u0012\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\n\u0012\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\f¢\u0006\u0004\b\r\u0010\u000eJ\u000b\u0010\u001a\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010\u001b\u001a\u00020\u0005HÆ\u0003J\t\u0010\u001c\u001a\u00020\u0007HÆ\u0003J\t\u0010\u001d\u001a\u00020\u0007HÆ\u0003J\u000b\u0010\u001e\u001a\u0004\u0018\u00010\nHÆ\u0003J\u000b\u0010\u001f\u001a\u0004\u0018\u00010\fHÆ\u0003JK\u0010 \u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\u00072\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\n2\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\fHÆ\u0001J\u0013\u0010!\u001a\u00020\u00052\b\u0010\"\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010#\u001a\u00020$HÖ\u0001J\t\u0010%\u001a\u00020\fHÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0011\u0010\b\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0014R\u0013\u0010\t\u001a\u0004\u0018\u00010\n¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017R\u0013\u0010\u000b\u001a\u0004\u0018\u00010\f¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0019¨\u0006&"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;", "", BuildConfig.BUILD_TYPE, "Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;", "downloading", "", "bytes", "", "total", "file", "Ljava/io/File;", "error", "", "<init>", "(Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;ZJJLjava/io/File;Ljava/lang/String;)V", "getRelease", "()Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;", "getDownloading", "()Z", "getBytes", "()J", "getTotal", "getFile", "()Ljava/io/File;", "getError", "()Ljava/lang/String;", "component1", "component2", "component3", "component4", "component5", "component6", "copy", "equals", "other", "hashCode", "", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final /* data */ class ApkTransfer {
    public static final int $stable = 8;
    private final long bytes;
    private final boolean downloading;
    private final String error;
    private final File file;
    private final ApkRelease release;
    private final long total;

    public ApkTransfer() {
        this(null, false, 0L, 0L, null, null, 63, null);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final ApkRelease getRelease() {
        return this.release;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final boolean getDownloading() {
        return this.downloading;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final long getBytes() {
        return this.bytes;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final long getTotal() {
        return this.total;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final File getFile() {
        return this.file;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final String getError() {
        return this.error;
    }

    public final ApkTransfer copy(ApkRelease release, boolean downloading, long bytes, long total, File file, String error) {
        return new ApkTransfer(release, downloading, bytes, total, file, error);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof ApkTransfer)) {
            return false;
        }
        ApkTransfer apkTransfer = (ApkTransfer) other;
        return Intrinsics.areEqual(this.release, apkTransfer.release) && this.downloading == apkTransfer.downloading && this.bytes == apkTransfer.bytes && this.total == apkTransfer.total && Intrinsics.areEqual(this.file, apkTransfer.file) && Intrinsics.areEqual(this.error, apkTransfer.error);
    }

    public int hashCode() {
        ApkRelease apkRelease = this.release;
        int iHashCode = (((((((apkRelease == null ? 0 : apkRelease.hashCode()) * 31) + Boolean.hashCode(this.downloading)) * 31) + Long.hashCode(this.bytes)) * 31) + Long.hashCode(this.total)) * 31;
        File file = this.file;
        int iHashCode2 = (iHashCode + (file == null ? 0 : file.hashCode())) * 31;
        String str = this.error;
        return iHashCode2 + (str != null ? str.hashCode() : 0);
    }

    public String toString() {
        return "ApkTransfer(release=" + this.release + ", downloading=" + this.downloading + ", bytes=" + this.bytes + ", total=" + this.total + ", file=" + this.file + ", error=" + this.error + ")";
    }

    public ApkTransfer(ApkRelease apkRelease, boolean z, long j, long j2, File file, String str) {
        this.release = apkRelease;
        this.downloading = z;
        this.bytes = j;
        this.total = j2;
        this.file = file;
        this.error = str;
    }

    public /* synthetic */ ApkTransfer(ApkRelease apkRelease, boolean z, long j, long j2, File file, String str, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this((i & 1) != 0 ? null : apkRelease, (i & 2) != 0 ? false : z, (i & 4) != 0 ? 0L : j, (i & 8) != 0 ? 0L : j2, (i & 16) != 0 ? null : file, (i & 32) != 0 ? null : str);
    }

    public final boolean getDownloading() {
        return this.downloading;
    }

    public final ApkRelease getRelease() {
        return this.release;
    }

    public final long getBytes() {
        return this.bytes;
    }

    public final String getError() {
        return this.error;
    }

    public final File getFile() {
        return this.file;
    }

    public final long getTotal() {
        return this.total;
    }
}
