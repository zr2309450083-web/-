package com.yefeng.majmax.hookprobe.manager;

import kotlin.Metadata;
import kotlin.jvm.JvmStatic;

/* JADX INFO: compiled from: AiNative.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\b\b\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0010\u0012\n\u0002\b\u0002\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\t\u0010\u0004\u001a\u00020\u0005H\u0087 J\u0011\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\bH\u0087 J!\u0010\t\u001a\u00020\b2\u0006\u0010\n\u001a\u00020\b2\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u000eH\u0087 J1\u0010\u000f\u001a\u00020\u00052\u0006\u0010\u0010\u001a\u00020\b2\u0006\u0010\u0011\u001a\u00020\b2\u0006\u0010\u0012\u001a\u00020\b2\u0006\u0010\u0013\u001a\u00020\b2\u0006\u0010\u0014\u001a\u00020\bH\u0087 J#\u0010\u0015\u001a\u0004\u0018\u00010\f2\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\b2\u0006\u0010\u0019\u001a\u00020\u001aH\u0087 J\t\u0010\u001b\u001a\u00020\fH\u0087 ¨\u0006\u001c"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/AiNative;", "", "<init>", "()V", "reset", "", "configurePolicy", "mask", "", "loadMortalPth", "expectedPlayers", "path", "", "activate", "", "configureCustomContract", "players", "kind", "version", "inChannels", "actionSpace", "frame", "connection", "", "direction", "bytes", "", "selfTest", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class AiNative {
    public static final int $stable = 0;
    public static final AiNative INSTANCE = new AiNative();

    @JvmStatic
    public static final native void configureCustomContract(int players, int kind, int version, int inChannels, int actionSpace);

    @JvmStatic
    public static final native void configurePolicy(int mask);

    @JvmStatic
    public static final native String frame(long connection, int direction, byte[] bytes);

    @JvmStatic
    public static final native int loadMortalPth(int expectedPlayers, String path, boolean activate);

    @JvmStatic
    public static final native void reset();

    @JvmStatic
    public static final native String selfTest();

    private AiNative() {
    }

    static {
        System.loadLibrary("majsoulai");
        System.loadLibrary("majsoulai_jni");
    }
}
