package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import android.content.SharedPreferences;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.collections.CollectionsKt;
import kotlin.collections.IntIterator;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import org.json.JSONArray;

/* JADX INFO: compiled from: OpponentNaming.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010 \n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\bÁ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\f\u001a\u00020\b2\b\u0010\r\u001a\u0004\u0018\u00010\bJ\u000e\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0011J\u0016\u0010\u0012\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0013\u001a\u00020\u000fJ9\u0010\u0014\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\b\u0010\u0015\u001a\u0004\u0018\u00010\b2\u000e\u0010\u0016\u001a\n\u0012\u0004\u0012\u00020\b\u0018\u00010\u00172\n\b\u0002\u0010\u0018\u001a\u0004\u0018\u00010\u0019¢\u0006\u0002\u0010\u001aR\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\bX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\bX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\bX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\bX\u0082T¢\u0006\u0002\n\u0000¨\u0006\u001b"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingSettings;", "", "<init>", "()V", "SLOTS", "", "MAX_NAME_CHARS", "PREFS", "", "KEY_MODE", "KEY_NAMES", "KEY_FORCE_REFRESH", "normalizeName", "raw", "read", "Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;", "context", "Landroid/content/Context;", "save", AiEndpointProviderKt.KEY_NAMING, "applyPatch", OpponentNamingSettings.KEY_MODE, OpponentNamingSettings.KEY_NAMES, "", "forceRefresh", "", "(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/lang/Boolean;)Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class OpponentNamingSettings {
    public static final int $stable = 0;
    public static final OpponentNamingSettings INSTANCE = new OpponentNamingSettings();
    private static final String KEY_FORCE_REFRESH = "force_refresh";
    private static final String KEY_MODE = "mode";
    private static final String KEY_NAMES = "names";
    public static final int MAX_NAME_CHARS = 64;
    private static final String PREFS = "opponent-naming";
    public static final int SLOTS = 3;

    private OpponentNamingSettings() {
    }

    public final String normalizeName(String raw) throws IOException {
        if (raw == null) {
            raw = "";
        }
        String str = raw;
        StringBuilder sb = new StringBuilder();
        int length = str.length();
        for (int i = 0; i < length; i++) {
            char cCharAt = str.charAt(i);
            if (!Character.isISOControl(cCharAt)) {
                sb.append(cCharAt);
            }
        }
        String string = sb.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        if (string.length() <= 64) {
            return string;
        }
        String strSubstring = string.substring(0, string.offsetByCodePoints(0, RangesKt.coerceAtMost(string.codePointCount(0, string.length()), 64)));
        Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
        return strSubstring;
    }

    public final OpponentNaming read(Context context) throws IOException {
        Object objM3584constructorimpl;
        ArrayList arrayListEmptyList;
        Intrinsics.checkNotNullParameter(context, "context");
        SharedPreferences sharedPreferences = context.getSharedPreferences(PREFS, 0);
        OpponentNamingMode opponentNamingModeFromWire = OpponentNamingMode.INSTANCE.fromWire(sharedPreferences.getString(KEY_MODE, null));
        try {
            Result.Companion companion = Result.INSTANCE;
            OpponentNamingSettings opponentNamingSettings = this;
            String string = sharedPreferences.getString(KEY_NAMES, null);
            if (string == null) {
                arrayListEmptyList = CollectionsKt.emptyList();
            } else {
                JSONArray jSONArray = new JSONArray(string);
                Iterable iterableUntil = RangesKt.until(0, jSONArray.length());
                ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(iterableUntil, 10));
                IntIterator it = iterableUntil.iterator();
                while (it.hasNext()) {
                    arrayList.add(jSONArray.optString(it.nextInt(), ""));
                }
                arrayListEmptyList = arrayList;
            }
            objM3584constructorimpl = Result.m3584constructorimpl(arrayListEmptyList);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        List listEmptyList = CollectionsKt.emptyList();
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = listEmptyList;
        }
        return new OpponentNaming(opponentNamingModeFromWire, (List) objM3584constructorimpl, sharedPreferences.getBoolean(KEY_FORCE_REFRESH, true)).normalized();
    }

    public final OpponentNaming save(Context context, OpponentNaming naming) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(naming, AiEndpointProviderKt.KEY_NAMING);
        OpponentNaming opponentNamingNormalized = naming.normalized();
        JSONArray jSONArray = new JSONArray();
        Iterator<T> it = opponentNamingNormalized.getNames().iterator();
        while (it.hasNext()) {
            jSONArray.put((String) it.next());
        }
        context.getSharedPreferences(PREFS, 0).edit().putString(KEY_MODE, opponentNamingNormalized.getMode().getWire()).putString(KEY_NAMES, jSONArray.toString()).putBoolean(KEY_FORCE_REFRESH, opponentNamingNormalized.getForceRefresh()).commit();
        return read(context);
    }

    public static /* synthetic */ OpponentNaming applyPatch$default(OpponentNamingSettings opponentNamingSettings, Context context, String str, List list, Boolean bool, int i, Object obj) {
        if ((i & 8) != 0) {
            bool = null;
        }
        return opponentNamingSettings.applyPatch(context, str, list, bool);
    }

    public final OpponentNaming applyPatch(Context context, String mode, List<String> names, Boolean forceRefresh) throws IOException {
        Intrinsics.checkNotNullParameter(context, "context");
        OpponentNaming opponentNaming = read(context);
        OpponentNamingMode mode2 = mode == null ? opponentNaming.getMode() : OpponentNamingMode.INSTANCE.fromWire(mode);
        if (names == null) {
            names = opponentNaming.getNames();
        }
        return save(context, new OpponentNaming(mode2, names, forceRefresh != null ? forceRefresh.booleanValue() : opponentNaming.getForceRefresh()));
    }
}
