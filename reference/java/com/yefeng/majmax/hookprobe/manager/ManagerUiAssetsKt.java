package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import androidx.compose.foundation.ImageKt;
import androidx.compose.foundation.layout.BoxKt;
import androidx.compose.foundation.layout.BoxScope;
import androidx.compose.foundation.layout.BoxScopeInstance;
import androidx.compose.foundation.layout.SizeKt;
import androidx.compose.runtime.Applier;
import androidx.compose.runtime.ComposablesKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.CompositionLocal;
import androidx.compose.runtime.CompositionLocalMap;
import androidx.compose.runtime.RecomposeScopeImplKt;
import androidx.compose.runtime.ScopeUpdateScope;
import androidx.compose.runtime.SnapshotStateKt;
import androidx.compose.runtime.State;
import androidx.compose.runtime.Updater;
import androidx.compose.ui.Alignment;
import androidx.compose.ui.ComposedModifierKt;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.graphics.ColorFilter;
import androidx.compose.ui.graphics.ImageBitmap;
import androidx.compose.ui.layout.ContentScale;
import androidx.compose.ui.layout.MeasurePolicy;
import androidx.compose.ui.node.ComposeUiNode;
import androidx.compose.ui.platform.AndroidCompositionLocals_androidKt;
import androidx.compose.ui.platform.CompositionLocalsKt;
import androidx.compose.ui.unit.Density;
import com.android.apksig.internal.apk.AndroidBinXmlParser;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.ArraysKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;

/* JADX INFO: compiled from: ManagerUiAssets.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000$\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0011\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\u001a\u0017\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\u0001¢\u0006\u0004\b\u0004\u0010\u0005\u001a!\u0010\u0006\u001a\u00020\u00072\u0012\u0010\b\u001a\n\u0012\u0006\b\u0001\u0012\u00020\u00070\t\"\u00020\u0007H\u0001¢\u0006\u0002\u0010\n¨\u0006\u000b²\u0006\f\u0010\f\u001a\u0004\u0018\u00010\rX\u008a\u0084\u0002²\u0006\n\u0010\u000e\u001a\u00020\u0007X\u008a\u0084\u0002"}, d2 = {"ManagerLogo", "", "size", "Landroidx/compose/ui/unit/Dp;", "ManagerLogo-8Feqmps", "(FLandroidx/compose/runtime/Composer;I)V", "rememberManagerLicense", "", "paths", "", "([Ljava/lang/String;Landroidx/compose/runtime/Composer;I)Ljava/lang/String;", "MajsoulHookProbe_arm64Release", "logo", "Landroidx/compose/ui/graphics/ImageBitmap;", "text"}, k = 2, mv = {2, 0, 0}, xi = 48)
public final class ManagerUiAssetsKt {
    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit ManagerLogo_8Feqmps$lambda$5(float f, int i, Composer composer, int i2) {
        m3563ManagerLogo8Feqmps(f, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: renamed from: ManagerLogo-8Feqmps, reason: not valid java name */
    public static final void m3563ManagerLogo8Feqmps(final float f, Composer composer, final int i) {
        int i2;
        Composer composerStartRestartGroup = composer.startRestartGroup(1405003665);
        if ((i & 6) == 0) {
            i2 = (composerStartRestartGroup.changed(f) ? 4 : 2) | i;
        } else {
            i2 = i;
        }
        if ((i2 & 3) != 2 || !composerStartRestartGroup.getSkipping()) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1405003665, i2, -1, "com.yefeng.majmax.hookprobe.manager.ManagerLogo (ManagerUiAssets.kt:55)");
            }
            CompositionLocal localContext = AndroidCompositionLocals_androidKt.getLocalContext();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC:CompositionLocal.kt#9igjgp");
            Object objConsume = composerStartRestartGroup.consume(localContext);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            Context applicationContext = ((Context) objConsume).getApplicationContext();
            CompositionLocal localDensity = CompositionLocalsKt.getLocalDensity();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC:CompositionLocal.kt#9igjgp");
            Object objConsume2 = composerStartRestartGroup.consume(localDensity);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            int iCoerceIn = RangesKt.coerceIn(((Density) objConsume2).mo1695roundToPx0680j_4(f), 1, AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP);
            ImageBitmap imageBitmapCachedLogo = ManagerUiAssets.INSTANCE.cachedLogo(iCoerceIn);
            Integer numValueOf = Integer.valueOf(iCoerceIn);
            composerStartRestartGroup.startReplaceGroup(-270988172);
            boolean zChangedInstance = composerStartRestartGroup.changedInstance(applicationContext) | composerStartRestartGroup.changed(iCoerceIn);
            ManagerUiAssetsKt$ManagerLogo$logo$2$1 managerUiAssetsKt$ManagerLogo$logo$2$1RememberedValue = composerStartRestartGroup.rememberedValue();
            if (zChangedInstance || managerUiAssetsKt$ManagerLogo$logo$2$1RememberedValue == Composer.Companion.getEmpty()) {
                managerUiAssetsKt$ManagerLogo$logo$2$1RememberedValue = new ManagerUiAssetsKt$ManagerLogo$logo$2$1(applicationContext, iCoerceIn, null);
                composerStartRestartGroup.updateRememberedValue(managerUiAssetsKt$ManagerLogo$logo$2$1RememberedValue);
            }
            composerStartRestartGroup.endReplaceGroup();
            State stateProduceState = SnapshotStateKt.produceState(imageBitmapCachedLogo, applicationContext, numValueOf, (Function2) managerUiAssetsKt$ManagerLogo$logo$2$1RememberedValue, composerStartRestartGroup, 0);
            Modifier modifier = SizeKt.size-3ABfNKs(Modifier.Companion, f);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 733328855, "CC(Box)P(2,1,3)72@3384L130:Box.kt#2w3rfo");
            MeasurePolicy measurePolicyMaybeCachedBoxMeasurePolicy = BoxKt.maybeCachedBoxMeasurePolicy(Alignment.Companion.getTopStart(), false);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
            int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
            CompositionLocalMap currentCompositionLocalMap = composerStartRestartGroup.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifier);
            Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
            if (!(composerStartRestartGroup.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            composerStartRestartGroup.startReusableNode();
            if (composerStartRestartGroup.getInserting()) {
                composerStartRestartGroup.createNode(constructor);
            } else {
                composerStartRestartGroup.useNode();
            }
            Composer composer2 = Updater.constructor-impl(composerStartRestartGroup);
            Updater.set-impl(composer2, measurePolicyMaybeCachedBoxMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
            Updater.set-impl(composer2, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
            Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
            if (composer2.getInserting() || !Intrinsics.areEqual(composer2.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                composer2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                composer2.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
            }
            Updater.set-impl(composer2, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -2146769399, "C73@3429L9:Box.kt#2w3rfo");
            BoxScope boxScope = BoxScopeInstance.INSTANCE;
            ImageBitmap imageBitmapManagerLogo_8Feqmps$lambda$2 = ManagerLogo_8Feqmps$lambda$2(stateProduceState);
            composerStartRestartGroup.startReplaceGroup(-150505634);
            if (imageBitmapManagerLogo_8Feqmps$lambda$2 != null) {
                ImageKt.Image-5h-nEew(imageBitmapManagerLogo_8Feqmps$lambda$2, (String) null, SizeKt.size-3ABfNKs(Modifier.Companion, f), (Alignment) null, (ContentScale) null, 0.0f, (ColorFilter) null, 0, composerStartRestartGroup, 48, 248);
            }
            composerStartRestartGroup.endReplaceGroup();
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            composerStartRestartGroup.endNode();
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            composerStartRestartGroup.skipToGroupEnd();
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerUiAssetsKt$$ExternalSyntheticLambda0
                public final Object invoke(Object obj, Object obj2) {
                    return ManagerUiAssetsKt.ManagerLogo_8Feqmps$lambda$5(f, i, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    public static final String rememberManagerLicense(String[] strArr, Composer composer, int i) {
        Intrinsics.checkNotNullParameter(strArr, "paths");
        composer.startReplaceGroup(-1474597624);
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventStart(-1474597624, i, -1, "com.yefeng.majmax.hookprobe.manager.rememberManagerLicense (ManagerUiAssets.kt:68)");
        }
        CompositionLocal localContext = AndroidCompositionLocals_androidKt.getLocalContext();
        ComposerKt.sourceInformationMarkerStart(composer, 2023513938, "CC:CompositionLocal.kt#9igjgp");
        Object objConsume = composer.consume(localContext);
        ComposerKt.sourceInformationMarkerEnd(composer);
        Context applicationContext = ((Context) objConsume).getApplicationContext();
        String strJoinToString$default = ArraysKt.joinToString$default(strArr, "|", (CharSequence) null, (CharSequence) null, 0, (CharSequence) null, (Function1) null, 62, (Object) null);
        String strCachedLicense = ManagerUiAssets.INSTANCE.cachedLicense(strJoinToString$default);
        if (strCachedLicense == null) {
            strCachedLicense = "…";
        }
        String str = strCachedLicense;
        composer.startReplaceGroup(-358957166);
        boolean zChangedInstance = composer.changedInstance(applicationContext) | composer.changedInstance(strArr);
        ManagerUiAssetsKt$rememberManagerLicense$text$2$1 managerUiAssetsKt$rememberManagerLicense$text$2$1RememberedValue = composer.rememberedValue();
        if (zChangedInstance || managerUiAssetsKt$rememberManagerLicense$text$2$1RememberedValue == Composer.Companion.getEmpty()) {
            managerUiAssetsKt$rememberManagerLicense$text$2$1RememberedValue = new ManagerUiAssetsKt$rememberManagerLicense$text$2$1(applicationContext, strArr, null);
            composer.updateRememberedValue(managerUiAssetsKt$rememberManagerLicense$text$2$1RememberedValue);
        }
        composer.endReplaceGroup();
        String strRememberManagerLicense$lambda$7 = rememberManagerLicense$lambda$7(SnapshotStateKt.produceState(str, applicationContext, strJoinToString$default, (Function2) managerUiAssetsKt$rememberManagerLicense$text$2$1RememberedValue, composer, 0));
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventEnd();
        }
        composer.endReplaceGroup();
        return strRememberManagerLicense$lambda$7;
    }

    private static final ImageBitmap ManagerLogo_8Feqmps$lambda$2(State<? extends ImageBitmap> state) {
        return (ImageBitmap) state.getValue();
    }

    private static final String rememberManagerLicense$lambda$7(State<String> state) {
        return (String) state.getValue();
    }
}
