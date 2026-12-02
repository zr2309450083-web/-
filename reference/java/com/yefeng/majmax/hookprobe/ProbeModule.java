package com.yefeng.majmax.hookprobe;

import android.app.Activity;
import android.app.Application;
import android.content.ContentResolver;
import android.content.Context;
import android.net.Uri;
import android.os.Bundle;
import android.os.SystemClock;
import android.util.Log;
import com.wind.meditor.utils.NodeValue;
import com.yefeng.majmax.hookprobe.catalog.UnlockCatalogData;
import com.yefeng.majmax.hookprobe.catalog.UnlockCatalogInstaller;
import com.yefeng.majmax.hookprobe.helper.InGameLocalizer;
import com.yefeng.majmax.hookprobe.manager.AiEndpointProviderKt;
import com.yefeng.majmax.hookprobe.manager.HideHandleSettings;
import com.yefeng.majmax.hookprobe.manager.OpponentNaming;
import io.github.libxposed.api.XposedInterface;
import io.github.libxposed.api.XposedModule;
import io.github.libxposed.api.XposedModuleInterface;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.util.Arrays;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex (local path removed) */
public final class ProbeModule extends XposedModule {
    private static final long NAMING_POLL_MS = 1000;
    private static final String TAG = "MajsoulProbe";
    private static volatile int aiEndpointPort;
    private static volatile Context gameProcessContext;
    private static volatile boolean hideHandleHidden;
    private static long namingCheckedAt;
    private String hostPackage;
    private boolean targetProcess;
    private static final Uri AI_ENDPOINT_URI = Uri.parse("content://com.yefeng.majmax.hookprobe.ai/capture");
    private static final String[] VERSIONED_ASSETS = {"ui/MajsoulMaxSettings.lua", "ui/MajsoulMaxAutoDiscard.lua", "ui/MajsoulMaxNaming.lua"};
    private static final String[] USER_ASSETS = {"settings.mod.json"};
    private static final AtomicBoolean CONFIGURED = new AtomicBoolean();
    private static final AtomicBoolean AI_ENDPOINT_POLLING = new AtomicBoolean();
    private static final ScheduledExecutorService AI_ENDPOINT_EXECUTOR = Executors.newSingleThreadScheduledExecutor(new ThreadFactory() { // from class: com.yefeng.majmax.hookprobe.ProbeModule$$ExternalSyntheticLambda2
        @Override // java.util.concurrent.ThreadFactory
        public final Thread newThread(Runnable runnable) {
            return ProbeModule.lambda$static$0(runnable);
        }
    });
    private static volatile byte[] aiEndpointToken = new byte[0];
    private static volatile String appliedNaming = "";
    private static final AtomicBoolean TOP_CONTROL_REGISTERED = new AtomicBoolean();

    private static native int nativeApplyNaming(byte[] bArr);

    private static native void nativeAutoCommand(String str, long j, long j2, long j3);

    private static native String nativeAutoResults();

    private static native void nativeCaptureEndpoint(int i, byte[] bArr);

    private static native int nativeConfigure(String str);

    private static native void nativeDrawerFlagReader();

    private static native void nativeDrawerRecords();

    private static String assetVersion(ZipFile zipFile) throws Exception {
        StringBuilder sb = new StringBuilder();
        for (String str : VERSIONED_ASSETS) {
            ZipEntry entry = zipFile.getEntry("assets/liqi_config/" + str);
            if (entry == null) {
                throw new IOException("Module asset is missing: " + str);
            }
            InputStream inputStream = zipFile.getInputStream(entry);
            try {
                sb.append(UnlockCatalogData.sha256(UnlockCatalogData.readBounded(inputStream, 1048576)));
                if (inputStream != null) {
                    inputStream.close();
                }
            } catch (Throwable th) {
                if (inputStream != null) {
                    try {
                        inputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        }
        return "lua7-" + UnlockCatalogData.sha256(sb.toString().getBytes(StandardCharsets.UTF_8));
    }

    static /* synthetic */ Thread lambda$static$0(Runnable runnable) {
        Thread thread = new Thread(runnable, "majmax-ai-endpoint");
        thread.setDaemon(true);
        return thread;
    }

    public void onModuleLoaded(XposedModuleInterface.ModuleLoadedParam moduleLoadedParam) {
        this.hostPackage = moduleLoadedParam.getProcessName();
        boolean z = !moduleLoadedParam.isSystemServer() && GameClients.supports(this.hostPackage);
        this.targetProcess = z;
        if (z) {
            HookDiagnostics.event("INFO", "hook.entry", "MODULE_LOADED", HookDiagnostics.fields("api", Integer.valueOf(getApiVersion()), "moduleVersion", BuildConfig.VERSION_NAME));
            log(4, TAG, "API=" + getApiVersion() + " framework=" + getFrameworkName() + " " + getFrameworkVersion());
            try {
                System.loadLibrary("majsoulmodder");
                System.loadLibrary("majsoulprobe");
                HookDiagnostics.event("INFO", "hook.native", "NATIVE_LOADED", new JSONObject());
                log(4, TAG, "Native Hook and Rust Modder loaded");
            } catch (Throwable th) {
                HookDiagnostics.event("ERROR", "hook.native", "NATIVE_LOAD_FAILED", new JSONObject());
                log(6, TAG, "Cannot load native Hook libraries", th);
            }
        }
    }

    public void onPackageReady(XposedModuleInterface.PackageReadyParam packageReadyParam) {
        String str;
        if (this.targetProcess && this.hostPackage.equals(packageReadyParam.getPackageName()) && packageReadyParam.isFirstPackage()) {
            LspatchUnityCompat.install(this, this.hostPackage);
            try {
                if (GameClients.CHINA.equals(this.hostPackage)) {
                    str = "com.soulgamechst.mahjongsoulsdk.MainActivity";
                } else {
                    str = "com.yostar.sdk.bridge.YostarSDKPlayerAct";
                }
                final Class<? extends U> clsAsSubclass = packageReadyParam.getClassLoader().loadClass(str).asSubclass(Activity.class);
                hook(findOnCreate(clsAsSubclass)).intercept(new XposedInterface.Hooker() { // from class: com.yefeng.majmax.hookprobe.ProbeModule$$ExternalSyntheticLambda1
                    public final Object intercept(XposedInterface.Chain chain) {
                        return this.f$0.lambda$onPackageReady$1(clsAsSubclass, chain);
                    }
                });
                HookDiagnostics.event("INFO", "hook.entry", "ACTIVITY_HOOK_INSTALLED", new JSONObject());
                log(4, TAG, "Game activity API 102 initialization hook installed");
            } catch (ReflectiveOperationException e) {
                HookDiagnostics.event("ERROR", "hook.entry", "ACTIVITY_HOOK_FAILED", new JSONObject());
                log(6, TAG, "Activity entry changed; Rust Modder cannot be configured", e);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ Object lambda$onPackageReady$1(Class cls, XposedInterface.Chain chain) throws Throwable {
        Object thisObject = chain.getThisObject();
        if (cls.isInstance(thisObject) && (thisObject instanceof Context)) {
            Context context = (Context) thisObject;
            Context applicationContext = context.getApplicationContext();
            if (applicationContext instanceof Application) {
                Application application = (Application) applicationContext;
                TimedGameExit.register(application);
                HostAssistantBinding.register(application);
                if (TOP_CONTROL_REGISTERED.compareAndSet(false, true)) {
                    new GameTopControl().register(application);
                    HookDiagnostics.event("INFO", "hook.entry", "TOP_CONTROL_READY", new JSONObject());
                }
            }
            configure(context);
        }
        return chain.proceed();
    }

    private static Method findOnCreate(Class<? extends Activity> cls) throws NoSuchMethodException {
        for (Class<? extends Activity> superclass = cls; superclass != null && Activity.class.isAssignableFrom(superclass); superclass = superclass.getSuperclass()) {
            try {
                return superclass.getDeclaredMethod("onCreate", Bundle.class);
            } catch (NoSuchMethodException unused) {
            }
        }
        throw new NoSuchMethodException(cls.getName() + ".onCreate");
    }

    private void configure(Context context) {
        UnlockCatalogData.Snapshot snapshotSyncUnlockCatalog;
        if (CONFIGURED.compareAndSet(false, true)) {
            HookDiagnostics.start(context);
            HookDiagnostics.event("INFO", "hook.entry", "CONFIG_STARTED", new JSONObject());
            gameProcessContext = context.getApplicationContext() != null ? context.getApplicationContext() : context;
            hideHandleHidden = HideHandleSettings.hidden(gameProcessContext);
            try {
                nativeDrawerFlagReader();
                nativeDrawerRecords();
            } catch (Throwable th) {
                Log.w(TAG, "Drawer flag reader is unavailable: " + th);
            }
            HookDiagnostics.event("INFO", "hook.drawer", "HIDE_HANDLE_READY", HookDiagnostics.fields(HideHandleSettings.KEY_HIDDEN, HideHandleSettings.describe(hideHandleHidden)));
            try {
                File file = new File(context.getFilesDir(), "majsoulmax-hook");
                if (!file.isDirectory() && !file.mkdirs()) {
                    throw new IOException("Cannot create " + file);
                }
                ZipFile zipFile = new ZipFile(getModuleApplicationInfo().sourceDir);
                try {
                    String strAssetVersion = assetVersion(zipFile);
                    File file2 = new File(file, ".asset-version");
                    if (!strAssetVersion.equals(file2.isFile() ? readUtf8(file2).trim() : "")) {
                        for (String str : VERSIONED_ASSETS) {
                            copyAsset(zipFile, str, file, true);
                        }
                        writeUtf8(file2, strAssetVersion);
                    }
                    for (String str2 : USER_ASSETS) {
                        copyAsset(zipFile, str2, file, false);
                    }
                    copyAsset(zipFile, "max_data.yaml", file, false);
                    try {
                        snapshotSyncUnlockCatalog = syncUnlockCatalog(context, zipFile, file);
                    } catch (Exception unused) {
                        HookDiagnostics.event("WARN", "hook.catalog", "CATALOG_UNAVAILABLE", new JSONObject());
                        snapshotSyncUnlockCatalog = null;
                    }
                    zipFile.close();
                    int iNativeConfigure = nativeConfigure(file.getAbsolutePath());
                    if (iNativeConfigure != 0) {
                        throw new IOException("nativeConfigure returned " + iNativeConfigure);
                    }
                    if (snapshotSyncUnlockCatalog != null) {
                        reportCatalogApplied(context, file, snapshotSyncUnlockCatalog);
                    }
                    startAiEndpointDiscovery(context.getApplicationContext());
                    HookDiagnostics.event("INFO", "hook.entry", "CONFIGURED", HookDiagnostics.fields("assetVersion", strAssetVersion));
                    log(4, TAG, "Rust Modder configured at " + file);
                } catch (Throwable th2) {
                    try {
                        zipFile.close();
                    } catch (Throwable th3) {
                        th2.addSuppressed(th3);
                    }
                    throw th2;
                }
            } catch (Throwable th4) {
                CONFIGURED.set(false);
                HookDiagnostics.event("ERROR", "hook.entry", "CONFIG_FAILED", new JSONObject());
                log(6, TAG, "Cannot configure Rust Modder; traffic remains unmodified", th4);
            }
        }
    }

    private static UnlockCatalogData.Snapshot syncUnlockCatalog(Context context, ZipFile zipFile, File file) throws Exception {
        UnlockCatalogData.Snapshot snapshot = UnlockCatalogData.parse(catalogAsset(zipFile, "manifest.json", 16384), catalogAsset(zipFile, "unlock-data.json", 524288), 79);
        try {
            Bundle bundleCall = context.getContentResolver().call(AI_ENDPOINT_URI, "unlockCatalog", (String) null, (Bundle) null);
            if (bundleCall != null) {
                byte[] byteArray = bundleCall.getByteArray("payload");
                if (byteArray == null || byteArray.length > 524288) {
                    throw new IOException("Invalid catalog payload");
                }
                UnlockCatalogData.Snapshot snapshot2 = UnlockCatalogData.parse(bundleCall.getString(NodeValue.Manifest.TAG_NAME, ""), UnlockCatalogData.utf8(byteArray), 79);
                if (snapshot2.version > snapshot.version || (snapshot2.version == snapshot.version && snapshot2.sha256.equals(snapshot.sha256))) {
                    snapshot = snapshot2;
                }
            }
        } catch (Exception unused) {
        }
        HookDiagnostics.event("INFO", "hook.catalog", UnlockCatalogInstaller.install(file, snapshot) ? "CATALOG_INSTALLED" : "CATALOG_RETAINED", HookDiagnostics.fields("count", Integer.valueOf(snapshot.skinCount), "reason", "version_" + snapshot.version));
        return snapshot;
    }

    private static String catalogAsset(ZipFile zipFile, String str, int i) throws Exception {
        ZipEntry entry = zipFile.getEntry("assets/unlock-catalog/" + str);
        if (entry == null) {
            throw new IOException("Missing bundled catalog");
        }
        InputStream inputStream = zipFile.getInputStream(entry);
        try {
            String strUtf8 = UnlockCatalogData.utf8(UnlockCatalogData.readBounded(inputStream, i));
            if (inputStream != null) {
                inputStream.close();
            }
            return strUtf8;
        } catch (Throwable th) {
            if (inputStream != null) {
                try {
                    inputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
            }
            throw th;
        }
    }

    private static void reportCatalogApplied(Context context, File file, UnlockCatalogData.Snapshot snapshot) {
        try {
            FileInputStream fileInputStream = new FileInputStream(new File(file, "max_data.yaml"));
            try {
                String strSha256 = UnlockCatalogData.sha256(UnlockCatalogData.readBounded(fileInputStream, 524288));
                if (strSha256.equals(snapshot.yamlSha256)) {
                    Bundle bundle = new Bundle();
                    bundle.putLong("version", snapshot.version);
                    bundle.putString("sha256", strSha256);
                    context.getContentResolver().call(AI_ENDPOINT_URI, "catalogApplied", (String) null, bundle);
                    fileInputStream.close();
                    return;
                }
                fileInputStream.close();
            } catch (Throwable th) {
                try {
                    fileInputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (Exception unused) {
        }
    }

    private static void startAiEndpointDiscovery(final Context context) {
        if (AI_ENDPOINT_POLLING.compareAndSet(false, true)) {
            AI_ENDPOINT_EXECUTOR.scheduleWithFixedDelay(new Runnable() { // from class: com.yefeng.majmax.hookprobe.ProbeModule$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    ProbeModule.lambda$startAiEndpointDiscovery$2(context);
                }
            }, 0L, 250L, TimeUnit.MILLISECONDS);
        }
    }

    static /* synthetic */ void lambda$startAiEndpointDiscovery$2(Context context) {
        try {
            ContentResolver contentResolver = context.getContentResolver();
            Uri uri = AI_ENDPOINT_URI;
            JSONObject jSONObject = null;
            Bundle bundleCall = contentResolver.call(uri, "endpoint", (String) null, (Bundle) null);
            if (TimedGameExit.request(context, bundleCall, new Runnable() { // from class: com.yefeng.majmax.hookprobe.ProbeModule$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    ProbeModule.stopForTimedExit();
                }
            })) {
                return;
            }
            syncOpponentNaming(context);
            syncHideHandle(context);
            int i = bundleCall == null ? 0 : bundleCall.getInt("port", 0);
            byte[] byteArray = bundleCall == null ? null : bundleCall.getByteArray("token");
            if (i > 0 && i <= 65535 && byteArray != null && byteArray.length == 32) {
                if (i != aiEndpointPort || !Arrays.equals(byteArray, aiEndpointToken)) {
                    nativeCaptureEndpoint(i, byteArray);
                    HookDiagnostics.event("INFO", "hook.capture", "CAPTURE_ENDPOINT_READY", new JSONObject());
                    Arrays.fill(aiEndpointToken, (byte) 0);
                    aiEndpointPort = i;
                    aiEndpointToken = (byte[]) byteArray.clone();
                }
            } else if (aiEndpointPort != 0) {
                nativeCaptureEndpoint(0, new byte[0]);
                HookDiagnostics.event("INFO", "hook.capture", "CAPTURE_ENDPOINT_LOST", new JSONObject());
                Arrays.fill(aiEndpointToken, (byte) 0);
                aiEndpointPort = 0;
                aiEndpointToken = new byte[0];
            }
            if (aiEndpointPort != 0) {
                try {
                    Bundle bundle = new Bundle();
                    bundle.putString("acks", nativeAutoResults());
                    Bundle bundleCall2 = context.getContentResolver().call(uri, "autoPoll", (String) null, bundle);
                    String string = bundleCall2 == null ? null : bundleCall2.getString("command");
                    if (string != null) {
                        jSONObject = new JSONObject(string);
                    }
                    nativeAutoCommand(string, jSONObject == null ? 0L : jSONObject.optLong("sourceGeneration"), jSONObject == null ? 0L : Long.parseLong(jSONObject.optString("connection", "0")), jSONObject != null ? jSONObject.optLong("sourceSequence") : 0L);
                    return;
                } catch (Throwable unused) {
                    nativeAutoCommand(null, 0L, 0L, 0L);
                    return;
                }
            }
            nativeAutoCommand(null, 0L, 0L, 0L);
        } catch (Throwable unused2) {
            nativeAutoCommand(null, 0L, 0L, 0L);
            if (aiEndpointPort != 0) {
                nativeCaptureEndpoint(0, new byte[0]);
                HookDiagnostics.event("WARN", "hook.capture", "CAPTURE_ENDPOINT_LOST", new JSONObject());
                Arrays.fill(aiEndpointToken, (byte) 0);
                aiEndpointPort = 0;
                aiEndpointToken = new byte[0];
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void stopForTimedExit() {
        try {
            nativeAutoCommand(null, 0L, 0L, 0L);
        } catch (Throwable unused) {
        }
        try {
            nativeCaptureEndpoint(0, new byte[0]);
        } catch (Throwable unused2) {
        }
        Arrays.fill(aiEndpointToken, (byte) 0);
        aiEndpointToken = new byte[0];
        aiEndpointPort = 0;
        AI_ENDPOINT_EXECUTOR.shutdownNow();
    }

    private static void syncOpponentNaming(Context context) {
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        if (jElapsedRealtime - namingCheckedAt < 1000) {
            return;
        }
        namingCheckedAt = jElapsedRealtime;
        try {
            String string = null;
            Bundle bundleCall = context.getContentResolver().call(AI_ENDPOINT_URI, "namingGet", (String) null, (Bundle) null);
            if (bundleCall != null) {
                string = bundleCall.getString(AiEndpointProviderKt.KEY_NAMING);
            }
            String strPatchForWire = OpponentNaming.patchForWire(string);
            if (strPatchForWire == null || string == null || string.equals(appliedNaming)) {
                return;
            }
            int iNativeApplyNaming = nativeApplyNaming(strPatchForWire.getBytes(StandardCharsets.UTF_8));
            if (iNativeApplyNaming != 0) {
                Log.w(TAG, "Opponent naming patch rejected: status=" + iNativeApplyNaming);
            } else {
                appliedNaming = string;
                HookDiagnostics.event("INFO", "hook.naming", "NAMING_APPLIED", HookDiagnostics.fields("mode", OpponentNaming.modeOf(string), "slots", Integer.valueOf(OpponentNaming.slotsOf(string))));
            }
        } catch (Throwable unused) {
        }
    }

    private static void syncHideHandle(Context context) {
        try {
            boolean zHidden = HideHandleSettings.hidden(context);
            if (zHidden == hideHandleHidden) {
                return;
            }
            hideHandleHidden = zHidden;
            HookDiagnostics.event("INFO", "hook.drawer", "HIDE_HANDLE_APPLIED", HookDiagnostics.fields(HideHandleSettings.KEY_HIDDEN, HideHandleSettings.describe(zHidden), "source", "drawer"));
        } catch (Throwable unused) {
        }
    }

    public static boolean hideHandleHidden() {
        return hideHandleHidden;
    }

    public static String moduleLanguageTag() {
        return InGameLocalizer.explicitLanguageTag();
    }

    static boolean applyHideHandle(Context context, String str) {
        Boolean bool;
        String strTrim = str == null ? "" : str.trim();
        if (InGameLocalizer.acceptGameLanguageRecord(strTrim)) {
            return hideHandleHidden;
        }
        if (HideHandleSettings.RECORD_ON.equals(strTrim)) {
            bool = Boolean.TRUE;
        } else {
            if (!HideHandleSettings.RECORD_OFF.equals(strTrim)) {
                return hideHandleHidden;
            }
            bool = Boolean.FALSE;
        }
        if (context == null) {
            context = gameProcessContext;
        }
        boolean zBooleanValue = context == null ? bool.booleanValue() : HideHandleSettings.save(context, bool.booleanValue());
        if (zBooleanValue != hideHandleHidden) {
            hideHandleHidden = zBooleanValue;
            HookDiagnostics.event("INFO", "hook.drawer", "HIDE_HANDLE_APPLIED", HookDiagnostics.fields(HideHandleSettings.KEY_HIDDEN, HideHandleSettings.describe(zBooleanValue), "source", "mod_page"));
        }
        return zBooleanValue;
    }

    private static void copyAsset(ZipFile zipFile, String str, File file, boolean z) throws IOException {
        File file2 = new File(file, str);
        if (z || !file2.isFile()) {
            File parentFile = file2.getParentFile();
            if (parentFile != null && !parentFile.isDirectory() && !parentFile.mkdirs()) {
                throw new IOException("Cannot create asset directory " + parentFile);
            }
            File file3 = new File(file, str + ".tmp");
            ZipEntry entry = zipFile.getEntry("assets/liqi_config/" + str);
            if (entry == null) {
                throw new IOException("Module asset is missing: " + str);
            }
            InputStream inputStream = zipFile.getInputStream(entry);
            try {
                FileOutputStream fileOutputStream = new FileOutputStream(file3, false);
                try {
                    copy(inputStream, fileOutputStream);
                    fileOutputStream.getFD().sync();
                    fileOutputStream.close();
                    if (inputStream != null) {
                        inputStream.close();
                    }
                    if (file2.exists() && !file2.delete()) {
                        throw new IOException("Cannot replace " + file2);
                    }
                    if (!file3.renameTo(file2)) {
                        throw new IOException("Cannot install " + file2);
                    }
                } catch (Throwable th) {
                    try {
                        fileOutputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                    throw th;
                }
            } catch (Throwable th3) {
                if (inputStream != null) {
                    try {
                        inputStream.close();
                    } catch (Throwable th4) {
                        th3.addSuppressed(th4);
                    }
                }
                throw th3;
            }
        }
    }

    private static String readUtf8(File file) throws IOException {
        FileInputStream fileInputStream = new FileInputStream(file);
        try {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            try {
                copy(fileInputStream, byteArrayOutputStream);
                String string = byteArrayOutputStream.toString(StandardCharsets.UTF_8.name());
                byteArrayOutputStream.close();
                fileInputStream.close();
                return string;
            } catch (Throwable th) {
                try {
                    byteArrayOutputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (Throwable th3) {
            try {
                fileInputStream.close();
            } catch (Throwable th4) {
                th3.addSuppressed(th4);
            }
            throw th3;
        }
    }

    private static void writeUtf8(File file, String str) throws IOException {
        FileOutputStream fileOutputStream = new FileOutputStream(file, false);
        try {
            fileOutputStream.write(str.getBytes(StandardCharsets.UTF_8));
            fileOutputStream.getFD().sync();
            fileOutputStream.close();
        } catch (Throwable th) {
            try {
                fileOutputStream.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    private static void copy(InputStream inputStream, OutputStream outputStream) throws IOException {
        byte[] bArr = new byte[8192];
        while (true) {
            int i = inputStream.read(bArr);
            if (i == -1) {
                return;
            } else {
                outputStream.write(bArr, 0, i);
            }
        }
    }
}
