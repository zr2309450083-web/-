package com.yefeng.majmax.hookprobe.manager;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.collections.CollectionsKt;
import kotlin.collections.SetsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.ranges.RangesKt;
import kotlin.sequences.SequencesKt;
import kotlin.text.Charsets;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: compiled from: AutoAckDetails.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000@\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\"\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0010\u0006\n\u0002\b\u0006\bÁ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0016\u0010\u000e\u001a\u00020\r2\u0006\u0010\u000f\u001a\u00020\r2\u0006\u0010\u0010\u001a\u00020\rJ\u000e\u0010\u0011\u001a\u00020\r2\u0006\u0010\u0012\u001a\u00020\u0013J\u000e\u0010\u0014\u001a\u00020\r2\u0006\u0010\u0015\u001a\u00020\u0016J\u000e\u0010\u0017\u001a\u00020\r2\u0006\u0010\u0015\u001a\u00020\u0016J\u000e\u0010\u0018\u001a\u00020\r2\u0006\u0010\u0019\u001a\u00020\rJ\u0010\u0010\u001a\u001a\u00020\r2\u0006\u0010\u001b\u001a\u00020\rH\u0002J\u0010\u0010\u001c\u001a\u00020\r2\u0006\u0010\u0019\u001a\u00020\rH\u0002J\u0010\u0010\u001d\u001a\u00020\r2\u0006\u0010\u0019\u001a\u00020\rH\u0002J\u001a\u0010\u001e\u001a\u0004\u0018\u00010\r2\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u001f\u001a\u00020\rH\u0002J\u0015\u0010 \u001a\u00020\r2\u0006\u0010\u0019\u001a\u00020!H\u0000¢\u0006\u0002\b\"J\u0015\u0010#\u001a\u00020\r2\u0006\u0010\u0019\u001a\u00020\rH\u0000¢\u0006\u0002\b$J\u000e\u0010%\u001a\u00020\r2\u0006\u0010&\u001a\u00020\rR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\tX\u0082T¢\u0006\u0002\n\u0000R\u0014\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\r0\fX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006'"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/AutoAckDetails;", "", "<init>", "()V", "IDENTIFIER", "Lkotlin/text/Regex;", "CAMERA_NAME", "CAMERA_FIELD", "MAX_POINTS", "", "MAX_CAMERAS", "allowed", "", "", "render", "state", "reason", "compact", "source", "Lorg/json/JSONObject;", "buttons", "array", "Lorg/json/JSONArray;", "points", "cameras", "value", "camera", "row", "identifier", "identifiers", "finite", "key", "format", "", "format$MajsoulHookProbe_arm64Release", "fingerprint", "fingerprint$MajsoulHookProbe_arm64Release", "sanitizeText", "text", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class AutoAckDetails {
    private static final int MAX_CAMERAS = 16;
    private static final int MAX_POINTS = 16;
    public static final AutoAckDetails INSTANCE = new AutoAckDetails();
    private static final Regex IDENTIFIER = new Regex("[A-Za-z0-9_.:\\-]{1,40}");
    private static final Regex CAMERA_NAME = new Regex("[A-Za-z0-9_]{1,40}");
    private static final Regex CAMERA_FIELD = new Regex("[A-Za-z0-9_.,:;/+\\-]{1,48}");
    private static final Set<String> allowed = SetsKt.setOf(new String[]{"screenW", "screenH", "handpai", "concealed", "open", "baida", "invalid", "behind", "minNx", "maxNx", "minNy", "maxNy", "cam", "ortho", "cams", "tiles", "buttons", "count"});
    public static final int $stable = 8;

    private AutoAckDetails() {
    }

    public final String render(String state, String reason) {
        Object objM3584constructorimpl;
        Object objM3584constructorimpl2;
        Intrinsics.checkNotNullParameter(state, "state");
        Intrinsics.checkNotNullParameter(reason, "reason");
        String string = StringsKt.trim(reason).toString();
        String strIdentifier = identifier(state);
        if (string.length() == 0) {
            return strIdentifier;
        }
        if (strIdentifier.length() > 0 && (Intrinsics.areEqual(string, strIdentifier) || StringsKt.startsWith$default(string, strIdentifier + " ", false, 2, (Object) null))) {
            return string;
        }
        if (StringsKt.startsWith$default(string, "{", false, 2, (Object) null)) {
            try {
                Result.Companion companion = Result.INSTANCE;
                AutoAckDetails autoAckDetails = this;
                objM3584constructorimpl = Result.m3584constructorimpl(new JSONObject(string));
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
            }
            JSONObject jSONObject = (JSONObject) (Result.m3590isFailureimpl(objM3584constructorimpl) ? null : objM3584constructorimpl);
            if (jSONObject == null) {
                return sanitizeText(string);
            }
            String strIdentifier2 = identifier(state);
            String strCompact = compact(jSONObject);
            return strCompact.length() == 0 ? strIdentifier2 : strIdentifier2 + " " + strCompact;
        }
        if (StringsKt.startsWith$default(string, "[", false, 2, (Object) null)) {
            try {
                Result.Companion companion3 = Result.INSTANCE;
                AutoAckDetails autoAckDetails2 = this;
                objM3584constructorimpl2 = Result.m3584constructorimpl(new JSONArray(string));
            } catch (Throwable th2) {
                Result.Companion companion4 = Result.INSTANCE;
                objM3584constructorimpl2 = Result.m3584constructorimpl(ResultKt.createFailure(th2));
            }
            JSONArray jSONArray = (JSONArray) (Result.m3590isFailureimpl(objM3584constructorimpl2) ? null : objM3584constructorimpl2);
            if (jSONArray == null) {
                return sanitizeText(string);
            }
            return "points=" + points(jSONArray);
        }
        return sanitizeText(string);
    }

    public final String compact(JSONObject source) {
        String strPoints;
        Intrinsics.checkNotNullParameter(source, "source");
        StringBuilder sb = new StringBuilder();
        Iterator<String> itKeys = source.keys();
        Intrinsics.checkNotNullExpressionValue(itKeys, "keys(...)");
        for (String str : SequencesKt.sorted(SequencesKt.asSequence(itKeys))) {
            if (allowed.contains(str)) {
                Object objOpt = source.opt(str);
                if (objOpt instanceof Number) {
                    Double dValueOf = Double.valueOf(source.optDouble(str, Double.NaN));
                    double dDoubleValue = dValueOf.doubleValue();
                    if (Double.isInfinite(dDoubleValue) || Double.isNaN(dDoubleValue)) {
                        dValueOf = null;
                    }
                    if (dValueOf != null) {
                        double dDoubleValue2 = dValueOf.doubleValue();
                        Intrinsics.checkNotNull(str);
                        compact$field(sb, str, INSTANCE.format$MajsoulHookProbe_arm64Release(dDoubleValue2));
                    }
                } else if (objOpt instanceof Boolean) {
                    Intrinsics.checkNotNull(str);
                    compact$field(sb, str, ((Boolean) objOpt).booleanValue() ? "1" : "0");
                } else if (objOpt instanceof String) {
                    if (str != null) {
                        int iHashCode = str.hashCode();
                        if (iHashCode != 98255) {
                            if (iHashCode != 3046020) {
                                if (iHashCode == 110363525 && str.equals("tiles")) {
                                    compact$field(sb, str, identifiers((String) objOpt));
                                }
                            } else if (str.equals("cams")) {
                                compact$field(sb, str, cameras((String) objOpt));
                            }
                        } else if (str.equals("cam")) {
                            compact$field(sb, str, identifier((String) objOpt));
                        }
                    }
                    Intrinsics.checkNotNull(str);
                    compact$field(sb, str, identifier((String) objOpt));
                } else if (objOpt instanceof JSONArray) {
                    if (Intrinsics.areEqual(str, "buttons")) {
                        strPoints = buttons((JSONArray) objOpt);
                    } else {
                        Intrinsics.checkNotNull(str);
                        strPoints = points((JSONArray) objOpt);
                    }
                    compact$field(sb, str, strPoints);
                }
            }
        }
        String string = sb.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        return string;
    }

    private static final void compact$field(StringBuilder sb, String str, String str2) {
        if (str2.length() == 0) {
            return;
        }
        if (sb.length() > 0) {
            sb.append(' ');
        }
        sb.append(str).append('=').append(str2);
    }

    public final String buttons(JSONArray array) {
        String strFinite;
        Intrinsics.checkNotNullParameter(array, "array");
        StringBuilder sb = new StringBuilder();
        int iMin = Math.min(array.length(), 16);
        for (int i = 0; i < iMin; i++) {
            JSONObject jSONObjectOptJSONObject = array.optJSONObject(i);
            if (jSONObjectOptJSONObject != null) {
                String strOptString = jSONObjectOptJSONObject.optString("key");
                Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
                String strIdentifier = identifier(strOptString);
                String strFinite2 = finite(jSONObjectOptJSONObject, "nx");
                if (strFinite2 != null && (strFinite = finite(jSONObjectOptJSONObject, "ny")) != null) {
                    if (sb.length() > 0) {
                        sb.append(' ');
                    }
                    sb.append(strIdentifier).append(':').append(strFinite2).append(',').append(strFinite);
                }
            }
        }
        if (array.length() > iMin) {
            return ((Object) sb) + ";n=" + array.length();
        }
        String string = sb.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        return string;
    }

    public final String points(JSONArray array) {
        String strFinite;
        String strFinite2;
        Intrinsics.checkNotNullParameter(array, "array");
        StringBuilder sb = new StringBuilder();
        int iMin = Math.min(array.length(), 16);
        for (int i = 0; i < iMin; i++) {
            JSONObject jSONObjectOptJSONObject = array.optJSONObject(i);
            if (jSONObjectOptJSONObject != null && (strFinite = finite(jSONObjectOptJSONObject, "nx")) != null && (strFinite2 = finite(jSONObjectOptJSONObject, "ny")) != null) {
                if (sb.length() > 0) {
                    sb.append(' ');
                }
                sb.append(strFinite).append(',').append(strFinite2);
            }
        }
        if (array.length() > iMin) {
            return ((Object) sb) + ";points=" + array.length();
        }
        String string = sb.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        return string;
    }

    public final String cameras(String value) {
        Intrinsics.checkNotNullParameter(value, "value");
        String str = value;
        if (StringsKt.isBlank(str)) {
            return "";
        }
        List listSplit$default = StringsKt.split$default(str, new char[]{'+'}, false, 0, 6, (Object) null);
        List listTake = CollectionsKt.take(listSplit$default, 16);
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(listTake, 10));
        Iterator it = listTake.iterator();
        while (it.hasNext()) {
            arrayList.add(INSTANCE.camera((String) it.next()));
        }
        String strJoinToString$default = CollectionsKt.joinToString$default(arrayList, "+", (CharSequence) null, (CharSequence) null, 0, (CharSequence) null, (Function1) null, 62, (Object) null);
        return listSplit$default.size() > 16 ? strJoinToString$default + ";cams=" + listSplit$default.size() : strJoinToString$default;
    }

    private final String camera(String row) {
        String str = row;
        if (StringsKt.isBlank(str)) {
            return "";
        }
        List listSplit$default = StringsKt.contains$default(str, '|', false, 2, (Object) null) ? StringsKt.split$default(str, new char[]{'|'}, false, 0, 6, (Object) null) : CollectionsKt.listOf(row);
        String string = StringsKt.trim((String) CollectionsKt.first(listSplit$default)).toString();
        String str2 = string;
        if (str2.length() == 0) {
            return "";
        }
        if (!CAMERA_NAME.matches(str2)) {
            string = fingerprint$MajsoulHookProbe_arm64Release(string);
        }
        List listDrop = CollectionsKt.drop(listSplit$default, 1);
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(listDrop, 10));
        Iterator it = listDrop.iterator();
        while (it.hasNext()) {
            String string2 = StringsKt.trim((String) it.next()).toString();
            String str3 = string2;
            if (str3.length() == 0) {
                string2 = "";
            } else if (!CAMERA_FIELD.matches(str3) && !new Regex("![A-Za-z0-9_.,:\\- ]{0,64}").matches(str3)) {
                string2 = INSTANCE.fingerprint$MajsoulHookProbe_arm64Release(string2);
            }
            arrayList.add(string2);
        }
        return CollectionsKt.joinToString$default(CollectionsKt.plus(CollectionsKt.listOf(string), arrayList), "|", (CharSequence) null, (CharSequence) null, 0, (CharSequence) null, (Function1) null, 62, (Object) null);
    }

    private final String identifier(String value) {
        String string = StringsKt.trim(value).toString();
        String str = string;
        if (IDENTIFIER.matches(str)) {
            return string;
        }
        return str.length() == 0 ? "" : fingerprint$MajsoulHookProbe_arm64Release(string);
    }

    private final String identifiers(String value) {
        String str = value;
        if (str.length() == 0) {
            return "";
        }
        List listSplit$default = StringsKt.split$default(str, new char[]{',', '|', ' '}, false, 0, 6, (Object) null);
        int iMin = Math.min(listSplit$default.size(), 16);
        String strJoinToString$default = CollectionsKt.joinToString$default(CollectionsKt.take(listSplit$default, iMin), ",", (CharSequence) null, (CharSequence) null, 0, (CharSequence) null, new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.AutoAckDetails$$ExternalSyntheticLambda0
            public final Object invoke(Object obj) {
                return AutoAckDetails.identifiers$lambda$6((String) obj);
            }
        }, 30, (Object) null);
        if (listSplit$default.size() <= iMin) {
            return strJoinToString$default;
        }
        return strJoinToString$default + ";n=" + listSplit$default.size();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final CharSequence identifiers$lambda$6(String str) {
        Intrinsics.checkNotNullParameter(str, "it");
        return INSTANCE.identifier(str);
    }

    private final String finite(JSONObject source, String key) {
        if (!source.has(key)) {
            return null;
        }
        double dOptDouble = source.optDouble(key, Double.NaN);
        if (Double.isInfinite(dOptDouble) || Double.isNaN(dOptDouble)) {
            return null;
        }
        return format$MajsoulHookProbe_arm64Release(dOptDouble);
    }

    public final String format$MajsoulHookProbe_arm64Release(double value) {
        if (Double.isInfinite(value) || Double.isNaN(value)) {
            return "nan";
        }
        double dAbs = Math.abs(value);
        if (dAbs == 0.0d) {
            return "0";
        }
        if (dAbs >= 1000000.0d) {
            StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
            String str = String.format(Locale.US, "%.0f", Arrays.copyOf(new Object[]{Double.valueOf(value)}, 1));
            Intrinsics.checkNotNullExpressionValue(str, "format(...)");
            return str;
        }
        int iCoerceIn = RangesKt.coerceIn(6 - ((int) (Math.floor(Math.log10(dAbs)) + ((double) 1))), 0, 6);
        StringCompanionObject stringCompanionObject2 = StringCompanionObject.INSTANCE;
        String strTrimEnd = String.format(Locale.US, "%." + iCoerceIn + "f", Arrays.copyOf(new Object[]{Double.valueOf(value)}, 1));
        Intrinsics.checkNotNullExpressionValue(strTrimEnd, "format(...)");
        if (StringsKt.contains$default(strTrimEnd, '.', false, 2, (Object) null)) {
            strTrimEnd = StringsKt.trimEnd(StringsKt.trimEnd(strTrimEnd, new char[]{'0'}), new char[]{'.'});
        }
        String str2 = strTrimEnd;
        return str2.length() != 0 ? str2 : "0";
    }

    public final String fingerprint$MajsoulHookProbe_arm64Release(String value) {
        Intrinsics.checkNotNullParameter(value, "value");
        if (value.length() == 0) {
            return "!0";
        }
        byte[] bytes = value.getBytes(Charsets.UTF_8);
        Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
        int i = -2128831035;
        for (byte b : bytes) {
            i = (i ^ (b & 255)) * 16777619;
        }
        return "!" + Integer.toHexString(i);
    }

    public final String sanitizeText(String text) {
        Intrinsics.checkNotNullParameter(text, "text");
        String strReplace = new Regex("\\s+").replace(StringsKt.trim(text).toString(), " ");
        if (strReplace.length() > 160) {
            return StringsKt.take(strReplace, 160) + "+";
        }
        return !new Regex("[A-Za-z0-9 _./()：:,+|=;!\\-]{1,160}").matches(strReplace) ? fingerprint$MajsoulHookProbe_arm64Release(strReplace) : strReplace;
    }
}
