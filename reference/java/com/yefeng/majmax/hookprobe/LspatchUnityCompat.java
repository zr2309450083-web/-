package com.yefeng.majmax.hookprobe;

import android.content.Context;
import android.os.ParcelFileDescriptor;
import android.system.Os;
import android.system.OsConstants;
import com.wind.meditor.utils.NodeValue;
import io.github.libxposed.api.XposedInterface;
import io.github.libxposed.api.XposedModule;
import java.io.File;
import java.io.FileDescriptor;
import java.io.IOException;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes2.dex (local path removed) */
final class LspatchUnityCompat {
    private static final String TAG = "MajsoulProbe";
    private final XposedModule module;
    private ParcelFileDescriptor originDirectory;
    private final String packageName;
    private final AtomicBoolean reportedFailure = new AtomicBoolean();
    private String unityCodePath;

    private LspatchUnityCompat(XposedModule xposedModule, String str) {
        this.module = xposedModule;
        this.packageName = str;
    }

    static void install(XposedModule xposedModule, final String str) {
        final LspatchUnityCompat lspatchUnityCompat = new LspatchUnityCompat(xposedModule, str);
        try {
            xposedModule.hook(Class.forName("android.app.ContextImpl").getDeclaredMethod("getPackageCodePath", new Class[0])).intercept(new XposedInterface.Hooker() { // from class: com.yefeng.majmax.hookprobe.LspatchUnityCompat$$ExternalSyntheticLambda0
                public final Object intercept(XposedInterface.Chain chain) {
                    return LspatchUnityCompat.lambda$install$0(str, lspatchUnityCompat, chain);
                }
            });
        } catch (ReflectiveOperationException | RuntimeException e) {
            xposedModule.log(5, TAG, "Cannot install LSPatch Unity compatibility hook", e);
        }
    }

    static /* synthetic */ Object lambda$install$0(String str, LspatchUnityCompat lspatchUnityCompat, XposedInterface.Chain chain) throws Throwable {
        Object objProceed = chain.proceed();
        if (objProceed instanceof String) {
            String str2 = (String) objProceed;
            if (str2.contains("/cache/lspatch/origin/")) {
                Object thisObject = chain.getThisObject();
                if (thisObject instanceof Context) {
                    Context context = (Context) thisObject;
                    if (str.equals(context.getPackageName()) && isUnityNativeRender()) {
                        return lspatchUnityCompat.codePath(context, str2);
                    }
                }
            }
        }
        return objProceed;
    }

    private static boolean isUnityNativeRender() {
        for (StackTraceElement stackTraceElement : Thread.currentThread().getStackTrace()) {
            if (stackTraceElement.isNativeMethod() && "com.unity3d.player.UnityPlayer".equals(stackTraceElement.getClassName()) && "nativeRender".equals(stackTraceElement.getMethodName())) {
                return true;
            }
        }
        return false;
    }

    private synchronized String codePath(Context context, String str) {
        String str2 = this.unityCodePath;
        if (str2 != null) {
            return str2;
        }
        ParcelFileDescriptor parcelFileDescriptor = null;
        try {
            try {
                File file = new File(str);
                File file2 = new File(context.getCacheDir(), "lspatch/origin");
                if (file.getName().endsWith(".apk") && file.isFile() && file2.isDirectory() && file2.getCanonicalFile().equals(file.getParentFile().getCanonicalFile())) {
                    FileDescriptor fileDescriptorOpen = Os.open(file2.getPath(), OsConstants.O_RDONLY | OsConstants.O_CLOEXEC, 0);
                    try {
                        ParcelFileDescriptor parcelFileDescriptorDup = ParcelFileDescriptor.dup(fileDescriptorOpen);
                        try {
                            Os.close(fileDescriptorOpen);
                            String str3 = "/proc/self/fd/" + parcelFileDescriptorDup.getFd() + "/" + file.getName();
                            if (!new File(str3).isFile()) {
                                throw new IOException("Original APK alias is unreadable");
                            }
                            this.originDirectory = parcelFileDescriptorDup;
                            this.unityCodePath = str3;
                            this.module.log(4, TAG, "LSPatch Unity APK alias: " + str + " -> " + str3);
                            HookDiagnostics.event("INFO", "hook.compat", "LSPATCH_UNITY_APK_ALIAS_READY", HookDiagnostics.fields(NodeValue.Manifest.PACKAGE, this.packageName));
                            return str3;
                        } catch (Exception e) {
                            e = e;
                            parcelFileDescriptor = parcelFileDescriptorDup;
                            if (this.reportedFailure.compareAndSet(false, true)) {
                                this.module.log(5, TAG, "Cannot prepare original APK alias for Unity", e);
                            }
                            if (parcelFileDescriptor != null) {
                                try {
                                    parcelFileDescriptor.close();
                                } catch (IOException unused) {
                                }
                            }
                            return str;
                        } catch (Throwable th) {
                            th = th;
                            parcelFileDescriptor = parcelFileDescriptorDup;
                            if (parcelFileDescriptor != null) {
                                try {
                                    parcelFileDescriptor.close();
                                } catch (IOException unused2) {
                                }
                            }
                            throw th;
                        }
                    } catch (Throwable th2) {
                        Os.close(fileDescriptorOpen);
                        throw th2;
                    }
                }
                return str;
            } catch (Throwable th3) {
                th = th3;
            }
        } catch (Exception e2) {
            e = e2;
        }
    }
}
