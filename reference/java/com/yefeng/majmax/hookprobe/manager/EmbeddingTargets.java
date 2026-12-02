package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import com.yefeng.majmax.hookprobe.GameClients;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ModuleEmbedding.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\bÁ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\t\u001a\u00020\u00062\u0006\u0010\n\u001a\u00020\u000bJ\u0016\u0010\f\u001a\u00020\r2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000e\u001a\u00020\u0006R\u0017\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\b¨\u0006\u000f"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTargets;", "", "<init>", "()V", "all", "", "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;", "getAll", "()Ljava/util/List;", "selected", "context", "Landroid/content/Context;", "select", "", "target", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class EmbeddingTargets {
    public static final EmbeddingTargets INSTANCE = new EmbeddingTargets();
    private static final List<EmbeddingTarget> all = CollectionsKt.listOf(new EmbeddingTarget[]{new EmbeddingTarget(GameClients.CHINA, "雀魂（国服）", "Mahjong Soul (CN)", "雀魂（中国版）"), new EmbeddingTarget(GameClients.GLOBAL, "雀魂（国际服）", "Mahjong Soul (Global)", "雀魂（グローバル版）"), new EmbeddingTarget(GameClients.JAPAN, "雀魂（日服）", "Mahjong Soul (JP)", "雀魂（日本版）")});
    public static final int $stable = 8;

    private EmbeddingTargets() {
    }

    public final List<EmbeddingTarget> getAll() {
        return all;
    }

    public final EmbeddingTarget selected(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        Object obj = null;
        String string = context.getSharedPreferences("module-embedding", 0).getString("target", null);
        for (Object obj2 : all) {
            if (Intrinsics.areEqual(((EmbeddingTarget) obj2).getPackageName(), string)) {
                obj = obj2;
                break;
            }
        }
        EmbeddingTarget embeddingTarget = (EmbeddingTarget) obj;
        return embeddingTarget == null ? (EmbeddingTarget) CollectionsKt.first(all) : embeddingTarget;
    }

    public final void select(Context context, EmbeddingTarget target) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(target, "target");
        if (!all.contains(target)) {
            throw new IllegalArgumentException("Failed requirement.".toString());
        }
        context.getSharedPreferences("module-embedding", 0).edit().putString("target", target.getPackageName()).apply();
    }
}
