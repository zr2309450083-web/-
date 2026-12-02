package com.yefeng.majmax.hookprobe.manager;

import com.yefeng.majmax.hookprobe.GameClients;
import kotlin.Metadata;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MajsoulLauncher.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\b\f\n\u0002\u0018\u0002\n\u0000\b\u0080\u0081\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B)\b\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003¢\u0006\u0004\b\u0007\u0010\bJ\u000e\u0010\u000e\u001a\u00020\u00032\u0006\u0010\u000f\u001a\u00020\u0010R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u000e\u0010\u0004\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000j\u0002\b\u000bj\u0002\b\fj\u0002\b\r¨\u0006\u0011"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;", "", "packageName", "", "zh", "en", "ja", "<init>", "(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getPackageName", "()Ljava/lang/String;", "CHINA", "GLOBAL", "JAPAN", "label", "language", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public enum MajsoulClient {
    CHINA(GameClients.CHINA, "国服", "China", "中国版"),
    GLOBAL(GameClients.GLOBAL, "国际服", "Global", "グローバル版"),
    JAPAN(GameClients.JAPAN, "日服", "Japan", "日本版");

    private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());
    private final String en;
    private final String ja;
    private final String packageName;
    private final String zh;

    public static EnumEntries<MajsoulClient> getEntries() {
        return $ENTRIES;
    }

    MajsoulClient(String str, String str2, String str3, String str4) {
        this.packageName = str;
        this.zh = str2;
        this.en = str3;
        this.ja = str4;
    }

    public final String getPackageName() {
        return this.packageName;
    }

    public final String label(ManagerLanguage language) {
        Intrinsics.checkNotNullParameter(language, "language");
        return ManagerLanguageKt.tr(language, this.zh, this.en, this.ja);
    }
}
