package com.yefeng.majmax.hookprobe.manager;

import java.io.IOException;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: OpponentNaming.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\b\t\b\u0080\u0081\u0002\u0018\u0000 \u000b2\b\u0012\u0004\u0012\u00020\u00000\u0001:\u0001\u000bB\u0011\b\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007j\u0002\b\bj\u0002\b\tj\u0002\b\n¨\u0006\f"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;", "", "wire", "", "<init>", "(Ljava/lang/String;ILjava/lang/String;)V", "getWire", "()Ljava/lang/String;", "NORMAL", "ABC", "CUSTOM", "Companion", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public enum OpponentNamingMode {
    NORMAL("normal"),
    ABC("abc"),
    CUSTOM("custom");

    private final String wire;
    private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);

    public static EnumEntries<OpponentNamingMode> getEntries() {
        return $ENTRIES;
    }

    OpponentNamingMode(String str) {
        this.wire = str;
    }

    public final String getWire() {
        return this.wire;
    }

    /* JADX INFO: compiled from: OpponentNaming.kt */
    @Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007¨\u0006\b"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode$Companion;", "", "<init>", "()V", "fromWire", "Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;", "value", "", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
        /* JADX WARN: Code restructure failed: missing block: B:14:0x004d, code lost:
        
            if (r4.equals("abcnames") == false) goto L39;
         */
        /* JADX WARN: Code restructure failed: missing block: B:17:0x0056, code lost:
        
            if (r4.equals("anon") == false) goto L39;
         */
        /* JADX WARN: Code restructure failed: missing block: B:20:0x005f, code lost:
        
            if (r4.equals("abc") == false) goto L39;
         */
        /* JADX WARN: Code restructure failed: missing block: B:23:0x0068, code lost:
        
            if (r4.equals("anonymized") == false) goto L39;
         */
        /* JADX WARN: Code restructure failed: missing block: B:26:0x0071, code lost:
        
            if (r4.equals("anonymizeabc") == false) goto L39;
         */
        /* JADX WARN: Code restructure failed: missing block: B:29:0x007a, code lost:
        
            if (r4.equals("custom") == false) goto L39;
         */
        /* JADX WARN: Code restructure failed: missing block: B:32:0x0083, code lost:
        
            if (r4.equals("customnames") == false) goto L39;
         */
        /* JADX WARN: Code restructure failed: missing block: B:36:0x008f, code lost:
        
            if (r4.equals("anonymize") == false) goto L39;
         */
        /* JADX WARN: Code restructure failed: missing block: B:44:?, code lost:
        
            return com.yefeng.majmax.hookprobe.manager.OpponentNamingMode.CUSTOM;
         */
        /* JADX WARN: Code restructure failed: missing block: B:45:?, code lost:
        
            return com.yefeng.majmax.hookprobe.manager.OpponentNamingMode.ABC;
         */
        /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public final OpponentNamingMode fromWire(String value) throws IOException {
            if (value == null) {
                value = "";
            }
            String str = value;
            StringBuilder sb = new StringBuilder();
            int length = str.length();
            for (int i = 0; i < length; i++) {
                char cCharAt = str.charAt(i);
                if (Character.isLetterOrDigit(cCharAt)) {
                    sb.append(cCharAt);
                }
            }
            String string = sb.toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            Locale locale = Locale.ROOT;
            Intrinsics.checkNotNullExpressionValue(locale, "ROOT");
            String lowerCase = string.toLowerCase(locale);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            switch (lowerCase.hashCode()) {
                case -2095817100:
                    break;
                case -1764242825:
                    break;
                case -1349088399:
                    break;
                case -547547794:
                    break;
                case -545820560:
                    break;
                case 96354:
                    break;
                case 2998988:
                    break;
                case 1268796454:
                    break;
                default:
                    return OpponentNamingMode.NORMAL;
            }
        }
    }
}
