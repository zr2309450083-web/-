package com.yefeng.majmax.hookprobe.manager;

import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.collections.CollectionsKt;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: ManagerLanguage.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\b\f\n\u0002\u0018\u0002\n\u0002\b\u0004\b\u0080\u0081\u0002\u0018\u0000 \u00132\b\u0012\u0004\u0012\u00020\u00000\u0001:\u0001\u0013B\u0019\b\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003¢\u0006\u0004\b\u0005\u0010\u0006J\b\u0010\u000f\u001a\u0004\u0018\u00010\u0010J\u000e\u0010\u0011\u001a\u00020\u00102\u0006\u0010\u0012\u001a\u00020\u0010R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\bj\u0002\b\nj\u0002\b\u000bj\u0002\b\fj\u0002\b\rj\u0002\b\u000e¨\u0006\u0014"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;", "", "tag", "", "label", "<init>", "(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V", "getTag", "()Ljava/lang/String;", "getLabel", "SYSTEM", "SIMPLIFIED", "TRADITIONAL", "ENGLISH", "JAPANESE", "explicitOrNull", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "effective", "system", "Companion", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public enum ManagerLanguageChoice {
    SYSTEM("system", "跟随系统"),
    SIMPLIFIED("zh-Hans", "简体中文"),
    TRADITIONAL("zh-Hant", "繁體中文"),
    ENGLISH("en", "English"),
    JAPANESE("ja", "日本語");

    private final String label;
    private final String tag;
    private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);

    /* JADX INFO: compiled from: ManagerLanguage.kt */
    @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[ManagerLanguageChoice.values().length];
            try {
                iArr[ManagerLanguageChoice.SYSTEM.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[ManagerLanguageChoice.SIMPLIFIED.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[ManagerLanguageChoice.TRADITIONAL.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[ManagerLanguageChoice.ENGLISH.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                iArr[ManagerLanguageChoice.JAPANESE.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    public static EnumEntries<ManagerLanguageChoice> getEntries() {
        return $ENTRIES;
    }

    ManagerLanguageChoice(String str, String str2) {
        this.tag = str;
        this.label = str2;
    }

    public final String getLabel() {
        return this.label;
    }

    public final String getTag() {
        return this.tag;
    }

    public final ManagerLanguage explicitOrNull() {
        int i = WhenMappings.$EnumSwitchMapping$0[ordinal()];
        if (i == 1) {
            return null;
        }
        if (i == 2) {
            return ManagerLanguage.SIMPLIFIED;
        }
        if (i == 3) {
            return ManagerLanguage.TRADITIONAL;
        }
        if (i == 4) {
            return ManagerLanguage.ENGLISH;
        }
        if (i != 5) {
            throw new NoWhenBranchMatchedException();
        }
        return ManagerLanguage.JAPANESE;
    }

    public final ManagerLanguage effective(ManagerLanguage system) {
        Intrinsics.checkNotNullParameter(system, "system");
        ManagerLanguage managerLanguageExplicitOrNull = explicitOrNull();
        return managerLanguageExplicitOrNull == null ? system : managerLanguageExplicitOrNull;
    }

    /* JADX INFO: compiled from: ManagerLanguage.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007J\u0010\u0010\b\u001a\u00020\u00052\u0006\u0010\t\u001a\u00020\u0007H\u0002J\u0010\u0010\n\u001a\u00020\u000b2\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007J\u0010\u0010\f\u001a\u00020\u00052\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007J\u000e\u0010\r\u001a\u00020\u00052\u0006\u0010\u000e\u001a\u00020\u000f¨\u0006\u0010"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice$Companion;", "", "<init>", "()V", "fromTag", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;", "raw", "", "zhChoiceOf", "value", "isTraditionalTag", "", "fromStored", "of", "language", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final class Companion {

        /* JADX INFO: compiled from: ManagerLanguage.kt */
        @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
        public /* synthetic */ class WhenMappings {
            public static final /* synthetic */ int[] $EnumSwitchMapping$0;

            static {
                int[] iArr = new int[ManagerLanguage.values().length];
                try {
                    iArr[ManagerLanguage.SIMPLIFIED.ordinal()] = 1;
                } catch (NoSuchFieldError unused) {
                }
                try {
                    iArr[ManagerLanguage.TRADITIONAL.ordinal()] = 2;
                } catch (NoSuchFieldError unused2) {
                }
                try {
                    iArr[ManagerLanguage.ENGLISH.ordinal()] = 3;
                } catch (NoSuchFieldError unused3) {
                }
                try {
                    iArr[ManagerLanguage.JAPANESE.ordinal()] = 4;
                } catch (NoSuchFieldError unused4) {
                }
                $EnumSwitchMapping$0 = iArr;
            }
        }

        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final ManagerLanguageChoice fromTag(String raw) {
            String string;
            String strReplace$default;
            if (raw != null && (string = StringsKt.trim(raw).toString()) != null) {
                String lowerCase = string.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                if (lowerCase != null && (strReplace$default = StringsKt.replace$default(lowerCase, '_', '-', false, 4, (Object) null)) != null) {
                    if (strReplace$default.length() != 0 && !Intrinsics.areEqual(strReplace$default, ManagerLanguageChoice.SYSTEM.getTag())) {
                        String strSubstringBefore$default = StringsKt.substringBefore$default(strReplace$default, '-', (String) null, 2, (Object) null);
                        int iHashCode = strSubstringBefore$default.hashCode();
                        if (iHashCode != 3241) {
                            if (iHashCode != 3383) {
                                if (iHashCode == 3886 && strSubstringBefore$default.equals("zh")) {
                                    return zhChoiceOf(strReplace$default);
                                }
                            } else if (strSubstringBefore$default.equals("ja")) {
                                return ManagerLanguageChoice.JAPANESE;
                            }
                        } else if (strSubstringBefore$default.equals("en")) {
                            return ManagerLanguageChoice.ENGLISH;
                        }
                        return ManagerLanguageChoice.SYSTEM;
                    }
                    return ManagerLanguageChoice.SYSTEM;
                }
            }
            return ManagerLanguageChoice.SYSTEM;
        }

        private final ManagerLanguageChoice zhChoiceOf(String value) {
            int iHashCode;
            List listSplit$default = StringsKt.split$default(value, new char[]{'-'}, false, 0, 6, (Object) null);
            List list = listSplit$default;
            boolean z = list instanceof Collection;
            if (!z || !list.isEmpty()) {
                Iterator it = list.iterator();
                while (it.hasNext()) {
                    if (Intrinsics.areEqual((String) it.next(), "hant")) {
                        return ManagerLanguageChoice.TRADITIONAL;
                    }
                }
            }
            if (!z || !list.isEmpty()) {
                Iterator it2 = list.iterator();
                while (it2.hasNext()) {
                    if (Intrinsics.areEqual((String) it2.next(), "hans")) {
                        return ManagerLanguageChoice.SIMPLIFIED;
                    }
                }
            }
            String str = (String) CollectionsKt.getOrNull(listSplit$default, 1);
            if (str != null && ((iHashCode = str.hashCode()) == 3331 ? str.equals("hk") : !(iHashCode == 3490 ? !str.equals("mo") : !(iHashCode == 3715 && str.equals("tw"))))) {
                return ManagerLanguageChoice.TRADITIONAL;
            }
            return ManagerLanguageChoice.SIMPLIFIED;
        }

        public final boolean isTraditionalTag(String raw) {
            return fromTag(raw) == ManagerLanguageChoice.TRADITIONAL;
        }

        public final ManagerLanguageChoice fromStored(String raw) {
            return fromTag(raw);
        }

        public final ManagerLanguageChoice of(ManagerLanguage language) {
            Intrinsics.checkNotNullParameter(language, "language");
            int i = WhenMappings.$EnumSwitchMapping$0[language.ordinal()];
            if (i == 1) {
                return ManagerLanguageChoice.SIMPLIFIED;
            }
            if (i == 2) {
                return ManagerLanguageChoice.TRADITIONAL;
            }
            if (i == 3) {
                return ManagerLanguageChoice.ENGLISH;
            }
            if (i != 4) {
                throw new NoWhenBranchMatchedException();
            }
            return ManagerLanguageChoice.JAPANESE;
        }
    }
}
