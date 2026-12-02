package com.yefeng.majmax.hookprobe.manager;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.collections.IntIterator;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: OpponentNaming.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\b\f\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u000b\b\u0081\b\u0018\u0000 #2\u00020\u0001:\u0001#B+\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u000e\b\u0002\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005\u0012\b\b\u0002\u0010\u0007\u001a\u00020\b¢\u0006\u0004\b\t\u0010\nJ\u000e\u0010\u0013\u001a\u00020\u00062\u0006\u0010\u0014\u001a\u00020\u0015J\u0006\u0010\u0016\u001a\u00020\u0000J\u0006\u0010\u0017\u001a\u00020\bJ\u0006\u0010\u0018\u001a\u00020\u0019J\u0006\u0010\u001a\u001a\u00020\u0006J\t\u0010\u001b\u001a\u00020\u0003HÆ\u0003J\u000f\u0010\u001c\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005HÆ\u0003J\t\u0010\u001d\u001a\u00020\bHÆ\u0003J-\u0010\u001e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\u000e\b\u0002\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u00052\b\b\u0002\u0010\u0007\u001a\u00020\bHÆ\u0001J\u0013\u0010\u001f\u001a\u00020\b2\b\u0010 \u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010!\u001a\u00020\u0015HÖ\u0001J\t\u0010\"\u001a\u00020\u0006HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0017\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0016\u0010\u0011\u001a\b\u0012\u0004\u0012\u00020\u00060\u00058\u0006X\u0087\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\u0012\u001a\u00020\b8\u0006X\u0087\u0004¢\u0006\u0002\n\u0000¨\u0006$"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;", "", "mode", "Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;", "names", "", "", "forceRefresh", "", "<init>", "(Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;Ljava/util/List;Z)V", "getMode", "()Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;", "getNames", "()Ljava/util/List;", "getForceRefresh", "()Z", "namesForJava", "forceRefreshForJava", "nameAt", "slot", "", "normalized", "hasCustomNames", "toJson", "Lorg/json/JSONObject;", "patchJson", "component1", "component2", "component3", "copy", "equals", "other", "hashCode", "toString", "Companion", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final /* data */ class OpponentNaming {
    private final boolean forceRefresh;
    public final boolean forceRefreshForJava;
    private final OpponentNamingMode mode;
    private final List<String> names;
    public final List<String> namesForJava;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;

    public OpponentNaming() {
        this(null, null, false, 7, null);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ OpponentNaming copy$default(OpponentNaming opponentNaming, OpponentNamingMode opponentNamingMode, List list, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            opponentNamingMode = opponentNaming.mode;
        }
        if ((i & 2) != 0) {
            list = opponentNaming.names;
        }
        if ((i & 4) != 0) {
            z = opponentNaming.forceRefresh;
        }
        return opponentNaming.copy(opponentNamingMode, list, z);
    }

    @JvmStatic
    public static final OpponentNaming decode(String str) {
        return INSTANCE.decode(str);
    }

    @JvmStatic
    public static final String modeOf(String str) {
        return INSTANCE.modeOf(str);
    }

    @JvmStatic
    public static final String patchForWire(String str) {
        return INSTANCE.patchForWire(str);
    }

    @JvmStatic
    public static final int slotsOf(String str) {
        return INSTANCE.slotsOf(str);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final OpponentNamingMode getMode() {
        return this.mode;
    }

    public final List<String> component2() {
        return this.names;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final boolean getForceRefresh() {
        return this.forceRefresh;
    }

    public final OpponentNaming copy(OpponentNamingMode mode, List<String> names, boolean forceRefresh) {
        Intrinsics.checkNotNullParameter(mode, "mode");
        Intrinsics.checkNotNullParameter(names, "names");
        return new OpponentNaming(mode, names, forceRefresh);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof OpponentNaming)) {
            return false;
        }
        OpponentNaming opponentNaming = (OpponentNaming) other;
        return this.mode == opponentNaming.mode && Intrinsics.areEqual(this.names, opponentNaming.names) && this.forceRefresh == opponentNaming.forceRefresh;
    }

    public int hashCode() {
        return (((this.mode.hashCode() * 31) + this.names.hashCode()) * 31) + Boolean.hashCode(this.forceRefresh);
    }

    public String toString() {
        return "OpponentNaming(mode=" + this.mode + ", names=" + this.names + ", forceRefresh=" + this.forceRefresh + ")";
    }

    public OpponentNaming(OpponentNamingMode opponentNamingMode, List<String> list, boolean z) {
        Intrinsics.checkNotNullParameter(opponentNamingMode, "mode");
        Intrinsics.checkNotNullParameter(list, "names");
        this.mode = opponentNamingMode;
        this.names = list;
        this.forceRefresh = z;
        this.namesForJava = list;
        this.forceRefreshForJava = z;
    }

    public /* synthetic */ OpponentNaming(OpponentNamingMode opponentNamingMode, List list, boolean z, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this((i & 1) != 0 ? OpponentNamingMode.NORMAL : opponentNamingMode, (i & 2) != 0 ? CollectionsKt.emptyList() : list, (i & 4) != 0 ? true : z);
    }

    public final OpponentNamingMode getMode() {
        return this.mode;
    }

    public final List<String> getNames() {
        return this.names;
    }

    public final boolean getForceRefresh() {
        return this.forceRefresh;
    }

    public final String nameAt(int slot) {
        String str = (String) CollectionsKt.getOrNull(this.names, slot);
        return str == null ? "" : str;
    }

    public final OpponentNaming normalized() {
        OpponentNamingMode opponentNamingMode = this.mode;
        Iterable iterableUntil = RangesKt.until(0, 3);
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(iterableUntil, 10));
        IntIterator it = iterableUntil.iterator();
        while (it.hasNext()) {
            arrayList.add(OpponentNamingSettings.INSTANCE.normalizeName(nameAt(it.nextInt())));
        }
        return new OpponentNaming(opponentNamingMode, arrayList, this.forceRefresh);
    }

    public final boolean hasCustomNames() {
        List<String> list = this.names;
        if ((list instanceof Collection) && list.isEmpty()) {
            return false;
        }
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            if (StringsKt.trim((String) it.next()).toString().length() > 0) {
                return true;
            }
        }
        return false;
    }

    public final JSONObject toJson() throws JSONException {
        JSONObject jSONObjectPut = new JSONObject().put("mode", this.mode.getWire()).put("names", new JSONArray((Collection) normalized().names)).put("forceRefresh", normalized().forceRefresh);
        Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
        return jSONObjectPut;
    }

    public final String patchJson() {
        String string = new JSONObject().put("namingMode", this.mode.getWire()).put("customNames", new JSONArray((Collection) normalized().names)).put("namingForceRefresh", normalized().forceRefresh).toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        return string;
    }

    /* JADX INFO: compiled from: OpponentNaming.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\b\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007J\u000e\u0010\u0004\u001a\u00020\u00052\u0006\u0010\b\u001a\u00020\tJ\u0014\u0010\n\u001a\u0004\u0018\u00010\u00072\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0007J\u0012\u0010\u000b\u001a\u00020\u00052\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0007J\u0012\u0010\f\u001a\u00020\u00072\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0007J\u0012\u0010\r\u001a\u00020\u000e2\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0007¨\u0006\u000f"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming$Companion;", "", "<init>", "()V", "parse", "Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;", "raw", "", "json", "Lorg/json/JSONObject;", "patchForWire", "decode", "modeOf", "slotsOf", "", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final OpponentNaming parse(String raw) {
            String str = raw;
            if (str == null || StringsKt.isBlank(str)) {
                return new OpponentNaming(null, null, false, 7, null);
            }
            try {
                return parse(new JSONObject(raw));
            } catch (Exception unused) {
                return new OpponentNaming(null, null, false, 7, null);
            }
        }

        public final OpponentNaming parse(JSONObject json) throws IOException {
            Intrinsics.checkNotNullParameter(json, "json");
            OpponentNamingMode opponentNamingModeFromWire = OpponentNamingMode.INSTANCE.fromWire(json.optString("mode", ""));
            JSONArray jSONArrayOptJSONArray = json.optJSONArray("names");
            ArrayList arrayList = new ArrayList(3);
            for (int i = 0; i < 3; i++) {
                String strOptString = jSONArrayOptJSONArray != null ? jSONArrayOptJSONArray.optString(i, "") : null;
                if (strOptString == null) {
                    strOptString = "";
                }
                arrayList.add(strOptString);
            }
            return new OpponentNaming(opponentNamingModeFromWire, arrayList, json.optBoolean("forceRefresh", true));
        }

        @JvmStatic
        public final String patchForWire(String raw) {
            String str = raw;
            if (str == null || StringsKt.isBlank(str)) {
                return null;
            }
            return parse(raw).patchJson();
        }

        @JvmStatic
        public final OpponentNaming decode(String raw) {
            return parse(raw);
        }

        @JvmStatic
        public final String modeOf(String raw) {
            return parse(raw).getMode().getWire();
        }

        @JvmStatic
        public final int slotsOf(String raw) {
            List<String> names = parse(raw).normalized().getNames();
            int i = 0;
            if (!(names instanceof Collection) || !names.isEmpty()) {
                Iterator<T> it = names.iterator();
                while (it.hasNext()) {
                    if (StringsKt.trim((String) it.next()).toString().length() > 0 && (i = i + 1) < 0) {
                        CollectionsKt.throwCountOverflow();
                    }
                }
            }
            return i;
        }
    }
}
