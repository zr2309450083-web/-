package com.yefeng.majmax.hookprobe.manager;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;

/* JADX INFO: compiled from: AutoRematchSettings.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0011\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0081\b\u0018\u00002\u00020\u0001B%\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0005\u001a\u00020\u0003¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J'\u0010\u0011\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00032\b\u0010\u0013\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0014\u001a\u00020\u0015HÖ\u0001J\t\u0010\u0016\u001a\u00020\u0017HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\tR\u0011\u0010\f\u001a\u00020\u00038F¢\u0006\u0006\u001a\u0004\b\r\u0010\t¨\u0006\u0018"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/RematchState;", "", "enabled", "", "unattended", "demo", "<init>", "(ZZZ)V", "getEnabled", "()Z", "getUnattended", "getDemo", "active", "getActive", "component1", "component2", "component3", "copy", "equals", "other", "hashCode", "", "toString", "", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final /* data */ class RematchState {
    public static final int $stable = 0;
    private final boolean demo;
    private final boolean enabled;
    private final boolean unattended;

    public RematchState() {
        this(false, false, false, 7, null);
    }

    public static /* synthetic */ RematchState copy$default(RematchState rematchState, boolean z, boolean z2, boolean z3, int i, Object obj) {
        if ((i & 1) != 0) {
            z = rematchState.enabled;
        }
        if ((i & 2) != 0) {
            z2 = rematchState.unattended;
        }
        if ((i & 4) != 0) {
            z3 = rematchState.demo;
        }
        return rematchState.copy(z, z2, z3);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final boolean getEnabled() {
        return this.enabled;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final boolean getUnattended() {
        return this.unattended;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final boolean getDemo() {
        return this.demo;
    }

    public final RematchState copy(boolean enabled, boolean unattended, boolean demo) {
        return new RematchState(enabled, unattended, demo);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof RematchState)) {
            return false;
        }
        RematchState rematchState = (RematchState) other;
        return this.enabled == rematchState.enabled && this.unattended == rematchState.unattended && this.demo == rematchState.demo;
    }

    public int hashCode() {
        return (((Boolean.hashCode(this.enabled) * 31) + Boolean.hashCode(this.unattended)) * 31) + Boolean.hashCode(this.demo);
    }

    public String toString() {
        return "RematchState(enabled=" + this.enabled + ", unattended=" + this.unattended + ", demo=" + this.demo + ")";
    }

    public RematchState(boolean z, boolean z2, boolean z3) {
        this.enabled = z;
        this.unattended = z2;
        this.demo = z3;
    }

    public /* synthetic */ RematchState(boolean z, boolean z2, boolean z3, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this((i & 1) != 0 ? false : z, (i & 2) != 0 ? false : z2, (i & 4) != 0 ? false : z3);
    }

    public final boolean getEnabled() {
        return this.enabled;
    }

    public final boolean getUnattended() {
        return this.unattended;
    }

    public final boolean getDemo() {
        return this.demo;
    }

    public final boolean getActive() {
        return this.enabled && !this.demo;
    }
}
