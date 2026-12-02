package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.drawable.ColorDrawable;
import androidx.activity.ComponentActivity;
import androidx.activity.EdgeToEdge;
import androidx.activity.SystemBarStyle;
import androidx.compose.foundation.DarkThemeKt;
import androidx.compose.foundation.shape.CornerBasedShape;
import androidx.compose.foundation.shape.RoundedCornerShapeKt;
import androidx.compose.material3.MaterialThemeKt;
import androidx.compose.material3.Shapes;
import androidx.compose.material3.Typography;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.CompositionLocal;
import androidx.compose.runtime.DisposableEffectResult;
import androidx.compose.runtime.DisposableEffectScope;
import androidx.compose.runtime.EffectsKt;
import androidx.compose.runtime.RecomposeScopeImplKt;
import androidx.compose.runtime.ScopeUpdateScope;
import androidx.compose.ui.layout.LayoutKt;
import androidx.compose.ui.platform.AndroidCompositionLocals_androidKt;
import androidx.compose.ui.text.TextStyle;
import androidx.compose.ui.text.font.FontFamily;
import androidx.compose.ui.unit.Dp;
import androidx.compose.ui.unit.TextUnitKt;
import com.android.apksig.internal.apk.v4.V4Signature;
import com.wind.meditor.utils.NodeValue;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ManagerTheme.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000.\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u001a \u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0000\u001a\f\u0010\b\u001a\u00020\u0007*\u00020\tH\u0000\u001a \u0010\n\u001a\u00020\u00012\u0011\u0010\u000b\u001a\r\u0012\u0004\u0012\u00020\u00010\f¢\u0006\u0002\b\rH\u0001¢\u0006\u0002\u0010\u000e¨\u0006\u000f"}, d2 = {"applyManagerWindow", "", NodeValue.Application.Activity.TAG_NAME, "Landroidx/activity/ComponentActivity;", "choice", "Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;", "dark", "", "managerSystemDark", "Landroid/content/res/Configuration;", "HookManagerTheme", "content", "Lkotlin/Function0;", "Landroidx/compose/runtime/Composable;", "(Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;I)V", "MajsoulHookProbe_arm64Release"}, k = 2, mv = {2, 0, 0}, xi = 48)
public final class ManagerThemeKt {

    /* JADX INFO: compiled from: ManagerTheme.kt */
    @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[ManagerThemeChoice.values().length];
            try {
                iArr[ManagerThemeChoice.SYSTEM.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[ManagerThemeChoice.LIGHT.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[ManagerThemeChoice.DARK.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit HookManagerTheme$lambda$7(Function2 function2, int i, Composer composer, int i2) {
        HookManagerTheme(function2, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean applyManagerWindow$lambda$0(boolean z, Resources resources) {
        Intrinsics.checkNotNullParameter(resources, "it");
        return z;
    }

    public static final void applyManagerWindow(ComponentActivity componentActivity, ManagerThemeChoice managerThemeChoice, final boolean z) {
        SystemBarStyle systemBarStyleAuto;
        Intrinsics.checkNotNullParameter(componentActivity, NodeValue.Application.Activity.TAG_NAME);
        Intrinsics.checkNotNullParameter(managerThemeChoice, "choice");
        int i = WhenMappings.$EnumSwitchMapping$0[managerThemeChoice.ordinal()];
        if (i == 1) {
            systemBarStyleAuto = SystemBarStyle.Companion.auto(0, 0, new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerThemeKt$$ExternalSyntheticLambda2
                public final Object invoke(Object obj) {
                    return Boolean.valueOf(ManagerThemeKt.applyManagerWindow$lambda$0(z, (Resources) obj));
                }
            });
        } else if (i == 2) {
            systemBarStyleAuto = SystemBarStyle.Companion.light(0, 0);
        } else {
            if (i != 3) {
                throw new NoWhenBranchMatchedException();
            }
            systemBarStyleAuto = SystemBarStyle.Companion.dark(0);
        }
        EdgeToEdge.enable(componentActivity, systemBarStyleAuto, systemBarStyleAuto);
        componentActivity.getWindow().setBackgroundDrawable(new ColorDrawable(z ? BrandPalette.DARK_BACKGROUND : BrandPalette.LIGHT_BACKGROUND));
    }

    public static final boolean managerSystemDark(Configuration configuration) {
        Intrinsics.checkNotNullParameter(configuration, "<this>");
        return (configuration.uiMode & 48) == 32;
    }

    public static final void HookManagerTheme(final Function2<? super Composer, ? super Integer, Unit> function2, Composer composer, final int i) {
        int i2;
        Intrinsics.checkNotNullParameter(function2, "content");
        Composer composerStartRestartGroup = composer.startRestartGroup(1150623043);
        if ((i & 6) == 0) {
            i2 = (composerStartRestartGroup.changedInstance(function2) ? 4 : 2) | i;
        } else {
            i2 = i;
        }
        if ((i2 & 3) == 2 && composerStartRestartGroup.getSkipping()) {
            composerStartRestartGroup.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1150623043, i2, -1, "com.yefeng.majmax.hookprobe.manager.HookManagerTheme (ManagerTheme.kt:124)");
            }
            CompositionLocal localContext = AndroidCompositionLocals_androidKt.getLocalContext();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC:CompositionLocal.kt#9igjgp");
            Object objConsume = composerStartRestartGroup.consume(localContext);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            final Context context = (Context) objConsume;
            final ManagerThemeChoice managerThemeChoice = (ManagerThemeChoice) ManagerThemeState.INSTANCE.getChoice().getValue();
            final boolean zDark = managerThemeChoice.dark(DarkThemeKt.isSystemInDarkTheme(composerStartRestartGroup, 0));
            Boolean boolValueOf = Boolean.valueOf(zDark);
            composerStartRestartGroup.startReplaceGroup(-614899465);
            boolean zChangedInstance = composerStartRestartGroup.changedInstance(context) | composerStartRestartGroup.changed(managerThemeChoice) | composerStartRestartGroup.changed(zDark);
            Object objRememberedValue = composerStartRestartGroup.rememberedValue();
            if (zChangedInstance || objRememberedValue == Composer.Companion.getEmpty()) {
                objRememberedValue = new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerThemeKt$$ExternalSyntheticLambda0
                    public final Object invoke(Object obj) {
                        return ManagerThemeKt.HookManagerTheme$lambda$4$lambda$3(context, managerThemeChoice, zDark, (DisposableEffectScope) obj);
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
            }
            composerStartRestartGroup.endReplaceGroup();
            EffectsKt.DisposableEffect(context, managerThemeChoice, boolValueOf, (Function1) objRememberedValue, composerStartRestartGroup, 0);
            composerStartRestartGroup.startReplaceGroup(-614894630);
            Object objRememberedValue2 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue2 == Composer.Companion.getEmpty()) {
                Typography typography = new Typography((TextStyle) null, (TextStyle) null, (TextStyle) null, (TextStyle) null, (TextStyle) null, (TextStyle) null, (TextStyle) null, (TextStyle) null, (TextStyle) null, (TextStyle) null, (TextStyle) null, (TextStyle) null, (TextStyle) null, (TextStyle) null, (TextStyle) null, LayoutKt.LargeDimension, (DefaultConstructorMarker) null);
                TextStyle bodyLarge = typography.getBodyLarge();
                TextStyle textStyleM2489copyp1EtxEg = bodyLarge.m2489copyp1EtxEg((16744447 & 1) != 0 ? bodyLarge.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? bodyLarge.spanStyle.getFontSize() : TextUnitKt.getSp(16), (16744447 & 4) != 0 ? bodyLarge.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? bodyLarge.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? bodyLarge.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? bodyLarge.spanStyle.getFontFamily() : FontFamily.INSTANCE.getDefault(), (16744447 & 64) != 0 ? bodyLarge.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? bodyLarge.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? bodyLarge.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? bodyLarge.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? bodyLarge.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? bodyLarge.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? bodyLarge.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? bodyLarge.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? bodyLarge.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? bodyLarge.paragraphStyle.getTextAlign() : 0, (16744447 & 65536) != 0 ? bodyLarge.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? bodyLarge.paragraphStyle.getLineHeight() : TextUnitKt.getSp(24), (16744447 & 262144) != 0 ? bodyLarge.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? bodyLarge.platformStyle : null, (16744447 & 1048576) != 0 ? bodyLarge.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? bodyLarge.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? bodyLarge.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? bodyLarge.paragraphStyle.getTextMotion() : null);
                TextStyle bodyMedium = typography.getBodyMedium();
                TextStyle textStyleM2489copyp1EtxEg2 = bodyMedium.m2489copyp1EtxEg((16744447 & 1) != 0 ? bodyMedium.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? bodyMedium.spanStyle.getFontSize() : TextUnitKt.getSp(14), (16744447 & 4) != 0 ? bodyMedium.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? bodyMedium.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? bodyMedium.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? bodyMedium.spanStyle.getFontFamily() : FontFamily.INSTANCE.getDefault(), (16744447 & 64) != 0 ? bodyMedium.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? bodyMedium.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? bodyMedium.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? bodyMedium.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? bodyMedium.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? bodyMedium.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? bodyMedium.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? bodyMedium.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? bodyMedium.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? bodyMedium.paragraphStyle.getTextAlign() : 0, (16744447 & 65536) != 0 ? bodyMedium.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? bodyMedium.paragraphStyle.getLineHeight() : TextUnitKt.getSp(22), (16744447 & 262144) != 0 ? bodyMedium.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? bodyMedium.platformStyle : null, (16744447 & 1048576) != 0 ? bodyMedium.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? bodyMedium.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? bodyMedium.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? bodyMedium.paragraphStyle.getTextMotion() : null);
                TextStyle bodySmall = typography.getBodySmall();
                TextStyle textStyleM2489copyp1EtxEg3 = bodySmall.m2489copyp1EtxEg((16744447 & 1) != 0 ? bodySmall.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? bodySmall.spanStyle.getFontSize() : TextUnitKt.getSp(12), (16744447 & 4) != 0 ? bodySmall.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? bodySmall.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? bodySmall.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? bodySmall.spanStyle.getFontFamily() : FontFamily.INSTANCE.getDefault(), (16744447 & 64) != 0 ? bodySmall.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? bodySmall.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? bodySmall.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? bodySmall.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? bodySmall.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? bodySmall.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? bodySmall.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? bodySmall.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? bodySmall.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? bodySmall.paragraphStyle.getTextAlign() : 0, (16744447 & 65536) != 0 ? bodySmall.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? bodySmall.paragraphStyle.getLineHeight() : TextUnitKt.getSp(18), (16744447 & 262144) != 0 ? bodySmall.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? bodySmall.platformStyle : null, (16744447 & 1048576) != 0 ? bodySmall.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? bodySmall.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? bodySmall.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? bodySmall.paragraphStyle.getTextMotion() : null);
                TextStyle titleMedium = typography.getTitleMedium();
                TextStyle textStyleM2489copyp1EtxEg4 = titleMedium.m2489copyp1EtxEg((16744447 & 1) != 0 ? titleMedium.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? titleMedium.spanStyle.getFontSize() : TextUnitKt.getSp(17), (16744447 & 4) != 0 ? titleMedium.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? titleMedium.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? titleMedium.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? titleMedium.spanStyle.getFontFamily() : null, (16744447 & 64) != 0 ? titleMedium.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? titleMedium.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? titleMedium.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? titleMedium.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? titleMedium.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? titleMedium.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? titleMedium.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? titleMedium.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? titleMedium.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? titleMedium.paragraphStyle.getTextAlign() : 0, (16744447 & 65536) != 0 ? titleMedium.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? titleMedium.paragraphStyle.getLineHeight() : 0L, (16744447 & 262144) != 0 ? titleMedium.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? titleMedium.platformStyle : null, (16744447 & 1048576) != 0 ? titleMedium.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? titleMedium.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? titleMedium.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? titleMedium.paragraphStyle.getTextMotion() : null);
                TextStyle headlineSmall = typography.getHeadlineSmall();
                objRememberedValue2 = new Typography((TextStyle) null, (TextStyle) null, (TextStyle) null, (TextStyle) null, (TextStyle) null, headlineSmall.m2489copyp1EtxEg((16744447 & 1) != 0 ? headlineSmall.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? headlineSmall.spanStyle.getFontSize() : TextUnitKt.getSp(23), (16744447 & 4) != 0 ? headlineSmall.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? headlineSmall.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? headlineSmall.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? headlineSmall.spanStyle.getFontFamily() : null, (16744447 & 64) != 0 ? headlineSmall.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? headlineSmall.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? headlineSmall.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? headlineSmall.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? headlineSmall.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? headlineSmall.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? headlineSmall.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? headlineSmall.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? headlineSmall.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? headlineSmall.paragraphStyle.getTextAlign() : 0, (16744447 & 65536) != 0 ? headlineSmall.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? headlineSmall.paragraphStyle.getLineHeight() : 0L, (16744447 & 262144) != 0 ? headlineSmall.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? headlineSmall.platformStyle : null, (16744447 & 1048576) != 0 ? headlineSmall.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? headlineSmall.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? headlineSmall.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? headlineSmall.paragraphStyle.getTextMotion() : null), (TextStyle) null, textStyleM2489copyp1EtxEg4, (TextStyle) null, textStyleM2489copyp1EtxEg, textStyleM2489copyp1EtxEg2, textStyleM2489copyp1EtxEg3, (TextStyle) null, (TextStyle) null, (TextStyle) null, 29023, (DefaultConstructorMarker) null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue2);
            }
            Typography typography2 = (Typography) objRememberedValue2;
            composerStartRestartGroup.endReplaceGroup();
            composerStartRestartGroup.startReplaceGroup(-614876371);
            Object objRememberedValue3 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue3 == Composer.Companion.getEmpty()) {
                objRememberedValue3 = new Shapes((CornerBasedShape) null, RoundedCornerShapeKt.RoundedCornerShape-0680j_4(Dp.m2987constructorimpl(12)), RoundedCornerShapeKt.RoundedCornerShape-0680j_4(Dp.m2987constructorimpl(16)), RoundedCornerShapeKt.RoundedCornerShape-0680j_4(Dp.m2987constructorimpl(24)), (CornerBasedShape) null, 17, (DefaultConstructorMarker) null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue3);
            }
            Shapes shapes = (Shapes) objRememberedValue3;
            composerStartRestartGroup.endReplaceGroup();
            MaterialThemeKt.MaterialTheme(zDark ? ManagerColors.INSTANCE.getDark() : ManagerColors.INSTANCE.getLight(), shapes, typography2, function2, composerStartRestartGroup, ((i2 << 9) & V4Signature.MAX_SIGNING_INFOS_SIZE) | 432, 0);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerThemeKt$$ExternalSyntheticLambda1
                public final Object invoke(Object obj, Object obj2) {
                    return ManagerThemeKt.HookManagerTheme$lambda$7(function2, i, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final DisposableEffectResult HookManagerTheme$lambda$4$lambda$3(Context context, ManagerThemeChoice managerThemeChoice, boolean z, DisposableEffectScope disposableEffectScope) {
        Intrinsics.checkNotNullParameter(disposableEffectScope, "$this$DisposableEffect");
        ComponentActivity componentActivity = context instanceof ComponentActivity ? (ComponentActivity) context : null;
        if (componentActivity != null) {
            applyManagerWindow(componentActivity, managerThemeChoice, z);
        }
        return new DisposableEffectResult() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerThemeKt$HookManagerTheme$lambda$4$lambda$3$$inlined$onDispose$1
            public void dispose() {
            }
        };
    }
}
