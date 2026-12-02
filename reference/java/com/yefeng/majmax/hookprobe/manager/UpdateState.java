package com.yefeng.majmax.hookprobe.manager;

import com.wind.meditor.utils.NodeValue;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MainActivity.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\bp\u0018\u00002\u00020\u0001:\u0006\u0002\u0003\u0004\u0005\u0006\u0007\u0082\u0001\u0006\b\t\n\u000b\f\r¨\u0006\u000e"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/UpdateState;", "", "NotConfigured", "Idle", "Checking", "UpToDate", "Available", "Error", "Lcom/yefeng/majmax/hookprobe/manager/UpdateState$Available;", "Lcom/yefeng/majmax/hookprobe/manager/UpdateState$Checking;", "Lcom/yefeng/majmax/hookprobe/manager/UpdateState$Error;", "Lcom/yefeng/majmax/hookprobe/manager/UpdateState$Idle;", "Lcom/yefeng/majmax/hookprobe/manager/UpdateState$NotConfigured;", "Lcom/yefeng/majmax/hookprobe/manager/UpdateState$UpToDate;", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public interface UpdateState {

    /* JADX INFO: compiled from: MainActivity.kt */
    @Metadata(d1 = {"\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\bÇ\n\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0013\u0010\u0004\u001a\u00020\u00052\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007HÖ\u0003J\t\u0010\b\u001a\u00020\tHÖ\u0001J\t\u0010\n\u001a\u00020\u000bHÖ\u0001¨\u0006\f"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/UpdateState$NotConfigured;", "Lcom/yefeng/majmax/hookprobe/manager/UpdateState;", "<init>", "()V", "equals", "", "other", "", "hashCode", "", "toString", "", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final /* data */ class NotConfigured implements UpdateState {
        public static final int $stable = 0;
        public static final NotConfigured INSTANCE = new NotConfigured();

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof NotConfigured)) {
                return false;
            }
            return true;
        }

        public int hashCode() {
            return 1142903142;
        }

        public String toString() {
            return "NotConfigured";
        }

        private NotConfigured() {
        }
    }

    /* JADX INFO: compiled from: MainActivity.kt */
    @Metadata(d1 = {"\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\bÇ\n\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0013\u0010\u0004\u001a\u00020\u00052\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007HÖ\u0003J\t\u0010\b\u001a\u00020\tHÖ\u0001J\t\u0010\n\u001a\u00020\u000bHÖ\u0001¨\u0006\f"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/UpdateState$Idle;", "Lcom/yefeng/majmax/hookprobe/manager/UpdateState;", "<init>", "()V", "equals", "", "other", "", "hashCode", "", "toString", "", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final /* data */ class Idle implements UpdateState {
        public static final int $stable = 0;
        public static final Idle INSTANCE = new Idle();

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Idle)) {
                return false;
            }
            return true;
        }

        public int hashCode() {
            return 871304255;
        }

        public String toString() {
            return "Idle";
        }

        private Idle() {
        }
    }

    /* JADX INFO: compiled from: MainActivity.kt */
    @Metadata(d1 = {"\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\bÇ\n\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0013\u0010\u0004\u001a\u00020\u00052\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007HÖ\u0003J\t\u0010\b\u001a\u00020\tHÖ\u0001J\t\u0010\n\u001a\u00020\u000bHÖ\u0001¨\u0006\f"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/UpdateState$Checking;", "Lcom/yefeng/majmax/hookprobe/manager/UpdateState;", "<init>", "()V", "equals", "", "other", "", "hashCode", "", "toString", "", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final /* data */ class Checking implements UpdateState {
        public static final int $stable = 0;
        public static final Checking INSTANCE = new Checking();

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Checking)) {
                return false;
            }
            return true;
        }

        public int hashCode() {
            return -1451830075;
        }

        public String toString() {
            return "Checking";
        }

        private Checking() {
        }
    }

    /* JADX INFO: compiled from: MainActivity.kt */
    @Metadata(d1 = {"\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\bÇ\n\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0013\u0010\u0004\u001a\u00020\u00052\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007HÖ\u0003J\t\u0010\b\u001a\u00020\tHÖ\u0001J\t\u0010\n\u001a\u00020\u000bHÖ\u0001¨\u0006\f"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/UpdateState$UpToDate;", "Lcom/yefeng/majmax/hookprobe/manager/UpdateState;", "<init>", "()V", "equals", "", "other", "", "hashCode", "", "toString", "", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final /* data */ class UpToDate implements UpdateState {
        public static final int $stable = 0;
        public static final UpToDate INSTANCE = new UpToDate();

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof UpToDate)) {
                return false;
            }
            return true;
        }

        public int hashCode() {
            return -2112702929;
        }

        public String toString() {
            return "UpToDate";
        }

        private UpToDate() {
        }
    }

    /* JADX INFO: compiled from: MainActivity.kt */
    @Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0010\t\n\u0002\b\u0016\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0002\b\u0003\b\u0087\b\u0018\u00002\u00020\u0001BE\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0005\u0012\b\b\u0002\u0010\b\u001a\u00020\u0005\u0012\b\b\u0002\u0010\t\u001a\u00020\n\u0012\b\b\u0002\u0010\u000b\u001a\u00020\u0005¢\u0006\u0004\b\f\u0010\rJ\t\u0010\u0018\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0019\u001a\u00020\u0005HÆ\u0003J\t\u0010\u001a\u001a\u00020\u0005HÆ\u0003J\t\u0010\u001b\u001a\u00020\u0005HÆ\u0003J\t\u0010\u001c\u001a\u00020\u0005HÆ\u0003J\t\u0010\u001d\u001a\u00020\nHÆ\u0003J\t\u0010\u001e\u001a\u00020\u0005HÆ\u0003JO\u0010\u001f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00052\b\b\u0002\u0010\u0007\u001a\u00020\u00052\b\b\u0002\u0010\b\u001a\u00020\u00052\b\b\u0002\u0010\t\u001a\u00020\n2\b\b\u0002\u0010\u000b\u001a\u00020\u0005HÆ\u0001J\u0013\u0010 \u001a\u00020!2\b\u0010\"\u001a\u0004\u0018\u00010#HÖ\u0003J\t\u0010$\u001a\u00020\u0003HÖ\u0001J\t\u0010%\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0011\u0010\u0006\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0011R\u0011\u0010\u0007\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0011R\u0011\u0010\b\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0011R\u0011\u0010\t\u001a\u00020\n¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0016R\u0011\u0010\u000b\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0011¨\u0006&"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/UpdateState$Available;", "Lcom/yefeng/majmax/hookprobe/manager/UpdateState;", NodeValue.Manifest.VERSION_CODE, "", NodeValue.Manifest.VERSION_NAME, "", "notes", "pageUrl", "downloadUrl", "bytes", "", "sha256", "<init>", "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V", "getVersionCode", "()I", "getVersionName", "()Ljava/lang/String;", "getNotes", "getPageUrl", "getDownloadUrl", "getBytes", "()J", "getSha256", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "copy", "equals", "", "other", "", "hashCode", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final /* data */ class Available implements UpdateState {
        public static final int $stable = 0;
        private final long bytes;
        private final String downloadUrl;
        private final String notes;
        private final String pageUrl;
        private final String sha256;
        private final int versionCode;
        private final String versionName;

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final int getVersionCode() {
            return this.versionCode;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getVersionName() {
            return this.versionName;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getNotes() {
            return this.notes;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getPageUrl() {
            return this.pageUrl;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final String getDownloadUrl() {
            return this.downloadUrl;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final long getBytes() {
            return this.bytes;
        }

        /* JADX INFO: renamed from: component7, reason: from getter */
        public final String getSha256() {
            return this.sha256;
        }

        public final Available copy(int versionCode, String versionName, String notes, String pageUrl, String downloadUrl, long bytes, String sha256) {
            Intrinsics.checkNotNullParameter(versionName, NodeValue.Manifest.VERSION_NAME);
            Intrinsics.checkNotNullParameter(notes, "notes");
            Intrinsics.checkNotNullParameter(pageUrl, "pageUrl");
            Intrinsics.checkNotNullParameter(downloadUrl, "downloadUrl");
            Intrinsics.checkNotNullParameter(sha256, "sha256");
            return new Available(versionCode, versionName, notes, pageUrl, downloadUrl, bytes, sha256);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Available)) {
                return false;
            }
            Available available = (Available) other;
            return this.versionCode == available.versionCode && Intrinsics.areEqual(this.versionName, available.versionName) && Intrinsics.areEqual(this.notes, available.notes) && Intrinsics.areEqual(this.pageUrl, available.pageUrl) && Intrinsics.areEqual(this.downloadUrl, available.downloadUrl) && this.bytes == available.bytes && Intrinsics.areEqual(this.sha256, available.sha256);
        }

        public int hashCode() {
            return (((((((((((Integer.hashCode(this.versionCode) * 31) + this.versionName.hashCode()) * 31) + this.notes.hashCode()) * 31) + this.pageUrl.hashCode()) * 31) + this.downloadUrl.hashCode()) * 31) + Long.hashCode(this.bytes)) * 31) + this.sha256.hashCode();
        }

        public String toString() {
            return "Available(versionCode=" + this.versionCode + ", versionName=" + this.versionName + ", notes=" + this.notes + ", pageUrl=" + this.pageUrl + ", downloadUrl=" + this.downloadUrl + ", bytes=" + this.bytes + ", sha256=" + this.sha256 + ")";
        }

        public Available(int i, String str, String str2, String str3, String str4, long j, String str5) {
            Intrinsics.checkNotNullParameter(str, NodeValue.Manifest.VERSION_NAME);
            Intrinsics.checkNotNullParameter(str2, "notes");
            Intrinsics.checkNotNullParameter(str3, "pageUrl");
            Intrinsics.checkNotNullParameter(str4, "downloadUrl");
            Intrinsics.checkNotNullParameter(str5, "sha256");
            this.versionCode = i;
            this.versionName = str;
            this.notes = str2;
            this.pageUrl = str3;
            this.downloadUrl = str4;
            this.bytes = j;
            this.sha256 = str5;
        }

        public /* synthetic */ Available(int i, String str, String str2, String str3, String str4, long j, String str5, int i2, DefaultConstructorMarker defaultConstructorMarker) {
            this(i, str, str2, str3, (i2 & 16) != 0 ? "" : str4, (i2 & 32) != 0 ? 0L : j, (i2 & 64) != 0 ? "" : str5);
        }

        public final String getNotes() {
            return this.notes;
        }

        public final String getPageUrl() {
            return this.pageUrl;
        }

        public final int getVersionCode() {
            return this.versionCode;
        }

        public final String getVersionName() {
            return this.versionName;
        }

        public final long getBytes() {
            return this.bytes;
        }

        public final String getDownloadUrl() {
            return this.downloadUrl;
        }

        public final String getSha256() {
            return this.sha256;
        }
    }

    /* JADX INFO: compiled from: MainActivity.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0007\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\t\u0010\b\u001a\u00020\u0003HÆ\u0003J\u0013\u0010\t\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\rHÖ\u0003J\t\u0010\u000e\u001a\u00020\u000fHÖ\u0001J\t\u0010\u0010\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0011"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/UpdateState$Error;", "Lcom/yefeng/majmax/hookprobe/manager/UpdateState;", "message", "", "<init>", "(Ljava/lang/String;)V", "getMessage", "()Ljava/lang/String;", "component1", "copy", "equals", "", "other", "", "hashCode", "", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final /* data */ class Error implements UpdateState {
        public static final int $stable = 0;
        private final String message;

        public static /* synthetic */ Error copy$default(Error error, String str, int i, Object obj) {
            if ((i & 1) != 0) {
                str = error.message;
            }
            return error.copy(str);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getMessage() {
            return this.message;
        }

        public final Error copy(String message) {
            Intrinsics.checkNotNullParameter(message, "message");
            return new Error(message);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof Error) && Intrinsics.areEqual(this.message, ((Error) other).message);
        }

        public int hashCode() {
            return this.message.hashCode();
        }

        public String toString() {
            return "Error(message=" + this.message + ")";
        }

        public Error(String str) {
            Intrinsics.checkNotNullParameter(str, "message");
            this.message = str;
        }

        public final String getMessage() {
            return this.message;
        }
    }
}
