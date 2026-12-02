package com.yefeng.majmax.hookprobe.helper;

import android.content.Context;
import android.os.Bundle;
import android.text.TextUtils;
import android.widget.TextView;
import com.yefeng.majmax.hookprobe.manager.AiEndpointProviderKt;
import com.yefeng.majmax.hookprobe.manager.ManagerLanguage;
import com.yefeng.majmax.hookprobe.manager.ManagerLanguageSettings;
import com.yefeng.majmax.hookprobe.manager.ManagerSystemLanguage;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: InGameLocalizer.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000F\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0005\bÁ\u0002\u0018\u00002\u00020\u0001:\u0002 !B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\u0005H\u0007J\b\u0010\n\u001a\u00020\u0005H\u0007J\u0010\u0010\u000b\u001a\u00020\u00052\u0006\u0010\f\u001a\u00020\rH\u0007J\u0012\u0010\u000e\u001a\u00020\u000f2\b\b\u0002\u0010\u0010\u001a\u00020\u000fH\u0007J\u0010\u0010\u0011\u001a\u00020\u000f2\u0006\u0010\u0012\u001a\u00020\u0013H\u0007J\u0012\u0010\u0014\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0012\u001a\u00020\u0013H\u0007J\u0018\u0010\u0015\u001a\u00020\u00052\u0006\u0010\u0016\u001a\u00020\u000f2\u0006\u0010\u0017\u001a\u00020\u0005H\u0007J+\u0010\u0018\u001a\u00020\u00192\b\u0010\u001a\u001a\u0004\u0018\u00010\u001b2\u0006\u0010\u001c\u001a\u00020\u001d2\n\b\u0002\u0010\u001e\u001a\u0004\u0018\u00010\u001dH\u0007¢\u0006\u0002\u0010\u001fR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\""}, d2 = {"Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;", "", "<init>", "()V", "gameTag", "", "explicitTag", "acceptGameLanguageRecord", "", "record", "explicitLanguageTag", "replyTag", "reply", "Landroid/os/Bundle;", "gameLanguage", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "fallback", "currentLanguage", "context", "Landroid/content/Context;", "currentTag", "t", "language", "zh", "layout", "", "view", "Landroid/widget/TextView;", "wrapLines", "", "align", "(Landroid/widget/TextView;ILjava/lang/Integer;)V", "State", "Align", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class InGameLocalizer {
    public static final InGameLocalizer INSTANCE = new InGameLocalizer();
    private static volatile String gameTag = "";
    private static volatile String explicitTag = "";
    public static final int $stable = 8;

    @JvmStatic
    public static final void layout(TextView textView, int i) {
        layout$default(textView, i, null, 4, null);
    }

    private InGameLocalizer() {
    }

    @JvmStatic
    public static final boolean acceptGameLanguageRecord(String record) {
        String str;
        Intrinsics.checkNotNullParameter(record, "record");
        switch (record) {
            case "{"majmax.gameLanguage":"en"}":
                str = "en";
                break;
            case "{"majmax.gameLanguage":"ja"}":
                str = "ja";
                break;
            case "{"majmax.gameLanguage":"zh-Hans"}":
                str = "zh-Hans";
                break;
            case "{"majmax.gameLanguage":"zh-Hant"}":
                str = "zh-Hant";
                break;
            default:
                return false;
        }
        gameTag = str;
        return true;
    }

    @JvmStatic
    public static final String explicitLanguageTag() {
        return explicitTag;
    }

    /* JADX WARN: Code duplicated, block: B:24:0x004b  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    @JvmStatic
    public static final String replyTag(Bundle reply) {
        Intrinsics.checkNotNullParameter(reply, "reply");
        String string = reply.getString(AiEndpointProviderKt.KEY_UI_LANGUAGE);
        String str = "";
        if (string == null) {
            string = "";
        }
        String string2 = reply.getString("uiLanguageChoice");
        if (string2 != null) {
            int iHashCode = string2.hashCode();
            if (iHashCode != 3241) {
                if (iHashCode != 3383) {
                    switch (iHashCode) {
                        case -372468771:
                            if (string2.equals("zh-Hans")) {
                                str = string2;
                            }
                            break;
                        case -372468770:
                            if (string2.equals("zh-Hant")) {
                                str = string2;
                            }
                            break;
                    }
                } else if (string2.equals("ja")) {
                    str = string2;
                }
            } else if (string2.equals("en")) {
                str = string2;
            }
            explicitTag = str;
        } else if (!StringsKt.isBlank(string)) {
            explicitTag = string;
        }
        String str2 = explicitTag;
        if (str2.length() == 0) {
            String str3 = gameTag;
            if (str3.length() != 0) {
                string = str3;
            }
            str2 = string;
        }
        return str2;
    }

    public static /* synthetic */ ManagerLanguage gameLanguage$default(ManagerLanguage managerLanguage, int i, Object obj) {
        if ((i & 1) != 0) {
            managerLanguage = ManagerLanguage.SIMPLIFIED;
        }
        return gameLanguage(managerLanguage);
    }

    @JvmStatic
    public static final ManagerLanguage gameLanguage(ManagerLanguage fallback) {
        Intrinsics.checkNotNullParameter(fallback, "fallback");
        GameMenuText gameMenuText = GameMenuText.INSTANCE;
        String str = explicitTag;
        if (str.length() == 0) {
            str = gameTag;
        }
        return gameMenuText.languageOf(str, fallback);
    }

    /* JADX INFO: compiled from: InGameLocalizer.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\b\u0002\b\u0007\u0018\u00002\u00020\u0001B\u0011\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u0010\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\bJ\u000e\u0010\f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u0003R\u0012\u0010\u0006\u001a\u00020\u00038\u0006@\u0006X\u0087\u000e¢\u0006\u0002\n\u0000R\u0012\u0010\u0007\u001a\u00020\b8\u0006@\u0006X\u0087\u000e¢\u0006\u0002\n\u0000¨\u0006\u000f"}, d2 = {"Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer$State;", "", "initial", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "<init>", "(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V", "language", "tag", "", "apply", "", "raw", "force", "", "next", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final class State {
        public static final int $stable = 8;
        public ManagerLanguage language;
        public String tag;

        /* JADX WARN: Illegal instructions before constructor call */
        public State() {
            ManagerLanguage managerLanguage = null;
            this(managerLanguage, 1, managerLanguage);
        }

        public State(ManagerLanguage managerLanguage) {
            Intrinsics.checkNotNullParameter(managerLanguage, "initial");
            this.language = managerLanguage;
            this.tag = "";
        }

        public /* synthetic */ State(ManagerLanguage managerLanguage, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? ManagerLanguage.SIMPLIFIED : managerLanguage);
        }

        public final boolean apply(String raw) {
            ManagerLanguage managerLanguageLanguageOf = GameMenuText.INSTANCE.languageOf(raw, this.language);
            String string = raw != null ? StringsKt.trim(raw).toString() : null;
            if (string == null) {
                string = "";
            }
            this.tag = string;
            if (managerLanguageLanguageOf == this.language) {
                return false;
            }
            this.language = managerLanguageLanguageOf;
            return true;
        }

        public final void force(ManagerLanguage next) {
            Intrinsics.checkNotNullParameter(next, "next");
            this.language = next;
            this.tag = "";
        }
    }

    @JvmStatic
    public static final ManagerLanguage currentLanguage(Context context) {
        Object objM3584constructorimpl;
        Intrinsics.checkNotNullParameter(context, "context");
        try {
            Result.Companion companion = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ManagerLanguageSettings.INSTANCE.readChoice(context).effective(ManagerSystemLanguage.INSTANCE.current()));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        ManagerLanguage managerLanguage = ManagerLanguage.SIMPLIFIED;
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = managerLanguage;
        }
        return (ManagerLanguage) objM3584constructorimpl;
    }

    @JvmStatic
    public static final String currentTag(Context context) {
        Object objM3584constructorimpl;
        Intrinsics.checkNotNullParameter(context, "context");
        try {
            Result.Companion companion = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ManagerLanguageSettings.INSTANCE.readChoice(context).effective(ManagerSystemLanguage.INSTANCE.current()).getTag());
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = null;
        }
        return (String) objM3584constructorimpl;
    }

    /* JADX INFO: compiled from: InGameLocalizer.kt */
    @Metadata(d1 = {"\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0002\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000¨\u0006\u0007"}, d2 = {"Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer$Align;", "", "<init>", "()V", "CENTER", "", "START", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final class Align {
        public static final int $stable = 0;
        public static final int CENTER = 17;
        public static final Align INSTANCE = new Align();
        public static final int START = 3;

        private Align() {
        }
    }

    @JvmStatic
    public static final String t(ManagerLanguage language, String zh) {
        Intrinsics.checkNotNullParameter(language, "language");
        Intrinsics.checkNotNullParameter(zh, "zh");
        return GameMenuText.INSTANCE.text(zh, language);
    }

    public static /* synthetic */ void layout$default(TextView textView, int i, Integer num, int i2, Object obj) {
        if ((i2 & 4) != 0) {
            num = null;
        }
        layout(textView, i, num);
    }

    @JvmStatic
    public static final void layout(TextView view, int wrapLines, Integer align) {
        if (view == null) {
            return;
        }
        if (align != null && view.getGravity() != align.intValue()) {
            view.setGravity(align.intValue());
        }
        if (wrapLines <= 1) {
            if (!view.isSingleLine()) {
                view.setSingleLine(true);
            }
            boolean z = view.getEllipsize() != TextUtils.TruncateAt.END;
            if (view.getMaxLines() != 1) {
                view.setMaxLines(1);
            }
            if (z) {
                view.setEllipsize(TextUtils.TruncateAt.END);
                return;
            }
            return;
        }
        if (view.isSingleLine()) {
            view.setSingleLine(false);
        }
        if (view.getMaxLines() != wrapLines) {
            view.setMaxLines(wrapLines);
        }
        if (view.getEllipsize() != null) {
            view.setEllipsize(null);
        }
    }
}
