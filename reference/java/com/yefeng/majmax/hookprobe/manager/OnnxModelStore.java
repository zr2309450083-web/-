package com.yefeng.majmax.hookprobe.manager;

import ai.onnxruntime.NodeInfo;
import ai.onnxruntime.OnnxJavaType;
import ai.onnxruntime.OnnxModelMetadata;
import ai.onnxruntime.OnnxTensor;
import ai.onnxruntime.OrtEnvironment;
import ai.onnxruntime.OrtSession;
import ai.onnxruntime.TensorInfo;
import android.content.Context;
import android.content.SharedPreferences;
import android.net.Uri;
import com.wind.meditor.utils.NodeValue;
import java.io.File;
import java.nio.FloatBuffer;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.ScheduledFuture;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.TimeUnit;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.collections.SetsKt;
import kotlin.io.FilesKt;
import kotlin.jdk7.AutoCloseableKt;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.ranges.RangesKt;
import kotlin.text.Charsets;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: OnnxModelStore.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\u009c\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\b\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010%\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010#\n\u0000\n\u0002\u0010\"\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0015\n\u0000\n\u0002\u0010\u0014\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\b\bÁ\u0002\u0018\u00002\u00020\u0001:\u0003KLMB\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u001e\u001a\u00020\u001f2\u0006\u0010 \u001a\u00020\u001dJ\u0018\u0010!\u001a\u0004\u0018\u00010\"2\u0006\u0010 \u001a\u00020\u001d2\u0006\u0010#\u001a\u00020\u0005J\u0016\u0010$\u001a\u00020%2\u0006\u0010 \u001a\u00020\u001d2\u0006\u0010#\u001a\u00020\u0005J\u000e\u0010&\u001a\u00020\u00052\u0006\u0010 \u001a\u00020\u001dJ\u000e\u0010'\u001a\u00020\u001f2\u0006\u0010 \u001a\u00020\u001dJ\u0016\u0010(\u001a\u00020\u001f2\u0006\u0010 \u001a\u00020\u001d2\u0006\u0010#\u001a\u00020\u0005J\u0016\u0010)\u001a\u00020\u001f2\u0006\u0010 \u001a\u00020\u001d2\u0006\u0010#\u001a\u00020\u0005J\u0016\u0010*\u001a\u00020\u001f2\u0006\u0010 \u001a\u00020\u001d2\u0006\u0010#\u001a\u00020\u0005J\u0016\u0010+\u001a\u00020\"2\u0006\u0010 \u001a\u00020\u001d2\u0006\u0010,\u001a\u00020-J\u0010\u0010.\u001a\u00020%2\u0006\u0010/\u001a\u000200H\u0002J\u001a\u00101\u001a\u0004\u0018\u0001022\u0006\u0010#\u001a\u00020\u00052\u0006\u00103\u001a\u000202H\u0007J\u0010\u00104\u001a\u00020\u00052\u0006\u0010#\u001a\u00020\u0005H\u0007J\u0016\u00105\u001a\u00020\t2\u0006\u0010 \u001a\u00020\u001d2\u0006\u0010#\u001a\u00020\u0005J!\u00106\u001a\u0002072\u0006\u00108\u001a\u0002092\n\b\u0002\u0010:\u001a\u0004\u0018\u00010\u0005H\u0002¢\u0006\u0002\u0010;J\u0018\u0010<\u001a\u00020\u00162\u0006\u00108\u001a\u0002092\u0006\u0010#\u001a\u00020\u0005H\u0002J\u001f\u0010=\u001a\u0002072\u0006\u0010>\u001a\u00020?2\b\u0010:\u001a\u0004\u0018\u00010\u0005H\u0002¢\u0006\u0002\u0010@J*\u0010A\u001a\u0002022\u0006\u0010>\u001a\u00020?2\u0006\u0010B\u001a\u0002072\u0006\u00103\u001a\u0002022\b\b\u0002\u0010C\u001a\u00020%H\u0002J\u0010\u0010D\u001a\u00020E2\u0006\u0010!\u001a\u00020FH\u0002J\u0010\u0010G\u001a\u00020\u001f2\u0006\u00108\u001a\u000209H\u0002J\u0010\u0010H\u001a\u00020?2\u0006\u00108\u001a\u000209H\u0002J\u0006\u0010I\u001a\u00020\u001fJ\u0018\u0010J\u001a\u0002092\u0006\u0010 \u001a\u00020\u001d2\u0006\u0010#\u001a\u00020\u0005H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082T¢\u0006\u0002\n\u0000R#\u0010\n\u001a\n \f*\u0004\u0018\u00010\u000b0\u000b8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u000f\u0010\u0010\u001a\u0004\b\r\u0010\u000eR\u0018\u0010\u0011\u001a\n \f*\u0004\u0018\u00010\u00120\u0012X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0013R\u001a\u0010\u0014\u001a\u000e\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\u00160\u0015X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0017\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00160\u0015X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0018\u001a\b\u0012\u0004\u0012\u00020\u00050\u0019X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u001a\u001a\b\u0012\u0004\u0012\u00020\u00050\u001bX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\u001c\u001a\u0004\u0018\u00010\u001dX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006N"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;", "", "<init>", "()V", "MAX_MODEL_MIB", "", "MAX_BYTES", "", "PREFS", "", "environment", "Lai/onnxruntime/OrtEnvironment;", "kotlin.jvm.PlatformType", "getEnvironment", "()Lai/onnxruntime/OrtEnvironment;", "environment$delegate", "Lkotlin/Lazy;", "timeoutScheduler", "Ljava/util/concurrent/ScheduledExecutorService;", "Ljava/util/concurrent/ScheduledExecutorService;", "sessions", "", "Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;", "activeSessions", "failedPlayers", "", "KNOWN_ACTION_SPACES", "", "appContext", "Landroid/content/Context;", "initialize", "", "context", "info", "Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;", "players", "selectedCustom", "", "enabledMask", "prepareSelected", "selectBuiltIn", "selectCustom", "delete", "import", "uri", "Landroid/net/Uri;", "isZipArchive", "signature", "", "infer", "", "observation", "activate", "selfTest", "validateOnnx", "Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;", "file", "Ljava/io/File;", "expectedPlayers", "(Ljava/io/File;Ljava/lang/Integer;)Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;", "createValidatedCached", "inspectAndVerifyOnnx", "session", "Lai/onnxruntime/OrtSession;", "(Lai/onnxruntime/OrtSession;Ljava/lang/Integer;)Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;", "run", "spec", "validation", "tensorInfo", "Lai/onnxruntime/TensorInfo;", "Lai/onnxruntime/NodeInfo;", "rejectExternalWeights", "createSession", "closeAll", "selectedFile", "OnnxSpec", "AuxInput", "Cached", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class OnnxModelStore {
    private static final long MAX_BYTES = 314572800;
    public static final int MAX_MODEL_MIB = 300;
    private static final String PREFS = "onnx-policy-models";
    private static volatile Context appContext;
    public static final OnnxModelStore INSTANCE = new OnnxModelStore();

    /* JADX INFO: renamed from: environment$delegate, reason: from kotlin metadata */
    private static final Lazy environment = LazyKt.lazy(new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.OnnxModelStore$$ExternalSyntheticLambda0
        public final Object invoke() {
            return OrtEnvironment.getEnvironment();
        }
    });
    private static final ScheduledExecutorService timeoutScheduler = Executors.newSingleThreadScheduledExecutor(new ThreadFactory() { // from class: com.yefeng.majmax.hookprobe.manager.OnnxModelStore$$ExternalSyntheticLambda1
        @Override // java.util.concurrent.ThreadFactory
        public final Thread newThread(Runnable runnable) {
            return OnnxModelStore.timeoutScheduler$lambda$2(runnable);
        }
    });
    private static final Map<String, Cached> sessions = new LinkedHashMap();
    private static final Map<Integer, Cached> activeSessions = new LinkedHashMap();
    private static final Set<Integer> failedPlayers = new LinkedHashSet();
    private static final Set<Integer> KNOWN_ACTION_SPACES = SetsKt.setOf(new Integer[]{82, 60, 46, 44});
    public static final int $stable = 8;

    private OnnxModelStore() {
    }

    private final OrtEnvironment getEnvironment() {
        return (OrtEnvironment) environment.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Thread timeoutScheduler$lambda$2(Runnable runnable) {
        Thread thread = new Thread(runnable, "majmax-onnx-timeout");
        thread.setDaemon(true);
        return thread;
    }

    /* JADX INFO: compiled from: OnnxModelStore.kt */
    @Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\b\n\u0002\u0010$\n\u0002\u0018\u0002\n\u0002\b\u001b\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0081\b\u0018\u00002\u00020\u0001Bi\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\b\u001a\u00020\u0003\u0012\u0006\u0010\t\u001a\u00020\u0003\u0012\u0006\u0010\n\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u000b\u001a\u00020\u0005\u0012\b\b\u0002\u0010\f\u001a\u00020\u0005\u0012\u0014\b\u0002\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000f0\u000e¢\u0006\u0004\b\u0010\u0010\u0011J\t\u0010\u001f\u001a\u00020\u0003HÆ\u0003J\t\u0010 \u001a\u00020\u0005HÆ\u0003J\t\u0010!\u001a\u00020\u0003HÆ\u0003J\t\u0010\"\u001a\u00020\u0003HÆ\u0003J\t\u0010#\u001a\u00020\u0003HÆ\u0003J\t\u0010$\u001a\u00020\u0003HÆ\u0003J\t\u0010%\u001a\u00020\u0003HÆ\u0003J\t\u0010&\u001a\u00020\u0005HÆ\u0003J\t\u0010'\u001a\u00020\u0005HÆ\u0003J\u0015\u0010(\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000f0\u000eHÆ\u0003Jy\u0010)\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00032\b\b\u0002\u0010\u0007\u001a\u00020\u00032\b\b\u0002\u0010\b\u001a\u00020\u00032\b\b\u0002\u0010\t\u001a\u00020\u00032\b\b\u0002\u0010\n\u001a\u00020\u00032\b\b\u0002\u0010\u000b\u001a\u00020\u00052\b\b\u0002\u0010\f\u001a\u00020\u00052\u0014\b\u0002\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000f0\u000eHÆ\u0001J\u0013\u0010*\u001a\u00020+2\b\u0010,\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010-\u001a\u00020\u0003HÖ\u0001J\t\u0010.\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0013R\u0011\u0010\u0007\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0013R\u0011\u0010\b\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0013R\u0011\u0010\t\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0013R\u0011\u0010\n\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u0013R\u0011\u0010\u000b\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u0015R\u0011\u0010\f\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u001c\u0010\u0015R\u001d\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000f0\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u001d\u0010\u001e¨\u0006/"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;", "", "players", "", NodeValue.Application.DESCRIPTION, "", "contractKind", "obsVersion", "obsChannels", "tileDim", "actionDim", "obsInputName", "actionOutputName", "auxInputs", "", "Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$AuxInput;", "<init>", "(ILjava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;Ljava/util/Map;)V", "getPlayers", "()I", "getDescription", "()Ljava/lang/String;", "getContractKind", "getObsVersion", "getObsChannels", "getTileDim", "getActionDim", "getObsInputName", "getActionOutputName", "getAuxInputs", "()Ljava/util/Map;", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "component10", "copy", "equals", "", "other", "hashCode", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final /* data */ class OnnxSpec {
        public static final int $stable = 8;
        private final int actionDim;
        private final String actionOutputName;
        private final Map<String, AuxInput> auxInputs;
        private final int contractKind;
        private final String description;
        private final int obsChannels;
        private final String obsInputName;
        private final int obsVersion;
        private final int players;
        private final int tileDim;

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final int getPlayers() {
            return this.players;
        }

        public final Map<String, AuxInput> component10() {
            return this.auxInputs;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getDescription() {
            return this.description;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final int getContractKind() {
            return this.contractKind;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final int getObsVersion() {
            return this.obsVersion;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final int getObsChannels() {
            return this.obsChannels;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final int getTileDim() {
            return this.tileDim;
        }

        /* JADX INFO: renamed from: component7, reason: from getter */
        public final int getActionDim() {
            return this.actionDim;
        }

        /* JADX INFO: renamed from: component8, reason: from getter */
        public final String getObsInputName() {
            return this.obsInputName;
        }

        /* JADX INFO: renamed from: component9, reason: from getter */
        public final String getActionOutputName() {
            return this.actionOutputName;
        }

        public final OnnxSpec copy(int players, String description, int contractKind, int obsVersion, int obsChannels, int tileDim, int actionDim, String obsInputName, String actionOutputName, Map<String, AuxInput> auxInputs) {
            Intrinsics.checkNotNullParameter(description, NodeValue.Application.DESCRIPTION);
            Intrinsics.checkNotNullParameter(obsInputName, "obsInputName");
            Intrinsics.checkNotNullParameter(actionOutputName, "actionOutputName");
            Intrinsics.checkNotNullParameter(auxInputs, "auxInputs");
            return new OnnxSpec(players, description, contractKind, obsVersion, obsChannels, tileDim, actionDim, obsInputName, actionOutputName, auxInputs);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof OnnxSpec)) {
                return false;
            }
            OnnxSpec onnxSpec = (OnnxSpec) other;
            return this.players == onnxSpec.players && Intrinsics.areEqual(this.description, onnxSpec.description) && this.contractKind == onnxSpec.contractKind && this.obsVersion == onnxSpec.obsVersion && this.obsChannels == onnxSpec.obsChannels && this.tileDim == onnxSpec.tileDim && this.actionDim == onnxSpec.actionDim && Intrinsics.areEqual(this.obsInputName, onnxSpec.obsInputName) && Intrinsics.areEqual(this.actionOutputName, onnxSpec.actionOutputName) && Intrinsics.areEqual(this.auxInputs, onnxSpec.auxInputs);
        }

        public int hashCode() {
            return (((((((((((((((((Integer.hashCode(this.players) * 31) + this.description.hashCode()) * 31) + Integer.hashCode(this.contractKind)) * 31) + Integer.hashCode(this.obsVersion)) * 31) + Integer.hashCode(this.obsChannels)) * 31) + Integer.hashCode(this.tileDim)) * 31) + Integer.hashCode(this.actionDim)) * 31) + this.obsInputName.hashCode()) * 31) + this.actionOutputName.hashCode()) * 31) + this.auxInputs.hashCode();
        }

        public String toString() {
            return "OnnxSpec(players=" + this.players + ", description=" + this.description + ", contractKind=" + this.contractKind + ", obsVersion=" + this.obsVersion + ", obsChannels=" + this.obsChannels + ", tileDim=" + this.tileDim + ", actionDim=" + this.actionDim + ", obsInputName=" + this.obsInputName + ", actionOutputName=" + this.actionOutputName + ", auxInputs=" + this.auxInputs + ")";
        }

        public OnnxSpec(int i, String str, int i2, int i3, int i4, int i5, int i6, String str2, String str3, Map<String, AuxInput> map) {
            Intrinsics.checkNotNullParameter(str, NodeValue.Application.DESCRIPTION);
            Intrinsics.checkNotNullParameter(str2, "obsInputName");
            Intrinsics.checkNotNullParameter(str3, "actionOutputName");
            Intrinsics.checkNotNullParameter(map, "auxInputs");
            this.players = i;
            this.description = str;
            this.contractKind = i2;
            this.obsVersion = i3;
            this.obsChannels = i4;
            this.tileDim = i5;
            this.actionDim = i6;
            this.obsInputName = str2;
            this.actionOutputName = str3;
            this.auxInputs = map;
        }

        public final int getPlayers() {
            return this.players;
        }

        public final String getDescription() {
            return this.description;
        }

        public final int getContractKind() {
            return this.contractKind;
        }

        public final int getObsVersion() {
            return this.obsVersion;
        }

        public final int getObsChannels() {
            return this.obsChannels;
        }

        public final int getTileDim() {
            return this.tileDim;
        }

        public final int getActionDim() {
            return this.actionDim;
        }

        public /* synthetic */ OnnxSpec(int i, String str, int i2, int i3, int i4, int i5, int i6, String str2, String str3, Map map, int i7, DefaultConstructorMarker defaultConstructorMarker) {
            this(i, str, i2, i3, i4, i5, i6, (i7 & 128) != 0 ? "obs" : str2, (i7 & 256) != 0 ? "logits" : str3, (i7 & 512) != 0 ? MapsKt.emptyMap() : map);
        }

        public final String getObsInputName() {
            return this.obsInputName;
        }

        public final String getActionOutputName() {
            return this.actionOutputName;
        }

        public final Map<String, AuxInput> getAuxInputs() {
            return this.auxInputs;
        }
    }

    /* JADX INFO: compiled from: OnnxModelStore.kt */
    @Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0016\n\u0002\b\n\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0081\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0005HÆ\u0003J\u001d\u0010\u000e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0015HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0016"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$AuxInput;", "", "type", "Lai/onnxruntime/OnnxJavaType;", "shape", "", "<init>", "(Lai/onnxruntime/OnnxJavaType;[J)V", "getType", "()Lai/onnxruntime/OnnxJavaType;", "getShape", "()[J", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final /* data */ class AuxInput {
        public static final int $stable = 8;
        private final long[] shape;
        private final OnnxJavaType type;

        public static /* synthetic */ AuxInput copy$default(AuxInput auxInput, OnnxJavaType onnxJavaType, long[] jArr, int i, Object obj) {
            if ((i & 1) != 0) {
                onnxJavaType = auxInput.type;
            }
            if ((i & 2) != 0) {
                jArr = auxInput.shape;
            }
            return auxInput.copy(onnxJavaType, jArr);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final OnnxJavaType getType() {
            return this.type;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final long[] getShape() {
            return this.shape;
        }

        public final AuxInput copy(OnnxJavaType type, long[] shape) {
            Intrinsics.checkNotNullParameter(type, "type");
            Intrinsics.checkNotNullParameter(shape, "shape");
            return new AuxInput(type, shape);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof AuxInput)) {
                return false;
            }
            AuxInput auxInput = (AuxInput) other;
            return this.type == auxInput.type && Intrinsics.areEqual(this.shape, auxInput.shape);
        }

        public int hashCode() {
            return (this.type.hashCode() * 31) + Arrays.hashCode(this.shape);
        }

        public String toString() {
            return "AuxInput(type=" + this.type + ", shape=" + Arrays.toString(this.shape) + ")";
        }

        public AuxInput(OnnxJavaType onnxJavaType, long[] jArr) {
            Intrinsics.checkNotNullParameter(onnxJavaType, "type");
            Intrinsics.checkNotNullParameter(jArr, "shape");
            this.type = onnxJavaType;
            this.shape = jArr;
        }

        public final long[] getShape() {
            return this.shape;
        }

        public final OnnxJavaType getType() {
            return this.type;
        }
    }

    /* JADX INFO: compiled from: OnnxModelStore.kt */
    @Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007¢\u0006\u0004\b\b\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0011\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0012\u001a\u00020\u0007HÆ\u0003J'\u0010\u0013\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u0007HÆ\u0001J\u0013\u0010\u0014\u001a\u00020\u00152\b\u0010\u0016\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0017\u001a\u00020\u0018HÖ\u0001J\t\u0010\u0019\u001a\u00020\u001aHÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000f¨\u0006\u001b"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;", "", "file", "Ljava/io/File;", "session", "Lai/onnxruntime/OrtSession;", "spec", "Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;", "<init>", "(Ljava/io/File;Lai/onnxruntime/OrtSession;Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;)V", "getFile", "()Ljava/io/File;", "getSession", "()Lai/onnxruntime/OrtSession;", "getSpec", "()Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    private static final /* data */ class Cached {
        private final File file;
        private final OrtSession session;
        private final OnnxSpec spec;

        public static /* synthetic */ Cached copy$default(Cached cached, File file, OrtSession ortSession, OnnxSpec onnxSpec, int i, Object obj) {
            if ((i & 1) != 0) {
                file = cached.file;
            }
            if ((i & 2) != 0) {
                ortSession = cached.session;
            }
            if ((i & 4) != 0) {
                onnxSpec = cached.spec;
            }
            return cached.copy(file, ortSession, onnxSpec);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final File getFile() {
            return this.file;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final OrtSession getSession() {
            return this.session;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final OnnxSpec getSpec() {
            return this.spec;
        }

        public final Cached copy(File file, OrtSession session, OnnxSpec spec) {
            Intrinsics.checkNotNullParameter(file, "file");
            Intrinsics.checkNotNullParameter(session, "session");
            Intrinsics.checkNotNullParameter(spec, "spec");
            return new Cached(file, session, spec);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Cached)) {
                return false;
            }
            Cached cached = (Cached) other;
            return Intrinsics.areEqual(this.file, cached.file) && Intrinsics.areEqual(this.session, cached.session) && Intrinsics.areEqual(this.spec, cached.spec);
        }

        public int hashCode() {
            return (((this.file.hashCode() * 31) + this.session.hashCode()) * 31) + this.spec.hashCode();
        }

        public String toString() {
            return "Cached(file=" + this.file + ", session=" + this.session + ", spec=" + this.spec + ")";
        }

        public Cached(File file, OrtSession ortSession, OnnxSpec onnxSpec) {
            Intrinsics.checkNotNullParameter(file, "file");
            Intrinsics.checkNotNullParameter(ortSession, "session");
            Intrinsics.checkNotNullParameter(onnxSpec, "spec");
            this.file = file;
            this.session = ortSession;
            this.spec = onnxSpec;
        }

        public final File getFile() {
            return this.file;
        }

        public final OrtSession getSession() {
            return this.session;
        }

        public final OnnxSpec getSpec() {
            return this.spec;
        }
    }

    public final void initialize(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        appContext = context.getApplicationContext();
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0050  */
    public final ImportedPolicy info(Context context, int players) {
        String str;
        Intrinsics.checkNotNullParameter(context, "context");
        if (players != 3 && players != 4) {
            throw new IllegalArgumentException("Failed requirement.".toString());
        }
        SharedPreferences sharedPreferences = context.getSharedPreferences(PREFS, 0);
        File fileSelectedFile = selectedFile(context, players);
        if (!fileSelectedFile.isFile()) {
            return null;
        }
        String name = fileSelectedFile.getName();
        Intrinsics.checkNotNullExpressionValue(name, "getName(...)");
        if (StringsKt.endsWith(name, ".pth", true)) {
            str = "mortal-pth";
        } else {
            String name2 = fileSelectedFile.getName();
            Intrinsics.checkNotNullExpressionValue(name2, "getName(...)");
            if (StringsKt.endsWith(name2, ".pt", true)) {
                str = "mortal-pth";
            } else {
                str = "akagi-onnx";
            }
        }
        String string = sharedPreferences.getString("name_" + players, fileSelectedFile.getName());
        if (string == null) {
            string = fileSelectedFile.getName();
        }
        String str2 = string;
        Intrinsics.checkNotNull(str2);
        long length = fileSelectedFile.length();
        String string2 = sharedPreferences.getString("sha_" + players, "");
        String str3 = string2 == null ? "" : string2;
        String string3 = sharedPreferences.getString("format_" + players, str);
        return new ImportedPolicy(players, str2, length, str3, string3 == null ? str : string3);
    }

    public final boolean selectedCustom(Context context, int players) {
        Intrinsics.checkNotNullParameter(context, "context");
        return info(context, players) != null && context.getSharedPreferences(PREFS, 0).getBoolean(new StringBuilder("enabled_").append(players).toString(), false);
    }

    public final int enabledMask(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return (selectedCustom(context, 3) ? 2 : 0) | (selectedCustom(context, 4) ? 1 : 0);
    }

    public final void prepareSelected(Context context) throws JSONException {
        Intrinsics.checkNotNullParameter(context, "context");
        initialize(context);
        Iterator it = CollectionsKt.listOf(new Integer[]{4, 3}).iterator();
        while (it.hasNext()) {
            int iIntValue = ((Number) it.next()).intValue();
            if (!selectedCustom(context, iIntValue)) {
                synchronized (sessions) {
                    activeSessions.remove(Integer.valueOf(iIntValue));
                }
            } else if (activate(iIntValue) != 0) {
                context.getSharedPreferences(PREFS, 0).edit().putBoolean("enabled_" + iIntValue, false).apply();
                DiagnosticsStore diagnosticsStore = DiagnosticsStore.INSTANCE;
                JSONObject jSONObjectPut = new JSONObject().put("count", iIntValue);
                Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
                diagnosticsStore.appendAssistant(context, "ERROR", "assistant.model", "MODEL_STARTUP_FALLBACK", jSONObjectPut);
            }
        }
    }

    public final void selectBuiltIn(Context context, int players) throws JSONException {
        Intrinsics.checkNotNullParameter(context, "context");
        context.getSharedPreferences(PREFS, 0).edit().putBoolean("enabled_" + players, false).apply();
        DiagnosticsStore diagnosticsStore = DiagnosticsStore.INSTANCE;
        JSONObject jSONObjectPut = new JSONObject().put("count", players);
        Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
        diagnosticsStore.appendAssistant(context, "INFO", "assistant.model", "MODEL_BUILTIN", jSONObjectPut);
    }

    public final void selectCustom(Context context, int players) throws JSONException {
        Intrinsics.checkNotNullParameter(context, "context");
        if (info(context, players) == null) {
            throw new IllegalStateException("请先导入有效的 .onnx 或 .pth 模型".toString());
        }
        context.getSharedPreferences(PREFS, 0).edit().putBoolean("enabled_" + players, true).apply();
        DiagnosticsStore diagnosticsStore = DiagnosticsStore.INSTANCE;
        JSONObject jSONObjectPut = new JSONObject().put("count", players);
        Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
        diagnosticsStore.appendAssistant(context, "INFO", "assistant.model", "MODEL_CUSTOM_SELECTED", jSONObjectPut);
    }

    public final void delete(Context context, int players) throws JSONException {
        Intrinsics.checkNotNullParameter(context, "context");
        File fileSelectedFile = selectedFile(context, players);
        context.getSharedPreferences(PREFS, 0).edit().remove("enabled_" + players).remove("name_" + players).remove("sha_" + players).remove("file_" + players).remove("format_" + players).apply();
        Map<String, Cached> map = sessions;
        synchronized (map) {
            Collection<Cached> collectionValues = map.values();
            if (!(collectionValues instanceof Collection) || !collectionValues.isEmpty()) {
                Iterator<T> it = collectionValues.iterator();
                do {
                    if (it.hasNext()) {
                    }
                } while (!Intrinsics.areEqual(((Cached) it.next()).getFile().getAbsolutePath(), fileSelectedFile.getAbsolutePath()));
                Unit unit = Unit.INSTANCE;
            }
            fileSelectedFile.delete();
            Unit unit2 = Unit.INSTANCE;
        }
        DiagnosticsStore diagnosticsStore = DiagnosticsStore.INSTANCE;
        JSONObject jSONObjectPut = new JSONObject().put("count", players);
        Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
        diagnosticsStore.appendAssistant(context, "INFO", "assistant.model", "MODEL_DELETED", jSONObjectPut);
    }

    /* JADX WARN: Unreachable blocks removed: 2, instructions: 10 */
    /* JADX WARN: Unreachable blocks removed: 2, instructions: 2 */
    /* JADX WARN: Unreachable blocks removed: 2, instructions: 5 */
    /* JADX WARN: Unreachable blocks removed: 2, instructions: 9 */
    /*  JADX ERROR: JadxRuntimeException in pass: BlockProcessor
        jadx.core.utils.exceptions.JadxRuntimeException: Unreachable block: B:238:0x0661
        	at jadx.core.dex.visitors.blocks.BlockProcessor.checkForUnreachableBlocks(BlockProcessor.java:143)
        	at jadx.core.dex.visitors.blocks.BlockProcessor.processBlocksTree(BlockProcessor.java:58)
        	at jadx.core.dex.visitors.blocks.BlockProcessor.visit(BlockProcessor.java:50)
        */
    /* JADX INFO: renamed from: import, reason: not valid java name */
    public final com.yefeng.majmax.hookprobe.manager.ImportedPolicy m3574import(android.content.Context r53, android.net.Uri r54) {
        /*
            Method dump skipped, instruction units count: 2619
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.yefeng.majmax.hookprobe.manager.OnnxModelStore.m3574import(android.content.Context, android.net.Uri):com.yefeng.majmax.hookprobe.manager.ImportedPolicy");
    }

    static /* synthetic */ void import$log$default(String str, Ref.ObjectRef objectRef, Ref.ObjectRef objectRef2, Ref.LongRef longRef, long j, Ref.ObjectRef objectRef3, Ref.ObjectRef objectRef4, Uri uri, Context context, String str2, String str3, Throwable th, Integer num, int i, Object obj) throws JSONException {
        import$log(str, objectRef, objectRef2, longRef, j, objectRef3, objectRef4, uri, context, str2, (i & 1024) != 0 ? "INFO" : str3, (i & 2048) != 0 ? null : th, (i & 4096) != 0 ? null : num);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void import$log(String str, Ref.ObjectRef<String> objectRef, Ref.ObjectRef<String> objectRef2, Ref.LongRef longRef, long j, Ref.ObjectRef<Integer> objectRef3, Ref.ObjectRef<String> objectRef4, Uri uri, Context context, String str2, String str3, Throwable th, Integer num) throws JSONException {
        JSONObject jSONObjectPut = new JSONObject().put("importId", str).put("stage", objectRef.element).put("format", objectRef2.element).put("bytes", longRef.element).put("elapsedMs", TimeUnit.NANOSECONDS.toMillis(System.nanoTime() - j));
        Integer num2 = (Integer) objectRef3.element;
        if (num2 != null) {
            jSONObjectPut.put("nativeStatus", num2.intValue());
        }
        if (num != null) {
            jSONObjectPut.put("count", num.intValue());
        }
        if (th != null) {
            jSONObjectPut.put("reason", objectRef4.element).put("errorClass", th.getClass().getSimpleName());
            String message = th.getMessage();
            if (message == null) {
                message = "";
            }
            String string = uri.toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            jSONObjectPut.put("errorMessage", new Regex("(?:[A-Za-z]:[\\\\/]|/)[^\\s()]+").replace(StringsKt.replace$default(message, string, "[source]", false, 4, (Object) null), "[path]"));
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            DiagnosticsStore diagnosticsStore = DiagnosticsStore.INSTANCE;
            Intrinsics.checkNotNull(jSONObjectPut);
            diagnosticsStore.appendAssistant(context, str3, "assistant.model", str2, jSONObjectPut);
            Result.m3584constructorimpl(Unit.INSTANCE);
        } catch (Throwable th2) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m3584constructorimpl(ResultKt.createFailure(th2));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final CharSequence import$lambda$19(byte b) {
        String str = String.format("%02x", Arrays.copyOf(new Object[]{Byte.valueOf(b)}, 1));
        Intrinsics.checkNotNullExpressionValue(str, "format(...)");
        return str;
    }

    private final boolean isZipArchive(int[] signature) {
        if (signature[0] != 80 || signature[1] != 75) {
            return false;
        }
        int i = signature[2];
        return (i == 3 && signature[3] == 4) || (i == 5 && signature[3] == 6) || (i == 7 && signature[3] == 8);
    }

    @JvmStatic
    public static final float[] infer(int players, float[] observation) throws JSONException {
        Intrinsics.checkNotNullParameter(observation, "observation");
        Context context = appContext;
        if (context == null) {
            return null;
        }
        if (players != 3 && players != 4) {
            return null;
        }
        try {
            synchronized (sessions) {
                if (failedPlayers.contains(Integer.valueOf(players))) {
                    return null;
                }
                Cached cached = activeSessions.get(Integer.valueOf(players));
                if (cached == null) {
                    return null;
                }
                return run$default(INSTANCE, cached.getSession(), cached.getSpec(), observation, false, 8, null);
            }
        } catch (Throwable unused) {
            DiagnosticsStore diagnosticsStore = DiagnosticsStore.INSTANCE;
            JSONObject jSONObjectPut = new JSONObject().put("count", players);
            Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
            diagnosticsStore.appendAssistant(context, "ERROR", "assistant.model", "MODEL_INFERENCE_FAILED", jSONObjectPut);
            synchronized (sessions) {
                failedPlayers.add(Integer.valueOf(players));
                activeSessions.remove(Integer.valueOf(players));
                return null;
            }
        }
    }

    @JvmStatic
    public static final int activate(int players) throws JSONException {
        Context context = appContext;
        if (context == null) {
            return -1;
        }
        if (players == 3 || players == 4) {
            OnnxModelStore onnxModelStore = INSTANCE;
            if (onnxModelStore.selectedCustom(context, players)) {
                try {
                    File fileSelectedFile = onnxModelStore.selectedFile(context, players);
                    if (!fileSelectedFile.isFile()) {
                        throw new IllegalStateException("模型文件不存在".toString());
                    }
                    String string = context.getSharedPreferences(PREFS, 0).getString("format_" + players, "");
                    if (string == null) {
                        string = "";
                    }
                    if (!Intrinsics.areEqual(string, "mortal-pth")) {
                        String name = fileSelectedFile.getName();
                        Intrinsics.checkNotNullExpressionValue(name, "getName(...)");
                        if (!StringsKt.endsWith(name, ".pth", true)) {
                            String name2 = fileSelectedFile.getName();
                            Intrinsics.checkNotNullExpressionValue(name2, "getName(...)");
                            if (!StringsKt.endsWith(name2, ".pt", true)) {
                                Map<String, Cached> map = sessions;
                                synchronized (map) {
                                    Cached cachedCreateValidatedCached = map.get(fileSelectedFile.getAbsolutePath());
                                    if (cachedCreateValidatedCached == null) {
                                        cachedCreateValidatedCached = onnxModelStore.createValidatedCached(fileSelectedFile, players);
                                        map.put(fileSelectedFile.getAbsolutePath(), cachedCreateValidatedCached);
                                    }
                                    AiNative.configureCustomContract(players, cachedCreateValidatedCached.getSpec().getContractKind(), cachedCreateValidatedCached.getSpec().getObsVersion(), cachedCreateValidatedCached.getSpec().getObsChannels(), cachedCreateValidatedCached.getSpec().getActionDim());
                                    activeSessions.put(Integer.valueOf(players), cachedCreateValidatedCached);
                                    failedPlayers.remove(Integer.valueOf(players));
                                }
                                return 0;
                            }
                            DiagnosticsStore diagnosticsStore = DiagnosticsStore.INSTANCE;
                            JSONObject jSONObjectPut = new JSONObject().put("count", players);
                            Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
                            diagnosticsStore.appendAssistant(context, "ERROR", "assistant.model", "MODEL_ACTIVATION_FAILED", jSONObjectPut);
                            return -1;
                        }
                    }
                    String absolutePath = fileSelectedFile.getAbsolutePath();
                    Intrinsics.checkNotNullExpressionValue(absolutePath, "getAbsolutePath(...)");
                    int iLoadMortalPth = AiNative.loadMortalPth(players, absolutePath, true);
                    if (iLoadMortalPth != players) {
                        throw new IllegalStateException(("无法加载 Mortal .pth 模型 (状态码: " + iLoadMortalPth + ")").toString());
                    }
                    synchronized (sessions) {
                        activeSessions.remove(Integer.valueOf(players));
                        failedPlayers.remove(Integer.valueOf(players));
                    }
                    return 0;
                } catch (Throwable unused) {
                    DiagnosticsStore diagnosticsStore2 = DiagnosticsStore.INSTANCE;
                    JSONObject jSONObjectPut2 = new JSONObject().put("count", players);
                    Intrinsics.checkNotNullExpressionValue(jSONObjectPut2, "put(...)");
                    diagnosticsStore2.appendAssistant(context, "ERROR", "assistant.model", "MODEL_ACTIVATION_FAILED", jSONObjectPut2);
                    return -1;
                }
            }
        }
        return -1;
    }

    public final String selfTest(Context context, int players) {
        Intrinsics.checkNotNullParameter(context, "context");
        long jNanoTime = System.nanoTime();
        File fileSelectedFile = selectedFile(context, players);
        if (!fileSelectedFile.isFile()) {
            throw new IllegalStateException(("尚未导入" + players + "人模型").toString());
        }
        String string = context.getSharedPreferences(PREFS, 0).getString("format_" + players, "");
        if (!Intrinsics.areEqual(string != null ? string : "", "mortal-pth")) {
            String name = fileSelectedFile.getName();
            Intrinsics.checkNotNullExpressionValue(name, "getName(...)");
            if (!StringsKt.endsWith(name, ".pth", true)) {
                String name2 = fileSelectedFile.getName();
                Intrinsics.checkNotNullExpressionValue(name2, "getName(...)");
                if (!StringsKt.endsWith(name2, ".pt", true)) {
                    Cached cachedCreateValidatedCached = createValidatedCached(fileSelectedFile, players);
                    OrtSession ortSession = (AutoCloseable) cachedCreateValidatedCached.getSession();
                    try {
                        INSTANCE.run(ortSession, cachedCreateValidatedCached.getSpec(), new float[cachedCreateValidatedCached.getSpec().getObsChannels() * cachedCreateValidatedCached.getSpec().getTileDim()], true);
                        AutoCloseableKt.closeFinally(ortSession, (Throwable) null);
                        return players + "人 " + (cachedCreateValidatedCached.getSpec().getContractKind() == 1 ? "Mortal (.onnx)" : "Akagi (.onnx)") + " 模型可用 · " + TimeUnit.NANOSECONDS.toMillis(System.nanoTime() - jNanoTime) + " ms";
                    } catch (Throwable th) {
                        try {
                            throw th;
                        } catch (Throwable th2) {
                            AutoCloseableKt.closeFinally(ortSession, th);
                            throw th2;
                        }
                    }
                }
            }
        }
        String absolutePath = fileSelectedFile.getAbsolutePath();
        Intrinsics.checkNotNullExpressionValue(absolutePath, "getAbsolutePath(...)");
        int iLoadMortalPth = AiNative.loadMortalPth(players, absolutePath, false);
        if (iLoadMortalPth == players) {
            return players + "人 Mortal (.pth) 加载与推理自检通过（实验性）· " + TimeUnit.NANOSECONDS.toMillis(System.nanoTime() - jNanoTime) + " ms";
        }
        throw new IllegalStateException(("Mortal .pth 模型自检失败 (状态码: " + iLoadMortalPth + ")").toString());
    }

    static /* synthetic */ OnnxSpec validateOnnx$default(OnnxModelStore onnxModelStore, File file, Integer num, int i, Object obj) {
        if ((i & 2) != 0) {
            num = null;
        }
        return onnxModelStore.validateOnnx(file, num);
    }

    private final OnnxSpec validateOnnx(File file, Integer expectedPlayers) {
        OrtSession ortSessionCreateSession = createSession(file);
        OrtSession ortSession = (AutoCloseable) ortSessionCreateSession;
        try {
            OnnxSpec onnxSpecInspectAndVerifyOnnx = INSTANCE.inspectAndVerifyOnnx(ortSessionCreateSession, expectedPlayers);
            AutoCloseableKt.closeFinally(ortSession, (Throwable) null);
            return onnxSpecInspectAndVerifyOnnx;
        } catch (Throwable th) {
            try {
                throw th;
            } catch (Throwable th2) {
                AutoCloseableKt.closeFinally(ortSession, th);
                throw th2;
            }
        }
    }

    private final Cached createValidatedCached(File file, int players) {
        OrtSession ortSessionCreateSession = createSession(file);
        try {
            return new Cached(file, ortSessionCreateSession, inspectAndVerifyOnnx(ortSessionCreateSession, Integer.valueOf(players)));
        } catch (Throwable th) {
            ortSessionCreateSession.close();
            throw th;
        }
    }

    private final OnnxSpec inspectAndVerifyOnnx(OrtSession session, Integer expectedPlayers) {
        OnnxSpec onnxSpec;
        Set inputNames = session.getInputNames();
        Intrinsics.checkNotNullExpressionValue(inputNames, "getInputNames(...)");
        Set set = inputNames;
        LinkedHashMap linkedHashMap = new LinkedHashMap(RangesKt.coerceAtLeast(MapsKt.mapCapacity(CollectionsKt.collectionSizeOrDefault(set, 10)), 16));
        for (Object obj : set) {
            OnnxModelStore onnxModelStore = INSTANCE;
            Map inputInfo = session.getInputInfo();
            Intrinsics.checkNotNullExpressionValue(inputInfo, "getInputInfo(...)");
            Object value = MapsKt.getValue(inputInfo, (String) obj);
            Intrinsics.checkNotNullExpressionValue(value, "getValue(...)");
            linkedHashMap.put(obj, onnxModelStore.tensorInfo((NodeInfo) value));
        }
        LinkedHashMap linkedHashMap2 = linkedHashMap;
        Set setEntrySet = linkedHashMap2.entrySet();
        ArrayList arrayList = new ArrayList();
        for (Object obj2 : setEntrySet) {
            if (((TensorInfo) ((Map.Entry) obj2).getValue()).getShape().length == 3) {
                arrayList.add(obj2);
            }
        }
        Map.Entry entry = (Map.Entry) CollectionsKt.singleOrNull(arrayList);
        if (entry == null) {
            throw new IllegalArgumentException("需要唯一的 float32 观察输入 [1, C, T]");
        }
        if (((TensorInfo) entry.getValue()).type != OnnxJavaType.FLOAT) {
            throw new IllegalArgumentException("Failed requirement.".toString());
        }
        long[] shape = ((TensorInfo) entry.getValue()).getShape();
        long j = shape[0];
        if (j != 1 && j != -1) {
            throw new IllegalArgumentException("Failed requirement.".toString());
        }
        Set outputNames = session.getOutputNames();
        Intrinsics.checkNotNullExpressionValue(outputNames, "getOutputNames(...)");
        Set<String> set2 = outputNames;
        ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(set2, 10));
        for (String str : set2) {
            OnnxModelStore onnxModelStore2 = INSTANCE;
            Map outputInfo = session.getOutputInfo();
            Intrinsics.checkNotNullExpressionValue(outputInfo, "getOutputInfo(...)");
            Object value2 = MapsKt.getValue(outputInfo, str);
            Intrinsics.checkNotNullExpressionValue(value2, "getValue(...)");
            arrayList2.add(TuplesKt.to(str, onnxModelStore2.tensorInfo((NodeInfo) value2)));
        }
        ArrayList arrayList3 = new ArrayList();
        for (Object obj3 : arrayList2) {
            TensorInfo tensorInfo = (TensorInfo) ((Pair) obj3).component2();
            if (tensorInfo.type == OnnxJavaType.FLOAT && tensorInfo.getShape().length == 2 && KNOWN_ACTION_SPACES.contains(Integer.valueOf((int) tensorInfo.getShape()[1]))) {
                arrayList3.add(obj3);
            }
        }
        Pair pair = (Pair) CollectionsKt.singleOrNull(arrayList3);
        if (pair == null) {
            throw new IllegalArgumentException("需要唯一的动作输出 [1, A]");
        }
        if (((TensorInfo) pair.getSecond()).getShape()[0] != 1 && ((TensorInfo) pair.getSecond()).getShape()[0] != -1) {
            throw new IllegalArgumentException("Failed requirement.".toString());
        }
        int i = (int) shape[1];
        int i2 = (int) shape[2];
        int i3 = (int) ((TensorInfo) pair.getSecond()).getShape()[1];
        OnnxModelMetadata metadata = session.getMetadata();
        if ((i == 39 && i2 == 34 && i3 == 82) || (i == 37 && i2 == 27 && i3 == 60)) {
            int i4 = i3 == 82 ? 4 : 3;
            if (!Intrinsics.areEqual(inspectAndVerifyOnnx$value(metadata, "majmax.contract"), "akagi-policy-v1")) {
                throw new IllegalArgumentException("Akagi 模型需要声明 akagi-policy-v1 协议".toString());
            }
            if (!Intrinsics.areEqual(inspectAndVerifyOnnx$value(metadata, "majmax.players"), String.valueOf(i4))) {
                throw new IllegalArgumentException("模型人数声明不匹配".toString());
            }
            if (!Intrinsics.areEqual(inspectAndVerifyOnnx$value(metadata, "majmax.obs_schema"), "1")) {
                throw new IllegalArgumentException("特征协议版本不匹配".toString());
            }
            if (!Intrinsics.areEqual(inspectAndVerifyOnnx$value(metadata, "majmax.action_codec"), "riichienv-core-0.4.8")) {
                throw new IllegalArgumentException("动作编号协议不匹配".toString());
            }
            if (linkedHashMap2.size() == 1 && session.getOutputNames().size() == 1) {
                String description = metadata.getDescription();
                Intrinsics.checkNotNullExpressionValue(description, "getDescription(...)");
                Object key = entry.getKey();
                Intrinsics.checkNotNullExpressionValue(key, "<get-key>(...)");
                String str2 = (String) key;
                Object first = pair.getFirst();
                Intrinsics.checkNotNullExpressionValue(first, "<get-first>(...)");
                onnxSpec = new OnnxSpec(i4, description, 0, 1, i, i2, i3, str2, (String) first, null, 512, null);
                i2 = i2;
            } else {
                throw new IllegalArgumentException("Akagi 模型不支持额外输入输出".toString());
            }
        } else if (i2 == 34 && (((i == 934 || i == 1012) && i3 == 46) || (i == 775 && i3 == 44))) {
            int i5 = i3 == 46 ? 4 : 3;
            int i6 = i == 934 ? 3 : 4;
            String strInspectAndVerifyOnnx$value = inspectAndVerifyOnnx$value(metadata, "majmax.contract");
            Intrinsics.checkNotNull(strInspectAndVerifyOnnx$value);
            if (strInspectAndVerifyOnnx$value.length() != 0 && !StringsKt.startsWith$default(strInspectAndVerifyOnnx$value, "mortal", false, 2, (Object) null)) {
                throw new IllegalArgumentException("模型协议与 Mortal 不匹配".toString());
            }
            String strInspectAndVerifyOnnx$value2 = inspectAndVerifyOnnx$value(metadata, "majmax.obs_version");
            Intrinsics.checkNotNull(strInspectAndVerifyOnnx$value2);
            if (strInspectAndVerifyOnnx$value2.length() != 0 && !Intrinsics.areEqual(strInspectAndVerifyOnnx$value2, String.valueOf(i6))) {
                throw new IllegalArgumentException("Mortal 特征版本声明不匹配".toString());
            }
            String strInspectAndVerifyOnnx$value3 = inspectAndVerifyOnnx$value(metadata, "majmax.players");
            Intrinsics.checkNotNull(strInspectAndVerifyOnnx$value3);
            if (strInspectAndVerifyOnnx$value3.length() != 0 && !Intrinsics.areEqual(strInspectAndVerifyOnnx$value3, String.valueOf(i5))) {
                throw new IllegalArgumentException("Mortal 模型人数声明不匹配".toString());
            }
            LinkedHashMap linkedHashMap3 = new LinkedHashMap();
            for (Map.Entry entry2 : linkedHashMap2.entrySet()) {
                if (!Intrinsics.areEqual((String) entry2.getKey(), entry.getKey())) {
                    linkedHashMap3.put(entry2.getKey(), entry2.getValue());
                }
            }
            LinkedHashMap linkedHashMap4 = linkedHashMap3;
            LinkedHashMap linkedHashMap5 = new LinkedHashMap(MapsKt.mapCapacity(linkedHashMap4.size()));
            for (Map.Entry entry3 : linkedHashMap4.entrySet()) {
                Object key2 = entry3.getKey();
                TensorInfo tensorInfo2 = (TensorInfo) entry3.getValue();
                if (tensorInfo2.getShape().length == 2 && (tensorInfo2.getShape()[0] == 1 || tensorInfo2.getShape()[0] == -1)) {
                    if (tensorInfo2.getShape()[1] == i3) {
                        if (tensorInfo2.type != OnnxJavaType.BOOL && tensorInfo2.type != OnnxJavaType.FLOAT) {
                            throw new IllegalArgumentException("mask 仅支持 bool 或 float32".toString());
                        }
                        OnnxJavaType onnxJavaType = tensorInfo2.type;
                        Intrinsics.checkNotNullExpressionValue(onnxJavaType, "type");
                        long[] shape2 = tensorInfo2.getShape();
                        Intrinsics.checkNotNullExpressionValue(shape2, "getShape(...)");
                        linkedHashMap5.put(key2, new AuxInput(onnxJavaType, shape2));
                    }
                }
                throw new IllegalArgumentException(("Mortal 附加输入仅支持 [1," + i3 + "] 合法动作 mask").toString());
            }
            if (linkedHashMap5.size() <= 1) {
                String description2 = metadata.getDescription();
                Intrinsics.checkNotNullExpressionValue(description2, "getDescription(...)");
                Object key3 = entry.getKey();
                Intrinsics.checkNotNullExpressionValue(key3, "<get-key>(...)");
                String str3 = (String) key3;
                Object first2 = pair.getFirst();
                Intrinsics.checkNotNullExpressionValue(first2, "<get-first>(...)");
                onnxSpec = new OnnxSpec(i5, description2, 1, i6, i, i2, i3, str3, (String) first2, linkedHashMap5);
            } else {
                throw new IllegalArgumentException("Mortal 最多支持一个 mask 输入".toString());
            }
        } else {
            throw new IllegalArgumentException("支持 Akagi 及实验性 Mortal：四麻 v3 934×34 / v4 1012×34 → 46、三麻 775×34 → 44；其他结构暂不支持");
        }
        if (expectedPlayers != null && onnxSpec.getPlayers() != expectedPlayers.intValue()) {
            throw new IllegalArgumentException("模型适用人数不匹配".toString());
        }
        run(session, onnxSpec, new float[i * i2], true);
        return onnxSpec;
    }

    private static final String inspectAndVerifyOnnx$value(OnnxModelMetadata onnxModelMetadata, String str) {
        return (String) onnxModelMetadata.getCustomMetadataValue(str).orElse("");
    }

    static /* synthetic */ float[] run$default(OnnxModelStore onnxModelStore, OrtSession ortSession, OnnxSpec onnxSpec, float[] fArr, boolean z, int i, Object obj) {
        if ((i & 8) != 0) {
            z = false;
        }
        return onnxModelStore.run(ortSession, onnxSpec, fArr, z);
    }

    private final float[] run(OrtSession session, OnnxSpec spec, float[] observation, boolean validation) {
        boolean[] zArr;
        boolean z;
        OnnxTensor onnxTensorCreateTensor;
        int obsChannels = spec.getObsChannels() * spec.getTileDim();
        for (float f : observation) {
            if (Float.isInfinite(f) || Float.isNaN(f)) {
                throw new IllegalArgumentException("观察特征无效".toString());
            }
        }
        boolean z2 = true;
        if (spec.getContractKind() != 1) {
            if (observation.length != obsChannels) {
                throw new IllegalArgumentException("Failed requirement.".toString());
            }
            int actionDim = spec.getActionDim();
            zArr = new boolean[actionDim];
            for (int i = 0; i < actionDim; i++) {
                zArr[i] = true;
            }
        } else if (validation) {
            int actionDim2 = spec.getActionDim();
            zArr = new boolean[actionDim2];
            for (int i2 = 0; i2 < actionDim2; i2++) {
                zArr[i2] = true;
            }
        } else {
            if (observation.length != spec.getActionDim() + obsChannels) {
                throw new IllegalArgumentException("缺少当前合法动作 mask".toString());
            }
            int actionDim3 = spec.getActionDim();
            zArr = new boolean[actionDim3];
            for (int i3 = 0; i3 < actionDim3; i3++) {
                float f2 = observation[obsChannels + i3];
                if (f2 != 0.0f && f2 != 1.0f) {
                    throw new IllegalArgumentException("Failed requirement.".toString());
                }
                zArr[i3] = f2 == 1.0f;
            }
            int i4 = 0;
            while (true) {
                if (i4 >= actionDim3) {
                    throw new IllegalArgumentException("Failed requirement.".toString());
                }
                if (zArr[i4]) {
                    break;
                }
                i4++;
            }
        }
        ArrayList<OnnxTensor> arrayList = new ArrayList();
        final OrtSession.RunOptions runOptions = new OrtSession.RunOptions();
        ScheduledFuture<?> scheduledFutureSchedule = timeoutScheduler.schedule(new Runnable() { // from class: com.yefeng.majmax.hookprobe.manager.OnnxModelStore$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                OnnxModelStore.run$lambda$65(runOptions);
            }
        }, 500L, TimeUnit.MILLISECONDS);
        try {
            HashMap map = new HashMap();
            OrtEnvironment environment2 = getEnvironment();
            float[] fArrCopyOf = Arrays.copyOf(observation, obsChannels);
            Intrinsics.checkNotNullExpressionValue(fArrCopyOf, "copyOf(...)");
            OnnxTensor onnxTensorCreateTensor2 = OnnxTensor.createTensor(environment2, FloatBuffer.wrap(fArrCopyOf), new long[]{1, spec.getObsChannels(), spec.getTileDim()});
            arrayList.add(onnxTensorCreateTensor2);
            map.put(spec.getObsInputName(), onnxTensorCreateTensor2);
            for (Map.Entry<String, AuxInput> entry : spec.getAuxInputs().entrySet()) {
                String key = entry.getKey();
                if (entry.getValue().getType() == OnnxJavaType.BOOL) {
                    onnxTensorCreateTensor = OnnxTensor.createTensor(getEnvironment(), new boolean[][]{zArr});
                    z = z2;
                } else {
                    OrtEnvironment environment3 = getEnvironment();
                    int length = zArr.length;
                    float[] fArr = new float[length];
                    for (int i5 = 0; i5 < length; i5++) {
                        fArr[i5] = zArr[i5] ? 1.0f : 0.0f;
                    }
                    z = true;
                    onnxTensorCreateTensor = OnnxTensor.createTensor(environment3, FloatBuffer.wrap(fArr), new long[]{1, zArr.length});
                }
                arrayList.add(onnxTensorCreateTensor);
                map.put(key, onnxTensorCreateTensor);
                zArr = zArr;
                z2 = z;
            }
            boolean[] zArr2 = zArr;
            OrtSession.Result result = (AutoCloseable) session.run(map, SetsKt.setOf(spec.getActionOutputName()), runOptions);
            try {
                Object obj = result.get(spec.getActionOutputName()).get();
                Intrinsics.checkNotNull(obj, "null cannot be cast to non-null type ai.onnxruntime.OnnxTensor");
                FloatBuffer floatBuffer = ((OnnxTensor) obj).getFloatBuffer();
                int iRemaining = floatBuffer.remaining();
                float[] fArr2 = new float[iRemaining];
                floatBuffer.get(fArr2);
                if (iRemaining != spec.getActionDim()) {
                    throw new IllegalArgumentException("模型输出长度无效".toString());
                }
                for (int i6 = 0; i6 < iRemaining; i6++) {
                    if (zArr2[i6]) {
                        float f3 = fArr2[i6];
                        if (Float.isInfinite(f3) || Float.isNaN(f3) || (spec.getContractKind() != 0 && Math.abs(fArr2[i6]) > 10000.0f)) {
                            throw new IllegalArgumentException("模型合法动作输出无效".toString());
                        }
                    } else {
                        if (Float.isNaN(fArr2[i6])) {
                            throw new IllegalArgumentException("Failed requirement.".toString());
                        }
                        fArr2[i6] = 0.0f;
                    }
                }
                AutoCloseableKt.closeFinally(result, (Throwable) null);
                for (OnnxTensor onnxTensor : arrayList) {
                    Result.Companion companion = Result.INSTANCE;
                    onnxTensor.close();
                    Result.m3584constructorimpl(Unit.INSTANCE);
                }
                scheduledFutureSchedule.cancel(false);
                runOptions.close();
                return fArr2;
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    AutoCloseableKt.closeFinally(result, th);
                    throw th2;
                }
            }
        } catch (Throwable th3) {
            for (OnnxTensor onnxTensor2 : arrayList) {
                try {
                    Result.Companion companion2 = Result.INSTANCE;
                    onnxTensor2.close();
                    Result.m3584constructorimpl(Unit.INSTANCE);
                } catch (Throwable th4) {
                    Result.Companion companion3 = Result.INSTANCE;
                    Result.m3584constructorimpl(ResultKt.createFailure(th4));
                }
            }
            scheduledFutureSchedule.cancel(false);
            runOptions.close();
            throw th3;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void run$lambda$65(OrtSession.RunOptions runOptions) {
        try {
            Result.Companion companion = Result.INSTANCE;
            runOptions.setTerminate(true);
            Result.m3584constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
    }

    private final TensorInfo tensorInfo(NodeInfo info) {
        TensorInfo info2 = info.getInfo();
        TensorInfo tensorInfo = info2 instanceof TensorInfo ? info2 : null;
        if (tensorInfo != null) {
            return tensorInfo;
        }
        throw new IllegalArgumentException("只支持稠密张量模型");
    }

    private final void rejectExternalWeights(File file) {
        byte[] bytes = FilesKt.readBytes(file);
        byte[] bytes2 = "location".getBytes(Charsets.US_ASCII);
        Intrinsics.checkNotNullExpressionValue(bytes2, "getBytes(...)");
        int length = bytes.length - bytes2.length;
        int i = 4;
        if (4 > length) {
            return;
        }
        while (true) {
            int length2 = bytes2.length;
            int i2 = 0;
            while (true) {
                if (i2 >= length2) {
                    if (bytes[i - 2] != 10 || bytes[i - 1] != ((byte) bytes2.length) || bytes[i - 4] != 106) {
                        break;
                        break;
                        break;
                    }
                    throw new IllegalArgumentException("不支持引用外置权重文件的 ONNX 模型");
                }
                if (bytes[i + i2] != bytes2[i2]) {
                    break;
                } else {
                    i2++;
                }
            }
            if (i == length) {
                return;
            } else {
                i++;
            }
        }
    }

    private final OrtSession createSession(File file) {
        OrtSession.SessionOptions sessionOptions = new OrtSession.SessionOptions();
        try {
            return getEnvironment().createSession(file.getAbsolutePath(), sessionOptions);
        } finally {
            sessionOptions.close();
        }
    }

    public final void closeAll() {
        Map<String, Cached> map = sessions;
        synchronized (map) {
            for (Cached cached : map.values()) {
                try {
                    Result.Companion companion = Result.INSTANCE;
                    cached.getSession().close();
                    Result.m3584constructorimpl(Unit.INSTANCE);
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    Result.m3584constructorimpl(ResultKt.createFailure(th));
                }
            }
            sessions.clear();
            activeSessions.clear();
            failedPlayers.clear();
            Unit unit = Unit.INSTANCE;
        }
    }

    private final File selectedFile(Context context, int players) {
        String string = context.getSharedPreferences(PREFS, 0).getString("file_" + players, null);
        if (string != null) {
            return new File(context.getFilesDir(), string);
        }
        return new File(new File(context.getFilesDir(), "models"), "policy-" + players + ".onnx");
    }
}
