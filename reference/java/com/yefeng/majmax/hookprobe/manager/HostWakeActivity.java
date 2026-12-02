package com.yefeng.majmax.hookprobe.manager;

import android.app.Activity;
import android.content.pm.PackageManager;
import android.os.Bundle;
import android.util.Log;
import com.yefeng.majmax.hookprobe.GameClients;
import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex (local path removed) */
public final class HostWakeActivity extends Activity {
    /* JADX WARN: Code duplicated, block: B:9:0x002e  */
    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        boolean z;
        super.onCreate(bundle);
        String callingPackage = getCallingPackage();
        if (GameClients.supports(callingPackage)) {
            try {
                String[] packagesForUid = getPackageManager().getPackagesForUid(getPackageManager().getApplicationInfo(callingPackage, 0).uid);
                if (packagesForUid == null || !Arrays.asList(packagesForUid).contains(callingPackage)) {
                    z = false;
                } else {
                    z = true;
                }
            } catch (PackageManager.NameNotFoundException | RuntimeException unused) {
            }
        } else {
            z = false;
        }
        Log.i("MajsoulHostWake", "bridge caller=" + callingPackage + " accepted=" + z);
        if (z) {
            DiagnosticsAccess.INSTANCE.grantToGame(this, callingPackage);
        }
        setResult(z ? -1 : 0);
        finish();
        overridePendingTransition(0, 0);
    }
}
