package com.yefeng.majmax.hookprobe;

import android.content.Context;
import android.os.Bundle;
import android.view.ViewGroup;
import androidx.core.app.NotificationCompat;
import com.yefeng.majmax.hookprobe.helper.InGameLocalizer;
import com.yefeng.majmax.hookprobe.manager.AssistLaunch;
import com.yefeng.majmax.hookprobe.manager.RecommendationPanelOverlay;
import com.yefeng.majmax.hookprobe.manager.TileBadgeOverlay;
import java.util.concurrent.ExecutorService;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: GameHintLayer.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J\b\u0010\u0002\u001a\u00020\u0003H\u0016¨\u0006\u0004²\u0006\f\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u008a\u0084\u0002"}, d2 = {"com/yefeng/majmax/hookprobe/GameHintLayer$tick$1", "Ljava/lang/Runnable;", "run", "", "MajsoulHookProbe_arm64Release", "parsedResult", "Lorg/json/JSONObject;"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class GameHintLayer$tick$1 implements Runnable {
    final /* synthetic */ GameHintLayer this$0;

    GameHintLayer$tick$1(GameHintLayer gameHintLayer) {
        this.this$0 = gameHintLayer;
    }

    @Override // java.lang.Runnable
    public void run() {
        final ViewGroup viewGroup = this.this$0.host;
        if (viewGroup == null) {
            return;
        }
        final int i = this.this$0.generation;
        final Context applicationContext = viewGroup.getContext().getApplicationContext();
        if (this.this$0.busy.compareAndSet(false, true)) {
            ExecutorService executorService = this.this$0.io;
            final GameHintLayer gameHintLayer = this.this$0;
            executorService.execute(new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameHintLayer$tick$1$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    GameHintLayer$tick$1.run$lambda$13(this.f$0, gameHintLayer, applicationContext, i, viewGroup);
                }
            });
        }
        this.this$0.main.postDelayed(this, 120L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void run$lambda$13(final GameHintLayer$tick$1 gameHintLayer$tick$1, final GameHintLayer gameHintLayer, Context context, final int i, final ViewGroup viewGroup) {
        Object objM3584constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(context.getContentResolver().call(gameHintLayer.uri, "hintSnapshot", (String) null, (Bundle) null));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        final Bundle bundle = (Bundle) (Result.m3590isFailureimpl(objM3584constructorimpl) ? null : objM3584constructorimpl);
        gameHintLayer.main.post(new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameHintLayer$tick$1$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() throws JSONException {
                GameHintLayer$tick$1.run$lambda$13$lambda$12(gameHintLayer, i, viewGroup, bundle, gameHintLayer$tick$1);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void run$lambda$13$lambda$12(GameHintLayer gameHintLayer, int i, ViewGroup viewGroup, Bundle bundle, final GameHintLayer$tick$1 gameHintLayer$tick$1) throws JSONException {
        Object objM3584constructorimpl;
        Object objM3584constructorimpl2;
        Object objM3584constructorimpl3;
        Object objM3584constructorimpl4;
        Unit unit;
        JSONObject jSONObjectRun$lambda$13$lambda$12$lambda$3;
        Object objM3584constructorimpl5;
        Unit unit2;
        gameHintLayer.busy.set(false);
        if (i == gameHintLayer.generation && gameHintLayer.host == viewGroup) {
            if (!gameHintLayer.presentationEnabled || !gameHintLayer.allowed() || (bundle != null && bundle.getBoolean("overlayMode", false))) {
                gameHintLayer.clearSurfaces();
                return;
            }
            if (bundle != null && Intrinsics.areEqual(bundle.getString("runMode"), "overlay")) {
                gameHintLayer.clearSurfaces();
                return;
            }
            Unit unit3 = null;
            if (bundle == null) {
                RecommendationPanelOverlay recommendationPanelOverlay = gameHintLayer.panel;
                if (recommendationPanelOverlay != null) {
                    recommendationPanelOverlay.update(null, false);
                }
                gameHintLayer.previousPanelResult = null;
                TileBadgeOverlay tileBadgeOverlay = gameHintLayer.badge;
                if (tileBadgeOverlay != null) {
                    JSONObject jSONObjectPut = new JSONObject().put(NotificationCompat.CATEGORY_STATUS, "waiting");
                    Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
                    tileBadgeOverlay.update(jSONObjectPut);
                }
                gameHintLayer.previousResult = "";
                gameHintLayer.previousCoords = "";
                gameHintLayer.previousButtons = "";
                return;
            }
            boolean zSyncLanguage = gameHintLayer.syncLanguage(InGameLocalizer.replyTag(bundle));
            if (!bundle.getBoolean(AssistLaunch.RUNNING)) {
                RecommendationPanelOverlay recommendationPanelOverlay2 = gameHintLayer.panel;
                if (recommendationPanelOverlay2 != null) {
                    recommendationPanelOverlay2.update(null, false);
                }
                gameHintLayer.previousPanelResult = null;
                TileBadgeOverlay tileBadgeOverlay2 = gameHintLayer.badge;
                if (tileBadgeOverlay2 != null) {
                    JSONObject jSONObjectPut2 = new JSONObject().put(NotificationCompat.CATEGORY_STATUS, "waiting");
                    Intrinsics.checkNotNullExpressionValue(jSONObjectPut2, "put(...)");
                    tileBadgeOverlay2.update(jSONObjectPut2);
                }
                gameHintLayer.previousResult = "";
                gameHintLayer.previousCoords = "";
                gameHintLayer.previousButtons = "";
                return;
            }
            final String string = bundle.getString("result");
            if (string == null) {
                string = "";
            }
            boolean z = bundle.getBoolean("recommendationPanel", true);
            Lazy lazy = LazyKt.lazy(new Function0() { // from class: com.yefeng.majmax.hookprobe.GameHintLayer$tick$1$$ExternalSyntheticLambda1
                public final Object invoke() {
                    return GameHintLayer$tick$1.run$lambda$13$lambda$12$lambda$2(this.f$0, string);
                }
            });
            if (!Intrinsics.areEqual(string, gameHintLayer.previousPanelResult) || z != gameHintLayer.previousPanelEnabled || zSyncLanguage) {
                RecommendationPanelOverlay recommendationPanelOverlay3 = gameHintLayer.panel;
                if (recommendationPanelOverlay3 != null) {
                    recommendationPanelOverlay3.update(run$lambda$13$lambda$12$lambda$3(lazy), z);
                }
                gameHintLayer.previousPanelResult = string;
                gameHintLayer.previousPanelEnabled = z;
            }
            String string2 = bundle.getString("coords");
            if (string2 == null) {
                string2 = "";
            }
            String string3 = bundle.getString("buttons");
            String str = string3 != null ? string3 : "";
            int i2 = bundle.getInt("sourceW");
            int i3 = bundle.getInt("sourceH");
            int i4 = bundle.getInt("buttonSourceW");
            int i5 = bundle.getInt("buttonSourceH");
            String str2 = i2 + "x" + i3;
            String str3 = i4 + "x" + i5;
            if (string.length() > 0 && !Intrinsics.areEqual(string, gameHintLayer.previousResult) && (jSONObjectRun$lambda$13$lambda$12$lambda$3 = run$lambda$13$lambda$12$lambda$3(lazy)) != null) {
                try {
                    Result.Companion companion = Result.INSTANCE;
                    TileBadgeOverlay tileBadgeOverlay3 = gameHintLayer.badge;
                    if (tileBadgeOverlay3 != null) {
                        tileBadgeOverlay3.update(jSONObjectRun$lambda$13$lambda$12$lambda$3);
                        unit2 = Unit.INSTANCE;
                    } else {
                        unit2 = null;
                    }
                    objM3584constructorimpl5 = Result.m3584constructorimpl(unit2);
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    objM3584constructorimpl5 = Result.m3584constructorimpl(ResultKt.createFailure(th));
                }
                if (Result.m3591isSuccessimpl(objM3584constructorimpl5)) {
                    gameHintLayer.previousResult = string;
                }
            }
            if (string2.length() > 0 && (!Intrinsics.areEqual(string2, gameHintLayer.previousCoords) || !Intrinsics.areEqual(str2, gameHintLayer.previousSource))) {
                try {
                    Result.Companion companion3 = Result.INSTANCE;
                    objM3584constructorimpl3 = Result.m3584constructorimpl(new JSONArray(string2));
                } catch (Throwable th2) {
                    Result.Companion companion4 = Result.INSTANCE;
                    objM3584constructorimpl3 = Result.m3584constructorimpl(ResultKt.createFailure(th2));
                }
                if (Result.m3590isFailureimpl(objM3584constructorimpl3)) {
                    objM3584constructorimpl3 = null;
                }
                JSONArray jSONArray = (JSONArray) objM3584constructorimpl3;
                if (jSONArray != null) {
                    try {
                        Result.Companion companion5 = Result.INSTANCE;
                        TileBadgeOverlay tileBadgeOverlay4 = gameHintLayer.badge;
                        if (tileBadgeOverlay4 != null) {
                            tileBadgeOverlay4.updateHookedCoords(jSONArray, i2, i3);
                            unit = Unit.INSTANCE;
                        } else {
                            unit = null;
                        }
                        objM3584constructorimpl4 = Result.m3584constructorimpl(unit);
                    } catch (Throwable th3) {
                        Result.Companion companion6 = Result.INSTANCE;
                        objM3584constructorimpl4 = Result.m3584constructorimpl(ResultKt.createFailure(th3));
                    }
                    if (Result.m3591isSuccessimpl(objM3584constructorimpl4)) {
                        gameHintLayer.previousCoords = string2;
                        gameHintLayer.previousSource = str2;
                    }
                }
            }
            if (str.length() > 0) {
                if (Intrinsics.areEqual(str, gameHintLayer.previousButtons) && Intrinsics.areEqual(str3, gameHintLayer.previousButtonSource)) {
                    return;
                }
                try {
                    Result.Companion companion7 = Result.INSTANCE;
                    objM3584constructorimpl = Result.m3584constructorimpl(new JSONArray(str));
                } catch (Throwable th4) {
                    Result.Companion companion8 = Result.INSTANCE;
                    objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th4));
                }
                if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
                    objM3584constructorimpl = null;
                }
                JSONArray jSONArray2 = (JSONArray) objM3584constructorimpl;
                if (jSONArray2 != null) {
                    try {
                        Result.Companion companion9 = Result.INSTANCE;
                        TileBadgeOverlay tileBadgeOverlay5 = gameHintLayer.badge;
                        if (tileBadgeOverlay5 != null) {
                            tileBadgeOverlay5.updateHookedButtons(jSONArray2, i4, i5);
                            unit3 = Unit.INSTANCE;
                        }
                        objM3584constructorimpl2 = Result.m3584constructorimpl(unit3);
                    } catch (Throwable th5) {
                        Result.Companion companion10 = Result.INSTANCE;
                        objM3584constructorimpl2 = Result.m3584constructorimpl(ResultKt.createFailure(th5));
                    }
                    if (Result.m3591isSuccessimpl(objM3584constructorimpl2)) {
                        gameHintLayer.previousButtons = str;
                        gameHintLayer.previousButtonSource = str3;
                    }
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final JSONObject run$lambda$13$lambda$12$lambda$2(GameHintLayer$tick$1 gameHintLayer$tick$1, String str) {
        Object objM3584constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(new JSONObject(str));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = null;
        }
        return (JSONObject) objM3584constructorimpl;
    }

    private static final JSONObject run$lambda$13$lambda$12$lambda$3(Lazy<? extends JSONObject> lazy) {
        return lazy.getValue();
    }
}
