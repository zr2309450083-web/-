package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import android.provider.Settings;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: AssistantDisplayMode.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\bÁ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\nJ\u0016\u0010\u000b\u001a\u00020\f2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\r\u001a\u00020\bJ\u0016\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\r\u001a\u00020\bR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000¨\u0006\u0010"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayModeSettings;", "", "<init>", "()V", "PREFS", "", "KEY_MODE", "read", "Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;", "context", "Landroid/content/Context;", "save", "", AssistantDisplayModeSettings.KEY_MODE, "selectedIs", "", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class AssistantDisplayModeSettings {
    public static final int $stable = 0;
    public static final AssistantDisplayModeSettings INSTANCE = new AssistantDisplayModeSettings();
    private static final String KEY_MODE = "mode";
    private static final String PREFS = "assistant-display";

    private AssistantDisplayModeSettings() {
    }

    public final AssistantDisplayMode read(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return AssistantDisplayMode.INSTANCE.fromWire(context.getSharedPreferences(PREFS, 0).getString(KEY_MODE, AssistantDisplayMode.HOOK.getWire()));
    }

    public final void save(Context context, AssistantDisplayMode mode) throws JSONException {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(mode, KEY_MODE);
        context.getSharedPreferences(PREFS, 0).edit().putString(KEY_MODE, mode.getWire()).commit();
        DiagnosticsStore diagnosticsStore = DiagnosticsStore.INSTANCE;
        JSONObject jSONObjectPut = new JSONObject().put(KEY_MODE, mode.getWire()).put("overlayPermission", Settings.canDrawOverlays(context)).put("appliesTo", "next-start");
        Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
        diagnosticsStore.appendAssistant(context, "INFO", "assistant.display", "MODE_SELECTED", jSONObjectPut);
    }

    public final boolean selectedIs(Context context, AssistantDisplayMode mode) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(mode, KEY_MODE);
        return read(context) == mode;
    }
}
