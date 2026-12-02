package com.yefeng.majmax.hookprobe.manager;

import java.util.Iterator;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX WARN: Enum visitor error
jadx.core.utils.exceptions.JadxRuntimeException: Init of enum field 'SIMPLIFIED' uses external variables
	at jadx.core.dex.visitors.EnumVisitor.createEnumFieldByConstructor(EnumVisitor.java:485)
	at jadx.core.dex.visitors.EnumVisitor.processEnumFieldByField(EnumVisitor.java:399)
	at jadx.core.dex.visitors.EnumVisitor.processEnumFieldByWrappedInsn(EnumVisitor.java:364)
	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromFilledArray(EnumVisitor.java:349)
	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInsn(EnumVisitor.java:284)
	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInvoke(EnumVisitor.java:315)
	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInsn(EnumVisitor.java:288)
	at jadx.core.dex.visitors.EnumVisitor.convertToEnum(EnumVisitor.java:160)
	at jadx.core.dex.visitors.EnumVisitor.visit(EnumVisitor.java:102)
 */
/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX INFO: compiled from: ManagerLanguage.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u000f\b\u0080\u0081\u0002\u0018\u0000 \u00142\b\u0012\u0004\u0012\u00020\u00000\u0001:\u0001\u0014B!\b\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006¢\u0006\u0004\b\u0007\u0010\bR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u0012\u001a\u00020\u00038F¢\u0006\u0006\u001a\u0004\b\u0013\u0010\nj\u0002\b\u000ej\u0002\b\u000fj\u0002\b\u0010j\u0002\b\u0011¨\u0006\u0015"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "", "tag", "", "label", "locale", "Ljava/util/Locale;", "<init>", "(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/util/Locale;)V", "getTag", "()Ljava/lang/String;", "getLabel", "getLocale", "()Ljava/util/Locale;", "SIMPLIFIED", "TRADITIONAL", "ENGLISH", "JAPANESE", "appName", "getAppName", "Companion", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class ManagerLanguage {
    private static final /* synthetic */ EnumEntries $ENTRIES;
    private static final /* synthetic */ ManagerLanguage[] $VALUES;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE;
    public static final ManagerLanguage ENGLISH;
    public static final ManagerLanguage JAPANESE;
    public static final ManagerLanguage SIMPLIFIED;
    public static final ManagerLanguage TRADITIONAL;
    private final String label;
    private final Locale locale;
    private final String tag;

    private static final /* synthetic */ ManagerLanguage[] $values() {
        return new ManagerLanguage[]{SIMPLIFIED, TRADITIONAL, ENGLISH, JAPANESE};
    }

    public static EnumEntries<ManagerLanguage> getEntries() {
        return $ENTRIES;
    }

    private ManagerLanguage(String str, int i, String str2, String str3, Locale locale) {
        super(str, i);
        this.tag = str2;
        this.label = str3;
        this.locale = locale;
    }

    public final String getLabel() {
        return this.label;
    }

    public final Locale getLocale() {
        return this.locale;
    }

    public final String getTag() {
        return this.tag;
    }

    static {
        Locale locale = Locale.SIMPLIFIED_CHINESE;
        Intrinsics.checkNotNullExpressionValue(locale, "SIMPLIFIED_CHINESE");
        SIMPLIFIED = new ManagerLanguage("SIMPLIFIED", 0, "zh-Hans", "简体中文", locale);
        Locale locale2 = Locale.TRADITIONAL_CHINESE;
        Intrinsics.checkNotNullExpressionValue(locale2, "TRADITIONAL_CHINESE");
        TRADITIONAL = new ManagerLanguage("TRADITIONAL", 1, "zh-Hant", "繁體中文", locale2);
        Locale locale3 = Locale.ENGLISH;
        Intrinsics.checkNotNullExpressionValue(locale3, "ENGLISH");
        ENGLISH = new ManagerLanguage("ENGLISH", 2, "en", "English", locale3);
        Locale locale4 = Locale.JAPAN;
        Intrinsics.checkNotNullExpressionValue(locale4, "JAPAN");
        JAPANESE = new ManagerLanguage("JAPANESE", 3, "ja", "日本語", locale4);
        ManagerLanguage[] managerLanguageArr$values = $values();
        $VALUES = managerLanguageArr$values;
        $ENTRIES = EnumEntriesKt.enumEntries(managerLanguageArr$values);
        INSTANCE = new Companion(null);
    }

    public final String getAppName() {
        return ManagerLanguageKt.tr(this, "雀魂 Max Hook", "Majsoul Max Hook", "雀魂 Max Hook");
    }

    /* JADX INFO: compiled from: ManagerLanguage.kt */
    @Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007¨\u0006\b"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage$Companion;", "", "<init>", "()V", "fromTag", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "raw", "", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final ManagerLanguage fromTag(String raw) {
            Object next;
            Iterator it = ManagerLanguage.getEntries().iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!StringsKt.equals(((ManagerLanguage) next).getTag(), raw, true));
            ManagerLanguage managerLanguage = (ManagerLanguage) next;
            return managerLanguage == null ? ManagerLanguage.SIMPLIFIED : managerLanguage;
        }
    }

    public static ManagerLanguage valueOf(String str) {
        return (ManagerLanguage) Enum.valueOf(ManagerLanguage.class, str);
    }

    public static ManagerLanguage[] values() {
        return (ManagerLanguage[]) $VALUES.clone();
    }
}
