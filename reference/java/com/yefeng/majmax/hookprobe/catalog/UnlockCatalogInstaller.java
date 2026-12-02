package com.yefeng.majmax.hookprobe.catalog;

import android.util.AtomicFile;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.nio.charset.StandardCharsets;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex (local path removed) */
public final class UnlockCatalogInstaller {
    /* JADX WARN: Code duplicated, block: B:14:0x0047  */
    /* JADX WARN: Code duplicated, block: B:68:0x0056 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    public static boolean install(File file, UnlockCatalogData.Snapshot snapshot) throws Exception {
        String string;
        long j;
        Throwable th;
        File file2 = new File(file, "max_data.yaml");
        AtomicFile atomicFile = new AtomicFile(new File(file, ".unlock-catalog.json"));
        String strSha256 = "";
        long j2 = 0;
        try {
            FileInputStream fileInputStreamOpenRead = atomicFile.openRead();
            try {
                JSONObject jSONObject = new JSONObject(UnlockCatalogData.utf8(UnlockCatalogData.readBounded(fileInputStreamOpenRead, 2048)));
                j = jSONObject.getLong("version");
                try {
                    string = jSONObject.getString("sha256");
                    if (j <= 0) {
                        string = "";
                    } else {
                        try {
                            if (string.matches("[a-f0-9]{64}")) {
                                j2 = j;
                            } else {
                                string = "";
                            }
                        } catch (Throwable th2) {
                            th = th2;
                            try {
                                if (fileInputStreamOpenRead != null) {
                                    try {
                                        fileInputStreamOpenRead.close();
                                    } catch (Throwable th3) {
                                        th.addSuppressed(th3);
                                    }
                                }
                                throw th;
                            } catch (Exception unused) {
                                j2 = j;
                            }
                        }
                    }
                    if (fileInputStreamOpenRead != null) {
                        try {
                            fileInputStreamOpenRead.close();
                        } catch (Exception unused2) {
                        }
                    }
                } catch (Throwable th4) {
                    th = th4;
                    string = "";
                    if (fileInputStreamOpenRead != null) {
                        fileInputStreamOpenRead.close();
                    }
                    throw th;
                }
            } catch (Throwable th5) {
                j = 0;
                th = th5;
            }
        } catch (Exception unused3) {
            string = "";
        }
        if (file2.isFile()) {
            try {
                FileInputStream fileInputStream = new FileInputStream(file2);
                try {
                    strSha256 = UnlockCatalogData.sha256(UnlockCatalogData.readBounded(fileInputStream, 524288));
                    fileInputStream.close();
                } catch (Throwable th6) {
                    try {
                        fileInputStream.close();
                    } catch (Throwable th7) {
                        th6.addSuppressed(th7);
                    }
                    throw th6;
                }
            } catch (Exception unused4) {
            }
        }
        if (j2 > snapshot.version && string.equals(strSha256)) {
            return false;
        }
        if (j2 == snapshot.version && snapshot.yamlSha256.equals(strSha256) && string.equals(strSha256)) {
            return false;
        }
        write(new AtomicFile(file2), snapshot.yaml);
        write(atomicFile, new JSONObject().put("version", snapshot.version).put("sha256", snapshot.yamlSha256).toString());
        return true;
    }

    private static void write(AtomicFile atomicFile, String str) throws Exception {
        FileOutputStream fileOutputStreamStartWrite = atomicFile.startWrite();
        try {
            fileOutputStreamStartWrite.write(str.getBytes(StandardCharsets.UTF_8));
            atomicFile.finishWrite(fileOutputStreamStartWrite);
        } catch (Throwable th) {
            atomicFile.failWrite(fileOutputStreamStartWrite);
            throw th;
        }
    }
}
