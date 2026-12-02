package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import android.os.Build;
import androidx.compose.ui.geometry.InlineClassHelperKt;
import androidx.core.app.NotificationCompat;
import com.android.apksig.ApkVerifier;
import com.android.apksig.apk.ApkUtils;
import com.android.tools.build.apkzlib.zip.ZFile;
import com.yefeng.majmax.hookprobe.BuildConfig;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.Reader;
import java.security.KeyStore;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Enumeration;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.io.CloseableKt;
import kotlin.io.TextStreamsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.sequences.SequencesKt;
import kotlin.text.Charsets;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import org.json.JSONObject;
import org.lsposed.lspatch.share.LSPConfig;
import org.lsposed.patch.ApkPatcher;
import org.lsposed.patch.PatchSpec;
import org.lsposed.patch.util.Logger;
import org.lsposed.patch.util.ManifestParser;

/* JADX INFO: compiled from: ModuleEmbedding.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000h\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\bÁ\u0002\u0018\u00002\u00020\u0001:\u0001-B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u000f\u001a\u00020\u000e2\u0006\u0010\u0010\u001a\u00020\u0011J\u000e\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0015J\u001e\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00152\u0006\u0010\u0019\u001a\u00020\u00152\u0006\u0010\u001a\u001a\u00020\u0015J \u0010\u001b\u001a\u00020\t2\u0006\u0010\u0018\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00020\u00152\u0006\u0010\u001e\u001a\u00020\tH\u0002J\u0016\u0010\u001f\u001a\u00020 2\u0006\u0010!\u001a\u00020\u00152\u0006\u0010\u0019\u001a\u00020\u0015JB\u0010\"\u001a\u00020\u00152\u0006\u0010!\u001a\u00020\u00152\f\u0010#\u001a\b\u0012\u0004\u0012\u00020\u00150$2\u0006\u0010%\u001a\u00020\u00152\u0006\u0010&\u001a\u00020\u00052\u0014\b\u0002\u0010'\u001a\u000e\u0012\u0004\u0012\u00020)\u0012\u0004\u0012\u00020 0(J,\u0010*\u001a\u00020 2\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010!\u001a\u00020\u00152\f\u0010#\u001a\b\u0012\u0004\u0012\u00020\u00150$2\u0006\u0010&\u001a\u00020\u0005J\u000e\u0010+\u001a\u00020\u00052\u0006\u0010,\u001a\u00020\u001cR\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\tX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\fX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006."}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;", "", "<init>", "()V", "CONFIG", "", "ORIGINAL", "MODULES", "MAX_EXTRACTED", "", "MAX_MODULE_BYTES", "moduleName", "Lkotlin/text/Regex;", "checkedReady", "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingEngineStatus;", "readiness", "context", "Landroid/content/Context;", "inspect", "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;", "file", "Ljava/io/File;", "prepareInputs", "Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;", "source", "module", "workspace", "extract", "Ljava/io/InputStream;", "destination", "limit", "checkAbi", "", "original", "patch", "modules", "", "outputDir", "expectedPackage", NotificationCompat.CATEGORY_PROGRESS, "Lkotlin/Function1;", "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;", "verify", "sha256", "input", "Inputs", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class LspatchEmbeddingEngine {
    public static final String CONFIG = "assets/lspatch/config.json";
    private static final long MAX_EXTRACTED = 4294967296L;
    private static final long MAX_MODULE_BYTES = 536870912;
    public static final String MODULES = "assets/lspatch/modules/";
    public static final String ORIGINAL = "assets/lspatch/origin.apk";
    private static volatile EmbeddingEngineStatus checkedReady;
    public static final LspatchEmbeddingEngine INSTANCE = new LspatchEmbeddingEngine();
    private static final Regex moduleName = new Regex("[A-Za-z][A-Za-z0-9_]*(\\.[A-Za-z0-9_]+)+\\.apk");
    public static final int $stable = 8;

    private LspatchEmbeddingEngine() {
    }

    public final EmbeddingEngineStatus readiness(Context context) {
        EmbeddingEngineStatus embeddingEngineStatus;
        EmbeddingEngineStatus embeddingEngineStatus2;
        Intrinsics.checkNotNullParameter(context, "context");
        EmbeddingEngineStatus embeddingEngineStatus3 = checkedReady;
        if (embeddingEngineStatus3 != null) {
            return embeddingEngineStatus3;
        }
        synchronized (this) {
            embeddingEngineStatus = checkedReady;
            if (embeddingEngineStatus == null) {
                try {
                    try {
                        if (LSPConfig.instance.VERSION_CODE != 487) {
                            throw new IllegalStateException("Unexpected LSPatch version".toString());
                        }
                        InputStream inputStreamOpen = context.getAssets().open("lspatch-bundle/bundle.json");
                        Intrinsics.checkNotNullExpressionValue(inputStreamOpen, "open(...)");
                        Reader inputStreamReader = new InputStreamReader(inputStreamOpen, Charsets.UTF_8);
                        BufferedReader bufferedReader = inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, 8192);
                        try {
                            JSONObject jSONObject = new JSONObject(TextStreamsKt.readText(bufferedReader)).getJSONObject("files");
                            CloseableKt.closeFinally(bufferedReader, (Throwable) null);
                            List listListOf = CollectionsKt.listOf(new String[]{"lspatch/loader.dex", "lspatch/metaloader.dex", "lspatch-signing.p12", "public.xml"});
                            List listListOf2 = CollectionsKt.listOf(new String[]{"arm64-v8a", "armeabi-v7a", "x86", "x86_64"});
                            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(listListOf2, 10));
                            Iterator it = listListOf2.iterator();
                            while (it.hasNext()) {
                                arrayList.add("lspatch/so/" + ((String) it.next()) + "/liblspatch.so");
                            }
                            for (String str : CollectionsKt.plus(listListOf, arrayList)) {
                                LspatchEmbeddingEngine lspatchEmbeddingEngine = INSTANCE;
                                InputStream inputStreamOpen2 = context.getAssets().open(str);
                                Intrinsics.checkNotNullExpressionValue(inputStreamOpen2, "open(...)");
                                if (!Intrinsics.areEqual(lspatchEmbeddingEngine.sha256(inputStreamOpen2), jSONObject.getString("assets/" + str))) {
                                    throw new IllegalStateException(("Resource checksum mismatch: " + str).toString());
                                }
                                ClassLoader classLoader = ApkPatcher.class.getClassLoader();
                                InputStream resourceAsStream = classLoader != null ? classLoader.getResourceAsStream("assets/" + str) : null;
                                if (resourceAsStream == null) {
                                    throw new IllegalStateException("Required value was null.".toString());
                                }
                                resourceAsStream.close();
                            }
                            KeyStore keyStore = KeyStore.getInstance("PKCS12");
                            InputStream inputStreamOpen3 = context.getAssets().open("lspatch-signing.p12");
                            try {
                                char[] charArray = "123456".toCharArray();
                                Intrinsics.checkNotNullExpressionValue(charArray, "toCharArray(...)");
                                keyStore.load(inputStreamOpen3, charArray);
                                Unit unit = Unit.INSTANCE;
                                CloseableKt.closeFinally(inputStreamOpen3, (Throwable) null);
                                char[] charArray2 = "123456".toCharArray();
                                Intrinsics.checkNotNullExpressionValue(charArray2, "toCharArray(...)");
                                if (keyStore.getKey("key0", charArray2) == null) {
                                    throw new IllegalStateException("Check failed.".toString());
                                }
                                embeddingEngineStatus = new EmbeddingEngineStatus(true, null, 2, null);
                                checkedReady = embeddingEngineStatus;
                            } catch (Throwable th) {
                                try {
                                    throw th;
                                } catch (Throwable th2) {
                                    CloseableKt.closeFinally(inputStreamOpen3, th);
                                    throw th2;
                                }
                            }
                        } catch (Throwable th3) {
                            try {
                                throw th3;
                            } catch (Throwable th4) {
                                CloseableKt.closeFinally(bufferedReader, th3);
                                throw th4;
                            }
                        }
                    } catch (Exception e) {
                        String simpleName = e.getClass().getSimpleName();
                        String message = e.getMessage();
                        if (message == null) {
                            message = "";
                        }
                        embeddingEngineStatus2 = new EmbeddingEngineStatus(false, simpleName + ": " + StringsKt.take(message, 160));
                        embeddingEngineStatus = embeddingEngineStatus2;
                    }
                } catch (LinkageError e2) {
                    embeddingEngineStatus2 = new EmbeddingEngineStatus(false, e2.getClass().getSimpleName());
                    embeddingEngineStatus = embeddingEngineStatus2;
                }
            }
        }
        return embeddingEngineStatus;
    }

    public final EmbeddingInspection inspect(File file) {
        EmbeddedStatus embeddedStatus;
        Object objM3584constructorimpl;
        String str;
        Intrinsics.checkNotNullParameter(file, "file");
        ZipFile zipFile = new ZipFile(file);
        try {
            ZipFile zipFile2 = zipFile;
            Enumeration<? extends ZipEntry> enumerationEntries = zipFile2.entries();
            Intrinsics.checkNotNullExpressionValue(enumerationEntries, "entries(...)");
            List list = SequencesKt.toList(SequencesKt.map(SequencesKt.filter(SequencesKt.map(SequencesKt.asSequence(CollectionsKt.iterator(enumerationEntries)), new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.LspatchEmbeddingEngine$$ExternalSyntheticLambda6
                public final Object invoke(Object obj) {
                    return ((ZipEntry) obj).getName();
                }
            }), new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.LspatchEmbeddingEngine$$ExternalSyntheticLambda7
                public final Object invoke(Object obj) {
                    return Boolean.valueOf(LspatchEmbeddingEngine.inspect$lambda$16$lambda$10((String) obj));
                }
            }), new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.LspatchEmbeddingEngine$$ExternalSyntheticLambda8
                public final Object invoke(Object obj) {
                    return LspatchEmbeddingEngine.inspect$lambda$16$lambda$11((String) obj);
                }
            }));
            ZipEntry entry = zipFile2.getEntry(CONFIG);
            if (entry != null) {
                long size = entry.getSize();
                if (1 > size || size >= 1048577) {
                    throw new IllegalStateException("Invalid LSPatch config".toString());
                }
                InputStream inputStream = zipFile2.getInputStream(entry);
                Intrinsics.checkNotNullExpressionValue(inputStream, "getInputStream(...)");
                Reader inputStreamReader = new InputStreamReader(inputStream, Charsets.UTF_8);
                BufferedReader bufferedReader = inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, 8192);
                try {
                    new JSONObject(TextStreamsKt.readText(bufferedReader));
                    CloseableKt.closeFinally(bufferedReader, (Throwable) null);
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(bufferedReader, th);
                        throw th2;
                    }
                }
            }
            if (entry == null && list.isEmpty()) {
                embeddedStatus = EmbeddedStatus.NONE;
            } else if (entry == null) {
                embeddedStatus = EmbeddedStatus.UNREADABLE;
            } else if (list.contains(BuildConfig.APPLICATION_ID)) {
                embeddedStatus = EmbeddedStatus.CURRENT_MODULE;
            } else {
                embeddedStatus = !list.isEmpty() ? EmbeddedStatus.OTHER_MODULES : EmbeddedStatus.FRAMEWORK_ONLY;
            }
            EmbeddedStatus embeddedStatus2 = embeddedStatus;
            ZipEntry entry2 = zipFile2.getEntry("assets/lspatch/modules/com.yefeng.majmax.hookprobe.apk");
            if (entry2 != null) {
                try {
                    Result.Companion companion = Result.INSTANCE;
                    EmbeddedModuleUpdater embeddedModuleUpdater = EmbeddedModuleUpdater.INSTANCE;
                    InputStream inputStream2 = zipFile2.getInputStream(entry2);
                    Intrinsics.checkNotNullExpressionValue(inputStream2, "getInputStream(...)");
                    objM3584constructorimpl = Result.m3584constructorimpl(embeddedModuleUpdater.readModuleVersion(inputStream2));
                } catch (Throwable th3) {
                    Result.Companion companion2 = Result.INSTANCE;
                    objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th3));
                }
                if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
                    objM3584constructorimpl = null;
                }
                str = (String) objM3584constructorimpl;
            } else {
                str = null;
            }
            EmbeddingInspection embeddingInspection = new EmbeddingInspection(embeddedStatus2, null, list, false, null, str, 26, null);
            CloseableKt.closeFinally(zipFile, (Throwable) null);
            return embeddingInspection;
        } catch (Throwable th4) {
            try {
                throw th4;
            } catch (Throwable th5) {
                CloseableKt.closeFinally(zipFile, th4);
                throw th5;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean inspect$lambda$16$lambda$10(String str) {
        Intrinsics.checkNotNull(str);
        return StringsKt.startsWith$default(str, MODULES, false, 2, (Object) null) && moduleName.matches(StringsKt.removePrefix(str, MODULES));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String inspect$lambda$16$lambda$11(String str) {
        Intrinsics.checkNotNull(str);
        return StringsKt.removeSuffix(StringsKt.removePrefix(str, MODULES), ".apk");
    }

    /* JADX INFO: compiled from: ModuleEmbedding.kt */
    @Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\b\n\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0087\b\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00030\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\u000f\u0010\r\u001a\b\u0012\u0004\u0012\u00020\u00030\u0005HÆ\u0003J#\u0010\u000e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\u000e\b\u0002\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00030\u0005HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0015HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0017\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00030\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0016"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;", "", "original", "Ljava/io/File;", "modules", "", "<init>", "(Ljava/io/File;Ljava/util/List;)V", "getOriginal", "()Ljava/io/File;", "getModules", "()Ljava/util/List;", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final /* data */ class Inputs {
        public static final int $stable = 8;
        private final List<File> modules;
        private final File original;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ Inputs copy$default(Inputs inputs, File file, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                file = inputs.original;
            }
            if ((i & 2) != 0) {
                list = inputs.modules;
            }
            return inputs.copy(file, list);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final File getOriginal() {
            return this.original;
        }

        public final List<File> component2() {
            return this.modules;
        }

        public final Inputs copy(File original, List<? extends File> modules) {
            Intrinsics.checkNotNullParameter(original, "original");
            Intrinsics.checkNotNullParameter(modules, "modules");
            return new Inputs(original, modules);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Inputs)) {
                return false;
            }
            Inputs inputs = (Inputs) other;
            return Intrinsics.areEqual(this.original, inputs.original) && Intrinsics.areEqual(this.modules, inputs.modules);
        }

        public int hashCode() {
            return (this.original.hashCode() * 31) + this.modules.hashCode();
        }

        public String toString() {
            return "Inputs(original=" + this.original + ", modules=" + this.modules + ")";
        }

        /* JADX WARN: Multi-variable type inference failed */
        public Inputs(File file, List<? extends File> list) {
            Intrinsics.checkNotNullParameter(file, "original");
            Intrinsics.checkNotNullParameter(list, "modules");
            this.original = file;
            this.modules = list;
        }

        public final List<File> getModules() {
            return this.modules;
        }

        public final File getOriginal() {
            return this.original;
        }
    }

    public final Inputs prepareInputs(File source, File module, File workspace) throws EmbeddingFailure {
        File file = source;
        Intrinsics.checkNotNullParameter(file, "source");
        Intrinsics.checkNotNullParameter(module, "module");
        Intrinsics.checkNotNullParameter(workspace, "workspace");
        if (!workspace.isDirectory()) {
            throw new IllegalArgumentException("Failed requirement.".toString());
        }
        ArrayList arrayList = new ArrayList();
        long jExtract = 0;
        int i = 0;
        while (i < 5) {
            ZipFile zipFile = new ZipFile(file);
            try {
                ZipFile zipFile2 = zipFile;
                if (zipFile2.getEntry(CONFIG) == null) {
                    Inputs inputs = new Inputs(file, CollectionsKt.plus(CollectionsKt.listOf(module), arrayList));
                    CloseableKt.closeFinally(zipFile, (Throwable) null);
                    return inputs;
                }
                if (i == 4) {
                    throw new EmbeddingFailure("nested", null, 2, null);
                }
                Enumeration<? extends ZipEntry> enumerationEntries = zipFile2.entries();
                Intrinsics.checkNotNullExpressionValue(enumerationEntries, "entries(...)");
                for (ZipEntry zipEntry : SequencesKt.filter(SequencesKt.asSequence(CollectionsKt.iterator(enumerationEntries)), new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.LspatchEmbeddingEngine$$ExternalSyntheticLambda5
                    public final Object invoke(Object obj) {
                        return Boolean.valueOf(LspatchEmbeddingEngine.prepareInputs$lambda$20$lambda$17((ZipEntry) obj));
                    }
                })) {
                    String name = zipEntry.getName();
                    Intrinsics.checkNotNullExpressionValue(name, "getName(...)");
                    String strRemovePrefix = StringsKt.removePrefix(name, MODULES);
                    if (!Intrinsics.areEqual(strRemovePrefix, "com.yefeng.majmax.hookprobe.apk")) {
                        ArrayList arrayList2 = arrayList;
                        if (!(arrayList2 instanceof Collection) || !arrayList2.isEmpty()) {
                            Iterator it = arrayList2.iterator();
                            while (true) {
                                if (it.hasNext()) {
                                    if (Intrinsics.areEqual(((File) it.next()).getName(), strRemovePrefix)) {
                                    }
                                }
                            }
                        }
                        long size = zipEntry.getSize();
                        if (1 > size || size >= 536870913 || zipEntry.getSize() + jExtract > MAX_MODULE_BYTES) {
                            throw new EmbeddingFailure("module_size", null, 2, null);
                        }
                        File file2 = new File(workspace, strRemovePrefix);
                        LspatchEmbeddingEngine lspatchEmbeddingEngine = INSTANCE;
                        InputStream inputStream = zipFile2.getInputStream(zipEntry);
                        Intrinsics.checkNotNullExpressionValue(inputStream, "getInputStream(...)");
                        jExtract += lspatchEmbeddingEngine.extract(inputStream, file2, MAX_MODULE_BYTES - jExtract);
                        arrayList.add(file2);
                    }
                }
                ZipEntry entry = zipFile2.getEntry(ORIGINAL);
                if (entry == null) {
                    throw new EmbeddingFailure("original", null, 2, null);
                }
                long size2 = entry.getSize();
                if (1 > size2 || size2 >= InlineClassHelperKt.Uint64Low32) {
                    throw new EmbeddingFailure("original", null, 2, null);
                }
                File file3 = new File(workspace, "original-" + i + ".apk");
                LspatchEmbeddingEngine lspatchEmbeddingEngine2 = INSTANCE;
                InputStream inputStream2 = zipFile2.getInputStream(entry);
                Intrinsics.checkNotNullExpressionValue(inputStream2, "getInputStream(...)");
                lspatchEmbeddingEngine2.extract(inputStream2, file3, MAX_EXTRACTED);
                CloseableKt.closeFinally(zipFile, (Throwable) null);
                i++;
                file = file3;
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(zipFile, th);
                    throw th2;
                }
            }
        }
        throw new EmbeddingFailure("nested", null, 2, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean prepareInputs$lambda$20$lambda$17(ZipEntry zipEntry) {
        String name = zipEntry.getName();
        Intrinsics.checkNotNullExpressionValue(name, "getName(...)");
        if (!StringsKt.startsWith$default(name, MODULES, false, 2, (Object) null)) {
            return false;
        }
        Regex regex = moduleName;
        String name2 = zipEntry.getName();
        Intrinsics.checkNotNullExpressionValue(name2, "getName(...)");
        return regex.matches(StringsKt.removePrefix(name2, MODULES));
    }

    private final long extract(InputStream source, File destination, long limit) {
        InputStream inputStream = source;
        try {
            InputStream inputStream2 = inputStream;
            FileOutputStream fileOutputStream = new FileOutputStream(destination);
            try {
                FileOutputStream fileOutputStream2 = fileOutputStream;
                byte[] bArr = new byte[1048576];
                long j = 0;
                while (true) {
                    int i = inputStream2.read(bArr);
                    if (i < 0) {
                        CloseableKt.closeFinally(fileOutputStream, (Throwable) null);
                        CloseableKt.closeFinally(inputStream, (Throwable) null);
                        return j;
                    }
                    j += (long) i;
                    if (j > limit) {
                        throw new EmbeddingFailure("module_size", null, 2, null);
                    }
                    fileOutputStream2.write(bArr, 0, i);
                    try {
                        throw th;
                    } catch (Throwable th) {
                        CloseableKt.closeFinally(inputStream, th);
                        throw th;
                    }
                }
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    CloseableKt.closeFinally(fileOutputStream, th2);
                    throw th3;
                }
            }
        } catch (Throwable th4) {
            throw th4;
        }
    }

    private static final Set<String> checkAbi$abis(File file, final boolean z) {
        ZipFile zipFile = new ZipFile(file);
        try {
            Enumeration<? extends ZipEntry> enumerationEntries = zipFile.entries();
            Intrinsics.checkNotNullExpressionValue(enumerationEntries, "entries(...)");
            Set<String> set = SequencesKt.toSet(SequencesKt.map(SequencesKt.filter(SequencesKt.map(SequencesKt.asSequence(CollectionsKt.iterator(enumerationEntries)), new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.LspatchEmbeddingEngine$$ExternalSyntheticLambda0
                public final Object invoke(Object obj) {
                    return ((ZipEntry) obj).getName();
                }
            }), new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.LspatchEmbeddingEngine$$ExternalSyntheticLambda1
                public final Object invoke(Object obj) {
                    return Boolean.valueOf(LspatchEmbeddingEngine.checkAbi$abis$lambda$26$lambda$24(z, (String) obj));
                }
            }), new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.LspatchEmbeddingEngine$$ExternalSyntheticLambda2
                public final Object invoke(Object obj) {
                    return LspatchEmbeddingEngine.checkAbi$abis$lambda$26$lambda$25((String) obj);
                }
            }));
            CloseableKt.closeFinally(zipFile, (Throwable) null);
            return set;
        } catch (Throwable th) {
            try {
                throw th;
            } catch (Throwable th2) {
                CloseableKt.closeFinally(zipFile, th);
                throw th2;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean checkAbi$abis$lambda$26$lambda$24(boolean z, String str) {
        Intrinsics.checkNotNull(str);
        if (StringsKt.startsWith$default(str, "lib/", false, 2, (Object) null)) {
            return StringsKt.endsWith$default(str, z ? "/libmajsoulprobe.so" : ".so", false, 2, (Object) null);
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String checkAbi$abis$lambda$26$lambda$25(String str) {
        Intrinsics.checkNotNull(str);
        return (String) StringsKt.split$default(str, new char[]{ZFile.SEPARATOR}, false, 0, 6, (Object) null).get(1);
    }

    public final void checkAbi(File original, File module) throws EmbeddingFailure {
        String str;
        Intrinsics.checkNotNullParameter(original, "original");
        Intrinsics.checkNotNullParameter(module, "module");
        int i = 0;
        Set<String> setCheckAbi$abis = checkAbi$abis(original, false);
        Set<String> setCheckAbi$abis2 = checkAbi$abis(module, true);
        String[] strArr = Build.SUPPORTED_ABIS;
        Intrinsics.checkNotNullExpressionValue(strArr, "SUPPORTED_ABIS");
        String[] strArr2 = strArr;
        int length = strArr2.length;
        while (true) {
            if (i >= length) {
                str = null;
                break;
            }
            str = strArr2[i];
            if (setCheckAbi$abis.contains(str)) {
                break;
            } else {
                i++;
            }
        }
        String str2 = str;
        if (setCheckAbi$abis.isEmpty()) {
            return;
        }
        if (str2 == null || !setCheckAbi$abis2.contains(str2)) {
            throw new EmbeddingFailure("abi", null, 2, null);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ File patch$default(LspatchEmbeddingEngine lspatchEmbeddingEngine, File file, List list, File file2, String str, Function1 function1, int i, Object obj) {
        if ((i & 16) != 0) {
            function1 = new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.LspatchEmbeddingEngine$$ExternalSyntheticLambda3
                public final Object invoke(Object obj2) {
                    return LspatchEmbeddingEngine.patch$lambda$28((EmbeddingPhase) obj2);
                }
            };
        }
        return lspatchEmbeddingEngine.patch(file, list, file2, str, function1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit patch$lambda$28(EmbeddingPhase embeddingPhase) {
        Intrinsics.checkNotNullParameter(embeddingPhase, "it");
        return Unit.INSTANCE;
    }

    public final File patch(File original, List<? extends File> modules, File outputDir, String expectedPackage, final Function1<? super EmbeddingPhase, Unit> progress) throws EmbeddingFailure {
        Intrinsics.checkNotNullParameter(original, "original");
        Intrinsics.checkNotNullParameter(modules, "modules");
        Intrinsics.checkNotNullParameter(outputDir, "outputDir");
        Intrinsics.checkNotNullParameter(expectedPackage, "expectedPackage");
        Intrinsics.checkNotNullParameter(progress, NotificationCompat.CATEGORY_PROGRESS);
        List listPatch = new ApkPatcher(new Logger() { // from class: com.yefeng.majmax.hookprobe.manager.LspatchEmbeddingEngine$patch$logger$1

            /* JADX INFO: compiled from: ModuleEmbedding.kt */
            @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
            public /* synthetic */ class WhenMappings {
                public static final /* synthetic */ int[] $EnumSwitchMapping$0;

                static {
                    int[] iArr = new int[Logger.Stage.values().length];
                    try {
                        iArr[Logger.Stage.READING.ordinal()] = 1;
                    } catch (NoSuchFieldError unused) {
                    }
                    try {
                        iArr[Logger.Stage.SIGNING.ordinal()] = 2;
                    } catch (NoSuchFieldError unused2) {
                    }
                    try {
                        iArr[Logger.Stage.REWRITING.ordinal()] = 3;
                    } catch (NoSuchFieldError unused3) {
                    }
                    try {
                        iArr[Logger.Stage.INJECTING.ordinal()] = 4;
                    } catch (NoSuchFieldError unused4) {
                    }
                    try {
                        iArr[Logger.Stage.EMBEDDING.ordinal()] = 5;
                    } catch (NoSuchFieldError unused5) {
                    }
                    try {
                        iArr[Logger.Stage.WRITING.ordinal()] = 6;
                    } catch (NoSuchFieldError unused6) {
                    }
                    try {
                        iArr[Logger.Stage.PACKING_SPLIT.ordinal()] = 7;
                    } catch (NoSuchFieldError unused7) {
                    }
                    try {
                        iArr[Logger.Stage.DONE.ordinal()] = 8;
                    } catch (NoSuchFieldError unused8) {
                    }
                    $EnumSwitchMapping$0 = iArr;
                }
            }

            public void d(String msg) {
                Intrinsics.checkNotNullParameter(msg, NotificationCompat.CATEGORY_MESSAGE);
            }

            public void e(String msg) {
                Intrinsics.checkNotNullParameter(msg, NotificationCompat.CATEGORY_MESSAGE);
            }

            public void i(String msg) {
                Intrinsics.checkNotNullParameter(msg, NotificationCompat.CATEGORY_MESSAGE);
            }

            public void stage(Logger.Stage stage, int index, int total) {
                EmbeddingPhase embeddingPhase;
                Intrinsics.checkNotNullParameter(stage, "stage");
                Function1<EmbeddingPhase, Unit> function1 = progress;
                switch (WhenMappings.$EnumSwitchMapping$0[stage.ordinal()]) {
                    case 1:
                        embeddingPhase = EmbeddingPhase.READING;
                        break;
                    case 2:
                        embeddingPhase = EmbeddingPhase.SIGNING;
                        break;
                    case 3:
                        embeddingPhase = EmbeddingPhase.REWRITING;
                        break;
                    case 4:
                        embeddingPhase = EmbeddingPhase.INJECTING;
                        break;
                    case 5:
                        embeddingPhase = EmbeddingPhase.EMBEDDING;
                        break;
                    case 6:
                    case 7:
                        embeddingPhase = EmbeddingPhase.WRITING;
                        break;
                    case 8:
                        embeddingPhase = EmbeddingPhase.VERIFYING;
                        break;
                    default:
                        throw new NoWhenBranchMatchedException();
                }
                function1.invoke(embeddingPhase);
            }
        }, PatchSpec.builder().apk(original).modules(modules).outputDir(outputDir).useManager(false).injectDex(true).sigBypassLevel(2).build()).patch();
        Intrinsics.checkNotNullExpressionValue(listPatch, "patch(...)");
        File file = (File) CollectionsKt.single(listPatch);
        progress.invoke(EmbeddingPhase.VERIFYING);
        Intrinsics.checkNotNull(file);
        verify(file, original, modules, expectedPackage);
        return file;
    }

    public final void verify(File file, File original, List<? extends File> modules, String expectedPackage) throws EmbeddingFailure {
        Intrinsics.checkNotNullParameter(file, "file");
        Intrinsics.checkNotNullParameter(original, "original");
        Intrinsics.checkNotNullParameter(modules, "modules");
        Intrinsics.checkNotNullParameter(expectedPackage, "expectedPackage");
        ZipFile zipFile = new ZipFile(file);
        try {
            ZipFile zipFile2 = zipFile;
            ZipEntry entry = zipFile2.getEntry(ApkUtils.ANDROID_MANIFEST_ZIP_ENTRY_NAME);
            if (entry == null) {
                throw new EmbeddingFailure("verification", null, 2, null);
            }
            InputStream inputStream = zipFile2.getInputStream(entry);
            try {
                String str = ManifestParser.parseManifestFile(inputStream).packageName;
                CloseableKt.closeFinally(inputStream, (Throwable) null);
                if (!Intrinsics.areEqual(str, expectedPackage)) {
                    throw new EmbeddingFailure("verification", null, 2, null);
                }
                ZipEntry entry2 = zipFile2.getEntry(CONFIG);
                if (entry2 == null) {
                    throw new EmbeddingFailure("verification", null, 2, null);
                }
                InputStream inputStream2 = zipFile2.getInputStream(entry2);
                Intrinsics.checkNotNullExpressionValue(inputStream2, "getInputStream(...)");
                Reader inputStreamReader = new InputStreamReader(inputStream2, Charsets.UTF_8);
                BufferedReader bufferedReader = inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, 8192);
                try {
                    JSONObject jSONObject = new JSONObject(TextStreamsKt.readText(bufferedReader));
                    CloseableKt.closeFinally(bufferedReader, (Throwable) null);
                    if (jSONObject.optBoolean("useManager") || !jSONObject.optBoolean("injectDex") || jSONObject.optInt("sigBypassLevel") != 2) {
                        throw new EmbeddingFailure("verification", null, 2, null);
                    }
                    ZipEntry entry3 = zipFile2.getEntry(ORIGINAL);
                    if (entry3 == null) {
                        throw new EmbeddingFailure("verification", null, 2, null);
                    }
                    if (entry3.getSize() == original.length()) {
                        LspatchEmbeddingEngine lspatchEmbeddingEngine = INSTANCE;
                        InputStream inputStream3 = zipFile2.getInputStream(entry3);
                        Intrinsics.checkNotNullExpressionValue(inputStream3, "getInputStream(...)");
                        if (Intrinsics.areEqual(lspatchEmbeddingEngine.sha256(inputStream3), lspatchEmbeddingEngine.sha256(new FileInputStream(original)))) {
                            for (File file2 : modules) {
                                ZipFile zipFile3 = new ZipFile(file2);
                                try {
                                    ZipFile zipFile4 = zipFile3;
                                    InputStream inputStream4 = zipFile4.getInputStream(zipFile4.getEntry(ApkUtils.ANDROID_MANIFEST_ZIP_ENTRY_NAME));
                                    try {
                                        String str2 = ManifestParser.parseManifestFile(inputStream4).packageName;
                                        CloseableKt.closeFinally(inputStream4, (Throwable) null);
                                        CloseableKt.closeFinally(zipFile3, (Throwable) null);
                                        ZipEntry entry4 = zipFile2.getEntry(MODULES + str2 + ".apk");
                                        if (entry4 == null) {
                                            throw new EmbeddingFailure("verification", null, 2, null);
                                        }
                                        if (entry4.getSize() == file2.length()) {
                                            LspatchEmbeddingEngine lspatchEmbeddingEngine2 = INSTANCE;
                                            InputStream inputStream5 = zipFile2.getInputStream(entry4);
                                            Intrinsics.checkNotNullExpressionValue(inputStream5, "getInputStream(...)");
                                            if (Intrinsics.areEqual(lspatchEmbeddingEngine2.sha256(inputStream5), lspatchEmbeddingEngine2.sha256(new FileInputStream(file2)))) {
                                            }
                                        }
                                        throw new EmbeddingFailure("verification", null, 2, null);
                                    } catch (Throwable th) {
                                        try {
                                            throw th;
                                        } catch (Throwable th2) {
                                            CloseableKt.closeFinally(inputStream4, th);
                                            throw th2;
                                        }
                                    }
                                } catch (Throwable th3) {
                                    try {
                                        throw th3;
                                    } catch (Throwable th4) {
                                        CloseableKt.closeFinally(zipFile3, th3);
                                        throw th4;
                                    }
                                }
                            }
                            Unit unit = Unit.INSTANCE;
                            CloseableKt.closeFinally(zipFile, (Throwable) null);
                            if (!new ApkVerifier.Builder(file).setMinCheckedPlatformVersion(29).build().verify().isVerified()) {
                                throw new EmbeddingFailure("verification", null, 2, null);
                            }
                            return;
                        }
                    }
                    throw new EmbeddingFailure("verification", null, 2, null);
                } catch (Throwable th5) {
                    try {
                        throw th5;
                    } catch (Throwable th6) {
                        CloseableKt.closeFinally(bufferedReader, th5);
                        throw th6;
                    }
                }
            } catch (Throwable th7) {
                try {
                    throw th7;
                } catch (Throwable th8) {
                    CloseableKt.closeFinally(inputStream, th7);
                    throw th8;
                }
            }
        } catch (Throwable th9) {
            try {
                throw th9;
            } catch (Throwable th10) {
                CloseableKt.closeFinally(zipFile, th9);
                throw th10;
            }
        }
    }

    public final String sha256(InputStream input) {
        Intrinsics.checkNotNullParameter(input, "input");
        InputStream inputStream = input;
        try {
            InputStream inputStream2 = inputStream;
            MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
            byte[] bArr = new byte[1048576];
            while (true) {
                int i = inputStream2.read(bArr);
                if (i >= 0) {
                    messageDigest.update(bArr, 0, i);
                } else {
                    byte[] bArrDigest = messageDigest.digest();
                    Intrinsics.checkNotNullExpressionValue(bArrDigest, "digest(...)");
                    String strJoinToString$default = ArraysKt.joinToString$default(bArrDigest, "", (CharSequence) null, (CharSequence) null, 0, (CharSequence) null, new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.LspatchEmbeddingEngine$$ExternalSyntheticLambda4
                        public final Object invoke(Object obj) {
                            return LspatchEmbeddingEngine.sha256$lambda$36$lambda$35(((Byte) obj).byteValue());
                        }
                    }, 30, (Object) null);
                    CloseableKt.closeFinally(inputStream, (Throwable) null);
                    return strJoinToString$default;
                }
            }
        } catch (Throwable th) {
            try {
                throw th;
            } catch (Throwable th2) {
                CloseableKt.closeFinally(inputStream, th);
                throw th2;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final CharSequence sha256$lambda$36$lambda$35(byte b) {
        String str = String.format("%02x", Arrays.copyOf(new Object[]{Integer.valueOf(b & 255)}, 1));
        Intrinsics.checkNotNullExpressionValue(str, "format(...)");
        return str;
    }
}
