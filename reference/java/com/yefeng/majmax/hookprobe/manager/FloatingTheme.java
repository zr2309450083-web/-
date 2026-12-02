package com.yefeng.majmax.hookprobe.manager;

import java.util.Iterator;
import kotlin.Metadata;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: FloatingTheme.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0002\b\u001a\b\u0080\u0081\u0002\u0018\u0000 \u001e2\b\u0012\u0004\u0012\u00020\u00000\u0001:\u0001\u001eBY\b\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0005\u0012\u0006\u0010\b\u001a\u00020\u0005\u0012\u0006\u0010\t\u001a\u00020\u0005\u0012\u0006\u0010\n\u001a\u00020\u0005\u0012\u0006\u0010\u000b\u001a\u00020\u0005\u0012\u0006\u0010\f\u001a\u00020\u0005\u0012\u0006\u0010\r\u001a\u00020\u0005¢\u0006\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u0011\u0010\u0006\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0013R\u0011\u0010\u0007\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0013R\u0011\u0010\b\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0013R\u0011\u0010\t\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0013R\u0011\u0010\n\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0013R\u0011\u0010\u000b\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0013R\u0011\u0010\f\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u0013R\u0011\u0010\r\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u0013j\u0002\b\u001cj\u0002\b\u001d¨\u0006\u001f"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/FloatingTheme;", "", "key", "", "panelTop", "", "panelBottom", "card", "cardStroke", "track", "tabTrack", "accent", "muted", "faint", "<init>", "(Ljava/lang/String;ILjava/lang/String;IIIIIIIII)V", "getKey", "()Ljava/lang/String;", "getPanelTop", "()I", "getPanelBottom", "getCard", "getCardStroke", "getTrack", "getTabTrack", "getAccent", "getMuted", "getFaint", "NAVY", "VIOLET", "Companion", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public enum FloatingTheme {
    NAVY("navy", BrandPalette.NAVY_TOP, BrandPalette.NAVY_BOTTOM, BrandPalette.NAVY_CARD, BrandPalette.NAVY_STROKE, BrandPalette.NAVY_TRACK, BrandPalette.NAVY_TAB, BrandPalette.GOLD_400, BrandPalette.NAVY_MUTED, BrandPalette.NAVY_FAINT),
    VIOLET("violet", BrandPalette.VIOLET_TOP, BrandPalette.VIOLET_BOTTOM, BrandPalette.VIOLET_CARD, BrandPalette.VIOLET_STROKE, BrandPalette.VIOLET_TRACK, BrandPalette.VIOLET_TAB, BrandPalette.VIOLET_ACCENT, BrandPalette.VIOLET_MUTED, BrandPalette.VIOLET_FAINT);

    private final int accent;
    private final int card;
    private final int cardStroke;
    private final int faint;
    private final String key;
    private final int muted;
    private final int panelBottom;
    private final int panelTop;
    private final int tabTrack;
    private final int track;
    private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);

    public static EnumEntries<FloatingTheme> getEntries() {
        return $ENTRIES;
    }

    FloatingTheme(String str, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8, int i9) {
        this.key = str;
        this.panelTop = i;
        this.panelBottom = i2;
        this.card = i3;
        this.cardStroke = i4;
        this.track = i5;
        this.tabTrack = i6;
        this.accent = i7;
        this.muted = i8;
        this.faint = i9;
    }

    public final String getKey() {
        return this.key;
    }

    public final int getPanelTop() {
        return this.panelTop;
    }

    public final int getPanelBottom() {
        return this.panelBottom;
    }

    public final int getCard() {
        return this.card;
    }

    public final int getCardStroke() {
        return this.cardStroke;
    }

    public final int getTrack() {
        return this.track;
    }

    public final int getTabTrack() {
        return this.tabTrack;
    }

    public final int getAccent() {
        return this.accent;
    }

    public final int getMuted() {
        return this.muted;
    }

    public final int getFaint() {
        return this.faint;
    }

    /* JADX INFO: compiled from: FloatingTheme.kt */
    @Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007¨\u0006\b"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/FloatingTheme$Companion;", "", "<init>", "()V", "fromKey", "Lcom/yefeng/majmax/hookprobe/manager/FloatingTheme;", "key", "", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final FloatingTheme fromKey(String key) {
            Object next;
            Iterator it = FloatingTheme.getEntries().iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!Intrinsics.areEqual(((FloatingTheme) next).getKey(), key));
            FloatingTheme floatingTheme = (FloatingTheme) next;
            return floatingTheme == null ? FloatingTheme.NAVY : floatingTheme;
        }
    }
}
