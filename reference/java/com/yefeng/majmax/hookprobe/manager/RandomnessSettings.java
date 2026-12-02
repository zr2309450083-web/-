package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;

/* JADX INFO: compiled from: RandomnessSettings.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\bÁ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\t\u001a\u00020\b2\u0006\u0010\n\u001a\u00020\u000bJ\u0016\u0010\f\u001a\u00020\r2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000e\u001a\u00020\bR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\bX\u0086T¢\u0006\u0002\n\u0000¨\u0006\u000f"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/RandomnessSettings;", "", "<init>", "()V", "PREFS", "", "LEVEL", "MAX_LEVEL", "", "read", "context", "Landroid/content/Context;", "write", "", "value", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class RandomnessSettings {
    public static final int $stable = 0;
    public static final RandomnessSettings INSTANCE = new RandomnessSettings();
    private static final String LEVEL = "discard_level";
    public static final int MAX_LEVEL = 10;
    private static final String PREFS = "ai-randomness";

    private RandomnessSettings() {
    }

    public final int read(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return RangesKt.coerceIn(context.getSharedPreferences(PREFS, 0).getInt(LEVEL, 0), 0, 10);
    }

    public final void write(Context context, int value) {
        Intrinsics.checkNotNullParameter(context, "context");
        context.getSharedPreferences(PREFS, 0).edit().putInt(LEVEL, RangesKt.coerceIn(value, 0, 10)).apply();
    }
}
