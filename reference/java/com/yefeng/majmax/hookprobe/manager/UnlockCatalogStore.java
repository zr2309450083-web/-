package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import com.yefeng.majmax.hookprobe.BuildConfig;
import com.yefeng.majmax.hookprobe.catalog.UnlockCatalogData;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import kotlin.Metadata;
import kotlin.io.CloseableKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Regex;

/* JADX INFO: compiled from: UnlockCatalogStore.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\bÁ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\bJ\u000e\u0010\t\u001a\u00020\n2\u0006\u0010\u0007\u001a\u00020\bJ\u0006\u0010\u000b\u001a\u00020\fR\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\r"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;", "", "<init>", "()V", "repository", "Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;", "repo", "context", "Landroid/content/Context;", "bundled", "Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;", "baseUrl", "", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class UnlockCatalogStore {
    private static volatile CatalogRepository repository;
    public static final UnlockCatalogStore INSTANCE = new UnlockCatalogStore();
    public static final int $stable = 8;

    private UnlockCatalogStore() {
    }

    public final CatalogRepository repo(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        CatalogRepository catalogRepository = repository;
        if (catalogRepository == null) {
            synchronized (this) {
                catalogRepository = repository;
                if (catalogRepository == null) {
                    catalogRepository = new CatalogRepository(new File(context.getFilesDir(), "unlock-catalog"), INSTANCE.bundled(context), 79);
                    repository = catalogRepository;
                }
            }
        }
        return catalogRepository;
    }

    private static final String bundled$text(Context context, String str, int i) throws IOException {
        InputStream inputStreamOpen = context.getAssets().open("unlock-catalog/" + str);
        try {
            String strUtf8 = UnlockCatalogData.utf8(UnlockCatalogData.readBounded(inputStreamOpen, i));
            CloseableKt.closeFinally(inputStreamOpen, (Throwable) null);
            return strUtf8;
        } catch (Throwable th) {
            try {
                throw th;
            } catch (Throwable th2) {
                CloseableKt.closeFinally(inputStreamOpen, th);
                throw th2;
            }
        }
    }

    public final UnlockCatalogData.Snapshot bundled(Context context) throws Exception {
        Intrinsics.checkNotNullParameter(context, "context");
        UnlockCatalogData.Snapshot snapshot = UnlockCatalogData.parse(bundled$text(context, "manifest.json", 16384), bundled$text(context, "unlock-data.json", 524288), 79);
        Intrinsics.checkNotNullExpressionValue(snapshot, "parse(...)");
        return snapshot;
    }

    public final String baseUrl() {
        if (!new Regex("[A-Za-z0-9_.-]+").matches(BuildConfig.UPDATE_OWNER) || !new Regex("[A-Za-z0-9_.-]+").matches(BuildConfig.UPDATE_REPO)) {
            throw new IllegalArgumentException("仓库配置无效".toString());
        }
        return "https://raw.githubusercontent.com/YeFeng233/lsp-majsoul-unlock/main/catalog/";
    }
}
