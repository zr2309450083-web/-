package com.yefeng.majmax.hookprobe.manager;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ModuleEmbedding.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0010\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0081\b\u0018\u00002\u00020\u0001B'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0011\u001a\u00020\u0003HÆ\u0003J1\u0010\u0012\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0013\u001a\u00020\u00142\b\u0010\u0015\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0016\u001a\u00020\u0017HÖ\u0001J\t\u0010\u0018\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\nR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\n¨\u0006\u0019"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;", "", "packageName", "", "zh", "en", "ja", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getPackageName", "()Ljava/lang/String;", "getZh", "getEn", "getJa", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final /* data */ class EmbeddingTarget {
    public static final int $stable = 0;
    private final String en;
    private final String ja;
    private final String packageName;
    private final String zh;

    public static /* synthetic */ EmbeddingTarget copy$default(EmbeddingTarget embeddingTarget, String str, String str2, String str3, String str4, int i, Object obj) {
        if ((i & 1) != 0) {
            str = embeddingTarget.packageName;
        }
        if ((i & 2) != 0) {
            str2 = embeddingTarget.zh;
        }
        if ((i & 4) != 0) {
            str3 = embeddingTarget.en;
        }
        if ((i & 8) != 0) {
            str4 = embeddingTarget.ja;
        }
        return embeddingTarget.copy(str, str2, str3, str4);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getPackageName() {
        return this.packageName;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getZh() {
        return this.zh;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getEn() {
        return this.en;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getJa() {
        return this.ja;
    }

    public final EmbeddingTarget copy(String packageName, String zh, String en, String ja) {
        Intrinsics.checkNotNullParameter(packageName, "packageName");
        Intrinsics.checkNotNullParameter(zh, "zh");
        Intrinsics.checkNotNullParameter(en, "en");
        Intrinsics.checkNotNullParameter(ja, "ja");
        return new EmbeddingTarget(packageName, zh, en, ja);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof EmbeddingTarget)) {
            return false;
        }
        EmbeddingTarget embeddingTarget = (EmbeddingTarget) other;
        return Intrinsics.areEqual(this.packageName, embeddingTarget.packageName) && Intrinsics.areEqual(this.zh, embeddingTarget.zh) && Intrinsics.areEqual(this.en, embeddingTarget.en) && Intrinsics.areEqual(this.ja, embeddingTarget.ja);
    }

    public int hashCode() {
        return (((((this.packageName.hashCode() * 31) + this.zh.hashCode()) * 31) + this.en.hashCode()) * 31) + this.ja.hashCode();
    }

    public String toString() {
        return "EmbeddingTarget(packageName=" + this.packageName + ", zh=" + this.zh + ", en=" + this.en + ", ja=" + this.ja + ")";
    }

    public EmbeddingTarget(String str, String str2, String str3, String str4) {
        Intrinsics.checkNotNullParameter(str, "packageName");
        Intrinsics.checkNotNullParameter(str2, "zh");
        Intrinsics.checkNotNullParameter(str3, "en");
        Intrinsics.checkNotNullParameter(str4, "ja");
        this.packageName = str;
        this.zh = str2;
        this.en = str3;
        this.ja = str4;
    }

    public final String getEn() {
        return this.en;
    }

    public final String getJa() {
        return this.ja;
    }

    public final String getPackageName() {
        return this.packageName;
    }

    public final String getZh() {
        return this.zh;
    }
}
