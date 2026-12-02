package com.yefeng.majmax.hookprobe.manager;

import java.text.DateFormat;
import java.util.Date;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import org.json.JSONObject;

/* JADX INFO: compiled from: DiagnosticsStore.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0019\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0081\b\u0018\u00002\u00020\u0001BA\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0005\u0012\u0006\u0010\b\u001a\u00020\u0005\u0012\u0006\u0010\t\u001a\u00020\u0005\u0012\b\b\u0002\u0010\n\u001a\u00020\u000b¢\u0006\u0004\b\f\u0010\rJ\t\u0010\u001c\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001d\u001a\u00020\u0005HÆ\u0003J\t\u0010\u001e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001f\u001a\u00020\u0005HÆ\u0003J\t\u0010 \u001a\u00020\u0005HÆ\u0003J\t\u0010!\u001a\u00020\u0005HÆ\u0003J\t\u0010\"\u001a\u00020\u000bHÆ\u0003JO\u0010#\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00032\b\b\u0002\u0010\u0007\u001a\u00020\u00052\b\b\u0002\u0010\b\u001a\u00020\u00052\b\b\u0002\u0010\t\u001a\u00020\u00052\b\b\u0002\u0010\n\u001a\u00020\u000bHÆ\u0001J\u0013\u0010$\u001a\u00020%2\b\u0010&\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010'\u001a\u00020(HÖ\u0001J\t\u0010)\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u000fR\u0011\u0010\u0007\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0011R\u0011\u0010\b\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0011R\u0011\u0010\t\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0011R\u0011\u0010\n\u001a\u00020\u000b¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017R\u0011\u0010\u0018\u001a\u00020\u00058F¢\u0006\u0006\u001a\u0004\b\u0019\u0010\u0011R\u0011\u0010\u001a\u001a\u00020\u00058F¢\u0006\u0006\u001a\u0004\b\u001b\u0010\u0011¨\u0006*"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;", "", "timeUtcMs", "", "session", "", "seq", "level", "component", "code", "fields", "Lorg/json/JSONObject;", "<init>", "(JLjava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V", "getTimeUtcMs", "()J", "getSession", "()Ljava/lang/String;", "getSeq", "getLevel", "getComponent", "getCode", "getFields", "()Lorg/json/JSONObject;", "displayTime", "getDisplayTime", "summary", "getSummary", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "copy", "equals", "", "other", "hashCode", "", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final /* data */ class DiagnosticRecord {
    public static final int $stable = 8;
    private final String code;
    private final String component;
    private final JSONObject fields;
    private final String level;
    private final long seq;
    private final String session;
    private final long timeUtcMs;

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final long getTimeUtcMs() {
        return this.timeUtcMs;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getSession() {
        return this.session;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final long getSeq() {
        return this.seq;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getLevel() {
        return this.level;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getComponent() {
        return this.component;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final String getCode() {
        return this.code;
    }

    /* JADX INFO: renamed from: component7, reason: from getter */
    public final JSONObject getFields() {
        return this.fields;
    }

    public final DiagnosticRecord copy(long timeUtcMs, String session, long seq, String level, String component, String code, JSONObject fields) {
        Intrinsics.checkNotNullParameter(session, "session");
        Intrinsics.checkNotNullParameter(level, "level");
        Intrinsics.checkNotNullParameter(component, "component");
        Intrinsics.checkNotNullParameter(code, "code");
        Intrinsics.checkNotNullParameter(fields, "fields");
        return new DiagnosticRecord(timeUtcMs, session, seq, level, component, code, fields);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof DiagnosticRecord)) {
            return false;
        }
        DiagnosticRecord diagnosticRecord = (DiagnosticRecord) other;
        return this.timeUtcMs == diagnosticRecord.timeUtcMs && Intrinsics.areEqual(this.session, diagnosticRecord.session) && this.seq == diagnosticRecord.seq && Intrinsics.areEqual(this.level, diagnosticRecord.level) && Intrinsics.areEqual(this.component, diagnosticRecord.component) && Intrinsics.areEqual(this.code, diagnosticRecord.code) && Intrinsics.areEqual(this.fields, diagnosticRecord.fields);
    }

    public int hashCode() {
        return (((((((((((Long.hashCode(this.timeUtcMs) * 31) + this.session.hashCode()) * 31) + Long.hashCode(this.seq)) * 31) + this.level.hashCode()) * 31) + this.component.hashCode()) * 31) + this.code.hashCode()) * 31) + this.fields.hashCode();
    }

    public String toString() {
        return "DiagnosticRecord(timeUtcMs=" + this.timeUtcMs + ", session=" + this.session + ", seq=" + this.seq + ", level=" + this.level + ", component=" + this.component + ", code=" + this.code + ", fields=" + this.fields + ")";
    }

    public DiagnosticRecord(long j, String str, long j2, String str2, String str3, String str4, JSONObject jSONObject) {
        Intrinsics.checkNotNullParameter(str, "session");
        Intrinsics.checkNotNullParameter(str2, "level");
        Intrinsics.checkNotNullParameter(str3, "component");
        Intrinsics.checkNotNullParameter(str4, "code");
        Intrinsics.checkNotNullParameter(jSONObject, "fields");
        this.timeUtcMs = j;
        this.session = str;
        this.seq = j2;
        this.level = str2;
        this.component = str3;
        this.code = str4;
        this.fields = jSONObject;
    }

    public final long getTimeUtcMs() {
        return this.timeUtcMs;
    }

    public final String getSession() {
        return this.session;
    }

    public final long getSeq() {
        return this.seq;
    }

    public final String getLevel() {
        return this.level;
    }

    public final String getComponent() {
        return this.component;
    }

    public final String getCode() {
        return this.code;
    }

    public /* synthetic */ DiagnosticRecord(long j, String str, long j2, String str2, String str3, String str4, JSONObject jSONObject, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(j, str, j2, str2, str3, str4, (i & 64) != 0 ? new JSONObject() : jSONObject);
    }

    public final JSONObject getFields() {
        return this.fields;
    }

    public final String getDisplayTime() {
        String str = DateFormat.getDateTimeInstance(2, 2).format(new Date(this.timeUtcMs));
        Intrinsics.checkNotNullExpressionValue(str, "format(...)");
        return str;
    }

    public final String getSummary() {
        String lowerCase = StringsKt.replace$default(this.code, '_', ' ', false, 4, (Object) null).toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        if (lowerCase.length() <= 0) {
            return lowerCase;
        }
        StringBuilder sb = new StringBuilder();
        String strValueOf = String.valueOf(lowerCase.charAt(0));
        Intrinsics.checkNotNull(strValueOf, "null cannot be cast to non-null type java.lang.String");
        String upperCase = strValueOf.toUpperCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
        StringBuilder sbAppend = sb.append((Object) upperCase);
        String strSubstring = lowerCase.substring(1);
        Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
        return sbAppend.append(strSubstring).toString();
    }
}
