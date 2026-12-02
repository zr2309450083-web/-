package com.yefeng.majmax.hookprobe.manager;

import androidx.core.app.NotificationCompat;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ModuleEmbedding.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010 \n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0018\n\u0002\u0010\b\n\u0002\b\u0002\b\u0081\b\u0018\u00002\u00020\u0001BK\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0005\u0012\u000e\b\u0002\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\u00050\u0007\u0012\b\b\u0002\u0010\b\u001a\u00020\t\u0012\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u0005¢\u0006\u0004\b\f\u0010\rJ\t\u0010\u0018\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0019\u001a\u00020\u0005HÆ\u0003J\u000f\u0010\u001a\u001a\b\u0012\u0004\u0012\u00020\u00050\u0007HÆ\u0003J\t\u0010\u001b\u001a\u00020\tHÆ\u0003J\u000b\u0010\u001c\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u0010\u001d\u001a\u0004\u0018\u00010\u0005HÆ\u0003JO\u0010\u001e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\u000e\b\u0002\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\u00050\u00072\b\b\u0002\u0010\b\u001a\u00020\t2\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u0005HÆ\u0001J\u0013\u0010\u001f\u001a\u00020\t2\b\u0010 \u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010!\u001a\u00020\"HÖ\u0001J\t\u0010#\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0017\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\u00050\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u0011\u0010\b\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R\u0013\u0010\n\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0011R\u0013\u0010\u000b\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0011¨\u0006$"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;", "", NotificationCompat.CATEGORY_STATUS, "Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;", "version", "", "modules", "", "split", "", "error", "moduleVersion", "<init>", "(Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;Ljava/lang/String;Ljava/util/List;ZLjava/lang/String;Ljava/lang/String;)V", "getStatus", "()Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;", "getVersion", "()Ljava/lang/String;", "getModules", "()Ljava/util/List;", "getSplit", "()Z", "getError", "getModuleVersion", "component1", "component2", "component3", "component4", "component5", "component6", "copy", "equals", "other", "hashCode", "", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final /* data */ class EmbeddingInspection {
    public static final int $stable = 8;
    private final String error;
    private final String moduleVersion;
    private final List<String> modules;
    private final boolean split;
    private final EmbeddedStatus status;
    private final String version;

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ EmbeddingInspection copy$default(EmbeddingInspection embeddingInspection, EmbeddedStatus embeddedStatus, String str, List list, boolean z, String str2, String str3, int i, Object obj) {
        if ((i & 1) != 0) {
            embeddedStatus = embeddingInspection.status;
        }
        if ((i & 2) != 0) {
            str = embeddingInspection.version;
        }
        String str4 = str;
        if ((i & 4) != 0) {
            list = embeddingInspection.modules;
        }
        List list2 = list;
        if ((i & 8) != 0) {
            z = embeddingInspection.split;
        }
        boolean z2 = z;
        if ((i & 16) != 0) {
            str2 = embeddingInspection.error;
        }
        String str5 = str2;
        if ((i & 32) != 0) {
            str3 = embeddingInspection.moduleVersion;
        }
        return embeddingInspection.copy(embeddedStatus, str4, list2, z2, str5, str3);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final EmbeddedStatus getStatus() {
        return this.status;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getVersion() {
        return this.version;
    }

    public final List<String> component3() {
        return this.modules;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final boolean getSplit() {
        return this.split;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getError() {
        return this.error;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final String getModuleVersion() {
        return this.moduleVersion;
    }

    public final EmbeddingInspection copy(EmbeddedStatus status, String version, List<String> modules, boolean split, String error, String moduleVersion) {
        Intrinsics.checkNotNullParameter(status, NotificationCompat.CATEGORY_STATUS);
        Intrinsics.checkNotNullParameter(version, "version");
        Intrinsics.checkNotNullParameter(modules, "modules");
        return new EmbeddingInspection(status, version, modules, split, error, moduleVersion);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof EmbeddingInspection)) {
            return false;
        }
        EmbeddingInspection embeddingInspection = (EmbeddingInspection) other;
        return this.status == embeddingInspection.status && Intrinsics.areEqual(this.version, embeddingInspection.version) && Intrinsics.areEqual(this.modules, embeddingInspection.modules) && this.split == embeddingInspection.split && Intrinsics.areEqual(this.error, embeddingInspection.error) && Intrinsics.areEqual(this.moduleVersion, embeddingInspection.moduleVersion);
    }

    public int hashCode() {
        int iHashCode = ((((((this.status.hashCode() * 31) + this.version.hashCode()) * 31) + this.modules.hashCode()) * 31) + Boolean.hashCode(this.split)) * 31;
        String str = this.error;
        int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
        String str2 = this.moduleVersion;
        return iHashCode2 + (str2 != null ? str2.hashCode() : 0);
    }

    public String toString() {
        return "EmbeddingInspection(status=" + this.status + ", version=" + this.version + ", modules=" + this.modules + ", split=" + this.split + ", error=" + this.error + ", moduleVersion=" + this.moduleVersion + ")";
    }

    public EmbeddingInspection(EmbeddedStatus embeddedStatus, String str, List<String> list, boolean z, String str2, String str3) {
        Intrinsics.checkNotNullParameter(embeddedStatus, NotificationCompat.CATEGORY_STATUS);
        Intrinsics.checkNotNullParameter(str, "version");
        Intrinsics.checkNotNullParameter(list, "modules");
        this.status = embeddedStatus;
        this.version = str;
        this.modules = list;
        this.split = z;
        this.error = str2;
        this.moduleVersion = str3;
    }

    public final EmbeddedStatus getStatus() {
        return this.status;
    }

    public /* synthetic */ EmbeddingInspection(EmbeddedStatus embeddedStatus, String str, List list, boolean z, String str2, String str3, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(embeddedStatus, (i & 2) != 0 ? "" : str, (i & 4) != 0 ? CollectionsKt.emptyList() : list, (i & 8) != 0 ? false : z, (i & 16) != 0 ? null : str2, (i & 32) != 0 ? null : str3);
    }

    public final String getVersion() {
        return this.version;
    }

    public final List<String> getModules() {
        return this.modules;
    }

    public final boolean getSplit() {
        return this.split;
    }

    public final String getError() {
        return this.error;
    }

    public final String getModuleVersion() {
        return this.moduleVersion;
    }
}
