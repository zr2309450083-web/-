package com.yefeng.majmax.hookprobe.manager;

import kotlin.Metadata;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;

/* JADX INFO: compiled from: AiOverlayService.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0005\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003R\u001a\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005X\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0017\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u00060\n¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u001c\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000f\u0010\u0010\"\u0004\b\u0011\u0010\u0012¨\u0006\u0013"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/AiStatus;", "", "<init>", "()V", "mutable", "Lkotlinx/coroutines/flow/MutableStateFlow;", "Lcom/yefeng/majmax/hookprobe/manager/AiServiceStatus;", "getMutable$MajsoulHookProbe_arm64Release", "()Lkotlinx/coroutines/flow/MutableStateFlow;", "state", "Lkotlinx/coroutines/flow/StateFlow;", "getState", "()Lkotlinx/coroutines/flow/StateFlow;", "startBlocked", "", "getStartBlocked$MajsoulHookProbe_arm64Release", "()Ljava/lang/String;", "setStartBlocked$MajsoulHookProbe_arm64Release", "(Ljava/lang/String;)V", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class AiStatus {
    public static final int $stable;
    public static final AiStatus INSTANCE = new AiStatus();
    private static final MutableStateFlow<AiServiceStatus> mutable;
    private static volatile String startBlocked;
    private static final StateFlow<AiServiceStatus> state;

    private AiStatus() {
    }

    static {
        MutableStateFlow<AiServiceStatus> MutableStateFlow = StateFlowKt.MutableStateFlow(new AiServiceStatus(false, false, null, 7, null));
        mutable = MutableStateFlow;
        state = FlowKt.asStateFlow(MutableStateFlow);
        $stable = 8;
    }

    public final MutableStateFlow<AiServiceStatus> getMutable$MajsoulHookProbe_arm64Release() {
        return mutable;
    }

    public final StateFlow<AiServiceStatus> getState() {
        return state;
    }

    public final String getStartBlocked$MajsoulHookProbe_arm64Release() {
        return startBlocked;
    }

    public final void setStartBlocked$MajsoulHookProbe_arm64Release(String str) {
        startBlocked = str;
    }
}
