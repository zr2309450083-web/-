package com.yefeng.majmax.hookprobe.manager;

import java.util.Iterator;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ManagerTheme.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\b\b\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0080\u0081\u0002\u0018\u0000 \u00122\b\u0012\u0004\u0012\u00020\u00000\u0001:\u0001\u0012B\u0011\b\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u000e\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\fJ\u000e\u0010\u000e\u001a\u00020\u00032\u0006\u0010\u000f\u001a\u00020\u0010J\u0016\u0010\u0011\u001a\u00020\u00032\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\r\u001a\u00020\fR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007j\u0002\b\bj\u0002\b\tj\u0002\b\n¨\u0006\u0013"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;", "", "tag", "", "<init>", "(Ljava/lang/String;ILjava/lang/String;)V", "getTag", "()Ljava/lang/String;", "SYSTEM", "LIGHT", "DARK", "dark", "", "systemDark", "label", "language", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "describe", "Companion", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public enum ManagerThemeChoice {
    SYSTEM("system"),
    LIGHT("light"),
    DARK("dark");

    private final String tag;
    private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);

    /* JADX INFO: compiled from: ManagerTheme.kt */
    @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[ManagerThemeChoice.values().length];
            try {
                iArr[ManagerThemeChoice.SYSTEM.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[ManagerThemeChoice.LIGHT.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[ManagerThemeChoice.DARK.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    public static EnumEntries<ManagerThemeChoice> getEntries() {
        return $ENTRIES;
    }

    ManagerThemeChoice(String str) {
        this.tag = str;
    }

    public final String getTag() {
        return this.tag;
    }

    public final boolean dark(boolean systemDark) {
        int i = WhenMappings.$EnumSwitchMapping$0[ordinal()];
        if (i == 1) {
            return systemDark;
        }
        if (i == 2) {
            return false;
        }
        if (i == 3) {
            return true;
        }
        throw new NoWhenBranchMatchedException();
    }

    public final String label(ManagerLanguage language) {
        Intrinsics.checkNotNullParameter(language, "language");
        int i = WhenMappings.$EnumSwitchMapping$0[ordinal()];
        if (i == 1) {
            return ManagerLanguageKt.tr(language, "跟随系统", "Follow system", "システムに従う");
        }
        if (i == 2) {
            return ManagerLanguageKt.tr(language, "浅色", "Light", "ライト");
        }
        if (i != 3) {
            throw new NoWhenBranchMatchedException();
        }
        return ManagerLanguageKt.tr(language, "深色", "Dark", "ダーク");
    }

    public final String describe(ManagerLanguage language, boolean systemDark) {
        Intrinsics.checkNotNullParameter(language, "language");
        if (this != SYSTEM) {
            return label(language);
        }
        return label(language) + "（" + (systemDark ? DARK : LIGHT).label(language) + "）";
    }

    /* JADX INFO: compiled from: ManagerTheme.kt */
    @Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007¨\u0006\b"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice$Companion;", "", "<init>", "()V", "fromTag", "Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;", "tag", "", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final ManagerThemeChoice fromTag(String tag) {
            Object next;
            Iterator it = ManagerThemeChoice.getEntries().iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!Intrinsics.areEqual(((ManagerThemeChoice) next).getTag(), tag));
            ManagerThemeChoice managerThemeChoice = (ManagerThemeChoice) next;
            return managerThemeChoice == null ? ManagerThemeChoice.SYSTEM : managerThemeChoice;
        }
    }
}
