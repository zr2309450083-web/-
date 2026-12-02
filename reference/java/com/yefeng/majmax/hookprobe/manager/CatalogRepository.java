package com.yefeng.majmax.hookprobe.manager;

import android.util.AtomicFile;
import com.wind.meditor.utils.NodeValue;
import com.yefeng.majmax.hookprobe.catalog.UnlockCatalogData;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Charsets;
import org.json.JSONObject;

/* JADX INFO: compiled from: UnlockCatalogStore.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0000\b\u0001\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007¢\u0006\u0004\b\b\u0010\tJ\u0006\u0010\r\u001a\u00020\u0005J \u0010\u000e\u001a\u00020\u000f2\u0018\u0010\u0010\u001a\u0014\u0012\u0004\u0012\u00020\u0012\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00120\u0011R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\f\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u0013"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;", "", "root", "Ljava/io/File;", "bundled", "Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;", "moduleVersion", "", "<init>", "(Ljava/io/File;Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;I)V", "cache", "Landroid/util/AtomicFile;", "loaded", "current", "update", "", "fetch", "Lkotlin/Function2;", "", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class CatalogRepository {
    public static final int $stable = 8;
    private final UnlockCatalogData.Snapshot bundled;
    private final AtomicFile cache;
    private UnlockCatalogData.Snapshot loaded;
    private final int moduleVersion;
    private final File root;

    public CatalogRepository(File file, UnlockCatalogData.Snapshot snapshot, int i) {
        Intrinsics.checkNotNullParameter(file, "root");
        Intrinsics.checkNotNullParameter(snapshot, "bundled");
        this.root = file;
        this.bundled = snapshot;
        this.moduleVersion = i;
        this.cache = new AtomicFile(new File(file, "unlock-catalog.json"));
    }

    /* JADX WARN: Code duplicated, block: B:32:0x0083 A[Catch: all -> 0x0089, TryCatch #2 {, blocks: (B:3:0x0001, B:19:0x0055, B:22:0x005c, B:24:0x0060, B:26:0x006a, B:28:0x0074, B:33:0x0085, B:32:0x0083, B:18:0x004b, B:8:0x0008, B:10:0x0029, B:15:0x0046, B:16:0x0049), top: B:43:0x0001, inners: #3 }] */
    public final synchronized UnlockCatalogData.Snapshot current() {
        Object objM3584constructorimpl;
        UnlockCatalogData.Snapshot snapshot = this.loaded;
        if (snapshot != null) {
            return snapshot;
        }
        UnlockCatalogData.Snapshot snapshot2 = null;
        try {
            Result.Companion companion = Result.INSTANCE;
            CatalogRepository catalogRepository = this;
            FileInputStream fileInputStreamOpenRead = this.cache.openRead();
            try {
                JSONObject jSONObject = new JSONObject(UnlockCatalogData.utf8(UnlockCatalogData.readBounded(fileInputStreamOpenRead, 1048576)));
                CloseableKt.closeFinally(fileInputStreamOpenRead, (Throwable) null);
                objM3584constructorimpl = Result.m3584constructorimpl(UnlockCatalogData.parse(jSONObject.getString(NodeValue.Manifest.TAG_NAME), jSONObject.getString("payload"), this.moduleVersion));
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(fileInputStreamOpenRead, th);
                    throw th2;
                }
            }
        } catch (Throwable th3) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th3));
        }
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = null;
        }
        UnlockCatalogData.Snapshot snapshot3 = (UnlockCatalogData.Snapshot) objM3584constructorimpl;
        if (snapshot3 == null) {
            snapshot2 = this.bundled;
        } else {
            if (snapshot3.version > this.bundled.version || (snapshot3.version == this.bundled.version && Intrinsics.areEqual(snapshot3.sha256, this.bundled.sha256))) {
                snapshot2 = snapshot3;
            }
            if (snapshot2 == null) {
                snapshot2 = this.bundled;
            }
        }
        this.loaded = snapshot2;
        return snapshot2;
    }

    public final boolean update(Function2<? super String, ? super Integer, String> fetch) throws Exception {
        Intrinsics.checkNotNullParameter(fetch, "fetch");
        String str = (String) fetch.invoke("manifest.json", 16384);
        JSONObject jSONObjectManifest = UnlockCatalogData.manifest(str, this.moduleVersion);
        UnlockCatalogData.Snapshot snapshotCurrent = current();
        if (jSONObjectManifest.getLong("version") < snapshotCurrent.version) {
            return false;
        }
        if (jSONObjectManifest.getLong("version") == snapshotCurrent.version) {
            if (Intrinsics.areEqual(jSONObjectManifest.getString("sha256"), snapshotCurrent.sha256)) {
                return false;
            }
            throw new IllegalArgumentException("仓库清单内容已修改但版本未提高，请等待维护者修正".toString());
        }
        UnlockCatalogData.Snapshot snapshot = UnlockCatalogData.parse(str, (String) fetch.invoke(jSONObjectManifest.getString("dataFile") + "?version=" + jSONObjectManifest.getLong("version"), 524288), this.moduleVersion);
        synchronized (this) {
            if (snapshot.version <= current().version) {
                return false;
            }
            if (!this.root.isDirectory() && !this.root.mkdirs()) {
                throw new IllegalStateException("无法创建清单缓存目录".toString());
            }
            FileOutputStream fileOutputStreamStartWrite = this.cache.startWrite();
            try {
                String strEnvelope = snapshot.envelope();
                Intrinsics.checkNotNullExpressionValue(strEnvelope, "envelope(...)");
                byte[] bytes = strEnvelope.getBytes(Charsets.UTF_8);
                Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                fileOutputStreamStartWrite.write(bytes);
                this.cache.finishWrite(fileOutputStreamStartWrite);
                this.loaded = snapshot;
                Unit unit = Unit.INSTANCE;
                return true;
            } catch (Throwable th) {
                this.cache.failWrite(fileOutputStreamStartWrite);
                throw th;
            }
        }
    }
}
