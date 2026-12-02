package com.yefeng.majmax.hookprobe.manager;

import android.content.Intent;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: EmbeddingInstaller.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0017\n\u0002\u0010\b\n\u0002\b\u0002\b\u0081\b\u0018\u00002\u00020\u0001BI\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0005\u0012\b\b\u0002\u0010\u0006\u001a\u00020\u0005\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\b\u0012\b\b\u0002\u0010\t\u001a\u00020\u0005\u0012\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u0003¢\u0006\u0004\b\u000b\u0010\fJ\u000b\u0010\u0016\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010\u0017\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0018\u001a\u00020\u0005HÆ\u0003J\u000b\u0010\u0019\u001a\u0004\u0018\u00010\bHÆ\u0003J\t\u0010\u001a\u001a\u00020\u0005HÆ\u0003J\u000b\u0010\u001b\u001a\u0004\u0018\u00010\u0003HÆ\u0003JK\u0010\u001c\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00052\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\b2\b\b\u0002\u0010\t\u001a\u00020\u00052\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\u001d\u001a\u00020\u00052\b\u0010\u001e\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001f\u001a\u00020 HÖ\u0001J\t\u0010!\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\u0006\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0010R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\b¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u0011\u0010\t\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0010R\u0013\u0010\n\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u000e¨\u0006\""}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;", "", "packageName", "", "preparing", "", "waiting", "confirmation", "Landroid/content/Intent;", "installed", "error", "<init>", "(Ljava/lang/String;ZZLandroid/content/Intent;ZLjava/lang/String;)V", "getPackageName", "()Ljava/lang/String;", "getPreparing", "()Z", "getWaiting", "getConfirmation", "()Landroid/content/Intent;", "getInstalled", "getError", "component1", "component2", "component3", "component4", "component5", "component6", "copy", "equals", "other", "hashCode", "", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final /* data */ class EmbeddingInstallState {
    public static final int $stable = 8;
    private final Intent confirmation;
    private final String error;
    private final boolean installed;
    private final String packageName;
    private final boolean preparing;
    private final boolean waiting;

    public EmbeddingInstallState() {
        this(null, false, false, null, false, null, 63, null);
    }

    public static /* synthetic */ EmbeddingInstallState copy$default(EmbeddingInstallState embeddingInstallState, String str, boolean z, boolean z2, Intent intent, boolean z3, String str2, int i, Object obj) {
        if ((i & 1) != 0) {
            str = embeddingInstallState.packageName;
        }
        if ((i & 2) != 0) {
            z = embeddingInstallState.preparing;
        }
        boolean z4 = z;
        if ((i & 4) != 0) {
            z2 = embeddingInstallState.waiting;
        }
        boolean z5 = z2;
        if ((i & 8) != 0) {
            intent = embeddingInstallState.confirmation;
        }
        Intent intent2 = intent;
        if ((i & 16) != 0) {
            z3 = embeddingInstallState.installed;
        }
        boolean z6 = z3;
        if ((i & 32) != 0) {
            str2 = embeddingInstallState.error;
        }
        return embeddingInstallState.copy(str, z4, z5, intent2, z6, str2);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getPackageName() {
        return this.packageName;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final boolean getPreparing() {
        return this.preparing;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final boolean getWaiting() {
        return this.waiting;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final Intent getConfirmation() {
        return this.confirmation;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final boolean getInstalled() {
        return this.installed;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final String getError() {
        return this.error;
    }

    public final EmbeddingInstallState copy(String packageName, boolean preparing, boolean waiting, Intent confirmation, boolean installed, String error) {
        return new EmbeddingInstallState(packageName, preparing, waiting, confirmation, installed, error);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof EmbeddingInstallState)) {
            return false;
        }
        EmbeddingInstallState embeddingInstallState = (EmbeddingInstallState) other;
        return Intrinsics.areEqual(this.packageName, embeddingInstallState.packageName) && this.preparing == embeddingInstallState.preparing && this.waiting == embeddingInstallState.waiting && Intrinsics.areEqual(this.confirmation, embeddingInstallState.confirmation) && this.installed == embeddingInstallState.installed && Intrinsics.areEqual(this.error, embeddingInstallState.error);
    }

    public int hashCode() {
        String str = this.packageName;
        int iHashCode = (((((str == null ? 0 : str.hashCode()) * 31) + Boolean.hashCode(this.preparing)) * 31) + Boolean.hashCode(this.waiting)) * 31;
        Intent intent = this.confirmation;
        int iHashCode2 = (((iHashCode + (intent == null ? 0 : intent.hashCode())) * 31) + Boolean.hashCode(this.installed)) * 31;
        String str2 = this.error;
        return iHashCode2 + (str2 != null ? str2.hashCode() : 0);
    }

    public String toString() {
        return "EmbeddingInstallState(packageName=" + this.packageName + ", preparing=" + this.preparing + ", waiting=" + this.waiting + ", confirmation=" + this.confirmation + ", installed=" + this.installed + ", error=" + this.error + ")";
    }

    public EmbeddingInstallState(String str, boolean z, boolean z2, Intent intent, boolean z3, String str2) {
        this.packageName = str;
        this.preparing = z;
        this.waiting = z2;
        this.confirmation = intent;
        this.installed = z3;
        this.error = str2;
    }

    public /* synthetic */ EmbeddingInstallState(String str, boolean z, boolean z2, Intent intent, boolean z3, String str2, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this((i & 1) != 0 ? null : str, (i & 2) != 0 ? false : z, (i & 4) != 0 ? false : z2, (i & 8) != 0 ? null : intent, (i & 16) != 0 ? false : z3, (i & 32) != 0 ? null : str2);
    }

    public final String getPackageName() {
        return this.packageName;
    }

    public final boolean getPreparing() {
        return this.preparing;
    }

    public final boolean getWaiting() {
        return this.waiting;
    }

    public final Intent getConfirmation() {
        return this.confirmation;
    }

    public final boolean getInstalled() {
        return this.installed;
    }

    public final String getError() {
        return this.error;
    }
}
