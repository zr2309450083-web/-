package com.yefeng.majmax.hookprobe.manager;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.TuplesKt;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: GitHubConnection.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0001\u0018\u00002\u00020\u0001:\u0001\u0017B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u001e\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\t2\u0006\u0010\u0011\u001a\u00020\t2\u0006\u0010\u0012\u001a\u00020\tJ\u0018\u0010\u0013\u001a\u0004\u0018\u00010\t2\u0006\u0010\u0014\u001a\u00020\t2\u0006\u0010\u0015\u001a\u00020\u0016R\u0014\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R'\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\u00060\b8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\f\u0010\r\u001a\u0004\b\n\u0010\u000b¨\u0006\u0018"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;", "", "<init>", "()V", "copies", "", "Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable$Copy;", "aliases", "", "", "getAliases", "()Ljava/util/Map;", "aliases$delegate", "Lkotlin/Lazy;", "put", "", "zh", "en", "ja", "translate", "raw", "language", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "Copy", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class SettingsCopyTable {
    public static final int $stable = 8;
    private final List<Copy> copies = new ArrayList();

    /* JADX INFO: renamed from: aliases$delegate, reason: from kotlin metadata */
    private final Lazy aliases = LazyKt.lazy(new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.SettingsCopyTable$$ExternalSyntheticLambda0
        public final Object invoke() {
            return SettingsCopyTable.aliases_delegate$lambda$2(this.f$0);
        }
    });

    /* JADX INFO: compiled from: GitHubConnection.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003¢\u0006\u0004\b\u0006\u0010\u0007J\u000e\u0010\f\u001a\u00020\u00032\u0006\u0010\r\u001a\u00020\u000eJ\t\u0010\u000f\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0011\u001a\u00020\u0003HÆ\u0003J'\u0010\u0012\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0013\u001a\u00020\u00142\b\u0010\u0015\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0016\u001a\u00020\u0017HÖ\u0001J\t\u0010\u0018\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\t¨\u0006\u0019"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable$Copy;", "", "zh", "", "en", "ja", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getZh", "()Ljava/lang/String;", "getEn", "getJa", "render", "language", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    private static final /* data */ class Copy {
        private final String en;
        private final String ja;
        private final String zh;

        public static /* synthetic */ Copy copy$default(Copy copy, String str, String str2, String str3, int i, Object obj) {
            if ((i & 1) != 0) {
                str = copy.zh;
            }
            if ((i & 2) != 0) {
                str2 = copy.en;
            }
            if ((i & 4) != 0) {
                str3 = copy.ja;
            }
            return copy.copy(str, str2, str3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getZh() {
            return this.zh;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getEn() {
            return this.en;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getJa() {
            return this.ja;
        }

        public final Copy copy(String zh, String en, String ja) {
            Intrinsics.checkNotNullParameter(zh, "zh");
            Intrinsics.checkNotNullParameter(en, "en");
            Intrinsics.checkNotNullParameter(ja, "ja");
            return new Copy(zh, en, ja);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Copy)) {
                return false;
            }
            Copy copy = (Copy) other;
            return Intrinsics.areEqual(this.zh, copy.zh) && Intrinsics.areEqual(this.en, copy.en) && Intrinsics.areEqual(this.ja, copy.ja);
        }

        public int hashCode() {
            return (((this.zh.hashCode() * 31) + this.en.hashCode()) * 31) + this.ja.hashCode();
        }

        public String toString() {
            return "Copy(zh=" + this.zh + ", en=" + this.en + ", ja=" + this.ja + ")";
        }

        public Copy(String str, String str2, String str3) {
            Intrinsics.checkNotNullParameter(str, "zh");
            Intrinsics.checkNotNullParameter(str2, "en");
            Intrinsics.checkNotNullParameter(str3, "ja");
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

        public final String render(ManagerLanguage language) {
            Intrinsics.checkNotNullParameter(language, "language");
            return ManagerLanguageKt.tr(language, this.zh, this.en, this.ja);
        }
    }

    private final Map<String, Copy> getAliases() {
        return (Map) this.aliases.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Map aliases_delegate$lambda$2(SettingsCopyTable settingsCopyTable) {
        List<Copy> list = settingsCopyTable.copies;
        ArrayList arrayList = new ArrayList();
        for (Copy copy : list) {
            Iterable entries = ManagerLanguage.getEntries();
            ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(entries, 10));
            Iterator it = entries.iterator();
            while (it.hasNext()) {
                arrayList2.add(TuplesKt.to(copy.render((ManagerLanguage) it.next()), copy));
            }
            CollectionsKt.addAll(arrayList, arrayList2);
        }
        return MapsKt.toMap(arrayList);
    }

    public final void put(String zh, String en, String ja) {
        Intrinsics.checkNotNullParameter(zh, "zh");
        Intrinsics.checkNotNullParameter(en, "en");
        Intrinsics.checkNotNullParameter(ja, "ja");
        this.copies.add(new Copy(zh, en, ja));
    }

    public final String translate(String raw, ManagerLanguage language) {
        Intrinsics.checkNotNullParameter(raw, "raw");
        Intrinsics.checkNotNullParameter(language, "language");
        Copy copy = getAliases().get(raw);
        if (copy != null) {
            return copy.render(language);
        }
        return null;
    }
}
