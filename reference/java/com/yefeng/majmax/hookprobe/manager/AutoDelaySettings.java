package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import android.content.SharedPreferences;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;

/* JADX INFO: compiled from: AutoDelaySettings.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\bÁ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007J\u0016\u0010\b\u001a\u00020\t2\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\n\u001a\u00020\u0005¨\u0006\u000b"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/AutoDelaySettings;", "", "<init>", "()V", "read", "Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;", "context", "Landroid/content/Context;", "save", "", "range", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class AutoDelaySettings {
    public static final int $stable = 0;
    public static final AutoDelaySettings INSTANCE = new AutoDelaySettings();

    private AutoDelaySettings() {
    }

    public final AutoDelayRange read(Context context) {
        Object objM3584constructorimpl;
        Object objM3584constructorimpl2;
        Intrinsics.checkNotNullParameter(context, "context");
        SharedPreferences sharedPreferences = context.getSharedPreferences("unattended", 0);
        try {
            Result.Companion companion = Result.INSTANCE;
            AutoDelaySettings autoDelaySettings = this;
            objM3584constructorimpl = Result.m3584constructorimpl(Integer.valueOf(sharedPreferences.getInt("delay_min_tenths", 20)));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = 20;
        }
        int iCoerceIn = RangesKt.coerceIn(((Number) objM3584constructorimpl).intValue(), 0, 50);
        try {
            Result.Companion companion3 = Result.INSTANCE;
            AutoDelaySettings autoDelaySettings2 = this;
            objM3584constructorimpl2 = Result.m3584constructorimpl(Integer.valueOf(sharedPreferences.getInt("delay_max_tenths", 50)));
        } catch (Throwable th2) {
            Result.Companion companion4 = Result.INSTANCE;
            objM3584constructorimpl2 = Result.m3584constructorimpl(ResultKt.createFailure(th2));
        }
        if (Result.m3590isFailureimpl(objM3584constructorimpl2)) {
            objM3584constructorimpl2 = 50;
        }
        int iCoerceIn2 = RangesKt.coerceIn(((Number) objM3584constructorimpl2).intValue(), 0, 50);
        return new AutoDelayRange(Math.min(iCoerceIn, iCoerceIn2), Math.max(iCoerceIn, iCoerceIn2));
    }

    public final void save(Context context, AutoDelayRange range) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(range, "range");
        context.getSharedPreferences("unattended", 0).edit().putInt("delay_min_tenths", range.getMinTenths()).putInt("delay_max_tenths", range.getMaxTenths()).apply();
    }
}
