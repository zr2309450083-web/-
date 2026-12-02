package com.yefeng.majmax.hookprobe;

import android.content.Context;
import android.content.pm.PackageManager;

/* JADX INFO: loaded from: classes2.dex (local path removed) */
public final class GameClients {
    public static final String CHINA = "com.soulgamechst.majsoul";
    public static final String GLOBAL = "com.YoStarEN.MahjongSoul";
    public static final String JAPAN = "com.YoStarJP.MajSoul";

    private GameClients() {
    }

    public static boolean supports(String str) {
        return CHINA.equals(str) || GLOBAL.equals(str) || JAPAN.equals(str);
    }

    public static String[] packages() {
        return new String[]{CHINA, GLOBAL, JAPAN};
    }

    public static String packageForUid(Context context, int i) {
        if (context != null && i >= 0) {
            PackageManager packageManager = context.getPackageManager();
            try {
                String[] packagesForUid = packageManager.getPackagesForUid(i);
                if (packagesForUid == null) {
                    return null;
                }
                for (String str : packagesForUid) {
                    if (supports(str)) {
                        try {
                            if (packageManager.getApplicationInfo(str, 0).uid == i) {
                                return str;
                            }
                        } catch (PackageManager.NameNotFoundException | RuntimeException unused) {
                            continue;
                        }
                    }
                }
            } catch (RuntimeException unused2) {
            }
        }
        return null;
    }
}
