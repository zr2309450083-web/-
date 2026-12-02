package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Set;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.SetsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: GeometryTrace.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\"\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0005\bÁ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0010\u001a\u00020\u00112\b\u0010\u000e\u001a\u0004\u0018\u00010\u000fJ\u0006\u0010\u0012\u001a\u00020\u0011J\u0016\u0010\u0013\u001a\u00020\u00112\u0006\u0010\u0014\u001a\u00020\t2\u0006\u0010\u0015\u001a\u00020\tR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u0014\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\t0\bX\u0082\u0004¢\u0006\u0002\n\u0000R*\u0010\n\u001a\u001e\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\u00050\u000bj\u000e\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\u0005`\fX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u000fX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u0016"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;", "", "<init>", "()V", "MAX_TOTAL", "", "MAX_PER_CODE", "structuredKeys", "", "", "counts", "Ljava/util/HashMap;", "Lkotlin/collections/HashMap;", "total", "context", "Landroid/content/Context;", "bind", "", "reset", "note", "code", "detail", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class GeometryTrace {
    private static final int MAX_PER_CODE = 16;
    private static final int MAX_TOTAL = 96;
    private static Context context;
    private static int total;
    public static final GeometryTrace INSTANCE = new GeometryTrace();
    private static final Set<String> structuredKeys = SetsKt.setOf(new String[]{"kept", "rejected", "ambiguous", "missing", "placed", "hand", "views", "hints", "screenW", "screenH", "overlayW", "overlayH", "open", "baida", "invalid", "ortho", "behind", "minNx", "maxNx", "minNy", "maxNy", "sample", "tiles", "order", "reds", "views_n", "cam", "cams", "pairs", "frame", "targets", "sourceW", "sourceH", "frameOrigin", "viewport", "assetVersion", "anchor", "cardH", "off", "badgeH", "gap", "top", "skipped", "frameH"});
    private static final HashMap<String, Integer> counts = new HashMap<>();
    public static final int $stable = 8;

    private GeometryTrace() {
    }

    public final void bind(Context context2) {
        context = context2 != null ? context2.getApplicationContext() : null;
    }

    public final void reset() {
        counts.clear();
        total = 0;
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public final void note(String code, String detail) throws JSONException {
        Intrinsics.checkNotNullParameter(code, "code");
        Intrinsics.checkNotNullParameter(detail, "detail");
        Context context2 = context;
        if (context2 != null && total < MAX_TOTAL) {
            HashMap<String, Integer> map = counts;
            Integer num = map.get(code);
            int iIntValue = num != null ? num.intValue() : 0;
            if (iIntValue >= 16) {
                return;
            }
            int i = iIntValue + 1;
            map.put(code, Integer.valueOf(i));
            total++;
            JSONObject jSONObject = new JSONObject();
            ArrayList arrayList = new ArrayList();
            for (String str : StringsKt.split$default(detail, new char[]{';'}, false, 0, 6, (Object) null)) {
                String str2 = str;
                if (str2.length() != 0) {
                    int iIndexOf$default = StringsKt.indexOf$default(str2, '=', 0, false, 6, (Object) null);
                    if (iIndexOf$default > 0) {
                        Set<String> set = structuredKeys;
                        String strSubstring = str.substring(0, iIndexOf$default);
                        Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                        if (set.contains(strSubstring)) {
                            String strSubstring2 = str.substring(0, iIndexOf$default);
                            Intrinsics.checkNotNullExpressionValue(strSubstring2, "substring(...)");
                            String strSubstring3 = str.substring(iIndexOf$default + 1);
                            Intrinsics.checkNotNullExpressionValue(strSubstring3, "substring(...)");
                            Integer intOrNull = StringsKt.toIntOrNull(strSubstring3);
                            Object obj = strSubstring3;
                            if (intOrNull != null) {
                                obj = intOrNull;
                            }
                            jSONObject.put(strSubstring2, obj);
                        }
                    }
                    Boolean.valueOf(arrayList.add(str));
                }
            }
            if (!arrayList.isEmpty()) {
                jSONObject.put("reason", StringsKt.take(CollectionsKt.joinToString$default(arrayList, " ", (CharSequence) null, (CharSequence) null, 0, (CharSequence) null, (Function1) null, 62, (Object) null), 120));
            }
            jSONObject.put("count", i);
            try {
                Result.Companion companion = Result.INSTANCE;
                GeometryTrace geometryTrace = this;
                DiagnosticsStore.INSTANCE.appendAssistant(context2, "INFO", "assistant.hint", code, jSONObject);
                Result.m3584constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                Result.m3584constructorimpl(ResultKt.createFailure(th));
            }
        }
    }
}
