package com.yefeng.majmax.hookprobe.manager;

import android.content.ClipData;
import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ProviderInfo;
import android.net.Uri;
import android.os.Build;
import android.provider.MediaStore;
import androidx.core.app.NotificationCompat;
import androidx.core.content.FileProvider;
import androidx.core.os.EnvironmentCompat;
import com.wind.meditor.utils.NodeValue;
import com.yefeng.majmax.hookprobe.BuildConfig;
import com.yefeng.majmax.hookprobe.GameClients;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.charset.Charset;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Comparator;
import java.util.Date;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.TimeZone;
import java.util.UUID;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.ArrayDeque;
import kotlin.collections.CollectionsKt;
import kotlin.collections.SetsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.io.ByteStreamsKt;
import kotlin.io.CloseableKt;
import kotlin.io.FilesKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.ArrayIteratorKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.sequences.SequencesKt;
import kotlin.text.Charsets;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: DiagnosticsStore.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000~\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\t\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0012\n\u0002\b\u0003\n\u0002\u0010\"\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u001e\bÁ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\u001aH\u0002J\"\u0010\u001b\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001c\u001a\u00020\u001d2\b\b\u0002\u0010\u001e\u001a\u00020\u0007H\u0002J0\u0010\u001f\u001a\u00020 2\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010!\u001a\u00020\u000e2\u0006\u0010\"\u001a\u00020\u000e2\u0006\u0010#\u001a\u00020\u000e2\b\b\u0002\u0010$\u001a\u00020%J\u0016\u0010&\u001a\u00020\u00052\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010'\u001a\u00020\u000eJ\u001c\u0010(\u001a\b\u0012\u0004\u0012\u00020*0)2\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001c\u001a\u00020\u001dJ\u0018\u0010+\u001a\u0004\u0018\u00010*2\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001c\u001a\u00020\u001dJ\u001a\u0010,\u001a\u00020 2\u0006\u0010\u0019\u001a\u00020\u001a2\n\b\u0002\u0010\u001c\u001a\u0004\u0018\u00010\u001dJ\u001d\u0010-\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\u001a2\b\u0010.\u001a\u0004\u0018\u00010\u0005¢\u0006\u0002\u0010/J\u0015\u00100\u001a\u00020\u000e2\u0006\u00101\u001a\u00020\u0005H\u0000¢\u0006\u0002\b2J\"\u00103\u001a\u00020\u00052\f\u00104\u001a\b\u0012\u0004\u0012\u00020*0)2\f\u00105\u001a\b\u0012\u0004\u0012\u00020*0)J\u000e\u00106\u001a\u00020 2\u0006\u0010\u0019\u001a\u00020\u001aJ\u0016\u00107\u001a\u0002082\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u00109\u001a\u00020\u0018J\u001d\u0010:\u001a\u00020 2\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010;\u001a\u00020<H\u0000¢\u0006\u0002\b=J\u000e\u0010>\u001a\u00020?2\u0006\u0010\u0019\u001a\u00020\u001aJ \u0010@\u001a\u0004\u0018\u00010<2\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010A\u001a\u00020\u00182\u0006\u0010B\u001a\u00020\u000eJ \u0010C\u001a\u00020 2\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001c\u001a\u00020\u001d2\u0006\u0010D\u001a\u00020*H\u0002J\u0010\u0010E\u001a\u00020%2\u0006\u0010D\u001a\u00020*H\u0002J\u001a\u0010F\u001a\u0004\u0018\u00010*2\u0006\u0010G\u001a\u00020%2\u0006\u0010\u001c\u001a\u00020\u001dH\u0002J\u0010\u0010H\u001a\u00020%2\u0006\u0010I\u001a\u00020%H\u0002Jc\u0010J\u001a\u00020 2\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010#\u001a\u00020\u000e2\u0006\u0010K\u001a\u00020\u000e2\u0006\u0010L\u001a\u00020\u000e2\b\b\u0002\u0010M\u001a\u00020\u000e2\n\b\u0002\u0010N\u001a\u0004\u0018\u00010?2\n\b\u0002\u0010O\u001a\u0004\u0018\u00010?2\n\b\u0002\u0010P\u001a\u0004\u0018\u00010?2\b\b\u0002\u0010Q\u001a\u00020\u0007¢\u0006\u0002\u0010RJ\u0010\u0010V\u001a\u00020\u00072\u0006\u0010W\u001a\u00020\u000eH\u0002J\u0010\u0010X\u001a\u00020\u000e2\u0006\u0010G\u001a\u00020\u000eH\u0002J\u0010\u0010Y\u001a\u00020\u000e2\u0006\u0010G\u001a\u00020\u000eH\u0002J\u0010\u0010Z\u001a\u00020\u000e2\u0006\u0010G\u001a\u00020\u000eH\u0002J\u0018\u0010[\u001a\u00020\u000e2\u0006\u0010G\u001a\u00020\u000e2\u0006\u0010\"\u001a\u00020\u000eH\u0002J\u0010\u0010\\\u001a\u00020 2\u0006\u0010\u0019\u001a\u00020\u001aH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u0014\u0010\b\u001a\u00020\tX\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0014\u0010\f\u001a\b\u0012\u0004\u0012\u00020\u000e0\rX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u000f\u001a\b\u0012\u0004\u0012\u00020\u000e0\rX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0010\u001a\b\u0012\u0004\u0012\u00020\u000e0\rX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0011\u001a\b\u0012\u0004\u0012\u00020\u000e0\rX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\u000e0\rX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0015\u001a\b\u0012\u0004\u0012\u00020\u000e0\rX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0016\u001a\b\u0012\u0004\u0012\u00020\u000e0\rX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010S\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010T\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010U\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000¨\u0006]"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;", "", "<init>", "()V", "MAX_FILE_BYTES", "", "FILE_COUNT", "", "ZIP_HEADER", "", "getZIP_HEADER$MajsoulHookProbe_arm64Release", "()[B", "hookCodes", "", "", "hintCodes", "autoplayCodes", "levels", "managerCodes", "structuredCode", "Lkotlin/text/Regex;", "components", "allowedFieldNames", "directory", "Ljava/io/File;", "context", "Landroid/content/Context;", "logFile", "kind", "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticKind;", "index", "appendAssistant", "", "level", "component", "code", "fields", "Lorg/json/JSONObject;", "acceptHookBatch", "payload", "read", "", "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;", "latest", "clear", "packageZip", "rangeMs", "(Landroid/content/Context;Ljava/lang/Long;)Ljava/io/File;", "exportFileName", "nowUtcMs", "exportFileName$MajsoulHookProbe_arm64Release", "estimateBytes", "hook", "assistant", "cleanExpiredExports", "shareIntent", "Landroid/content/Intent;", "file", "verifyReadableArchive", "uri", "Landroid/net/Uri;", "verifyReadableArchive$MajsoulHookProbe_arm64Release", "canShare", "", "saveToDownloads", "zip", "displayName", "append", "record", "encode", "parseAndSanitize", "value", "safeFields", "source", "appendAutoplay", "stage", "detail", "ackId", "wire", "submitted", "accepted", "suppressed", "(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;I)V", "AUTO_REASON_LIMIT", "CAMERAS_LIMIT", "ACK_ID_LIMIT", "fieldLimit", "key", "safeLevel", "safeComponent", "safeCode", "managerCode", "migrateLegacy", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class DiagnosticsStore {
    private static final int ACK_ID_LIMIT = 96;
    private static final int AUTO_REASON_LIMIT = 512;
    private static final int CAMERAS_LIMIT = 320;
    private static final int FILE_COUNT = 4;
    private static final long MAX_FILE_BYTES = 1048576;
    public static final DiagnosticsStore INSTANCE = new DiagnosticsStore();
    private static final byte[] ZIP_HEADER = {80, 75, 3, 4};
    private static final Set<String> hookCodes = SetsKt.setOf(new String[]{"MODULE_LOADED", "NATIVE_LOADED", "NATIVE_LOAD_FAILED", "ACTIVITY_HOOK_INSTALLED", "TOP_CONTROL_READY", "HOST_BIND_ATTEMPT", "HOST_BIND_ACCEPTED", "HOST_BIND_FAILED", "HOST_BIND_CONNECTED", "HOST_BIND_ACK", "HOST_BIND_RECOVERED", "HOST_WAKE_REQUESTED", "HOST_WAKE_FAILED", "ATTACH", "DISPLAY_DECIDED", "ACTIVITY_HOOK_FAILED", "CONFIG_STARTED", "CONFIGURED", "CONFIG_FAILED", "CAPTURE_ENDPOINT_READY", "CAPTURE_ENDPOINT_LOST", "LOG_DROPPED", "HOOK_BATCH_REJECTED"});
    private static final Set<String> hintCodes = SetsKt.setOf(new String[]{"HOOK_COORDS", "HAND_SHAPE", "BADGE_PARTIAL", "BADGE_HIDDEN", "GAME_GEOMETRY", "HINT_ORDER", "COORD_UNSTABLE", "BADGE_PLACED"});
    private static final Set<String> autoplayCodes = SetsKt.setOf(new String[]{"ENABLED", "QUEUED", "HANDOVER", "PAUSED", "WAITING", "GAME_WAITING", "GAME_SUBMITTED", "SERVER_ACCEPTED", "UPLINK_CONFIRMED", "GAME_REJECTED", "GAME_REJECTED_REPEAT", "ACK_UNMATCHED", "ACK_UNMATCHED_REPEAT", "ACK_OVERSIZE", "CLAIM_PROBE", "ROUND_CONTINUED", "RESYNC_REQUESTED", "GAME_RELAUNCHED", "GAME_RELAUNCH_FAILED", "RESULT_NEXT_INVOKED", "RESULT_AGAIN_INVOKED", "RESULT_CONFIRMATION_INVOKED", "RESULT_MANUAL_CANCEL", "RESULT_MANUAL_CONFIRM", "RESULT_PAUSED", "RESULT_FAILED", "RESULT_CONFIRMED", "RESULT_STEP_TIMEOUT", "RESULT_CONFIRMATION_TIMEOUT"});
    private static final Set<String> levels = SetsKt.setOf(new String[]{"DEBUG", "INFO", "WARN", "ERROR"});
    private static final Set<String> managerCodes = SetsKt.setOf(new String[]{"EXPORT_FAILED", "EXPORT_SHARE_UNAVAILABLE", "EXPORT_SAVED", "EXPORT_SHARED", "EXPORT_INTENT_UNAVAILABLE", "EXPORT_URI_UNREADABLE", "EXPORT_STARTED", "MANAGER_ACTION", "GAME_LAUNCH_REQUESTED", "DIAGNOSTICS_REFRESH", "GAME_SETTINGS_OPENED"});
    private static final Regex structuredCode = new Regex("[A-Z][A-Z0-9]*(_[A-Z0-9]+)+");
    private static final Set<String> components = SetsKt.setOf(new String[]{"hook.topcontrol", "hook.binding", "hook.display", "hook.entry", "hook.native", "hook.capture", "assistant.service", "assistant.model", "assistant.engine", "assistant.autoplay", "assistant.rematch", "assistant.hint", "manager"});
    private static final Set<String> allowedFieldNames = SetsKt.setOf(new String[]{"api", "moduleVersion", "count", "reason", "importId", "stage", "format", "bytes", "elapsedMs", "nativeStatus", "errorClass", "errorMessage", NotificationCompat.CATEGORY_EVENT, "kept", "rejected", "ambiguous", "missing", "placed", "hand", "views", "hints", "screenW", "screenH", "overlayW", "overlayH", "open", "baida", "invalid", "ortho", "tiles", "order", "reds", "behind", "minNx", "maxNx", "minNy", "maxNy", "sample", "views_n", "cam", "cams", "pairs", "frame", "targets", "sourceW", "sourceH", "frameOrigin", "viewport", "anchor", "cardH", "off", "badgeH", "gap", "top", "skipped", "frameH", "assetVersion", "stage", "ack_id", "wire", "submitted", "accepted", "suppressed"});
    public static final int $stable = 8;

    private DiagnosticsStore() {
    }

    public final byte[] getZIP_HEADER$MajsoulHookProbe_arm64Release() {
        return ZIP_HEADER;
    }

    private final File directory(Context context) {
        return new File(context.getFilesDir(), "diagnostics");
    }

    static /* synthetic */ File logFile$default(DiagnosticsStore diagnosticsStore, Context context, DiagnosticKind diagnosticKind, int i, int i2, Object obj) {
        if ((i2 & 4) != 0) {
            i = 1;
        }
        return diagnosticsStore.logFile(context, diagnosticKind, i);
    }

    private final File logFile(Context context, DiagnosticKind kind, int index) {
        return new File(directory(context), kind.getFilename() + "-" + index + ".jsonl");
    }

    public static /* synthetic */ void appendAssistant$default(DiagnosticsStore diagnosticsStore, Context context, String str, String str2, String str3, JSONObject jSONObject, int i, Object obj) {
        if ((i & 16) != 0) {
            jSONObject = new JSONObject();
        }
        diagnosticsStore.appendAssistant(context, str, str2, str3, jSONObject);
    }

    public final synchronized void appendAssistant(Context context, String level, String component, String code, JSONObject fields) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(level, "level");
        Intrinsics.checkNotNullParameter(component, "component");
        Intrinsics.checkNotNullParameter(code, "code");
        Intrinsics.checkNotNullParameter(fields, "fields");
        String strSafeComponent = safeComponent(component);
        append(context, DiagnosticKind.Assistant, new DiagnosticRecord(System.currentTimeMillis(), "manager", System.nanoTime(), safeLevel(level), strSafeComponent, managerCode(code, strSafeComponent), safeFields(fields)));
    }

    public final synchronized long acceptHookBatch(Context context, String payload) {
        Object objM3584constructorimpl;
        JSONArray jSONArray;
        int i;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(payload, "payload");
        try {
            Result.Companion companion = Result.INSTANCE;
            DiagnosticsStore diagnosticsStore = this;
            objM3584constructorimpl = Result.m3584constructorimpl(new JSONArray(payload));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = null;
        }
        JSONArray jSONArray2 = (JSONArray) objM3584constructorimpl;
        if (jSONArray2 == null) {
            return 0L;
        }
        if (jSONArray2.length() <= 64) {
            byte[] bytes = payload.getBytes(Charsets.UTF_8);
            Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
            if (bytes.length <= 65536) {
                HashSet hashSet = SequencesKt.toHashSet(SequencesKt.map(CollectionsKt.asSequence(read(context, DiagnosticKind.Hook)), new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.DiagnosticsStore$$ExternalSyntheticLambda1
                    public final Object invoke(Object obj) {
                        return DiagnosticsStore.acceptHookBatch$lambda$1((DiagnosticRecord) obj);
                    }
                }));
                int length = jSONArray2.length();
                int i2 = 0;
                long jMax = 0;
                long jMax2 = 0;
                while (i2 < length) {
                    JSONObject jSONObjectOptJSONObject = jSONArray2.optJSONObject(i2);
                    if (jSONObjectOptJSONObject != null && jSONObjectOptJSONObject.optInt("schema", -1) == 1) {
                        String strOptString = jSONObjectOptJSONObject.optString("session");
                        Intrinsics.checkNotNull(strOptString);
                        if (!new Regex("[A-Fa-f0-9-]{16,64}").matches(strOptString)) {
                            strOptString = null;
                        }
                        if (strOptString != null) {
                            Long lValueOf = Long.valueOf(jSONObjectOptJSONObject.optLong("seq", -1L));
                            if (lValueOf.longValue() < 0) {
                                lValueOf = null;
                            }
                            if (lValueOf != null) {
                                long jLongValue = lValueOf.longValue();
                                String strOptString2 = jSONObjectOptJSONObject.optString("code");
                                if (hookCodes.contains(strOptString2)) {
                                    String strOptString3 = jSONObjectOptJSONObject.optString("component");
                                    jSONArray = jSONArray2;
                                    if (components.contains(strOptString3)) {
                                        jMax2 = Math.max(jMax2, jLongValue);
                                        i = length;
                                        if (!hashSet.contains(strOptString + ":" + jLongValue)) {
                                            String strOptString4 = jSONObjectOptJSONObject.optString("level");
                                            Long lValueOf2 = Long.valueOf(jSONObjectOptJSONObject.optLong("timeUtcMs"));
                                            if (lValueOf2.longValue() <= 0) {
                                                lValueOf2 = null;
                                            }
                                            long jLongValue2 = lValueOf2 != null ? lValueOf2.longValue() : System.currentTimeMillis();
                                            Intrinsics.checkNotNull(strOptString4);
                                            String strSafeLevel = safeLevel(strOptString4);
                                            Intrinsics.checkNotNull(strOptString3);
                                            String strSafeComponent = safeComponent(strOptString3);
                                            Intrinsics.checkNotNull(strOptString2);
                                            JSONObject jSONObjectOptJSONObject2 = jSONObjectOptJSONObject.optJSONObject("fields");
                                            if (jSONObjectOptJSONObject2 == null) {
                                                jSONObjectOptJSONObject2 = new JSONObject();
                                            }
                                            append(context, DiagnosticKind.Hook, new DiagnosticRecord(jLongValue2, strOptString, jLongValue, strSafeLevel, strSafeComponent, strOptString2, safeFields(jSONObjectOptJSONObject2)));
                                            hashSet.add(strOptString + ":" + jLongValue);
                                            jMax = Math.max(jMax, jLongValue);
                                        }
                                    }
                                }
                                i = length;
                            }
                        }
                        jSONArray = jSONArray2;
                        i = length;
                    } else {
                        jSONArray = jSONArray2;
                        i = length;
                    }
                    i2++;
                    length = i;
                    jSONArray2 = jSONArray;
                }
                return Math.max(jMax, jMax2);
            }
        }
        return 0L;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String acceptHookBatch$lambda$1(DiagnosticRecord diagnosticRecord) {
        Intrinsics.checkNotNullParameter(diagnosticRecord, "it");
        return diagnosticRecord.getSession() + ":" + diagnosticRecord.getSeq();
    }

    public final synchronized List<DiagnosticRecord> read(Context context, final DiagnosticKind kind) {
        final ArrayList arrayList;
        final Comparator comparator;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(kind, "kind");
        migrateLegacy(context);
        arrayList = new ArrayList();
        for (int i = 4; i > 0; i--) {
            File fileLogFile = logFile(context, kind, i);
            if (!fileLogFile.isFile()) {
                fileLogFile = null;
            }
            if (fileLogFile != null) {
                FilesKt.forEachLine$default(fileLogFile, (Charset) null, new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.DiagnosticsStore$$ExternalSyntheticLambda5
                    public final Object invoke(Object obj) {
                        return DiagnosticsStore.read$lambda$7(arrayList, kind, (String) obj);
                    }
                }, 1, (Object) null);
            }
        }
        comparator = new Comparator() { // from class: com.yefeng.majmax.hookprobe.manager.DiagnosticsStore$read$$inlined$compareBy$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                return ComparisonsKt.compareValues(Long.valueOf(((DiagnosticRecord) t).getTimeUtcMs()), Long.valueOf(((DiagnosticRecord) t2).getTimeUtcMs()));
            }
        };
        return CollectionsKt.sortedWith(arrayList, new Comparator() { // from class: com.yefeng.majmax.hookprobe.manager.DiagnosticsStore$read$$inlined$thenBy$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                int iCompare = comparator.compare(t, t2);
                return iCompare != 0 ? iCompare : ComparisonsKt.compareValues(Long.valueOf(((DiagnosticRecord) t).getSeq()), Long.valueOf(((DiagnosticRecord) t2).getSeq()));
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit read$lambda$7(List list, DiagnosticKind diagnosticKind, String str) {
        Object objM3584constructorimpl;
        Intrinsics.checkNotNullParameter(str, "line");
        DiagnosticsStore diagnosticsStore = INSTANCE;
        try {
            Result.Companion companion = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(diagnosticsStore.parseAndSanitize(new JSONObject(str), diagnosticKind));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = null;
        }
        DiagnosticRecord diagnosticRecord = (DiagnosticRecord) objM3584constructorimpl;
        if (diagnosticRecord != null) {
            list.add(diagnosticRecord);
        }
        return Unit.INSTANCE;
    }

    public final synchronized DiagnosticRecord latest(Context context, final DiagnosticKind kind) {
        final Ref.ObjectRef objectRef;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(kind, "kind");
        migrateLegacy(context);
        objectRef = new Ref.ObjectRef();
        for (int i = 4; i > 0; i--) {
            File fileLogFile = logFile(context, kind, i);
            if (!fileLogFile.isFile()) {
                fileLogFile = null;
            }
            if (fileLogFile != null) {
                FilesKt.forEachLine$default(fileLogFile, (Charset) null, new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.DiagnosticsStore$$ExternalSyntheticLambda2
                    public final Object invoke(Object obj) {
                        return DiagnosticsStore.latest$lambda$12(objectRef, kind, (String) obj);
                    }
                }, 1, (Object) null);
            }
        }
        return (DiagnosticRecord) objectRef.element;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit latest$lambda$12(Ref.ObjectRef objectRef, DiagnosticKind diagnosticKind, String str) {
        Object objM3584constructorimpl;
        Intrinsics.checkNotNullParameter(str, "line");
        DiagnosticsStore diagnosticsStore = INSTANCE;
        try {
            Result.Companion companion = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(diagnosticsStore.parseAndSanitize(new JSONObject(str), diagnosticKind));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = null;
        }
        DiagnosticRecord diagnosticRecord = (DiagnosticRecord) objM3584constructorimpl;
        if (diagnosticRecord == null) {
            return Unit.INSTANCE;
        }
        DiagnosticRecord diagnosticRecord2 = (DiagnosticRecord) objectRef.element;
        if (diagnosticRecord2 == null || diagnosticRecord.getTimeUtcMs() > diagnosticRecord2.getTimeUtcMs() || (diagnosticRecord.getTimeUtcMs() == diagnosticRecord2.getTimeUtcMs() && diagnosticRecord.getSeq() >= diagnosticRecord2.getSeq())) {
            objectRef.element = diagnosticRecord;
        }
        return Unit.INSTANCE;
    }

    public static /* synthetic */ void clear$default(DiagnosticsStore diagnosticsStore, Context context, DiagnosticKind diagnosticKind, int i, Object obj) {
        if ((i & 2) != 0) {
            diagnosticKind = null;
        }
        diagnosticsStore.clear(context, diagnosticKind);
    }

    public final synchronized void clear(Context context, DiagnosticKind kind) {
        List<DiagnosticKind> entries;
        Intrinsics.checkNotNullParameter(context, "context");
        migrateLegacy(context);
        if (kind == null || (entries = CollectionsKt.listOf(kind)) == null) {
            entries = DiagnosticKind.getEntries();
        }
        for (DiagnosticKind diagnosticKind : entries) {
            for (int i = 1; i < 5; i++) {
                File fileLogFile = logFile(context, diagnosticKind, i);
                if (fileLogFile.exists() && !fileLogFile.delete()) {
                    throw new IllegalStateException("部分日志未能清理，请重试".toString());
                }
            }
        }
    }

    public final File packageZip(Context context, Long rangeMs) throws JSONException {
        String str;
        Object objM3584constructorimpl;
        Long lValueOf;
        Long lValueOf2;
        Object objM3584constructorimpl2;
        Intrinsics.checkNotNullParameter(context, "context");
        long jCurrentTimeMillis = System.currentTimeMillis();
        List<DiagnosticRecord> list = read(context, DiagnosticKind.Hook);
        ArrayList arrayList = new ArrayList();
        for (Object obj : list) {
            DiagnosticRecord diagnosticRecord = (DiagnosticRecord) obj;
            if (rangeMs == null || jCurrentTimeMillis - diagnosticRecord.getTimeUtcMs() <= rangeMs.longValue()) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = arrayList;
        List<DiagnosticRecord> list2 = read(context, DiagnosticKind.Assistant);
        ArrayList arrayList3 = new ArrayList();
        for (Object obj2 : list2) {
            DiagnosticRecord diagnosticRecord2 = (DiagnosticRecord) obj2;
            if (rangeMs == null || jCurrentTimeMillis - diagnosticRecord2.getTimeUtcMs() <= rangeMs.longValue()) {
                arrayList3.add(obj2);
            }
        }
        ArrayList arrayList4 = arrayList3;
        File file = new File(context.getCacheDir(), "diagnostics/share");
        file.mkdirs();
        INSTANCE.cleanExpiredExports(context);
        File file2 = new File(file, exportFileName$MajsoulHookProbe_arm64Release(jCurrentTimeMillis));
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("applicationId", context.getPackageName());
        jSONObject.put("appVersion", BuildConfig.VERSION_NAME);
        jSONObject.put(NodeValue.Manifest.VERSION_CODE, 79);
        jSONObject.put("androidApi", Build.VERSION.SDK_INT);
        Object objActive = HostClients.INSTANCE.active(context);
        if (objActive == null) {
            objActive = JSONObject.NULL;
        }
        jSONObject.put("gamePackage", objActive);
        JSONObject jSONObject2 = new JSONObject();
        Iterator it = ArrayIteratorKt.iterator(GameClients.packages());
        while (true) {
            boolean zHasNext = it.hasNext();
            str = EnvironmentCompat.MEDIA_UNKNOWN;
            Object obj3 = "not_installed";
            if (!zHasNext) {
                break;
            }
            String str2 = (String) it.next();
            try {
                Result.Companion companion = Result.INSTANCE;
                String str3 = context.getPackageManager().getPackageInfo(str2, 0).versionName;
                if (str3 != null) {
                    str = str3;
                }
                objM3584constructorimpl2 = Result.m3584constructorimpl(str);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM3584constructorimpl2 = Result.m3584constructorimpl(ResultKt.createFailure(th));
            }
            if (!Result.m3590isFailureimpl(objM3584constructorimpl2)) {
                obj3 = objM3584constructorimpl2;
            }
            jSONObject2.put(str2, obj3);
        }
        Unit unit = Unit.INSTANCE;
        jSONObject.put("gameVersions", jSONObject2);
        try {
            Result.Companion companion3 = Result.INSTANCE;
            String strActive = HostClients.INSTANCE.active(context);
            if (strActive == null) {
                throw new IllegalStateException("Required value was null.".toString());
            }
            String str4 = context.getPackageManager().getPackageInfo(strActive, 0).versionName;
            if (str4 != null) {
                str = str4;
            }
            objM3584constructorimpl = Result.m3584constructorimpl(str);
            jSONObject.put("gameVersion", Result.m3590isFailureimpl(objM3584constructorimpl) ? "not_installed" : objM3584constructorimpl);
            jSONObject.put("exportedAtUtcMs", jCurrentTimeMillis);
            jSONObject.put("rangeMs", rangeMs == null ? JSONObject.NULL : rangeMs);
            jSONObject.put("hookEntries", arrayList2.size());
            jSONObject.put("assistantEntries", arrayList4.size());
            ArrayList arrayList5 = arrayList2;
            ArrayList arrayList6 = arrayList4;
            Iterator it2 = CollectionsKt.plus(arrayList5, arrayList6).iterator();
            if (it2.hasNext()) {
                lValueOf = Long.valueOf(((DiagnosticRecord) it2.next()).getTimeUtcMs());
                while (it2.hasNext()) {
                    Long lValueOf3 = Long.valueOf(((DiagnosticRecord) it2.next()).getTimeUtcMs());
                    if (lValueOf.compareTo(lValueOf3) > 0) {
                        lValueOf = lValueOf3;
                    }
                }
            } else {
                lValueOf = null;
            }
            Long l = lValueOf;
            if (l == null) {
                l = JSONObject.NULL;
            }
            jSONObject.put("oldestUtcMs", l);
            Iterator it3 = CollectionsKt.plus(arrayList5, arrayList6).iterator();
            if (it3.hasNext()) {
                lValueOf2 = Long.valueOf(((DiagnosticRecord) it3.next()).getTimeUtcMs());
                while (it3.hasNext()) {
                    Long lValueOf4 = Long.valueOf(((DiagnosticRecord) it3.next()).getTimeUtcMs());
                    if (lValueOf2.compareTo(lValueOf4) < 0) {
                        lValueOf2 = lValueOf4;
                    }
                }
            } else {
                lValueOf2 = null;
            }
            Long l2 = lValueOf2;
            if (l2 == null) {
                l2 = JSONObject.NULL;
            }
            jSONObject.put("newestUtcMs", l2);
            DiagnosticsStore diagnosticsStore = INSTANCE;
            jSONObject.put("rotated", diagnosticsStore.logFile(context, DiagnosticKind.Hook, 2).exists() || diagnosticsStore.logFile(context, DiagnosticKind.Assistant, 2).exists());
            OutputStream fileOutputStream = new FileOutputStream(file2);
            ZipOutputStream zipOutputStream = new ZipOutputStream(fileOutputStream instanceof BufferedOutputStream ? (BufferedOutputStream) fileOutputStream : new BufferedOutputStream(fileOutputStream, 8192));
            try {
                ZipOutputStream zipOutputStream2 = zipOutputStream;
                String string = jSONObject.toString(2);
                Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
                packageZip$lambda$26$entry(zipOutputStream2, "manifest.json", string);
                packageZip$lambda$26$entry(zipOutputStream2, "hook.jsonl", CollectionsKt.joinToString$default(arrayList2, "\n", (CharSequence) null, !arrayList2.isEmpty() ? "\n" : "", 0, (CharSequence) null, new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.DiagnosticsStore$$ExternalSyntheticLambda3
                    public final Object invoke(Object obj4) {
                        return DiagnosticsStore.packageZip$lambda$26$lambda$24((DiagnosticRecord) obj4);
                    }
                }, 26, (Object) null));
                packageZip$lambda$26$entry(zipOutputStream2, "assistant.jsonl", CollectionsKt.joinToString$default(arrayList4, "\n", (CharSequence) null, arrayList4.isEmpty() ? "" : "\n", 0, (CharSequence) null, new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.DiagnosticsStore$$ExternalSyntheticLambda4
                    public final Object invoke(Object obj4) {
                        return DiagnosticsStore.packageZip$lambda$26$lambda$25((DiagnosticRecord) obj4);
                    }
                }, 26, (Object) null));
                packageZip$lambda$26$entry(zipOutputStream2, "README.txt", ManagerLanguageKt.tr(ManagerLanguageState.INSTANCE.getCurrent(), "雀魂 Max Hook 诊断包。仅包含应用产生的结构化事件，不包含原始网络帧、牌局数据、账号信息或模型文件。", "Majsoul Max Hook diagnostic package. Contains only structured events produced by the app; no raw network frames, game data, account information or model files.", "雀魂 Max Hook の診断パッケージです。アプリが生成した構造化イベントのみを含み、生のネットワークフレーム、対局データ、アカウント情報、モデルファイルは含みません。") + "\n");
                Unit unit2 = Unit.INSTANCE;
                CloseableKt.closeFinally(zipOutputStream, (Throwable) null);
                if (file2.length() <= 8388608) {
                    return file2;
                }
                file2.delete();
                throw new IllegalStateException("故障包超过 8 MiB，请缩短导出时间范围".toString());
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    CloseableKt.closeFinally(zipOutputStream, th2);
                    throw th3;
                }
            }
        } catch (Throwable th4) {
            Result.Companion companion4 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th4));
        }
    }

    private static final void packageZip$lambda$26$entry(ZipOutputStream zipOutputStream, String str, String str2) throws IOException {
        zipOutputStream.putNextEntry(new ZipEntry(str));
        byte[] bytes = str2.getBytes(Charsets.UTF_8);
        Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
        zipOutputStream.write(bytes);
        zipOutputStream.closeEntry();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final CharSequence packageZip$lambda$26$lambda$24(DiagnosticRecord diagnosticRecord) {
        Intrinsics.checkNotNullParameter(diagnosticRecord, "it");
        String string = INSTANCE.encode(diagnosticRecord).toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        return string;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final CharSequence packageZip$lambda$26$lambda$25(DiagnosticRecord diagnosticRecord) {
        Intrinsics.checkNotNullParameter(diagnosticRecord, "it");
        String string = INSTANCE.encode(diagnosticRecord).toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        return string;
    }

    public final String exportFileName$MajsoulHookProbe_arm64Release(long nowUtcMs) {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyyMMdd-HHmmss", Locale.US);
        simpleDateFormat.setTimeZone(TimeZone.getTimeZone("UTC"));
        return "majmax-diagnostics-" + simpleDateFormat.format(new Date(nowUtcMs)) + ".zip";
    }

    private static final long estimateBytes$size(List<DiagnosticRecord> list) {
        Iterator<T> it = list.iterator();
        long length = 0;
        while (it.hasNext()) {
            String string = INSTANCE.encode((DiagnosticRecord) it.next()).toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            byte[] bytes = string.getBytes(Charsets.UTF_8);
            Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
            length += ((long) bytes.length) + 1;
        }
        return length;
    }

    public final long estimateBytes(List<DiagnosticRecord> hook, List<DiagnosticRecord> assistant) {
        Intrinsics.checkNotNullParameter(hook, "hook");
        Intrinsics.checkNotNullParameter(assistant, "assistant");
        return estimateBytes$size(hook) + estimateBytes$size(assistant) + 1024;
    }

    public final void cleanExpiredExports(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        long jCurrentTimeMillis = System.currentTimeMillis() - 172800000;
        File[] fileArrListFiles = new File(context.getCacheDir(), "diagnostics/share").listFiles();
        if (fileArrListFiles != null) {
            ArrayList arrayList = new ArrayList();
            for (File file : fileArrListFiles) {
                if (file.isFile() && file.lastModified() < jCurrentTimeMillis) {
                    arrayList.add(file);
                }
            }
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                ((File) it.next()).delete();
            }
        }
    }

    public final Intent shareIntent(Context context, File file) {
        String str;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(file, "file");
        String str2 = context.getPackageName() + ".diagnostics";
        ProviderInfo providerInfoResolveContentProvider = context.getPackageManager().resolveContentProvider(str2, 0);
        if (providerInfoResolveContentProvider == null || !Intrinsics.areEqual(DiagnosticsFileProvider.class.getName(), providerInfoResolveContentProvider.name)) {
            if (providerInfoResolveContentProvider == null || (str = providerInfoResolveContentProvider.name) == null) {
                str = "missing";
            }
            throw new IllegalStateException(("故障包分享组件未就绪（" + str + "），请重装模块").toString());
        }
        Uri uriForFile = FileProvider.getUriForFile(context, str2, file);
        Intrinsics.checkNotNullExpressionValue(uriForFile, "getUriForFile(...)");
        if (!Intrinsics.areEqual(uriForFile.getAuthority(), str2)) {
            throw new IllegalStateException(("故障包 URI 指向了错误的组件：" + uriForFile.getAuthority()).toString());
        }
        verifyReadableArchive$MajsoulHookProbe_arm64Release(context, uriForFile);
        Intent intent = new Intent("android.intent.action.SEND");
        intent.setType("application/zip");
        intent.putExtra("android.intent.extra.STREAM", uriForFile);
        intent.setClipData(ClipData.newRawUri("diagnostics", uriForFile));
        intent.addFlags(1);
        return intent;
    }

    public final void verifyReadableArchive$MajsoulHookProbe_arm64Release(Context context, Uri uri) {
        Object objM3584constructorimpl;
        byte[] bArr;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(uri, "uri");
        try {
            Result.Companion companion = Result.INSTANCE;
            DiagnosticsStore diagnosticsStore = this;
            InputStream inputStreamOpenInputStream = context.getContentResolver().openInputStream(uri);
            if (inputStreamOpenInputStream != null) {
                InputStream inputStream = inputStreamOpenInputStream;
                try {
                    InputStream inputStream2 = inputStream;
                    bArr = new byte[4];
                    int i = 0;
                    while (i < 4) {
                        int i2 = inputStream2.read(bArr, i, 4 - i);
                        if (i2 <= 0) {
                            break;
                        } else {
                            i += i2;
                        }
                    }
                    CloseableKt.closeFinally(inputStream, (Throwable) null);
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(inputStream, th);
                        throw th2;
                    }
                }
            } else {
                bArr = null;
            }
            objM3584constructorimpl = Result.m3584constructorimpl(bArr);
        } catch (Throwable th3) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th3));
        }
        byte[] bArr2 = (byte[]) (Result.m3590isFailureimpl(objM3584constructorimpl) ? null : objM3584constructorimpl);
        if (bArr2 == null || !Arrays.equals(bArr2, ZIP_HEADER)) {
            throw new IllegalStateException("故障包无法通过分享组件读取，请稍后重试或使用“保存到下载”".toString());
        }
    }

    public final boolean canShare(Context context) {
        Object objM3584constructorimpl;
        Intrinsics.checkNotNullParameter(context, "context");
        Intent type = new Intent("android.intent.action.SEND").setType("application/zip");
        Intrinsics.checkNotNullExpressionValue(type, "setType(...)");
        try {
            Result.Companion companion = Result.INSTANCE;
            DiagnosticsStore diagnosticsStore = this;
            objM3584constructorimpl = Result.m3584constructorimpl(context.getPackageManager().queryIntentActivities(type, 0));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        List listEmptyList = CollectionsKt.emptyList();
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = listEmptyList;
        }
        return !((Collection) objM3584constructorimpl).isEmpty();
    }

    /* JADX WARN: Code duplicated, block: B:35:0x00bb A[Catch: all -> 0x00d1, TryCatch #3 {all -> 0x00d1, blocks: (B:3:0x0012, B:36:0x00cc, B:29:0x009c, B:35:0x00bb, B:34:0x00b1, B:28:0x0092, B:31:0x00a2, B:7:0x004a, B:9:0x0052, B:13:0x006b, B:23:0x0081, B:24:0x0084, B:25:0x0085, B:26:0x0090, B:21:0x007f, B:10:0x0054, B:12:0x0068, B:18:0x007a, B:19:0x007d), top: B:51:0x0012, inners: #1, #2 }] */
    /* JADX WARN: Code duplicated, block: B:43:0x00e3  */
    /* JADX WARN: Code duplicated, block: B:48:0x00a2 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    public final Uri saveToDownloads(Context context, File zip, String displayName) {
        Object objM3584constructorimpl;
        Object objM3584constructorimpl2;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(zip, "zip");
        Intrinsics.checkNotNullParameter(displayName, "displayName");
        try {
            Result.Companion companion = Result.INSTANCE;
            DiagnosticsStore diagnosticsStore = this;
            ContentResolver contentResolver = context.getContentResolver();
            Uri contentUri = MediaStore.Downloads.getContentUri("external_primary");
            Intrinsics.checkNotNullExpressionValue(contentUri, "getContentUri(...)");
            ContentValues contentValues = new ContentValues();
            contentValues.put("_display_name", displayName);
            contentValues.put("mime_type", "application/zip");
            contentValues.put("is_pending", (Integer) 1);
            Unit unit = Unit.INSTANCE;
            Uri uriInsert = contentResolver.insert(contentUri, contentValues);
            if (uriInsert != null) {
                try {
                    Result.Companion companion2 = Result.INSTANCE;
                    OutputStream outputStreamOpenOutputStream = contentResolver.openOutputStream(uriInsert);
                    if (outputStreamOpenOutputStream != null) {
                        OutputStream outputStream = outputStreamOpenOutputStream;
                        try {
                            OutputStream outputStream2 = outputStream;
                            FileInputStream fileInputStream = new FileInputStream(zip);
                            try {
                                long jCopyTo$default = ByteStreamsKt.copyTo$default(fileInputStream, outputStream2, 0, 2, (Object) null);
                                CloseableKt.closeFinally(fileInputStream, (Throwable) null);
                                CloseableKt.closeFinally(outputStream, (Throwable) null);
                                objM3584constructorimpl2 = Result.m3584constructorimpl(Long.valueOf(jCopyTo$default));
                                if (Result.m3590isFailureimpl(objM3584constructorimpl2)) {
                                    try {
                                        Result.Companion companion3 = Result.INSTANCE;
                                        Result.m3584constructorimpl(Integer.valueOf(contentResolver.delete(uriInsert, null, null)));
                                    } catch (Throwable th) {
                                        Result.Companion companion4 = Result.INSTANCE;
                                        Result.m3584constructorimpl(ResultKt.createFailure(th));
                                    }
                                    uriInsert = null;
                                } else {
                                    ContentValues contentValues2 = new ContentValues();
                                    contentValues2.put("is_pending", (Integer) 0);
                                    Unit unit2 = Unit.INSTANCE;
                                    contentResolver.update(uriInsert, contentValues2, null, null);
                                }
                            } catch (Throwable th2) {
                                try {
                                    throw th2;
                                } catch (Throwable th3) {
                                    CloseableKt.closeFinally(fileInputStream, th2);
                                    throw th3;
                                }
                            }
                        } catch (Throwable th4) {
                            try {
                                throw th4;
                            } catch (Throwable th5) {
                                CloseableKt.closeFinally(outputStream, th4);
                                throw th5;
                            }
                        }
                    } else {
                        throw new IllegalStateException("openOutputStream returned null".toString());
                    }
                } catch (Throwable th6) {
                    Result.Companion companion5 = Result.INSTANCE;
                    objM3584constructorimpl2 = Result.m3584constructorimpl(ResultKt.createFailure(th6));
                    if (Result.m3590isFailureimpl(objM3584constructorimpl2)) {
                        Result.Companion companion6 = Result.INSTANCE;
                        Result.m3584constructorimpl(Integer.valueOf(contentResolver.delete(uriInsert, null, null)));
                        uriInsert = null;
                    } else {
                        ContentValues contentValues3 = new ContentValues();
                        contentValues3.put("is_pending", (Integer) 0);
                        Unit unit3 = Unit.INSTANCE;
                        contentResolver.update(uriInsert, contentValues3, null, null);
                    }
                    objM3584constructorimpl = Result.m3584constructorimpl(uriInsert);
                    return (Uri) (Result.m3590isFailureimpl(objM3584constructorimpl) ? null : objM3584constructorimpl);
                }
                Result.Companion companion7 = Result.INSTANCE;
                objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
                return (Uri) (Result.m3590isFailureimpl(objM3584constructorimpl) ? null : objM3584constructorimpl);
            }
            uriInsert = null;
            objM3584constructorimpl = Result.m3584constructorimpl(uriInsert);
        } catch (Throwable th7) {
            Result.Companion companion8 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th7));
        }
        return (Uri) (Result.m3590isFailureimpl(objM3584constructorimpl) ? null : objM3584constructorimpl);
    }

    private final void append(Context context, DiagnosticKind kind, DiagnosticRecord record) throws JSONException {
        File fileDirectory = directory(context);
        if (!fileDirectory.exists()) {
            fileDirectory.mkdirs();
        }
        File fileLogFile$default = logFile$default(this, context, kind, 0, 4, null);
        if (fileLogFile$default.exists() && fileLogFile$default.length() >= MAX_FILE_BYTES) {
            for (int i = 4; 1 < i; i--) {
                File fileLogFile = logFile(context, kind, i - 1);
                File fileLogFile2 = logFile(context, kind, i);
                fileLogFile2.delete();
                if (fileLogFile.exists()) {
                    fileLogFile.renameTo(fileLogFile2);
                }
            }
        }
        FilesKt.appendText(fileLogFile$default, encode(record) + "\n", Charsets.UTF_8);
    }

    private final JSONObject encode(DiagnosticRecord record) throws JSONException {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("schema", 1);
        jSONObject.put("timeUtcMs", record.getTimeUtcMs());
        jSONObject.put("session", record.getSession());
        jSONObject.put("seq", record.getSeq());
        jSONObject.put("level", record.getLevel());
        jSONObject.put("component", record.getComponent());
        jSONObject.put("code", record.getCode());
        jSONObject.put("fields", record.getFields());
        return jSONObject;
    }

    private final DiagnosticRecord parseAndSanitize(JSONObject value, DiagnosticKind kind) {
        if (value.optInt("schema", -1) != 1) {
            return null;
        }
        String strOptString = value.optString("component");
        Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
        String strSafeComponent = safeComponent(strOptString);
        String strOptString2 = value.optString("code");
        Intrinsics.checkNotNullExpressionValue(strOptString2, "optString(...)");
        String strManagerCode = managerCode(strOptString2, strSafeComponent);
        if (kind == DiagnosticKind.Hook && !hookCodes.contains(strManagerCode)) {
            return null;
        }
        Long lValueOf = Long.valueOf(value.optLong("timeUtcMs"));
        if (lValueOf.longValue() <= 0) {
            lValueOf = null;
        }
        if (lValueOf == null) {
            return null;
        }
        long jLongValue = lValueOf.longValue();
        String strOptString3 = value.optString("session");
        Intrinsics.checkNotNullExpressionValue(strOptString3, "optString(...)");
        String strTake = StringsKt.take(strOptString3, 64);
        long jOptLong = value.optLong("seq");
        String strOptString4 = value.optString("level");
        Intrinsics.checkNotNullExpressionValue(strOptString4, "optString(...)");
        String strSafeLevel = safeLevel(strOptString4);
        JSONObject jSONObjectOptJSONObject = value.optJSONObject("fields");
        if (jSONObjectOptJSONObject == null) {
            jSONObjectOptJSONObject = new JSONObject();
        }
        return new DiagnosticRecord(jLongValue, strTake, jOptLong, strSafeLevel, strSafeComponent, strManagerCode, safeFields(jSONObjectOptJSONObject));
    }

    private final JSONObject safeFields(JSONObject source) throws JSONException, IOException {
        JSONObject jSONObject = new JSONObject();
        for (String str : allowedFieldNames) {
            if (source.has(str)) {
                Object objOpt = source.opt(str);
                if (objOpt instanceof Number) {
                    jSONObject.put(str, objOpt);
                } else if (objOpt instanceof String) {
                    String strTake = StringsKt.take((String) objOpt, INSTANCE.fieldLimit(str));
                    StringBuilder sb = new StringBuilder();
                    int length = strTake.length();
                    for (int i = 0; i < length; i++) {
                        char cCharAt = strTake.charAt(i);
                        if (Character.isLetterOrDigit(cCharAt) || StringsKt.contains$default(" _-./()：:@,+|;=!", cCharAt, false, 2, (Object) null)) {
                            sb.append(cCharAt);
                        }
                    }
                    String string = sb.toString();
                    Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
                    jSONObject.put(str, string);
                }
            }
        }
        return jSONObject;
    }

    public final synchronized void appendAutoplay(Context context, String code, String stage, String detail, String ackId, Boolean wire, Boolean submitted, Boolean accepted, int suppressed) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(code, "code");
        Intrinsics.checkNotNullParameter(stage, "stage");
        Intrinsics.checkNotNullParameter(detail, "detail");
        Intrinsics.checkNotNullParameter(ackId, "ackId");
        JSONObject jSONObject = new JSONObject();
        if (detail.length() > 0) {
            jSONObject.put("reason", detail);
        }
        if (stage.length() > 0) {
            jSONObject.put("stage", stage);
        }
        if (ackId.length() > 0) {
            jSONObject.put("ack_id", StringsKt.take(ackId, ACK_ID_LIMIT));
        }
        if (wire != null) {
            jSONObject.put("wire", wire.booleanValue() ? 1 : 0);
        }
        if (submitted != null) {
            jSONObject.put("submitted", submitted.booleanValue() ? 1 : 0);
        }
        if (accepted != null) {
            jSONObject.put("accepted", accepted.booleanValue() ? 1 : 0);
        }
        if (suppressed > 0) {
            jSONObject.put("suppressed", suppressed);
        }
        appendAssistant(context, "INFO", "assistant.autoplay", code, jSONObject);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:34:0x0063 A[ORIG_RETURN, RETURN] */
    private final int fieldLimit(String key) {
        switch (key) {
            case "targets":
                return 512;
            case "ack_id":
                return ACK_ID_LIMIT;
            case "reason":
                return 512;
            case "cams":
                return CAMERAS_LIMIT;
            case "order":
                return 512;
            case "pairs":
                return 512;
            case "tiles":
                return 512;
            case "views":
                return 512;
            case "errorMessage":
                return 240;
            default:
                return 64;
        }
    }

    private final String safeLevel(String value) {
        if (!levels.contains(value)) {
            value = null;
        }
        return value == null ? "INFO" : value;
    }

    private final String safeComponent(String value) {
        if (!components.contains(value)) {
            value = null;
        }
        return value == null ? "manager" : value;
    }

    private final String safeCode(String value) {
        if (!new Regex("[A-Z0-9_]{2,48}").matches(value)) {
            value = null;
        }
        return value == null ? "UNKNOWN_EVENT" : value;
    }

    private final String managerCode(String value, String component) {
        String strSafeCode = safeCode(value);
        if (Intrinsics.areEqual(component, "assistant.autoplay") && !autoplayCodes.contains(strSafeCode)) {
            return "UNKNOWN_EVENT";
        }
        if (!Intrinsics.areEqual(component, "manager") || managerCodes.contains(strSafeCode) || hookCodes.contains(strSafeCode)) {
            return strSafeCode;
        }
        return structuredCode.matches(strSafeCode) ? strSafeCode : "MANAGER_ACTION";
    }

    private final synchronized void migrateLegacy(Context context) {
        File file = new File(context.getFilesDir(), "manager-diagnostics.log");
        File file2 = new File(context.getFilesDir(), "manager-diagnostics.migrated");
        if (!file2.exists() && file.isFile()) {
            final Iterable<String> arrayDeque = new ArrayDeque(2000);
            int i = 1;
            FilesKt.forEachLine$default(file, (Charset) null, new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.DiagnosticsStore$$ExternalSyntheticLambda0
                public final Object invoke(Object obj) {
                    return DiagnosticsStore.migrateLegacy$lambda$56(arrayDeque, (String) obj);
                }
            }, 1, (Object) null);
            for (String str : arrayDeque) {
                char[] cArr = new char[i];
                cArr[0] = '|';
                List listSplit$default = StringsKt.split$default(str, cArr, false, 4, 2, (Object) null);
                if (listSplit$default.size() == 4) {
                    String strReplace = new Regex("[^A-Za-z0-9_.-]").replace(StringsKt.take((String) listSplit$default.get(2), 32), "_");
                    Long longOrNull = StringsKt.toLongOrNull((String) listSplit$default.get(0));
                    long jLongValue = longOrNull != null ? longOrNull.longValue() : System.currentTimeMillis();
                    String str2 = "legacy-" + UUID.randomUUID();
                    DiagnosticsStore diagnosticsStore = INSTANCE;
                    String strSafeLevel = diagnosticsStore.safeLevel((String) listSplit$default.get(i));
                    String upperCase = strReplace.toUpperCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
                    String str3 = "LEGACY_" + StringsKt.take(upperCase, 24);
                    JSONObject jSONObjectPut = new JSONObject().put("reason", "migrated");
                    Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
                    diagnosticsStore.append(context, DiagnosticKind.Assistant, new DiagnosticRecord(jLongValue, str2, 0L, strSafeLevel, "manager", str3, jSONObjectPut));
                }
                i = 1;
            }
            FilesKt.writeText$default(file2, "done", (Charset) null, 2, (Object) null);
            file.delete();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit migrateLegacy$lambda$56(ArrayDeque arrayDeque, String str) {
        Intrinsics.checkNotNullParameter(str, "line");
        if (arrayDeque.size() == 2000) {
            arrayDeque.removeFirst();
        }
        arrayDeque.addLast(str);
        return Unit.INSTANCE;
    }
}
