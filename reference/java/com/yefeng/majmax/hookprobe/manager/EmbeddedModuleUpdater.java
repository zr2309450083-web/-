package com.yefeng.majmax.hookprobe.manager;

import androidx.core.app.NotificationCompat;
import com.android.apksig.ApkVerifier;
import com.android.apksig.apk.ApkUtils;
import com.android.tools.build.apkzlib.sign.SigningExtension;
import com.android.tools.build.apkzlib.sign.SigningOptions;
import com.android.tools.build.apkzlib.zip.AlignmentRules;
import com.android.tools.build.apkzlib.zip.CentralDirectoryHeader;
import com.android.tools.build.apkzlib.zip.NestedZip;
import com.android.tools.build.apkzlib.zip.StoredEntry;
import com.android.tools.build.apkzlib.zip.ZFile;
import com.android.tools.build.apkzlib.zip.ZFileOptions;
import com.wind.meditor.utils.NodeValue;
import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.Closeable;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.Reader;
import java.security.KeyStore;
import java.security.KeyStoreException;
import java.security.NoSuchAlgorithmException;
import java.security.UnrecoverableEntryException;
import java.security.cert.Certificate;
import java.security.cert.X509Certificate;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Enumeration;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import java.util.zip.ZipInputStream;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.io.CloseableKt;
import kotlin.io.TextStreamsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.sequences.SequencesKt;
import kotlin.text.Charsets;
import kotlin.text.StringsKt;
import org.json.JSONObject;
import org.lsposed.patch.util.ManifestParser;
import pxb.android.axml.AxmlReader;
import pxb.android.axml.AxmlVisitor;
import pxb.android.axml.NodeVisitor;

/* JADX INFO: compiled from: EmbeddedModuleUpdater.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000F\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\bÁ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J<\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\u000b2\u0006\u0010\r\u001a\u00020\u000b2\u0006\u0010\u000e\u001a\u00020\u000b2\u0006\u0010\u000f\u001a\u00020\u00052\u0014\b\u0002\u0010\u0010\u001a\u000e\u0012\u0004\u0012\u00020\u0012\u0012\u0004\u0012\u00020\u00130\u0011J&\u0010\u0014\u001a\u00020\u00132\u0006\u0010\f\u001a\u00020\u000b2\u0006\u0010\u0015\u001a\u00020\u000b2\u0006\u0010\r\u001a\u00020\u000b2\u0006\u0010\u000f\u001a\u00020\u0005J\u0010\u0010\u0016\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0017\u001a\u00020\u0018J\b\u0010\u0019\u001a\u00020\u001aH\u0002J\u0010\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00020\u0005H\u0002R\u0014\u0010\u0004\u001a\u00020\u00058BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\u0006\u0010\u0007R\u000e\u0010\b\u001a\u00020\tX\u0082T¢\u0006\u0002\n\u0000¨\u0006\u001e"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/EmbeddedModuleUpdater;", "", "<init>", "()V", "ownModule", "", "getOwnModule", "()Ljava/lang/String;", "MAX_ORIGINAL", "", "update", "Ljava/io/File;", "source", "module", "workspace", "expectedPackage", NotificationCompat.CATEGORY_PROGRESS, "Lkotlin/Function1;", "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;", "", "verify", "output", "readModuleVersion", "input", "Ljava/io/InputStream;", "signingKey", "Ljava/security/KeyStore$PrivateKeyEntry;", "signatureEntry", "", "name", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class EmbeddedModuleUpdater {
    public static final int $stable = 0;
    public static final EmbeddedModuleUpdater INSTANCE = new EmbeddedModuleUpdater();
    private static final long MAX_ORIGINAL = 4294967295L;

    private EmbeddedModuleUpdater() {
    }

    private final String getOwnModule() {
        return "assets/lspatch/modules/com.yefeng.majmax.hookprobe.apk";
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ File update$default(EmbeddedModuleUpdater embeddedModuleUpdater, File file, File file2, File file3, String str, Function1 function1, int i, Object obj) {
        if ((i & 16) != 0) {
            function1 = new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.EmbeddedModuleUpdater$$ExternalSyntheticLambda2
                public final Object invoke(Object obj2) {
                    return EmbeddedModuleUpdater.update$lambda$0((EmbeddingPhase) obj2);
                }
            };
        }
        return embeddedModuleUpdater.update(file, file2, file3, str, function1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit update$lambda$0(EmbeddingPhase embeddingPhase) {
        Intrinsics.checkNotNullParameter(embeddingPhase, "it");
        return Unit.INSTANCE;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v39, types: [com.android.tools.build.apkzlib.zip.ZFile] */
    /* JADX WARN: Type inference failed for: r5v9, types: [com.android.tools.build.apkzlib.sign.SigningExtension] */
    /* JADX WARN: Type inference failed for: r7v10 */
    /* JADX WARN: Type inference failed for: r7v11, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r7v12 */
    /* JADX WARN: Type inference failed for: r7v13 */
    /* JADX WARN: Type inference failed for: r7v16 */
    /* JADX WARN: Type inference failed for: r7v17 */
    /* JADX WARN: Type inference failed for: r7v21 */
    /* JADX WARN: Type inference failed for: r7v22 */
    /* JADX WARN: Type inference failed for: r7v25 */
    /* JADX WARN: Type inference failed for: r7v28 */
    /* JADX WARN: Type inference failed for: r7v29 */
    /* JADX WARN: Type inference failed for: r7v32 */
    /* JADX WARN: Type inference failed for: r7v55 */
    /* JADX WARN: Type inference failed for: r7v56 */
    /* JADX WARN: Type inference failed for: r7v57 */
    /* JADX WARN: Type inference failed for: r7v58 */
    /* JADX WARN: Type inference failed for: r7v59 */
    /* JADX WARN: Type inference failed for: r7v9, types: [java.io.File] */
    public final File update(File source, File module, File workspace, String expectedPackage, Function1<? super EmbeddingPhase, Unit> progress) throws Throwable {
        ?? r7;
        Throwable th;
        BufferedReader bufferedReader;
        Throwable th2;
        ZipFile zipFile;
        Throwable th3;
        ZipFile zipFile2;
        Throwable th4;
        Throwable th5;
        Intrinsics.checkNotNullParameter(source, "source");
        Intrinsics.checkNotNullParameter(module, "module");
        Intrinsics.checkNotNullParameter(workspace, "workspace");
        Intrinsics.checkNotNullParameter(expectedPackage, "expectedPackage");
        Intrinsics.checkNotNullParameter(progress, NotificationCompat.CATEGORY_PROGRESS);
        KeyStore.PrivateKeyEntry privateKeyEntrySigningKey = signingKey();
        ApkVerifier.Result resultVerify = new ApkVerifier.Builder(source).setMinCheckedPlatformVersion(29).build().verify();
        if (resultVerify.isVerified() && resultVerify.getSignerCertificates().size() == 1) {
            List<X509Certificate> signerCertificates = resultVerify.getSignerCertificates();
            Intrinsics.checkNotNullExpressionValue(signerCertificates, "getSignerCertificates(...)");
            if (Arrays.equals(((X509Certificate) CollectionsKt.single(signerCertificates)).getEncoded(), privateKeyEntrySigningKey.getCertificate().getEncoded())) {
                ?? file = new File(workspace, "update-origin.apk");
                File file2 = new File(workspace, "updated-module.apk");
                ZipFile zipFile3 = new ZipFile(source);
                try {
                    ZipFile zipFile4 = zipFile3;
                    ZipEntry entry = zipFile4.getEntry(LspatchEmbeddingEngine.CONFIG);
                    try {
                        if (entry == null) {
                            throw new EmbeddingFailure("not_embedded", null, 2, null);
                        }
                        if (zipFile4.getEntry(INSTANCE.getOwnModule()) == null) {
                            throw new EmbeddingFailure("not_embedded", null, 2, null);
                        }
                        InputStream inputStream = zipFile4.getInputStream(entry);
                        Intrinsics.checkNotNullExpressionValue(inputStream, "getInputStream(...)");
                        Reader inputStreamReader = new InputStreamReader(inputStream, Charsets.UTF_8);
                        if (inputStreamReader instanceof BufferedReader) {
                            try {
                                bufferedReader = (BufferedReader) inputStreamReader;
                            } catch (Throwable th6) {
                                th = th6;
                                r7 = zipFile3;
                            }
                        } else {
                            bufferedReader = new BufferedReader(inputStreamReader, 8192);
                        }
                        BufferedReader bufferedReader2 = bufferedReader;
                        try {
                            JSONObject jSONObject = new JSONObject(TextStreamsKt.readText(bufferedReader2));
                            CloseableKt.closeFinally(bufferedReader2, (Throwable) null);
                            if (jSONObject.optBoolean("useManager")) {
                                throw new EmbeddingFailure("not_embedded", null, 2, null);
                            }
                            ZipEntry entry2 = zipFile4.getEntry(LspatchEmbeddingEngine.ORIGINAL);
                            if (entry2 == null) {
                                throw new EmbeddingFailure("original", null, 2, null);
                            }
                            long size = entry2.getSize();
                            if (1 > size || size >= 4294967296L) {
                                throw new EmbeddingFailure("original", null, 2, null);
                            }
                            progress.invoke(EmbeddingPhase.EXTRACTING);
                            InputStream inputStream2 = zipFile4.getInputStream(entry2);
                            try {
                                InputStream inputStream3 = inputStream2;
                                FileOutputStream fileOutputStream = new FileOutputStream((File) file);
                                try {
                                    FileOutputStream fileOutputStream2 = fileOutputStream;
                                    byte[] bArr = new byte[1048576];
                                    long j = 0;
                                    while (true) {
                                        int i = inputStream3.read(bArr);
                                        InputStream inputStream4 = inputStream3;
                                        if (i < 0) {
                                            ZipFile zipFile5 = zipFile3;
                                            try {
                                                if (j != entry2.getSize()) {
                                                    zipFile = zipFile5;
                                                    try {
                                                        throw new EmbeddingFailure("original", null, 2, null);
                                                    } catch (Throwable th7) {
                                                        th = th7;
                                                    }
                                                } else {
                                                    Unit unit = Unit.INSTANCE;
                                                    try {
                                                        CloseableKt.closeFinally(fileOutputStream, (Throwable) null);
                                                        Unit unit2 = Unit.INSTANCE;
                                                        try {
                                                            CloseableKt.closeFinally(inputStream2, (Throwable) null);
                                                            ZFile zFileOpenReadWrite = ZFile.openReadWrite(file2, new ZFileOptions().setAlignmentRule(AlignmentRules.compose(AlignmentRules.constantForSuffix(".so", 4096), AlignmentRules.constantForSuffix(LspatchEmbeddingEngine.ORIGINAL, 4096))));
                                                            try {
                                                                ZFile zFile = zFileOpenReadWrite;
                                                                SigningOptions.Builder v2SigningEnabled = SigningOptions.builder().setMinSdkVersion(28).setV2SigningEnabled(true);
                                                                Certificate[] certificateChain = privateKeyEntrySigningKey.getCertificateChain();
                                                                Intrinsics.checkNotNullExpressionValue(certificateChain, "getCertificateChain(...)");
                                                                Certificate[] certificateArr = certificateChain;
                                                                ArrayList arrayList = new ArrayList(certificateArr.length);
                                                                for (Certificate certificate : certificateArr) {
                                                                    try {
                                                                        Intrinsics.checkNotNull(certificate, "null cannot be cast to non-null type java.security.cert.X509Certificate");
                                                                        arrayList.add((X509Certificate) certificate);
                                                                    } catch (Throwable th8) {
                                                                        th4 = th8;
                                                                        file = zipFile5;
                                                                        try {
                                                                            throw th4;
                                                                        } catch (Throwable th9) {
                                                                            CloseableKt.closeFinally(zFileOpenReadWrite, th4);
                                                                            throw th9;
                                                                        }
                                                                    }
                                                                }
                                                                X509Certificate[] x509CertificateArr = (X509Certificate[]) arrayList.toArray(new X509Certificate[0]);
                                                                new SigningExtension(v2SigningEnabled.setCertificates((X509Certificate[]) Arrays.copyOf(x509CertificateArr, x509CertificateArr.length)).setKey(privateKeyEntrySigningKey.getPrivateKey()).build()).register(zFile);
                                                                NestedZip nestedZipAddNestedZip = zFile.addNestedZip(new NestedZip.NameCallback() { // from class: com.yefeng.majmax.hookprobe.manager.EmbeddedModuleUpdater$$ExternalSyntheticLambda0
                                                                    @Override // com.android.tools.build.apkzlib.zip.NestedZip.NameCallback
                                                                    public final String getName(ZFile zFile2) {
                                                                        return LspatchEmbeddingEngine.ORIGINAL;
                                                                    }
                                                                }, file, false);
                                                                try {
                                                                    NestedZip nestedZip = nestedZipAddNestedZip;
                                                                    progress.invoke(EmbeddingPhase.UPDATING);
                                                                    Enumeration<? extends ZipEntry> enumerationEntries = zipFile4.entries();
                                                                    Intrinsics.checkNotNullExpressionValue(enumerationEntries, "entries(...)");
                                                                    for (ZipEntry zipEntry : SequencesKt.filter(SequencesKt.asSequence(CollectionsKt.iterator(enumerationEntries)), new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.EmbeddedModuleUpdater$$ExternalSyntheticLambda1
                                                                        public final Object invoke(Object obj) {
                                                                            return Boolean.valueOf(EmbeddedModuleUpdater.update$lambda$12$lambda$11$lambda$10$lambda$6((ZipEntry) obj));
                                                                        }
                                                                    })) {
                                                                        try {
                                                                            StoredEntry storedEntry = nestedZip.get(zipEntry.getName());
                                                                            CentralDirectoryHeader centralDirectoryHeader = storedEntry != null ? storedEntry.getCentralDirectoryHeader() : null;
                                                                            if (centralDirectoryHeader != null && centralDirectoryHeader.getCrc32() == zipEntry.getCrc() && centralDirectoryHeader.getUncompressedSize() == zipEntry.getSize()) {
                                                                                Boolean.valueOf(nestedZip.addFileLink(zipEntry.getName(), zipEntry.getName()));
                                                                            } else {
                                                                                InputStream inputStream5 = zipFile4.getInputStream(zipEntry);
                                                                                try {
                                                                                    zFile.add(zipEntry.getName(), inputStream5, zipEntry.getMethod() != 0);
                                                                                    Unit unit3 = Unit.INSTANCE;
                                                                                    CloseableKt.closeFinally(inputStream5, (Throwable) null);
                                                                                    Unit unit4 = Unit.INSTANCE;
                                                                                } catch (Throwable th10) {
                                                                                    try {
                                                                                        throw th10;
                                                                                    } catch (Throwable th11) {
                                                                                        CloseableKt.closeFinally(inputStream5, th10);
                                                                                        throw th11;
                                                                                    }
                                                                                }
                                                                            }
                                                                        } catch (Throwable th12) {
                                                                            th5 = th12;
                                                                            zipFile2 = zipFile5;
                                                                            try {
                                                                                throw th5;
                                                                            } catch (Throwable th13) {
                                                                                try {
                                                                                    CloseableKt.closeFinally(nestedZipAddNestedZip, th5);
                                                                                    throw th13;
                                                                                } catch (Throwable th14) {
                                                                                    th = th14;
                                                                                    th4 = th;
                                                                                    file = zipFile2;
                                                                                    throw th4;
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    FileInputStream fileInputStream = new FileInputStream(module);
                                                                    try {
                                                                        zFile.add(INSTANCE.getOwnModule(), fileInputStream);
                                                                        Unit unit5 = Unit.INSTANCE;
                                                                        CloseableKt.closeFinally(fileInputStream, (Throwable) null);
                                                                        zFile.realign();
                                                                        progress.invoke(EmbeddingPhase.WRITING);
                                                                        Unit unit6 = Unit.INSTANCE;
                                                                        CloseableKt.closeFinally(nestedZipAddNestedZip, (Throwable) null);
                                                                        Unit unit7 = Unit.INSTANCE;
                                                                        CloseableKt.closeFinally(zFileOpenReadWrite, (Throwable) null);
                                                                        Unit unit8 = Unit.INSTANCE;
                                                                        CloseableKt.closeFinally(zipFile5, (Throwable) null);
                                                                        progress.invoke(EmbeddingPhase.VERIFYING);
                                                                        verify(source, file2, module, expectedPackage);
                                                                        return file2;
                                                                    } catch (Throwable th15) {
                                                                        try {
                                                                            throw th15;
                                                                        } catch (Throwable th16) {
                                                                            try {
                                                                                CloseableKt.closeFinally(fileInputStream, th15);
                                                                                throw th16;
                                                                            } catch (Throwable th17) {
                                                                                th = th17;
                                                                                th5 = th;
                                                                                zipFile2 = zipFile5;
                                                                                throw th5;
                                                                            }
                                                                        }
                                                                    }
                                                                } catch (Throwable th18) {
                                                                    th = th18;
                                                                }
                                                            } catch (Throwable th19) {
                                                                th = th19;
                                                                zipFile2 = zipFile5;
                                                            }
                                                        } catch (Throwable th20) {
                                                            th = th20;
                                                            file = zipFile5;
                                                        }
                                                    } catch (Throwable th21) {
                                                        th = th21;
                                                        file = zipFile5;
                                                        th2 = th;
                                                        try {
                                                            throw th2;
                                                        } catch (Throwable th22) {
                                                            CloseableKt.closeFinally(inputStream2, th2);
                                                            throw th22;
                                                        }
                                                    }
                                                }
                                            } catch (Throwable th23) {
                                                th = th23;
                                                zipFile = zipFile5;
                                            }
                                            th3 = th;
                                            file = zipFile;
                                            try {
                                                throw th3;
                                            } catch (Throwable th24) {
                                                try {
                                                    CloseableKt.closeFinally(fileOutputStream, th3);
                                                    throw th24;
                                                } catch (Throwable th25) {
                                                    th = th25;
                                                    th2 = th;
                                                    throw th2;
                                                }
                                            }
                                        }
                                        ZipFile zipFile6 = zipFile3;
                                        j += (long) i;
                                        try {
                                            if (j > entry2.getSize()) {
                                                throw new EmbeddingFailure("original", null, 2, null);
                                            }
                                            fileOutputStream2.write(bArr, 0, i);
                                            inputStream3 = inputStream4;
                                            zipFile3 = zipFile6;
                                        } catch (Throwable th26) {
                                            th3 = th26;
                                            file = zipFile6;
                                        }
                                    }
                                } catch (Throwable th27) {
                                    th = th27;
                                    zipFile = zipFile3;
                                }
                            } catch (Throwable th28) {
                                th = th28;
                                file = zipFile3;
                            }
                        } catch (Throwable th29) {
                            file = zipFile3;
                            try {
                                throw th29;
                            } catch (Throwable th30) {
                                CloseableKt.closeFinally(bufferedReader2, th29);
                                throw th30;
                            }
                        }
                    } catch (Throwable th31) {
                        th = th31;
                    }
                } catch (Throwable th32) {
                    th = th32;
                    file = zipFile3;
                }
                th = th;
                r7 = file;
                try {
                    throw th;
                } catch (Throwable th33) {
                    CloseableKt.closeFinally((Closeable) r7, th);
                    throw th33;
                }
            }
        }
        throw new EmbeddingFailure("update_signature", null, 2, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean update$lambda$12$lambda$11$lambda$10$lambda$6(ZipEntry zipEntry) {
        if (!Intrinsics.areEqual(zipEntry.getName(), LspatchEmbeddingEngine.ORIGINAL)) {
            String name = zipEntry.getName();
            EmbeddedModuleUpdater embeddedModuleUpdater = INSTANCE;
            if (!Intrinsics.areEqual(name, embeddedModuleUpdater.getOwnModule())) {
                String name2 = zipEntry.getName();
                Intrinsics.checkNotNullExpressionValue(name2, "getName(...)");
                if (!embeddedModuleUpdater.signatureEntry(name2)) {
                    return true;
                }
            }
        }
        return false;
    }

    public final void verify(File source, File output, File module, String expectedPackage) throws Throwable {
        String strSha256;
        Intrinsics.checkNotNullParameter(source, "source");
        Intrinsics.checkNotNullParameter(output, "output");
        Intrinsics.checkNotNullParameter(module, "module");
        Intrinsics.checkNotNullParameter(expectedPackage, "expectedPackage");
        ZipFile zipFile = new ZipFile(source);
        try {
            ZipFile zipFile2 = zipFile;
            ZipFile zipFile3 = new ZipFile(output);
            try {
                ZipFile zipFile4 = zipFile3;
                ZipEntry entry = zipFile4.getEntry(ApkUtils.ANDROID_MANIFEST_ZIP_ENTRY_NAME);
                if (entry == null) {
                    throw new EmbeddingFailure("verification", null, 2, null);
                }
                InputStream inputStream = zipFile4.getInputStream(entry);
                try {
                    String str = ManifestParser.parseManifestFile(inputStream).packageName;
                    CloseableKt.closeFinally(inputStream, (Throwable) null);
                    if (!Intrinsics.areEqual(str, expectedPackage)) {
                        throw new EmbeddingFailure("verification", null, 2, null);
                    }
                    Enumeration<? extends ZipEntry> enumerationEntries = zipFile2.entries();
                    Intrinsics.checkNotNullExpressionValue(enumerationEntries, "entries(...)");
                    Set<String> set = SequencesKt.toSet(SequencesKt.filterNot(SequencesKt.map(SequencesKt.asSequence(CollectionsKt.iterator(enumerationEntries)), new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.EmbeddedModuleUpdater$$ExternalSyntheticLambda3
                        public final Object invoke(Object obj) {
                            return ((ZipEntry) obj).getName();
                        }
                    }), new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.EmbeddedModuleUpdater$$ExternalSyntheticLambda4
                        public final Object invoke(Object obj) {
                            return Boolean.valueOf(EmbeddedModuleUpdater.verify$lambda$19$lambda$18$lambda$15((String) obj));
                        }
                    }));
                    Enumeration<? extends ZipEntry> enumerationEntries2 = zipFile4.entries();
                    Intrinsics.checkNotNullExpressionValue(enumerationEntries2, "entries(...)");
                    if (!Intrinsics.areEqual(set, SequencesKt.toSet(SequencesKt.map(SequencesKt.asSequence(CollectionsKt.iterator(enumerationEntries2)), new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.EmbeddedModuleUpdater$$ExternalSyntheticLambda5
                        public final Object invoke(Object obj) {
                            return ((ZipEntry) obj).getName();
                        }
                    })))) {
                        throw new EmbeddingFailure("verification", null, 2, null);
                    }
                    for (String str2 : set) {
                        ZipEntry entry2 = zipFile4.getEntry(str2);
                        if (Intrinsics.areEqual(str2, INSTANCE.getOwnModule())) {
                            strSha256 = LspatchEmbeddingEngine.INSTANCE.sha256(new FileInputStream(module));
                        } else {
                            LspatchEmbeddingEngine lspatchEmbeddingEngine = LspatchEmbeddingEngine.INSTANCE;
                            InputStream inputStream2 = zipFile2.getInputStream(zipFile2.getEntry(str2));
                            Intrinsics.checkNotNullExpressionValue(inputStream2, "getInputStream(...)");
                            strSha256 = lspatchEmbeddingEngine.sha256(inputStream2);
                        }
                        LspatchEmbeddingEngine lspatchEmbeddingEngine2 = LspatchEmbeddingEngine.INSTANCE;
                        InputStream inputStream3 = zipFile4.getInputStream(entry2);
                        Intrinsics.checkNotNullExpressionValue(inputStream3, "getInputStream(...)");
                        if (!Intrinsics.areEqual(lspatchEmbeddingEngine2.sha256(inputStream3), strSha256)) {
                            throw new EmbeddingFailure("verification", null, 2, null);
                        }
                    }
                    Unit unit = Unit.INSTANCE;
                    CloseableKt.closeFinally(zipFile3, (Throwable) null);
                    Unit unit2 = Unit.INSTANCE;
                    CloseableKt.closeFinally(zipFile, (Throwable) null);
                    ApkVerifier.Result resultVerify = new ApkVerifier.Builder(output).setMinCheckedPlatformVersion(29).build().verify();
                    if (resultVerify.isVerified() && resultVerify.getSignerCertificates().size() == 1) {
                        List<X509Certificate> signerCertificates = resultVerify.getSignerCertificates();
                        Intrinsics.checkNotNullExpressionValue(signerCertificates, "getSignerCertificates(...)");
                        if (Arrays.equals(((X509Certificate) CollectionsKt.single(signerCertificates)).getEncoded(), signingKey().getCertificate().getEncoded())) {
                            return;
                        }
                    }
                    throw new EmbeddingFailure("verification", null, 2, null);
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(inputStream, th);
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
        } catch (Throwable th5) {
            throw th5;
        }
        try {
            throw th5;
        } catch (Throwable th6) {
            CloseableKt.closeFinally(zipFile, th5);
            throw th6;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean verify$lambda$19$lambda$18$lambda$15(String str) {
        EmbeddedModuleUpdater embeddedModuleUpdater = INSTANCE;
        Intrinsics.checkNotNull(str);
        return embeddedModuleUpdater.signatureEntry(str);
    }

    public final String readModuleVersion(InputStream input) {
        ZipEntry nextEntry;
        Intrinsics.checkNotNullParameter(input, "input");
        ZipInputStream zipInputStream = new ZipInputStream(input);
        try {
            ZipInputStream zipInputStream2 = zipInputStream;
            do {
                nextEntry = zipInputStream2.getNextEntry();
                if (nextEntry == null) {
                    CloseableKt.closeFinally(zipInputStream, (Throwable) null);
                    return null;
                }
            } while (!Intrinsics.areEqual(nextEntry.getName(), ApkUtils.ANDROID_MANIFEST_ZIP_ENTRY_NAME));
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            byte[] bArr = new byte[8192];
            while (true) {
                int i = zipInputStream2.read(bArr);
                if (i >= 0) {
                    if (byteArrayOutputStream.size() + i > 1048576) {
                        CloseableKt.closeFinally(zipInputStream, (Throwable) null);
                        return null;
                    }
                    byteArrayOutputStream.write(bArr, 0, i);
                } else {
                    byte[] byteArray = byteArrayOutputStream.toByteArray();
                    final Ref.ObjectRef objectRef = new Ref.ObjectRef();
                    new AxmlReader(byteArray).accept(new AxmlVisitor() { // from class: com.yefeng.majmax.hookprobe.manager.EmbeddedModuleUpdater$readModuleVersion$1$1
                        public NodeVisitor child(String ns, String name) {
                            if (!Intrinsics.areEqual(name, NodeValue.Manifest.TAG_NAME)) {
                                return null;
                            }
                            final Ref.ObjectRef<String> objectRef2 = objectRef;
                            return new NodeVisitor() { // from class: com.yefeng.majmax.hookprobe.manager.EmbeddedModuleUpdater$readModuleVersion$1$1$child$1
                                public void attr(String ns2, String name2, int resourceId, int type, Object value) {
                                    if (Intrinsics.areEqual(name2, NodeValue.Manifest.VERSION_NAME) || resourceId == 16843292) {
                                        objectRef2.element = value instanceof String ? (String) value : null;
                                    }
                                }
                            };
                        }
                    });
                    String str = (String) objectRef.element;
                    CloseableKt.closeFinally(zipInputStream, (Throwable) null);
                    return str;
                }
            }
        } catch (Throwable th) {
            try {
                throw th;
            } catch (Throwable th2) {
                CloseableKt.closeFinally(zipInputStream, th);
                throw th2;
            }
        }
    }

    private final KeyStore.PrivateKeyEntry signingKey() throws NoSuchAlgorithmException, KeyStoreException, UnrecoverableEntryException {
        KeyStore keyStore = KeyStore.getInstance("PKCS12");
        ClassLoader classLoader = EmbeddedModuleUpdater.class.getClassLoader();
        InputStream resourceAsStream = classLoader != null ? classLoader.getResourceAsStream("assets/lspatch-signing.p12") : null;
        if (resourceAsStream != null) {
            InputStream inputStream = resourceAsStream;
            try {
                char[] charArray = "123456".toCharArray();
                Intrinsics.checkNotNullExpressionValue(charArray, "toCharArray(...)");
                keyStore.load(inputStream, charArray);
                Unit unit = Unit.INSTANCE;
                CloseableKt.closeFinally(inputStream, (Throwable) null);
                char[] charArray2 = "123456".toCharArray();
                Intrinsics.checkNotNullExpressionValue(charArray2, "toCharArray(...)");
                KeyStore.Entry entry = keyStore.getEntry("key0", new KeyStore.PasswordProtection(charArray2));
                Intrinsics.checkNotNull(entry, "null cannot be cast to non-null type java.security.KeyStore.PrivateKeyEntry");
                return (KeyStore.PrivateKeyEntry) entry;
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(inputStream, th);
                    throw th2;
                }
            }
        }
        throw new IllegalStateException("Required value was null.".toString());
    }

    private final boolean signatureEntry(String name) {
        if (!StringsKt.startsWith$default(name, "META-INF/", false, 2, (Object) null)) {
            return false;
        }
        String strRemovePrefix = StringsKt.removePrefix(name, "META-INF/");
        Locale locale = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(locale, "ROOT");
        String upperCase = strRemovePrefix.toUpperCase(locale);
        Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
        if (StringsKt.contains$default(upperCase, ZFile.SEPARATOR, false, 2, (Object) null)) {
            return false;
        }
        if (!Intrinsics.areEqual(upperCase, "MANIFEST.MF")) {
            List listListOf = CollectionsKt.listOf(new String[]{".SF", ".RSA", ".DSA", ".EC"});
            if ((listListOf instanceof Collection) && listListOf.isEmpty()) {
                return false;
            }
            Iterator it = listListOf.iterator();
            while (it.hasNext()) {
                if (StringsKt.endsWith$default(upperCase, (String) it.next(), false, 2, (Object) null)) {
                }
            }
            return false;
        }
        return true;
    }
}
