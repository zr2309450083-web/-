package com.yefeng.majmax.hookprobe.manager;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: OnnxModelStore.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0002\b\u0013\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0081\b\u0018\u00002\u00020\u0001B1\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\b\u001a\u00020\u0005\u0012\b\b\u0002\u0010\t\u001a\u00020\u0005¢\u0006\u0004\b\n\u0010\u000bJ\t\u0010\u0014\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0015\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0016\u001a\u00020\u0007HÆ\u0003J\t\u0010\u0017\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0018\u001a\u00020\u0005HÆ\u0003J;\u0010\u0019\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\u00052\b\b\u0002\u0010\t\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u001a\u001a\u00020\u001b2\b\u0010\u001c\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001d\u001a\u00020\u0003HÖ\u0001J\t\u0010\u001e\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0011\u0010\b\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u000fR\u0011\u0010\t\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u000f¨\u0006\u001f"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;", "", "players", "", "name", "", "bytes", "", "sha256", "format", "<init>", "(ILjava/lang/String;JLjava/lang/String;Ljava/lang/String;)V", "getPlayers", "()I", "getName", "()Ljava/lang/String;", "getBytes", "()J", "getSha256", "getFormat", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "", "other", "hashCode", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final /* data */ class ImportedPolicy {
    public static final int $stable = 0;
    private final long bytes;
    private final String format;
    private final String name;
    private final int players;
    private final String sha256;

    public static /* synthetic */ ImportedPolicy copy$default(ImportedPolicy importedPolicy, int i, String str, long j, String str2, String str3, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            i = importedPolicy.players;
        }
        if ((i2 & 2) != 0) {
            str = importedPolicy.name;
        }
        String str4 = str;
        if ((i2 & 4) != 0) {
            j = importedPolicy.bytes;
        }
        long j2 = j;
        if ((i2 & 8) != 0) {
            str2 = importedPolicy.sha256;
        }
        String str5 = str2;
        if ((i2 & 16) != 0) {
            str3 = importedPolicy.format;
        }
        return importedPolicy.copy(i, str4, j2, str5, str3);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final int getPlayers() {
        return this.players;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getName() {
        return this.name;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final long getBytes() {
        return this.bytes;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getSha256() {
        return this.sha256;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getFormat() {
        return this.format;
    }

    public final ImportedPolicy copy(int players, String name, long bytes, String sha256, String format) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(sha256, "sha256");
        Intrinsics.checkNotNullParameter(format, "format");
        return new ImportedPolicy(players, name, bytes, sha256, format);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof ImportedPolicy)) {
            return false;
        }
        ImportedPolicy importedPolicy = (ImportedPolicy) other;
        return this.players == importedPolicy.players && Intrinsics.areEqual(this.name, importedPolicy.name) && this.bytes == importedPolicy.bytes && Intrinsics.areEqual(this.sha256, importedPolicy.sha256) && Intrinsics.areEqual(this.format, importedPolicy.format);
    }

    public int hashCode() {
        return (((((((Integer.hashCode(this.players) * 31) + this.name.hashCode()) * 31) + Long.hashCode(this.bytes)) * 31) + this.sha256.hashCode()) * 31) + this.format.hashCode();
    }

    public String toString() {
        return "ImportedPolicy(players=" + this.players + ", name=" + this.name + ", bytes=" + this.bytes + ", sha256=" + this.sha256 + ", format=" + this.format + ")";
    }

    public ImportedPolicy(int i, String str, long j, String str2, String str3) {
        Intrinsics.checkNotNullParameter(str, "name");
        Intrinsics.checkNotNullParameter(str2, "sha256");
        Intrinsics.checkNotNullParameter(str3, "format");
        this.players = i;
        this.name = str;
        this.bytes = j;
        this.sha256 = str2;
        this.format = str3;
    }

    public final int getPlayers() {
        return this.players;
    }

    public final String getName() {
        return this.name;
    }

    public final long getBytes() {
        return this.bytes;
    }

    public final String getSha256() {
        return this.sha256;
    }

    public /* synthetic */ ImportedPolicy(int i, String str, long j, String str2, String str3, int i2, DefaultConstructorMarker defaultConstructorMarker) {
        this(i, str, j, str2, (i2 & 16) != 0 ? "akagi-onnx" : str3);
    }

    public final String getFormat() {
        return this.format;
    }
}
