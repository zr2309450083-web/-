package com.yefeng.majmax.hookprobe.manager;

/* JADX INFO: loaded from: classes2.dex (local path removed) */
public final class HostLeaseGuard {
    private long generation;
    private Object owner;

    public long replace(Object obj) {
        this.owner = obj;
        long j = this.generation + 1;
        this.generation = j;
        return j;
    }

    public boolean matches(Object obj, long j) {
        Object obj2 = this.owner;
        return obj2 != null && obj2 == obj && this.generation == j;
    }

    public void clear() {
        this.owner = null;
        this.generation++;
    }
}
