package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;

/* JADX INFO: loaded from: classes2.dex (local path removed) */
public final class HideHandleSettings {
    public static final String KEY_HIDDEN = "hideHandle";
    public static final String PREFS = "majmax-game-drawer";
    public static final String RECORD_OFF = "{\"majmax.hideHandle\":false}";
    public static final String RECORD_ON = "{\"majmax.hideHandle\":true}";

    private HideHandleSettings() {
    }

    public static boolean hidden(Context context) {
        if (context == null) {
            return false;
        }
        try {
            return context.getSharedPreferences(PREFS, 0).getBoolean(KEY_HIDDEN, false);
        } catch (LinkageError | RuntimeException unused) {
            return false;
        }
    }

    public static boolean save(Context context, boolean z) {
        boolean zCommit = false;
        if (context == null) {
            return false;
        }
        try {
            zCommit = context.getSharedPreferences(PREFS, 0).edit().putBoolean(KEY_HIDDEN, z).commit();
        } catch (LinkageError | RuntimeException unused) {
        }
        return zCommit ? z : hidden(context);
    }

    public static String describe(boolean z) {
        return z ? "hidden" : "visible";
    }
}
