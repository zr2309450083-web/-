package com.yefeng.majmax.hookprobe.manager;

import kotlin.Metadata;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;

/* JADX INFO: compiled from: TileBadgeOverlay.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\b\t\b\u0080\u0081\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B\u0011\b\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007j\u0002\b\bj\u0002\b\tj\u0002\b\nj\u0002\b\u000b¨\u0006\f"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;", "", "reason", "", "<init>", "(Ljava/lang/String;ILjava/lang/String;)V", "getReason", "()Ljava/lang/String;", "SOURCE_MISSING", "FRAME_UNMEASURED", "METRICS_INVALID", "ORIGIN_MISSING", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public enum FrameFailure {
    SOURCE_MISSING("source_missing"),
    FRAME_UNMEASURED("frame_unmeasured"),
    METRICS_INVALID("metrics_invalid"),
    ORIGIN_MISSING("origin_missing");

    private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());
    private final String reason;

    public static EnumEntries<FrameFailure> getEntries() {
        return $ENTRIES;
    }

    FrameFailure(String str) {
        this.reason = str;
    }

    public final String getReason() {
        return this.reason;
    }
}
