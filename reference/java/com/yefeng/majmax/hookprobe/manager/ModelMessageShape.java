package com.yefeng.majmax.hookprobe.manager;

import kotlin.Metadata;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;

/* JADX INFO: compiled from: AiScreen.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u000b\b\u0082\u0081\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B!\b\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003¢\u0006\u0004\b\u0006\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\tj\u0002\b\fj\u0002\b\r¨\u0006\u000e"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/ModelMessageShape;", "", "zh", "", "en", "ja", "<init>", "(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getZh", "()Ljava/lang/String;", "getEn", "getJa", "IMPORTING", "IMPORT_FAILED", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
enum ModelMessageShape {
    IMPORTING("正在复制并检查模型…", "Copying and checking the model…", "モデルをコピーして確認中…"),
    IMPORT_FAILED("模型导入失败，继续使用内置模型。", "Model import failed; the built-in model stays in use.", "モデルの取り込みに失敗しました。内蔵モデルのまま続行します。");

    private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());
    private final String en;
    private final String ja;
    private final String zh;

    public static EnumEntries<ModelMessageShape> getEntries() {
        return $ENTRIES;
    }

    ModelMessageShape(String str, String str2, String str3) {
        this.zh = str;
        this.en = str2;
        this.ja = str3;
    }

    public final String getEn() {
        return this.en;
    }

    public final String getJa() {
        return this.ja;
    }

    public final String getZh() {
        return this.zh;
    }
}
