package com.yefeng.majmax.hookprobe.manager;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.Binder;
import android.os.Bundle;
import androidx.core.app.NotificationCompat;
import com.wind.meditor.utils.NodeValue;
import com.yefeng.majmax.hookprobe.GameClients;
import com.yefeng.majmax.hookprobe.catalog.UnlockCatalogData;
import java.util.List;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.collections.ArraysKt;
import kotlin.collections.SetsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Charsets;

/* JADX INFO: compiled from: AiEndpointProvider.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000H\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0004\b\u0007\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\b\u0010\u0004\u001a\u00020\u0005H\u0016J&\u0010\u0006\u001a\u0004\u0018\u00010\u00072\u0006\u0010\b\u001a\u00020\t2\b\u0010\n\u001a\u0004\u0018\u00010\t2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0007H\u0016J.\u0010\f\u001a\u0004\u0018\u00010\u00072\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\b\u001a\u00020\t2\b\u0010\n\u001a\u0004\u0018\u00010\t2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0007H\u0002JO\u0010\u000f\u001a\u0004\u0018\u00010\u00102\u0006\u0010\u0011\u001a\u00020\u00122\u0010\u0010\u0013\u001a\f\u0012\u0006\b\u0001\u0012\u00020\t\u0018\u00010\u00142\b\u0010\u0015\u001a\u0004\u0018\u00010\t2\u0010\u0010\u0016\u001a\f\u0012\u0006\b\u0001\u0012\u00020\t\u0018\u00010\u00142\b\u0010\u0017\u001a\u0004\u0018\u00010\tH\u0016¢\u0006\u0002\u0010\u0018J\u0012\u0010\u0019\u001a\u0004\u0018\u00010\t2\u0006\u0010\u0011\u001a\u00020\u0012H\u0016J\u001c\u0010\u001a\u001a\u0004\u0018\u00010\u00122\u0006\u0010\u0011\u001a\u00020\u00122\b\u0010\u001b\u001a\u0004\u0018\u00010\u001cH\u0016J1\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u0011\u001a\u00020\u00122\b\u0010\u0015\u001a\u0004\u0018\u00010\t2\u0010\u0010\u0016\u001a\f\u0012\u0006\b\u0001\u0012\u00020\t\u0018\u00010\u0014H\u0016¢\u0006\u0002\u0010\u001fJ;\u0010 \u001a\u00020\u001e2\u0006\u0010\u0011\u001a\u00020\u00122\b\u0010\u001b\u001a\u0004\u0018\u00010\u001c2\b\u0010\u0015\u001a\u0004\u0018\u00010\t2\u0010\u0010\u0016\u001a\f\u0012\u0006\b\u0001\u0012\u00020\t\u0018\u00010\u0014H\u0016¢\u0006\u0002\u0010!¨\u0006\""}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/AiEndpointProvider;", "Landroid/content/ContentProvider;", "<init>", "()V", "onCreate", "", NotificationCompat.CATEGORY_CALL, "Landroid/os/Bundle;", "method", "", "arg", "extras", "callAuthenticated", "app", "Landroid/content/Context;", "query", "Landroid/database/Cursor;", "uri", "Landroid/net/Uri;", "projection", "", "selection", "selectionArgs", "sortOrder", "(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;", "getType", "insert", "values", "Landroid/content/ContentValues;", "delete", "", "(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I", "update", "(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class AiEndpointProvider extends ContentProvider {
    public static final int $stable = 0;

    @Override // android.content.ContentProvider
    public int delete(Uri uri, String selection, String[] selectionArgs) {
        Intrinsics.checkNotNullParameter(uri, "uri");
        return 0;
    }

    @Override // android.content.ContentProvider
    public String getType(Uri uri) {
        Intrinsics.checkNotNullParameter(uri, "uri");
        return null;
    }

    @Override // android.content.ContentProvider
    public Uri insert(Uri uri, ContentValues values) {
        Intrinsics.checkNotNullParameter(uri, "uri");
        return null;
    }

    @Override // android.content.ContentProvider
    public boolean onCreate() {
        return true;
    }

    @Override // android.content.ContentProvider
    public Cursor query(Uri uri, String[] projection, String selection, String[] selectionArgs, String sortOrder) {
        Intrinsics.checkNotNullParameter(uri, "uri");
        return null;
    }

    @Override // android.content.ContentProvider
    public int update(Uri uri, ContentValues values, String selection, String[] selectionArgs) {
        Intrinsics.checkNotNullParameter(uri, "uri");
        return 0;
    }

    @Override // android.content.ContentProvider
    public Bundle call(final String method, final String arg, final Bundle extras) {
        Intrinsics.checkNotNullParameter(method, "method");
        final Context context = getContext();
        if (context == null) {
            throw new IllegalStateException("Required value was null.".toString());
        }
        String strPackageForUid = GameClients.packageForUid(context, Binder.getCallingUid());
        if (strPackageForUid == null) {
            throw new SecurityException("Only a supported game UID may request the local AI endpoint");
        }
        DiagnosticsAccess.INSTANCE.grantToGame(context, strPackageForUid);
        if (!SetsKt.setOf(new String[]{"endpoint", "autoPoll", "hintSnapshot", "autoStatus", "autoSet", "assistFollowHost", "assistLaunch", "assistStart"}).contains(method)) {
            return callAuthenticated(context, method, arg, extras);
        }
        boolean zContains = SetsKt.setOf(new String[]{"assistFollowHost", "assistLaunch", "assistStart", "autoSet"}).contains(method);
        Bundle bundle = (Bundle) HostClients.INSTANCE.withOwner(context, strPackageForUid, Intrinsics.areEqual(method, "endpoint") || zContains, zContains, new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.AiEndpointProvider$$ExternalSyntheticLambda0
            public final Object invoke() {
                return AiEndpointProvider.call$lambda$0(this.f$0, context, method, arg, extras);
            }
        });
        if (bundle != null) {
            return bundle;
        }
        Bundle bundle2 = new Bundle();
        bundle2.putBoolean(AssistLaunch.RUNNING, false);
        bundle2.putBoolean("available", false);
        bundle2.putBoolean("enabled", false);
        bundle2.putString("state", AssistLaunch.UNAVAILABLE);
        return bundle2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Bundle call$lambda$0(AiEndpointProvider aiEndpointProvider, Context context, String str, String str2, Bundle bundle) {
        AssistLaunch.noteGameHeartbeat();
        return aiEndpointProvider.callAuthenticated(context, str, str2, bundle);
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
    private final Bundle callAuthenticated(Context app, String method, String arg, Bundle extras) throws Throwable {
        int i;
        AutoDelayRange autoDelayRange;
        Object objM3584constructorimpl;
        Object objM3584constructorimpl2;
        String[] stringArray;
        String string;
        String string2;
        String string3;
        if (Intrinsics.areEqual(method, "unlockCatalog")) {
            UnlockCatalogData.Snapshot snapshotCurrent = UnlockCatalogStore.INSTANCE.repo(app).current();
            Bundle bundle = new Bundle();
            bundle.putString(NodeValue.Manifest.TAG_NAME, snapshotCurrent.manifest);
            String str = snapshotCurrent.payload;
            Intrinsics.checkNotNullExpressionValue(str, "payload");
            byte[] bytes = str.getBytes(Charsets.UTF_8);
            Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
            bundle.putByteArray("payload", bytes);
            return bundle;
        }
        String str2 = "";
        if (Intrinsics.areEqual(method, "catalogApplied")) {
            CatalogUpdates catalogUpdates = CatalogUpdates.INSTANCE;
            long j = extras != null ? extras.getLong("version", 0L) : 0L;
            if (extras != null && (string3 = extras.getString("sha256")) != null) {
                str2 = string3;
            }
            catalogUpdates.applied(app, j, str2);
            return Bundle.EMPTY;
        }
        if (Intrinsics.areEqual(method, "hookDiagnostics")) {
            if (extras == null || (string2 = extras.getString("records")) == null) {
                throw new IllegalArgumentException("Missing diagnostics batch");
            }
            long jAcceptHookBatch = DiagnosticsStore.INSTANCE.acceptHookBatch(app, string2);
            Bundle bundle2 = new Bundle();
            bundle2.putLong("ackSeq", jAcceptHookBatch);
            return bundle2;
        }
        if (Intrinsics.areEqual(method, "timedExitAck")) {
            if (extras != null && (string = extras.getString("id")) != null) {
                str2 = string;
            }
            Bundle bundle3 = new Bundle();
            bundle3.putBoolean("exit", TimedLockSettings.INSTANCE.acceptExit(app, str2, Binder.getCallingPid()));
            return bundle3;
        }
        boolValueOf = null;
        Boolean boolValueOf = null;
        if (Intrinsics.areEqual(method, "autoPoll")) {
            Bundle bundle4 = new Bundle();
            bundle4.putString("command", AiOverlayService.INSTANCE.autoPoll$MajsoulHookProbe_arm64Release(extras != null ? extras.getString("acks") : null));
            return bundle4;
        }
        if (Intrinsics.areEqual(method, "autoStatus") || Intrinsics.areEqual(method, "autoSet")) {
            if (Intrinsics.areEqual(method, "autoSet")) {
                if (extras != null) {
                    if (!extras.containsKey("enabled")) {
                        extras = null;
                    }
                    if (extras != null) {
                        AiOverlayService.INSTANCE.setAutoEnabled$MajsoulHookProbe_arm64Release(extras.getBoolean("enabled"));
                    }
                }
                throw new IllegalArgumentException("Missing enabled");
            }
            return AiEndpointProviderKt.putUiLanguage(AssistLaunch.withDisplayMode(app, AssistLaunch.status()), app);
        }
        if (Intrinsics.areEqual(method, "randomnessGet") || Intrinsics.areEqual(method, "randomnessSet")) {
            if (Intrinsics.areEqual(method, "randomnessSet")) {
                i = extras != null ? extras.getInt("level", -1) : -1;
                if (i < 0 || i >= 11) {
                    throw new IllegalArgumentException("Invalid randomness level".toString());
                }
                RandomnessSettings.INSTANCE.write(app, i);
            } else {
                i = RandomnessSettings.INSTANCE.read(app);
            }
            Bundle bundle5 = new Bundle();
            bundle5.putInt("level", i);
            return bundle5;
        }
        if (Intrinsics.areEqual(method, "delayGet") || Intrinsics.areEqual(method, "delaySet")) {
            if (Intrinsics.areEqual(method, "delaySet")) {
                int i2 = extras != null ? extras.getInt("minTenths", -1) : -1;
                i = extras != null ? extras.getInt("maxTenths", -1) : -1;
                if (i2 < 0 || i2 >= 51 || i2 > i || i >= 51) {
                    throw new IllegalArgumentException("Invalid delay range".toString());
                }
                autoDelayRange = new AutoDelayRange(i2, i);
                AutoDelaySettings.INSTANCE.save(app, autoDelayRange);
            } else {
                autoDelayRange = AutoDelaySettings.INSTANCE.read(app);
            }
            Bundle bundle6 = new Bundle();
            bundle6.putInt("minTenths", autoDelayRange.getMinTenths());
            bundle6.putInt("maxTenths", autoDelayRange.getMaxTenths());
            return bundle6;
        }
        if (Intrinsics.areEqual(method, "timedLockSet") || Intrinsics.areEqual(method, "timedLockGet")) {
            long jClearCallingIdentity = Binder.clearCallingIdentity();
            try {
                TimedLockSnapshot timedLockSnapshotSnapshot = TimedLockSettings.INSTANCE.snapshot(app);
                if (Intrinsics.areEqual(method, "timedLockSet")) {
                    if (extras == null) {
                        throw new IllegalArgumentException("Missing timer settings");
                    }
                    timedLockSnapshotSnapshot = TimedLockSettings.INSTANCE.configure(app, extras.containsKey("hours") ? extras.getInt("hours") : timedLockSnapshotSnapshot.getHours(), extras.containsKey("minutes") ? extras.getInt("minutes") : timedLockSnapshotSnapshot.getMinutes(), extras.containsKey("enabled") ? extras.getBoolean("enabled") : timedLockSnapshotSnapshot.getEnabled());
                }
                Bundle bundlePutBundle = TimedLockSettings.INSTANCE.putBundle(app, AiEndpointProviderKt.putUiLanguage(AssistLaunch.withDisplayMode(app, AssistLaunch.status()), app), timedLockSnapshotSnapshot);
                Binder.restoreCallingIdentity(jClearCallingIdentity);
                return bundlePutBundle;
            } catch (Throwable th) {
                Binder.restoreCallingIdentity(jClearCallingIdentity);
                throw th;
            }
        }
        if (Intrinsics.areEqual(method, "rematchSet")) {
            if (extras != null) {
                if (!extras.containsKey("enabled")) {
                    extras = null;
                }
                if (extras != null) {
                    AiOverlayService.INSTANCE.publishRematch$MajsoulHookProbe_arm64Release(app, extras.getBoolean("enabled"));
                    return AiEndpointProviderKt.putUiLanguage(AssistLaunch.withDisplayMode(app, AssistLaunch.status()), app);
                }
            }
            throw new IllegalArgumentException("Missing enabled");
        }
        if (Intrinsics.areEqual(method, "panelSet")) {
            if (extras != null) {
                if (!extras.containsKey("enabled")) {
                    extras = null;
                }
                if (extras != null) {
                    RecommendationPanelSettings.save(app, extras.getBoolean("enabled"));
                    return AiEndpointProviderKt.putUiLanguage(AssistLaunch.withDisplayMode(app, AssistLaunch.status()), app);
                }
            }
            throw new IllegalArgumentException("Missing enabled");
        }
        if (Intrinsics.areEqual(method, "namingGet")) {
            Bundle bundle7 = new Bundle();
            bundle7.putString(AiEndpointProviderKt.KEY_NAMING, OpponentNamingSettings.INSTANCE.read(app).toJson().toString());
            return bundle7;
        }
        if (Intrinsics.areEqual(method, "namingSet")) {
            String string4 = extras != null ? extras.getString("mode") : null;
            List<String> list = (extras == null || (stringArray = extras.getStringArray("names")) == null) ? null : ArraysKt.toList(stringArray);
            if (extras != null) {
                if (!extras.containsKey("forceRefresh")) {
                    extras = null;
                }
                if (extras != null) {
                    boolValueOf = Boolean.valueOf(extras.getBoolean("forceRefresh"));
                }
            }
            if (string4 == null && list == null && boolValueOf == null) {
                throw new IllegalArgumentException("Missing naming patch");
            }
            OpponentNamingSettings.INSTANCE.applyPatch(app, string4, list, boolValueOf);
            return AiEndpointProviderKt.putUiLanguage(AssistLaunch.withDisplayMode(app, AssistLaunch.status()), app);
        }
        if (Intrinsics.areEqual(method, "displayMode") || Intrinsics.areEqual(method, "runMode")) {
            try {
                Result.Companion companion = Result.INSTANCE;
                AiEndpointProvider aiEndpointProvider = this;
                objM3584constructorimpl = Result.m3584constructorimpl(AssistLaunch.readDisplaySnapshot$MajsoulHookProbe_arm64Release(app));
            } catch (Throwable th2) {
                Result.Companion companion2 = Result.INSTANCE;
                objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th2));
            }
            DisplayModeSnapshotStore.Snapshot snapshot = (DisplayModeSnapshotStore.Snapshot) (Result.m3590isFailureimpl(objM3584constructorimpl) ? null : objM3584constructorimpl);
            Bundle bundle8 = new Bundle();
            if (snapshot == null || snapshot.getSource() == 0) {
                bundle8.putInt("source", 0);
                bundle8.putString("overlayError", AiEndpointProviderKt.DISPLAY_MODE_UNAVAILABLE);
            } else {
                bundle8.putString("mode", snapshot.getMode().getWire());
                bundle8.putBoolean("overlay", snapshot.getMode() == AssistantDisplayMode.OVERLAY);
                bundle8.putBoolean("overlayReady", snapshot.getOverlayReady());
                bundle8.putInt("source", snapshot.getSource());
                bundle8.putString("nonce", snapshot.getNonce());
                if (snapshot.getOverlayError() != null) {
                    bundle8.putString("overlayError", snapshot.getOverlayError());
                }
            }
            try {
                Result.Companion companion3 = Result.INSTANCE;
                objM3584constructorimpl2 = Result.m3584constructorimpl(AssistantDisplayModeSettings.INSTANCE.read(app).getWire());
            } catch (Throwable th3) {
                Result.Companion companion4 = Result.INSTANCE;
                objM3584constructorimpl2 = Result.m3584constructorimpl(ResultKt.createFailure(th3));
            }
            String wire = AssistantDisplayMode.HOOK.getWire();
            if (Result.m3590isFailureimpl(objM3584constructorimpl2)) {
                objM3584constructorimpl2 = wire;
            }
            bundle8.putString("selected", (String) objM3584constructorimpl2);
            return bundle8;
        }
        if (Intrinsics.areEqual(method, "hintSnapshot")) {
            return AiEndpointProviderKt.putUiLanguage(AiOverlayService.INSTANCE.hintSnapshot$MajsoulHookProbe_arm64Release(), app);
        }
        if (Intrinsics.areEqual(method, "assistFollowHost")) {
            String strFollowHost = AssistLaunch.followHost(app);
            Bundle bundleStatus = AssistLaunch.status();
            bundleStatus.putString("state", strFollowHost);
            return AiEndpointProviderKt.putUiLanguage(AssistLaunch.withDisplayMode(app, bundleStatus), app);
        }
        if (Intrinsics.areEqual(method, "assistLaunch")) {
            Bundle bundleStatus2 = AssistLaunch.status();
            bundleStatus2.putString("state", AssistLaunch.RESTRICTED);
            bundleStatus2.putString("token", AssistLaunch.issueToken());
            return AiEndpointProviderKt.putUiLanguage(AssistLaunch.withDisplayMode(app, bundleStatus2), app);
        }
        if (Intrinsics.areEqual(method, "assistStart")) {
            String strStart = AssistLaunch.start(app);
            Bundle bundleStatus3 = AssistLaunch.status();
            bundleStatus3.putString("state", strStart);
            if (Intrinsics.areEqual(strStart, AssistLaunch.RESTRICTED) || Intrinsics.areEqual(strStart, AssistLaunch.FORBIDDEN)) {
                bundleStatus3.putString("token", AssistLaunch.issueToken());
            }
            return AiEndpointProviderKt.putUiLanguage(AssistLaunch.withDisplayMode(app, bundleStatus3), app);
        }
        if (!Intrinsics.areEqual(method, "endpoint")) {
            return null;
        }
        CaptureEndpoint captureEndpointCurrentEndpoint$MajsoulHookProbe_arm64Release = AiOverlayService.INSTANCE.currentEndpoint$MajsoulHookProbe_arm64Release();
        Bundle bundle9 = new Bundle();
        bundle9.putString("timedExitId", TimedLockSettings.INSTANCE.pendingExitId(app, Binder.getCallingPid()));
        bundle9.putInt("port", captureEndpointCurrentEndpoint$MajsoulHookProbe_arm64Release != null ? captureEndpointCurrentEndpoint$MajsoulHookProbe_arm64Release.getPort() : 0);
        if (captureEndpointCurrentEndpoint$MajsoulHookProbe_arm64Release != null) {
            bundle9.putByteArray("token", captureEndpointCurrentEndpoint$MajsoulHookProbe_arm64Release.getToken());
        }
        return bundle9;
    }
}
