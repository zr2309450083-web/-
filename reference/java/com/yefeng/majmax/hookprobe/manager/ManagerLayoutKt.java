package com.yefeng.majmax.hookprobe.manager;

import androidx.compose.animation.AnimatedVisibilityKt;
import androidx.compose.animation.AnimatedVisibilityScope;
import androidx.compose.animation.EnterTransition;
import androidx.compose.animation.ExitTransition;
import androidx.compose.animation.core.AnimateAsStateKt;
import androidx.compose.animation.core.AnimationSpec;
import androidx.compose.foundation.BorderStroke;
import androidx.compose.foundation.BorderStrokeKt;
import androidx.compose.foundation.ClickableKt;
import androidx.compose.foundation.ScrollKt;
import androidx.compose.foundation.gestures.FlingBehavior;
import androidx.compose.foundation.interaction.MutableInteractionSource;
import androidx.compose.foundation.layout.Arrangement;
import androidx.compose.foundation.layout.BoxKt;
import androidx.compose.foundation.layout.BoxScope;
import androidx.compose.foundation.layout.BoxScopeInstance;
import androidx.compose.foundation.layout.BoxWithConstraintsKt;
import androidx.compose.foundation.layout.BoxWithConstraintsScope;
import androidx.compose.foundation.layout.ColumnKt;
import androidx.compose.foundation.layout.ColumnScope;
import androidx.compose.foundation.layout.ColumnScopeInstance;
import androidx.compose.foundation.layout.IntrinsicKt;
import androidx.compose.foundation.layout.IntrinsicSize;
import androidx.compose.foundation.layout.PaddingKt;
import androidx.compose.foundation.layout.PaddingValues;
import androidx.compose.foundation.layout.RowKt;
import androidx.compose.foundation.layout.RowScope;
import androidx.compose.foundation.layout.RowScopeInstance;
import androidx.compose.foundation.layout.SizeKt;
import androidx.compose.foundation.lazy.LazyDslKt;
import androidx.compose.foundation.lazy.LazyItemScope;
import androidx.compose.foundation.lazy.LazyListScope;
import androidx.compose.foundation.lazy.LazyListState;
import androidx.compose.foundation.shape.RoundedCornerShapeKt;
import androidx.compose.material.icons.Icons;
import androidx.compose.material.icons.automirrored.filled.KeyboardArrowRightKt;
import androidx.compose.material3.ButtonColors;
import androidx.compose.material3.ButtonDefaults;
import androidx.compose.material3.ButtonElevation;
import androidx.compose.material3.ButtonKt;
import androidx.compose.material3.CardColors;
import androidx.compose.material3.CardDefaults;
import androidx.compose.material3.CardElevation;
import androidx.compose.material3.CardKt;
import androidx.compose.material3.ColorScheme;
import androidx.compose.material3.DividerKt;
import androidx.compose.material3.IconKt;
import androidx.compose.material3.MaterialTheme;
import androidx.compose.material3.SurfaceKt;
import androidx.compose.material3.TextKt;
import androidx.compose.runtime.Applier;
import androidx.compose.runtime.ComposablesKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.CompositionLocal;
import androidx.compose.runtime.CompositionLocalMap;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.RecomposeScopeImplKt;
import androidx.compose.runtime.ScopeUpdateScope;
import androidx.compose.runtime.SnapshotMutationPolicy;
import androidx.compose.runtime.SnapshotStateKt;
import androidx.compose.runtime.State;
import androidx.compose.runtime.Updater;
import androidx.compose.runtime.internal.ComposableLambdaKt;
import androidx.compose.runtime.saveable.RememberSaveableKt;
import androidx.compose.runtime.saveable.Saver;
import androidx.compose.ui.Alignment;
import androidx.compose.ui.ComposedModifierKt;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.graphics.Color;
import androidx.compose.ui.graphics.Shape;
import androidx.compose.ui.graphics.vector.ImageVector;
import androidx.compose.ui.layout.MeasurePolicy;
import androidx.compose.ui.node.ComposeUiNode;
import androidx.compose.ui.platform.CompositionLocalsKt;
import androidx.compose.ui.semantics.Role;
import androidx.compose.ui.text.TextStyle;
import androidx.compose.ui.text.font.FontFamily;
import androidx.compose.ui.text.font.FontStyle;
import androidx.compose.ui.text.font.FontWeight;
import androidx.compose.ui.text.style.TextAlign;
import androidx.compose.ui.text.style.TextDecoration;
import androidx.compose.ui.unit.Density;
import androidx.compose.ui.unit.Dp;
import androidx.profileinstaller.ProfileVerifier;
import com.android.apksig.internal.apk.AndroidBinXmlParser;
import com.wind.meditor.utils.NodeValue;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;

/* JADX INFO: compiled from: ManagerLayout.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000p\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0010\u0007\u001a3\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u001c\u0010\u0004\u001a\u0018\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00010\u0005¢\u0006\u0002\b\u0007¢\u0006\u0002\b\bH\u0001¢\u0006\u0002\u0010\t\u001a.\u0010\n\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0017\u0010\u0004\u001a\u0013\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\u00010\u0005¢\u0006\u0002\b\u0007H\u0001¢\u0006\u0002\u0010\f\u001a7\u0010\r\u001a\u00020\u0001*\u00020\u000b2\u0006\u0010\u000e\u001a\u00020\u000f2\u001c\u0010\u0004\u001a\u0018\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00010\u0005¢\u0006\u0002\b\u0007¢\u0006\u0002\b\bH\u0000¢\u0006\u0002\u0010\u0010\u001a(\u0010\u0011\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0011\u0010\u0004\u001a\r\u0012\u0004\u0012\u00020\u00010\u0012¢\u0006\u0002\b\bH\u0001¢\u0006\u0002\u0010\u0013\u001aQ\u0010\u0014\u001a\u00020\u00012\b\b\u0002\u0010\u0015\u001a\u00020\u00162\b\b\u0002\u0010\u0017\u001a\u00020\u00182\u0010\b\u0002\u0010\u0019\u001a\n\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u00122\u001c\u0010\u0004\u001a\u0018\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00010\u0005¢\u0006\u0002\b\u0007¢\u0006\u0002\b\bH\u0001¢\u0006\u0002\u0010\u001a\u001a?\u0010\u001b\u001a\u00020\u00012\u0017\u0010\u001c\u001a\u0013\u0012\u0004\u0012\u00020\u0016\u0012\u0004\u0012\u00020\u00010\u0005¢\u0006\u0002\b\b2\u0017\u0010\u001d\u001a\u0013\u0012\u0004\u0012\u00020\u0016\u0012\u0004\u0012\u00020\u00010\u0005¢\u0006\u0002\b\bH\u0001¢\u0006\u0002\u0010\u001e\u001aM\u0010\u001f\u001a\u00020\u00012\f\u0010\u0019\u001a\b\u0012\u0004\u0012\u00020\u00010\u00122\b\b\u0002\u0010\u0015\u001a\u00020\u00162\b\b\u0002\u0010 \u001a\u00020!2\u001c\u0010\u0004\u001a\u0018\u0012\u0004\u0012\u00020\"\u0012\u0004\u0012\u00020\u00010\u0005¢\u0006\u0002\b\u0007¢\u0006\u0002\b\bH\u0001¢\u0006\u0002\u0010#\u001aW\u0010$\u001a\u00020\u00012\f\u0010\u0019\u001a\b\u0012\u0004\u0012\u00020\u00010\u00122\b\b\u0002\u0010\u0015\u001a\u00020\u00162\b\b\u0002\u0010 \u001a\u00020!2\b\b\u0002\u0010%\u001a\u00020!2\u001c\u0010\u0004\u001a\u0018\u0012\u0004\u0012\u00020\"\u0012\u0004\u0012\u00020\u00010\u0005¢\u0006\u0002\b\u0007¢\u0006\u0002\b\bH\u0001¢\u0006\u0002\u0010&\u001aM\u0010'\u001a\u00020\u00012\f\u0010\u0019\u001a\b\u0012\u0004\u0012\u00020\u00010\u00122\b\b\u0002\u0010\u0015\u001a\u00020\u00162\b\b\u0002\u0010 \u001a\u00020!2\u001c\u0010\u0004\u001a\u0018\u0012\u0004\u0012\u00020\"\u0012\u0004\u0012\u00020\u00010\u0005¢\u0006\u0002\b\u0007¢\u0006\u0002\b\bH\u0001¢\u0006\u0002\u0010#\u001a?\u0010(\u001a\u00020\u00012\u0006\u0010)\u001a\u00020\u000f2\b\b\u0002\u0010*\u001a\u00020+2\u001c\u0010\u0004\u001a\u0018\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00010\u0005¢\u0006\u0002\b\u0007¢\u0006\u0002\b\bH\u0001¢\u0006\u0004\b,\u0010-\u001a)\u0010.\u001a\u00020\u00012\u0006\u0010/\u001a\u00020\u000f2\b\b\u0002\u00100\u001a\u00020!2\b\b\u0002\u00101\u001a\u000202H\u0001¢\u0006\u0002\u00103\u001aN\u00104\u001a\u00020\u00012\u0006\u0010)\u001a\u00020\u000f2\n\b\u0002\u00105\u001a\u0004\u0018\u00010\u000f2\u0006\u00106\u001a\u0002072\f\u0010\u0019\u001a\b\u0012\u0004\u0012\u00020\u00010\u00122\u0015\b\u0002\u00108\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0012¢\u0006\u0002\b\bH\u0001¢\u0006\u0002\u00109\u001aU\u0010:\u001a\u00020\u00012\u0006\u0010;\u001a\u00020!2\f\u0010\u0019\u001a\b\u0012\u0004\u0012\u00020\u00010\u00122\b\b\u0002\u0010\u0015\u001a\u00020\u00162\b\b\u0002\u0010 \u001a\u00020!2\u001c\u0010\u0004\u001a\u0018\u0012\u0004\u0012\u00020\"\u0012\u0004\u0012\u00020\u00010\u0005¢\u0006\u0002\b\u0007¢\u0006\u0002\b\bH\u0001¢\u0006\u0002\u0010<¨\u0006=²\u0006\n\u0010>\u001a\u00020!X\u008a\u008e\u0002²\u0006\n\u0010?\u001a\u00020@X\u008a\u0084\u0002"}, d2 = {"ManagerPage", "", "padding", "Landroidx/compose/foundation/layout/PaddingValues;", "content", "Lkotlin/Function1;", "Landroidx/compose/foundation/layout/ColumnScope;", "Lkotlin/ExtensionFunctionType;", "Landroidx/compose/runtime/Composable;", "(Landroidx/compose/foundation/layout/PaddingValues;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;I)V", "ManagerLazyPage", "Landroidx/compose/foundation/lazy/LazyListScope;", "(Landroidx/compose/foundation/layout/PaddingValues;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V", "managerSection", "key", "", "(Landroidx/compose/foundation/lazy/LazyListScope;Ljava/lang/String;Lkotlin/jvm/functions/Function3;)V", "ManagerContent", "Lkotlin/Function0;", "(Landroidx/compose/foundation/layout/PaddingValues;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;I)V", "ManagerCard", "modifier", "Landroidx/compose/ui/Modifier;", "colors", "Landroidx/compose/material3/CardColors;", "onClick", "(Landroidx/compose/ui/Modifier;Landroidx/compose/material3/CardColors;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V", "ManagerActions", "first", "second", "(Lkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;I)V", "ManagerButton", "enabled", "", "Landroidx/compose/foundation/layout/RowScope;", "(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZLkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V", "ManagerOutlinedButton", "destructive", "(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZZLkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V", "ManagerTextButton", "ManagerDisclosure", "title", "labelColor", "Landroidx/compose/ui/graphics/Color;", "ManagerDisclosure-3IgeMak", "(Ljava/lang/String;JLkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V", "ManagerBadge", "text", "warning", "tone", "Lcom/yefeng/majmax/hookprobe/manager/BadgeTone;", "(Ljava/lang/String;ZLcom/yefeng/majmax/hookprobe/manager/BadgeTone;Landroidx/compose/runtime/Composer;II)V", "ManagerSettingRow", "subtitle", NodeValue.Application.ICON, "Landroidx/compose/ui/graphics/vector/ImageVector;", "trailing", "(Ljava/lang/String;Ljava/lang/String;Landroidx/compose/ui/graphics/vector/ImageVector;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V", "ManagerModeButton", "selected", "(ZLkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZLkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V", "MajsoulHookProbe_arm64Release", "expanded", "angle", ""}, k = 2, mv = {2, 0, 0}, xi = 48)
public final class ManagerLayoutKt {

    /* JADX INFO: compiled from: ManagerLayout.kt */
    @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[BadgeTone.values().length];
            try {
                iArr[BadgeTone.Neutral.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[BadgeTone.Success.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[BadgeTone.Warning.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[BadgeTone.Error.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit ManagerActions$lambda$6(Function3 function3, Function3 function4, int i, Composer composer, int i2) {
        ManagerActions(function3, function4, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit ManagerBadge$lambda$19(String str, boolean z, BadgeTone badgeTone, int i, int i2, Composer composer, int i3) {
        ManagerBadge(str, z, badgeTone, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1), i2);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit ManagerButton$lambda$7(Function0 function0, Modifier modifier, boolean z, Function3 function3, int i, int i2, Composer composer, int i3) {
        ManagerButton(function0, modifier, z, function3, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1), i2);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit ManagerCard$lambda$5(Modifier modifier, CardColors cardColors, Function0 function0, Function3 function3, int i, int i2, Composer composer, int i3) {
        ManagerCard(modifier, cardColors, function0, function3, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1), i2);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit ManagerContent$lambda$4(PaddingValues paddingValues, Function2 function2, int i, Composer composer, int i2) {
        ManagerContent(paddingValues, function2, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit ManagerDisclosure_3IgeMak$lambda$18(String str, long j, Function3 function3, int i, int i2, Composer composer, int i3) {
        m3560ManagerDisclosure3IgeMak(str, j, function3, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1), i2);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit ManagerLazyPage$lambda$1(PaddingValues paddingValues, Function1 function1, int i, Composer composer, int i2) {
        ManagerLazyPage(paddingValues, function1, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit ManagerModeButton$lambda$24(boolean z, Function0 function0, Modifier modifier, boolean z2, Function3 function3, int i, int i2, Composer composer, int i3) {
        ManagerModeButton(z, function0, modifier, z2, function3, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1), i2);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit ManagerOutlinedButton$lambda$8(Function0 function0, Modifier modifier, boolean z, boolean z2, Function3 function3, int i, int i2, Composer composer, int i3) {
        ManagerOutlinedButton(function0, modifier, z, z2, function3, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1), i2);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit ManagerPage$lambda$0(PaddingValues paddingValues, Function3 function3, int i, Composer composer, int i2) {
        ManagerPage(paddingValues, function3, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit ManagerSettingRow$lambda$23(String str, String str2, ImageVector imageVector, Function0 function0, Function2 function2, int i, int i2, Composer composer, int i3) {
        ManagerSettingRow(str, str2, imageVector, function0, function2, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1), i2);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit ManagerTextButton$lambda$9(Function0 function0, Modifier modifier, boolean z, Function3 function3, int i, int i2, Composer composer, int i3) {
        ManagerTextButton(function0, modifier, z, function3, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1), i2);
        return Unit.INSTANCE;
    }

    public static final void ManagerPage(final PaddingValues paddingValues, final Function3<? super ColumnScope, ? super Composer, ? super Integer, Unit> function3, Composer composer, final int i) {
        int i2;
        Intrinsics.checkNotNullParameter(paddingValues, "padding");
        Intrinsics.checkNotNullParameter(function3, "content");
        Composer composerStartRestartGroup = composer.startRestartGroup(184544239);
        if ((i & 6) == 0) {
            i2 = (composerStartRestartGroup.changed(paddingValues) ? 4 : 2) | i;
        } else {
            i2 = i;
        }
        if ((i & 48) == 0) {
            i2 |= composerStartRestartGroup.changedInstance(function3) ? 32 : 16;
        }
        if ((i2 & 19) != 18 || !composerStartRestartGroup.getSkipping()) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(184544239, i2, -1, "com.yefeng.majmax.hookprobe.manager.ManagerPage (ManagerLayout.kt:68)");
            }
            ManagerContent(paddingValues, ComposableLambdaKt.rememberComposableLambda(2129894421, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerPage.1
                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer2, int i3) {
                    if ((i3 & 3) != 2 || !composer2.getSkipping()) {
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(2129894421, i3, -1, "com.yefeng.majmax.hookprobe.manager.ManagerPage.<anonymous> (ManagerLayout.kt:70)");
                        }
                        Modifier modifier = PaddingKt.padding-3ABfNKs(ScrollKt.verticalScroll$default(SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, 1, (Object) null), ScrollKt.rememberScrollState(0, composer2, 0, 1), false, (FlingBehavior) null, false, 14, (Object) null), ManagerLayout.INSTANCE.m3554getPagePaddingD9Ej5fM());
                        Arrangement.Vertical vertical = Arrangement.INSTANCE.spacedBy-0680j_4(ManagerLayout.INSTANCE.m3555getSectionGapD9Ej5fM());
                        Function3<ColumnScope, Composer, Integer, Unit> function4 = function3;
                        ComposerKt.sourceInformationMarkerStart(composer2, -483455358, "CC(Column)P(2,3,1)86@4330L61,87@4396L133:Column.kt#2w3rfo");
                        MeasurePolicy measurePolicyColumnMeasurePolicy = ColumnKt.columnMeasurePolicy(vertical, Alignment.Companion.getStart(), composer2, 6);
                        ComposerKt.sourceInformationMarkerStart(composer2, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                        int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composer2, 0);
                        CompositionLocalMap currentCompositionLocalMap = composer2.getCurrentCompositionLocalMap();
                        Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composer2, modifier);
                        Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
                        ComposerKt.sourceInformationMarkerStart(composer2, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                        if (!(composer2.getApplier() instanceof Applier)) {
                            ComposablesKt.invalidApplier();
                        }
                        composer2.startReusableNode();
                        if (composer2.getInserting()) {
                            composer2.createNode(constructor);
                        } else {
                            composer2.useNode();
                        }
                        Composer composer3 = Updater.constructor-impl(composer2);
                        Updater.set-impl(composer3, measurePolicyColumnMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                        Updater.set-impl(composer3, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                        Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                        if (composer3.getInserting() || !Intrinsics.areEqual(composer3.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                            composer3.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                            composer3.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                        }
                        Updater.set-impl(composer3, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
                        ComposerKt.sourceInformationMarkerStart(composer2, -384784025, "C88@4444L9:Column.kt#2w3rfo");
                        function4.invoke(ColumnScopeInstance.INSTANCE, composer2, 6);
                        ComposerKt.sourceInformationMarkerEnd(composer2);
                        composer2.endNode();
                        ComposerKt.sourceInformationMarkerEnd(composer2);
                        ComposerKt.sourceInformationMarkerEnd(composer2);
                        ComposerKt.sourceInformationMarkerEnd(composer2);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                            return;
                        }
                        return;
                    }
                    composer2.skipToGroupEnd();
                }
            }, composerStartRestartGroup, 54), composerStartRestartGroup, (i2 & 14) | 48);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            composerStartRestartGroup.skipToGroupEnd();
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda12
                public final Object invoke(Object obj, Object obj2) {
                    return ManagerLayoutKt.ManagerPage$lambda$0(paddingValues, function3, i, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    public static final void ManagerLazyPage(final PaddingValues paddingValues, final Function1<? super LazyListScope, Unit> function1, Composer composer, final int i) {
        int i2;
        Intrinsics.checkNotNullParameter(paddingValues, "padding");
        Intrinsics.checkNotNullParameter(function1, "content");
        Composer composerStartRestartGroup = composer.startRestartGroup(-1267842194);
        if ((i & 6) == 0) {
            i2 = (composerStartRestartGroup.changed(paddingValues) ? 4 : 2) | i;
        } else {
            i2 = i;
        }
        if ((i & 48) == 0) {
            i2 |= composerStartRestartGroup.changedInstance(function1) ? 32 : 16;
        }
        if ((i2 & 19) != 18 || !composerStartRestartGroup.getSkipping()) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1267842194, i2, -1, "com.yefeng.majmax.hookprobe.manager.ManagerLazyPage (ManagerLayout.kt:80)");
            }
            ManagerContent(paddingValues, ComposableLambdaKt.rememberComposableLambda(1415219220, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerLazyPage.1
                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer2, int i3) {
                    if ((i3 & 3) != 2 || !composer2.getSkipping()) {
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(1415219220, i3, -1, "com.yefeng.majmax.hookprobe.manager.ManagerLazyPage.<anonymous> (ManagerLayout.kt:82)");
                        }
                        LazyDslKt.LazyColumn(SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, 1, (Object) null), (LazyListState) null, PaddingKt.PaddingValues-0680j_4(ManagerLayout.INSTANCE.m3554getPagePaddingD9Ej5fM()), false, Arrangement.INSTANCE.spacedBy-0680j_4(ManagerLayout.INSTANCE.m3555getSectionGapD9Ej5fM()), (Alignment.Horizontal) null, (FlingBehavior) null, false, function1, composer2, 24966, 234);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                            return;
                        }
                        return;
                    }
                    composer2.skipToGroupEnd();
                }
            }, composerStartRestartGroup, 54), composerStartRestartGroup, (i2 & 14) | 48);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            composerStartRestartGroup.skipToGroupEnd();
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda0
                public final Object invoke(Object obj, Object obj2) {
                    return ManagerLayoutKt.ManagerLazyPage$lambda$1(paddingValues, function1, i, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    public static final void managerSection(LazyListScope lazyListScope, String str, final Function3<? super ColumnScope, ? super Composer, ? super Integer, Unit> function3) {
        Intrinsics.checkNotNullParameter(lazyListScope, "<this>");
        Intrinsics.checkNotNullParameter(str, "key");
        Intrinsics.checkNotNullParameter(function3, "content");
        lazyListScope.item(str, "manager-section", ComposableLambdaKt.composableLambdaInstance(1942147296, true, new Function3<LazyItemScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.managerSection.1
            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                invoke((LazyItemScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                return Unit.INSTANCE;
            }

            public final void invoke(LazyItemScope lazyItemScope, Composer composer, int i) {
                Intrinsics.checkNotNullParameter(lazyItemScope, "$this$item");
                if ((i & 17) != 16 || !composer.getSkipping()) {
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(1942147296, i, -1, "com.yefeng.majmax.hookprobe.manager.managerSection.<anonymous> (ManagerLayout.kt:93)");
                    }
                    Modifier modifierFillMaxWidth$default = SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null);
                    Arrangement.Vertical vertical = Arrangement.INSTANCE.spacedBy-0680j_4(ManagerLayout.INSTANCE.m3555getSectionGapD9Ej5fM());
                    Function3<ColumnScope, Composer, Integer, Unit> function4 = function3;
                    ComposerKt.sourceInformationMarkerStart(composer, -483455358, "CC(Column)P(2,3,1)86@4330L61,87@4396L133:Column.kt#2w3rfo");
                    MeasurePolicy measurePolicyColumnMeasurePolicy = ColumnKt.columnMeasurePolicy(vertical, Alignment.Companion.getStart(), composer, 6);
                    ComposerKt.sourceInformationMarkerStart(composer, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                    int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composer, 0);
                    CompositionLocalMap currentCompositionLocalMap = composer.getCurrentCompositionLocalMap();
                    Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composer, modifierFillMaxWidth$default);
                    Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
                    ComposerKt.sourceInformationMarkerStart(composer, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                    if (!(composer.getApplier() instanceof Applier)) {
                        ComposablesKt.invalidApplier();
                    }
                    composer.startReusableNode();
                    if (composer.getInserting()) {
                        composer.createNode(constructor);
                    } else {
                        composer.useNode();
                    }
                    Composer composer2 = Updater.constructor-impl(composer);
                    Updater.set-impl(composer2, measurePolicyColumnMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                    Updater.set-impl(composer2, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                    Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                    if (composer2.getInserting() || !Intrinsics.areEqual(composer2.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                        composer2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                        composer2.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                    }
                    Updater.set-impl(composer2, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
                    ComposerKt.sourceInformationMarkerStart(composer, -384784025, "C88@4444L9:Column.kt#2w3rfo");
                    function4.invoke(ColumnScopeInstance.INSTANCE, composer, 6);
                    ComposerKt.sourceInformationMarkerEnd(composer);
                    composer.endNode();
                    ComposerKt.sourceInformationMarkerEnd(composer);
                    ComposerKt.sourceInformationMarkerEnd(composer);
                    ComposerKt.sourceInformationMarkerEnd(composer);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                        return;
                    }
                    return;
                }
                composer.skipToGroupEnd();
            }
        }));
    }

    public static final void ManagerContent(final PaddingValues paddingValues, final Function2<? super Composer, ? super Integer, Unit> function2, Composer composer, final int i) {
        int i2;
        Intrinsics.checkNotNullParameter(paddingValues, "padding");
        Intrinsics.checkNotNullParameter(function2, "content");
        Composer composerStartRestartGroup = composer.startRestartGroup(-1108739772);
        if ((i & 6) == 0) {
            i2 = (composerStartRestartGroup.changed(paddingValues) ? 4 : 2) | i;
        } else {
            i2 = i;
        }
        if ((i & 48) == 0) {
            i2 |= composerStartRestartGroup.changedInstance(function2) ? 32 : 16;
        }
        if ((i2 & 19) != 18 || !composerStartRestartGroup.getSkipping()) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1108739772, i2, -1, "com.yefeng.majmax.hookprobe.manager.ManagerContent (ManagerLayout.kt:99)");
            }
            Modifier modifierPadding = PaddingKt.padding(SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, 1, (Object) null), paddingValues);
            Alignment topCenter = Alignment.Companion.getTopCenter();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 733328855, "CC(Box)P(2,1,3)72@3384L130:Box.kt#2w3rfo");
            MeasurePolicy measurePolicyMaybeCachedBoxMeasurePolicy = BoxKt.maybeCachedBoxMeasurePolicy(topCenter, false);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
            int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
            CompositionLocalMap currentCompositionLocalMap = composerStartRestartGroup.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifierPadding);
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
            Modifier modifierFillMaxSize$default = SizeKt.fillMaxSize$default(SizeKt.widthIn-VpY3zN4$default(Modifier.Companion, 0.0f, ManagerLayout.INSTANCE.m3553getMaxContentWidthD9Ej5fM(), 1, (Object) null), 0.0f, 1, (Object) null);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 733328855, "CC(Box)P(2,1,3)72@3384L130:Box.kt#2w3rfo");
            MeasurePolicy measurePolicyMaybeCachedBoxMeasurePolicy2 = BoxKt.maybeCachedBoxMeasurePolicy(Alignment.Companion.getTopStart(), false);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
            int currentCompositeKeyHash2 = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
            CompositionLocalMap currentCompositionLocalMap2 = composerStartRestartGroup.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier2 = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifierFillMaxSize$default);
            Function0<ComposeUiNode> constructor2 = ComposeUiNode.INSTANCE.getConstructor();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
            if (!(composerStartRestartGroup.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            composerStartRestartGroup.startReusableNode();
            if (composerStartRestartGroup.getInserting()) {
                composerStartRestartGroup.createNode(constructor2);
            } else {
                composerStartRestartGroup.useNode();
            }
            Composer composer3 = Updater.constructor-impl(composerStartRestartGroup);
            Updater.set-impl(composer3, measurePolicyMaybeCachedBoxMeasurePolicy2, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
            Updater.set-impl(composer3, currentCompositionLocalMap2, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
            Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash2 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
            if (composer3.getInserting() || !Intrinsics.areEqual(composer3.rememberedValue(), Integer.valueOf(currentCompositeKeyHash2))) {
                composer3.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                composer3.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
            }
            Updater.set-impl(composer3, modifierMaterializeModifier2, ComposeUiNode.INSTANCE.getSetModifier());
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -2146769399, "C73@3429L9:Box.kt#2w3rfo");
            BoxScope boxScope2 = BoxScopeInstance.INSTANCE;
            function2.invoke(composerStartRestartGroup, Integer.valueOf((i2 >> 3) & 14));
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            composerStartRestartGroup.endNode();
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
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
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda7
                public final Object invoke(Object obj, Object obj2) {
                    return ManagerLayoutKt.ManagerContent$lambda$4(paddingValues, function2, i, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    public static final void ManagerCard(Modifier modifier, CardColors cardColors, Function0<Unit> function0, final Function3<? super ColumnScope, ? super Composer, ? super Integer, Unit> function3, Composer composer, final int i, final int i2) {
        Modifier modifier2;
        int i3;
        CardColors cardColors2;
        Function0<Unit> function1;
        Modifier modifier3;
        CardColors cardColors3;
        Function0<Unit> function2;
        CardColors cardColors4;
        Intrinsics.checkNotNullParameter(function3, "content");
        Composer composerStartRestartGroup = composer.startRestartGroup(-1814596128);
        int i4 = i2 & 1;
        if (i4 != 0) {
            i3 = i | 6;
            modifier2 = modifier;
        } else if ((i & 6) == 0) {
            modifier2 = modifier;
            i3 = (composerStartRestartGroup.changed(modifier2) ? 4 : 2) | i;
        } else {
            modifier2 = modifier;
            i3 = i;
        }
        if ((i & 48) == 0) {
            if ((i2 & 2) == 0) {
                cardColors2 = cardColors;
                int i5 = composerStartRestartGroup.changed(cardColors2) ? 32 : 16;
                i3 |= i5;
            } else {
                cardColors2 = cardColors;
            }
            i3 |= i5;
        } else {
            cardColors2 = cardColors;
        }
        int i6 = i2 & 4;
        if (i6 != 0) {
            i3 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
            function1 = function0;
        } else {
            function1 = function0;
            if ((i & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                i3 |= composerStartRestartGroup.changedInstance(function1) ? 256 : 128;
            }
        }
        if ((i2 & 8) != 0) {
            i3 |= 3072;
        } else if ((i & 3072) == 0) {
            i3 |= composerStartRestartGroup.changedInstance(function3) ? 2048 : 1024;
        }
        int i7 = i3;
        if ((i7 & 1171) != 1170 || !composerStartRestartGroup.getSkipping()) {
            composerStartRestartGroup.startDefaults();
            if ((i & 1) == 0 || composerStartRestartGroup.getDefaultsInvalid()) {
                modifier3 = i4 != 0 ? (Modifier) Modifier.Companion : modifier2;
                if ((i2 & 2) != 0) {
                    cardColors3 = CardDefaults.INSTANCE.cardColors-ro_MJ88(MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getSurface-0d7_KjU(), 0L, 0L, 0L, composerStartRestartGroup, CardDefaults.$stable << 12, 14);
                    i7 &= -113;
                } else {
                    cardColors3 = cardColors2;
                }
                if (i6 != 0) {
                    cardColors4 = cardColors3;
                    function2 = null;
                } else {
                    function2 = function0;
                    cardColors4 = cardColors3;
                }
            } else {
                composerStartRestartGroup.skipToGroupEnd();
                if ((i2 & 2) != 0) {
                    i7 &= -113;
                }
                modifier3 = modifier2;
                cardColors4 = cardColors2;
                function2 = function1;
            }
            composerStartRestartGroup.endDefaults();
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1814596128, i7, -1, "com.yefeng.majmax.hookprobe.manager.ManagerCard (ManagerLayout.kt:111)");
            }
            final Function2 function2RememberComposableLambda = ComposableLambdaKt.rememberComposableLambda(849738948, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$ManagerCard$body$1
                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer2, int i8) {
                    if ((i8 & 3) != 2 || !composer2.getSkipping()) {
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(849738948, i8, -1, "com.yefeng.majmax.hookprobe.manager.ManagerCard.<anonymous> (ManagerLayout.kt:113)");
                        }
                        Modifier modifier4 = PaddingKt.padding-3ABfNKs(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), ManagerLayout.INSTANCE.m3551getCardPaddingD9Ej5fM());
                        Arrangement.Vertical vertical = Arrangement.INSTANCE.spacedBy-0680j_4(ManagerLayout.INSTANCE.m3552getContentGapD9Ej5fM());
                        Function3<ColumnScope, Composer, Integer, Unit> function4 = function3;
                        ComposerKt.sourceInformationMarkerStart(composer2, -483455358, "CC(Column)P(2,3,1)86@4330L61,87@4396L133:Column.kt#2w3rfo");
                        MeasurePolicy measurePolicyColumnMeasurePolicy = ColumnKt.columnMeasurePolicy(vertical, Alignment.Companion.getStart(), composer2, 6);
                        ComposerKt.sourceInformationMarkerStart(composer2, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                        int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composer2, 0);
                        CompositionLocalMap currentCompositionLocalMap = composer2.getCurrentCompositionLocalMap();
                        Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composer2, modifier4);
                        Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
                        ComposerKt.sourceInformationMarkerStart(composer2, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                        if (!(composer2.getApplier() instanceof Applier)) {
                            ComposablesKt.invalidApplier();
                        }
                        composer2.startReusableNode();
                        if (composer2.getInserting()) {
                            composer2.createNode(constructor);
                        } else {
                            composer2.useNode();
                        }
                        Composer composer3 = Updater.constructor-impl(composer2);
                        Updater.set-impl(composer3, measurePolicyColumnMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                        Updater.set-impl(composer3, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                        Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                        if (composer3.getInserting() || !Intrinsics.areEqual(composer3.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                            composer3.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                            composer3.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                        }
                        Updater.set-impl(composer3, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
                        ComposerKt.sourceInformationMarkerStart(composer2, -384784025, "C88@4444L9:Column.kt#2w3rfo");
                        function4.invoke(ColumnScopeInstance.INSTANCE, composer2, 6);
                        ComposerKt.sourceInformationMarkerEnd(composer2);
                        composer2.endNode();
                        ComposerKt.sourceInformationMarkerEnd(composer2);
                        ComposerKt.sourceInformationMarkerEnd(composer2);
                        ComposerKt.sourceInformationMarkerEnd(composer2);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                            return;
                        }
                        return;
                    }
                    composer2.skipToGroupEnd();
                }
            }, composerStartRestartGroup, 54);
            if (function2 == null) {
                composerStartRestartGroup.startReplaceGroup(403136697);
                CardKt.Card(SizeKt.fillMaxWidth$default(modifier3, 0.0f, 1, (Object) null), ManagerLayout.INSTANCE.getCardShape(), cardColors4, (CardElevation) null, BorderStrokeKt.BorderStroke-cXLIe8U(Dp.m2987constructorimpl(1), MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOutlineVariant-0d7_KjU()), ComposableLambdaKt.rememberComposableLambda(-927423501, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerCard.1
                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                        invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(ColumnScope columnScope, Composer composer2, int i8) {
                        Intrinsics.checkNotNullParameter(columnScope, "$this$Card");
                        if ((i8 & 17) == 16 && composer2.getSkipping()) {
                            composer2.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(-927423501, i8, -1, "com.yefeng.majmax.hookprobe.manager.ManagerCard.<anonymous> (ManagerLayout.kt:117)");
                        }
                        function2RememberComposableLambda.invoke(composer2, 6);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composerStartRestartGroup, 54), composerStartRestartGroup, ((i7 << 3) & 896) | 196656, 8);
                composerStartRestartGroup.endReplaceGroup();
            } else {
                composerStartRestartGroup.startReplaceGroup(403319535);
                CardKt.Card(function2, SizeKt.fillMaxWidth$default(modifier3, 0.0f, 1, (Object) null), false, ManagerLayout.INSTANCE.getCardShape(), cardColors4, (CardElevation) null, BorderStrokeKt.BorderStroke-cXLIe8U(Dp.m2987constructorimpl(1), MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOutlineVariant-0d7_KjU()), (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(-697135961, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerCard.2
                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                        invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(ColumnScope columnScope, Composer composer2, int i8) {
                        Intrinsics.checkNotNullParameter(columnScope, "$this$Card");
                        if ((i8 & 17) == 16 && composer2.getSkipping()) {
                            composer2.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(-697135961, i8, -1, "com.yefeng.majmax.hookprobe.manager.ManagerCard.<anonymous> (ManagerLayout.kt:120)");
                        }
                        function2RememberComposableLambda.invoke(composer2, 6);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composerStartRestartGroup, 54), composerStartRestartGroup, ((i7 >> 6) & 14) | 100666368 | ((i7 << 9) & 57344), 164);
                composerStartRestartGroup.endReplaceGroup();
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
            function1 = function2;
        } else {
            composerStartRestartGroup.skipToGroupEnd();
            modifier3 = modifier2;
            cardColors4 = cardColors2;
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            final Modifier modifier4 = modifier3;
            final CardColors cardColors5 = cardColors4;
            final Function0<Unit> function4 = function1;
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda3
                public final Object invoke(Object obj, Object obj2) {
                    return ManagerLayoutKt.ManagerCard$lambda$5(modifier4, cardColors5, function4, function3, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    public static final void ManagerActions(final Function3<? super Modifier, ? super Composer, ? super Integer, Unit> function3, final Function3<? super Modifier, ? super Composer, ? super Integer, Unit> function4, Composer composer, final int i) {
        int i2;
        Intrinsics.checkNotNullParameter(function3, "first");
        Intrinsics.checkNotNullParameter(function4, "second");
        Composer composerStartRestartGroup = composer.startRestartGroup(956048326);
        if ((i & 6) == 0) {
            i2 = (composerStartRestartGroup.changedInstance(function3) ? 4 : 2) | i;
        } else {
            i2 = i;
        }
        if ((i & 48) == 0) {
            i2 |= composerStartRestartGroup.changedInstance(function4) ? 32 : 16;
        }
        if ((i2 & 19) != 18 || !composerStartRestartGroup.getSkipping()) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(956048326, i2, -1, "com.yefeng.majmax.hookprobe.manager.ManagerActions (ManagerLayout.kt:129)");
            }
            CompositionLocal localDensity = CompositionLocalsKt.getLocalDensity();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC:CompositionLocal.kt#9igjgp");
            Object objConsume = composerStartRestartGroup.consume(localDensity);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            final float fCoerceAtLeast = RangesKt.coerceAtLeast(((Density) objConsume).getFontScale(), 1.0f);
            BoxWithConstraintsKt.BoxWithConstraints(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), (Alignment) null, false, ComposableLambdaKt.rememberComposableLambda(-436469732, true, new Function3<BoxWithConstraintsScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerActions.1
                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                    invoke((BoxWithConstraintsScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(BoxWithConstraintsScope boxWithConstraintsScope, Composer composer2, int i3) {
                    int i4;
                    Intrinsics.checkNotNullParameter(boxWithConstraintsScope, "$this$BoxWithConstraints");
                    if ((i3 & 6) == 0) {
                        i4 = i3 | (composer2.changed(boxWithConstraintsScope) ? 4 : 2);
                    } else {
                        i4 = i3;
                    }
                    if ((i4 & 19) == 18 && composer2.getSkipping()) {
                        composer2.skipToGroupEnd();
                        return;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(-436469732, i4, -1, "com.yefeng.majmax.hookprobe.manager.ManagerActions.<anonymous> (ManagerLayout.kt:132)");
                    }
                    if (Dp.m2986compareTo0680j_4(boxWithConstraintsScope.getMaxWidth-D9Ej5fM(), Dp.m2987constructorimpl(Dp.m2987constructorimpl(296) * fCoerceAtLeast)) < 0) {
                        composer2.startReplaceGroup(-1638745469);
                        Modifier modifierFillMaxWidth$default = SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null);
                        Arrangement.Vertical vertical = Arrangement.INSTANCE.spacedBy-0680j_4(ManagerLayout.INSTANCE.m3550getActionGapD9Ej5fM());
                        Function3<Modifier, Composer, Integer, Unit> function5 = function3;
                        Function3<Modifier, Composer, Integer, Unit> function6 = function4;
                        ComposerKt.sourceInformationMarkerStart(composer2, -483455358, "CC(Column)P(2,3,1)86@4330L61,87@4396L133:Column.kt#2w3rfo");
                        MeasurePolicy measurePolicyColumnMeasurePolicy = ColumnKt.columnMeasurePolicy(vertical, Alignment.Companion.getStart(), composer2, 6);
                        ComposerKt.sourceInformationMarkerStart(composer2, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                        int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composer2, 0);
                        CompositionLocalMap currentCompositionLocalMap = composer2.getCurrentCompositionLocalMap();
                        Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composer2, modifierFillMaxWidth$default);
                        Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
                        ComposerKt.sourceInformationMarkerStart(composer2, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                        if (!(composer2.getApplier() instanceof Applier)) {
                            ComposablesKt.invalidApplier();
                        }
                        composer2.startReusableNode();
                        if (composer2.getInserting()) {
                            composer2.createNode(constructor);
                        } else {
                            composer2.useNode();
                        }
                        Composer composer3 = Updater.constructor-impl(composer2);
                        Updater.set-impl(composer3, measurePolicyColumnMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                        Updater.set-impl(composer3, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                        Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                        if (composer3.getInserting() || !Intrinsics.areEqual(composer3.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                            composer3.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                            composer3.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                        }
                        Updater.set-impl(composer3, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
                        ComposerKt.sourceInformationMarkerStart(composer2, -384784025, "C88@4444L9:Column.kt#2w3rfo");
                        ColumnScope columnScope = ColumnScopeInstance.INSTANCE;
                        function5.invoke(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), composer2, 6);
                        function6.invoke(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), composer2, 6);
                        ComposerKt.sourceInformationMarkerEnd(composer2);
                        composer2.endNode();
                        ComposerKt.sourceInformationMarkerEnd(composer2);
                        ComposerKt.sourceInformationMarkerEnd(composer2);
                        ComposerKt.sourceInformationMarkerEnd(composer2);
                        composer2.endReplaceGroup();
                    } else {
                        composer2.startReplaceGroup(-1638504382);
                        Modifier modifierHeight = IntrinsicKt.height(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), IntrinsicSize.Min);
                        Arrangement.Horizontal horizontal = Arrangement.INSTANCE.spacedBy-0680j_4(ManagerLayout.INSTANCE.m3550getActionGapD9Ej5fM());
                        Function3<Modifier, Composer, Integer, Unit> function7 = function3;
                        Function3<Modifier, Composer, Integer, Unit> function8 = function4;
                        ComposerKt.sourceInformationMarkerStart(composer2, 693286680, "CC(Row)P(2,1,3)99@5018L58,100@5081L130:Row.kt#2w3rfo");
                        MeasurePolicy measurePolicyRowMeasurePolicy = RowKt.rowMeasurePolicy(horizontal, Alignment.Companion.getTop(), composer2, 6);
                        ComposerKt.sourceInformationMarkerStart(composer2, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                        int currentCompositeKeyHash2 = ComposablesKt.getCurrentCompositeKeyHash(composer2, 0);
                        CompositionLocalMap currentCompositionLocalMap2 = composer2.getCurrentCompositionLocalMap();
                        Modifier modifierMaterializeModifier2 = ComposedModifierKt.materializeModifier(composer2, modifierHeight);
                        Function0<ComposeUiNode> constructor2 = ComposeUiNode.INSTANCE.getConstructor();
                        ComposerKt.sourceInformationMarkerStart(composer2, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                        if (!(composer2.getApplier() instanceof Applier)) {
                            ComposablesKt.invalidApplier();
                        }
                        composer2.startReusableNode();
                        if (composer2.getInserting()) {
                            composer2.createNode(constructor2);
                        } else {
                            composer2.useNode();
                        }
                        Composer composer4 = Updater.constructor-impl(composer2);
                        Updater.set-impl(composer4, measurePolicyRowMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                        Updater.set-impl(composer4, currentCompositionLocalMap2, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                        Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash2 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                        if (composer4.getInserting() || !Intrinsics.areEqual(composer4.rememberedValue(), Integer.valueOf(currentCompositeKeyHash2))) {
                            composer4.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                            composer4.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
                        }
                        Updater.set-impl(composer4, modifierMaterializeModifier2, ComposeUiNode.INSTANCE.getSetModifier());
                        ComposerKt.sourceInformationMarkerStart(composer2, -407840262, "C101@5126L9:Row.kt#2w3rfo");
                        RowScope rowScope = RowScopeInstance.INSTANCE;
                        function7.invoke(SizeKt.fillMaxHeight$default(RowScope.weight$default(rowScope, Modifier.Companion, 1.0f, false, 2, (Object) null), 0.0f, 1, (Object) null), composer2, 0);
                        function8.invoke(SizeKt.fillMaxHeight$default(RowScope.weight$default(rowScope, Modifier.Companion, 1.0f, false, 2, (Object) null), 0.0f, 1, (Object) null), composer2, 0);
                        ComposerKt.sourceInformationMarkerEnd(composer2);
                        composer2.endNode();
                        ComposerKt.sourceInformationMarkerEnd(composer2);
                        ComposerKt.sourceInformationMarkerEnd(composer2);
                        ComposerKt.sourceInformationMarkerEnd(composer2);
                        composer2.endReplaceGroup();
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                }
            }, composerStartRestartGroup, 54), composerStartRestartGroup, 3078, 6);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            composerStartRestartGroup.skipToGroupEnd();
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda13
                public final Object invoke(Object obj, Object obj2) {
                    return ManagerLayoutKt.ManagerActions$lambda$6(function3, function4, i, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    /* JADX WARN: Code duplicated, block: B:26:0x0052  */
    /* JADX WARN: Code duplicated, block: B:27:0x0055  */
    /* JADX WARN: Code duplicated, block: B:29:0x0059  */
    /* JADX WARN: Code duplicated, block: B:31:0x0061  */
    /* JADX WARN: Code duplicated, block: B:32:0x0064  */
    /* JADX WARN: Code duplicated, block: B:37:0x006e  */
    /* JADX WARN: Code duplicated, block: B:38:0x0071  */
    /* JADX WARN: Code duplicated, block: B:40:0x0075  */
    /* JADX WARN: Code duplicated, block: B:42:0x007b  */
    /* JADX WARN: Code duplicated, block: B:43:0x007e  */
    /* JADX WARN: Code duplicated, block: B:47:0x0087  */
    /* JADX WARN: Code duplicated, block: B:51:0x0097 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:52:0x0099  */
    /* JADX WARN: Code duplicated, block: B:53:0x009f  */
    /* JADX WARN: Code duplicated, block: B:56:0x00a3  */
    /* JADX WARN: Code duplicated, block: B:57:0x00a6  */
    /* JADX WARN: Code duplicated, block: B:60:0x00ae  */
    /* JADX WARN: Code duplicated, block: B:63:0x011a  */
    /* JADX WARN: Code duplicated, block: B:67:0x0127  */
    /* JADX WARN: Code duplicated, block: B:69:? A[RETURN, SYNTHETIC] */
    public static final void ManagerButton(final Function0<Unit> function0, Modifier modifier, boolean z, final Function3<? super RowScope, ? super Composer, ? super Integer, Unit> function3, Composer composer, final int i, final int i2) {
        int i3;
        Modifier modifier2;
        int i4;
        boolean z2;
        int i5;
        int i6;
        Modifier modifier3;
        boolean z3;
        final boolean z4;
        final Modifier modifier4;
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup;
        Intrinsics.checkNotNullParameter(function0, "onClick");
        Intrinsics.checkNotNullParameter(function3, "content");
        Composer composerStartRestartGroup = composer.startRestartGroup(1204598538);
        if ((i2 & 1) != 0) {
            i3 = i | 6;
        } else if ((i & 6) == 0) {
            i3 = (composerStartRestartGroup.changedInstance(function0) ? 4 : 2) | i;
        } else {
            i3 = i;
        }
        int i7 = i2 & 2;
        if (i7 == 0) {
            if ((i & 48) == 0) {
                modifier2 = modifier;
                i3 |= composerStartRestartGroup.changed(modifier2) ? 32 : 16;
            }
            i4 = i2 & 4;
            if (i4 != 0) {
                if ((i & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                    z2 = z;
                    if (composerStartRestartGroup.changed(z2)) {
                        i5 = 256;
                    } else {
                        i5 = 128;
                    }
                    i3 |= i5;
                }
                if ((i2 & 8) != 0) {
                    i3 |= 3072;
                } else if ((i & 3072) == 0) {
                    if (composerStartRestartGroup.changedInstance(function3)) {
                        i6 = 2048;
                    } else {
                        i6 = 1024;
                    }
                    i3 |= i6;
                }
                if ((i3 & 1171) == 1170 || !composerStartRestartGroup.getSkipping()) {
                    if (i7 != 0) {
                        modifier3 = (Modifier) Modifier.Companion;
                    } else {
                        modifier3 = modifier2;
                    }
                    if (i4 != 0) {
                        z3 = true;
                    } else {
                        z3 = z2;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(1204598538, i3, -1, "com.yefeng.majmax.hookprobe.manager.ManagerButton (ManagerLayout.kt:151)");
                    }
                    Modifier modifier5 = modifier3;
                    ButtonKt.Button(function0, SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(modifier3, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(48), 0.0f, 2, (Object) null), z3, ManagerLayout.INSTANCE.getButtonShape(), (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, PaddingKt.PaddingValues-YgX7TsA(Dp.m2987constructorimpl(16), Dp.m2987constructorimpl(12)), (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(1759007482, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerButton.1
                        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                            invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(final RowScope rowScope, Composer composer2, int i8) {
                            int i9;
                            Intrinsics.checkNotNullParameter(rowScope, "$this$Button");
                            if ((i8 & 6) == 0) {
                                i9 = i8 | (composer2.changed(rowScope) ? 4 : 2);
                            } else {
                                i9 = i8;
                            }
                            if ((i9 & 19) == 18 && composer2.getSkipping()) {
                                composer2.skipToGroupEnd();
                                return;
                            }
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(1759007482, i9, -1, "com.yefeng.majmax.hookprobe.manager.ManagerButton.<anonymous> (ManagerLayout.kt:154)");
                            }
                            TextStyle labelLarge = MaterialTheme.INSTANCE.getTypography(composer2, MaterialTheme.$stable).getLabelLarge();
                            TextStyle textStyleM2489copyp1EtxEg = labelLarge.m2489copyp1EtxEg((16744447 & 1) != 0 ? labelLarge.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? labelLarge.spanStyle.getFontSize() : 0L, (16744447 & 4) != 0 ? labelLarge.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? labelLarge.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? labelLarge.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? labelLarge.spanStyle.getFontFamily() : null, (16744447 & 64) != 0 ? labelLarge.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? labelLarge.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? labelLarge.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? labelLarge.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? labelLarge.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? labelLarge.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? labelLarge.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? labelLarge.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? labelLarge.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? labelLarge.paragraphStyle.getTextAlign() : TextAlign.INSTANCE.m2873getCentere0LSkKk(), (16744447 & 65536) != 0 ? labelLarge.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? labelLarge.paragraphStyle.getLineHeight() : 0L, (16744447 & 262144) != 0 ? labelLarge.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? labelLarge.platformStyle : null, (16744447 & 1048576) != 0 ? labelLarge.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? labelLarge.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? labelLarge.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? labelLarge.paragraphStyle.getTextMotion() : null);
                            final Function3<RowScope, Composer, Integer, Unit> function4 = function3;
                            TextKt.ProvideTextStyle(textStyleM2489copyp1EtxEg, ComposableLambdaKt.rememberComposableLambda(1177568233, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerButton.1.1
                                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                    invoke((Composer) obj, ((Number) obj2).intValue());
                                    return Unit.INSTANCE;
                                }

                                public final void invoke(Composer composer3, int i10) {
                                    if ((i10 & 3) == 2 && composer3.getSkipping()) {
                                        composer3.skipToGroupEnd();
                                        return;
                                    }
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventStart(1177568233, i10, -1, "com.yefeng.majmax.hookprobe.manager.ManagerButton.<anonymous>.<anonymous> (ManagerLayout.kt:154)");
                                    }
                                    function4.invoke(rowScope, composer3, 0);
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventEnd();
                                    }
                                }
                            }, composer2, 54), composer2, 48);
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        }
                    }, composerStartRestartGroup, 54), composerStartRestartGroup, (i3 & 14) | 817892352 | (i3 & 896), 368);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    z4 = z3;
                    modifier4 = modifier5;
                } else {
                    composerStartRestartGroup.skipToGroupEnd();
                    modifier4 = modifier2;
                    z4 = z2;
                }
                scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda6
                        public final Object invoke(Object obj, Object obj2) {
                            return ManagerLayoutKt.ManagerButton$lambda$7(function0, modifier4, z4, function3, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                        }
                    });
                }
            }
            i3 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
            z2 = z;
            if ((i2 & 8) != 0) {
                i3 |= 3072;
            } else if ((i & 3072) == 0) {
                if (composerStartRestartGroup.changedInstance(function3)) {
                    i6 = 2048;
                } else {
                    i6 = 1024;
                }
                i3 |= i6;
            }
            if ((i3 & 1171) == 1170) {
                if (i7 != 0) {
                    modifier3 = (Modifier) Modifier.Companion;
                } else {
                    modifier3 = modifier2;
                }
                if (i4 != 0) {
                    z3 = true;
                } else {
                    z3 = z2;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(1204598538, i3, -1, "com.yefeng.majmax.hookprobe.manager.ManagerButton (ManagerLayout.kt:151)");
                }
                Modifier modifier6 = modifier3;
                ButtonKt.Button(function0, SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(modifier3, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(48), 0.0f, 2, (Object) null), z3, ManagerLayout.INSTANCE.getButtonShape(), (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, PaddingKt.PaddingValues-YgX7TsA(Dp.m2987constructorimpl(16), Dp.m2987constructorimpl(12)), (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(1759007482, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerButton.1
                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                        invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(final RowScope rowScope, Composer composer2, int i8) {
                        int i9;
                        Intrinsics.checkNotNullParameter(rowScope, "$this$Button");
                        if ((i8 & 6) == 0) {
                            i9 = i8 | (composer2.changed(rowScope) ? 4 : 2);
                        } else {
                            i9 = i8;
                        }
                        if ((i9 & 19) == 18 && composer2.getSkipping()) {
                            composer2.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(1759007482, i9, -1, "com.yefeng.majmax.hookprobe.manager.ManagerButton.<anonymous> (ManagerLayout.kt:154)");
                        }
                        TextStyle labelLarge = MaterialTheme.INSTANCE.getTypography(composer2, MaterialTheme.$stable).getLabelLarge();
                        TextStyle textStyleM2489copyp1EtxEg = labelLarge.m2489copyp1EtxEg((16744447 & 1) != 0 ? labelLarge.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? labelLarge.spanStyle.getFontSize() : 0L, (16744447 & 4) != 0 ? labelLarge.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? labelLarge.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? labelLarge.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? labelLarge.spanStyle.getFontFamily() : null, (16744447 & 64) != 0 ? labelLarge.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? labelLarge.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? labelLarge.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? labelLarge.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? labelLarge.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? labelLarge.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? labelLarge.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? labelLarge.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? labelLarge.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? labelLarge.paragraphStyle.getTextAlign() : TextAlign.INSTANCE.m2873getCentere0LSkKk(), (16744447 & 65536) != 0 ? labelLarge.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? labelLarge.paragraphStyle.getLineHeight() : 0L, (16744447 & 262144) != 0 ? labelLarge.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? labelLarge.platformStyle : null, (16744447 & 1048576) != 0 ? labelLarge.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? labelLarge.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? labelLarge.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? labelLarge.paragraphStyle.getTextMotion() : null);
                        final Function3<? super RowScope, ? super Composer, ? super Integer, Unit> function4 = function3;
                        TextKt.ProvideTextStyle(textStyleM2489copyp1EtxEg, ComposableLambdaKt.rememberComposableLambda(1177568233, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerButton.1.1
                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                invoke((Composer) obj, ((Number) obj2).intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(Composer composer3, int i10) {
                                if ((i10 & 3) == 2 && composer3.getSkipping()) {
                                    composer3.skipToGroupEnd();
                                    return;
                                }
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(1177568233, i10, -1, "com.yefeng.majmax.hookprobe.manager.ManagerButton.<anonymous>.<anonymous> (ManagerLayout.kt:154)");
                                }
                                function4.invoke(rowScope, composer3, 0);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            }
                        }, composer2, 54), composer2, 48);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composerStartRestartGroup, 54), composerStartRestartGroup, (i3 & 14) | 817892352 | (i3 & 896), 368);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                z4 = z3;
                modifier4 = modifier6;
            } else {
                if (i7 != 0) {
                    modifier3 = (Modifier) Modifier.Companion;
                } else {
                    modifier3 = modifier2;
                }
                if (i4 != 0) {
                    z3 = true;
                } else {
                    z3 = z2;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(1204598538, i3, -1, "com.yefeng.majmax.hookprobe.manager.ManagerButton (ManagerLayout.kt:151)");
                }
                Modifier modifier7 = modifier3;
                ButtonKt.Button(function0, SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(modifier3, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(48), 0.0f, 2, (Object) null), z3, ManagerLayout.INSTANCE.getButtonShape(), (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, PaddingKt.PaddingValues-YgX7TsA(Dp.m2987constructorimpl(16), Dp.m2987constructorimpl(12)), (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(1759007482, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerButton.1
                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                        invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(final RowScope rowScope, Composer composer2, int i8) {
                        int i9;
                        Intrinsics.checkNotNullParameter(rowScope, "$this$Button");
                        if ((i8 & 6) == 0) {
                            i9 = i8 | (composer2.changed(rowScope) ? 4 : 2);
                        } else {
                            i9 = i8;
                        }
                        if ((i9 & 19) == 18 && composer2.getSkipping()) {
                            composer2.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(1759007482, i9, -1, "com.yefeng.majmax.hookprobe.manager.ManagerButton.<anonymous> (ManagerLayout.kt:154)");
                        }
                        TextStyle labelLarge = MaterialTheme.INSTANCE.getTypography(composer2, MaterialTheme.$stable).getLabelLarge();
                        TextStyle textStyleM2489copyp1EtxEg = labelLarge.m2489copyp1EtxEg((16744447 & 1) != 0 ? labelLarge.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? labelLarge.spanStyle.getFontSize() : 0L, (16744447 & 4) != 0 ? labelLarge.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? labelLarge.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? labelLarge.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? labelLarge.spanStyle.getFontFamily() : null, (16744447 & 64) != 0 ? labelLarge.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? labelLarge.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? labelLarge.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? labelLarge.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? labelLarge.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? labelLarge.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? labelLarge.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? labelLarge.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? labelLarge.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? labelLarge.paragraphStyle.getTextAlign() : TextAlign.INSTANCE.m2873getCentere0LSkKk(), (16744447 & 65536) != 0 ? labelLarge.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? labelLarge.paragraphStyle.getLineHeight() : 0L, (16744447 & 262144) != 0 ? labelLarge.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? labelLarge.platformStyle : null, (16744447 & 1048576) != 0 ? labelLarge.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? labelLarge.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? labelLarge.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? labelLarge.paragraphStyle.getTextMotion() : null);
                        final Function3<? super RowScope, ? super Composer, ? super Integer, Unit> function4 = function3;
                        TextKt.ProvideTextStyle(textStyleM2489copyp1EtxEg, ComposableLambdaKt.rememberComposableLambda(1177568233, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerButton.1.1
                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                invoke((Composer) obj, ((Number) obj2).intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(Composer composer3, int i10) {
                                if ((i10 & 3) == 2 && composer3.getSkipping()) {
                                    composer3.skipToGroupEnd();
                                    return;
                                }
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(1177568233, i10, -1, "com.yefeng.majmax.hookprobe.manager.ManagerButton.<anonymous>.<anonymous> (ManagerLayout.kt:154)");
                                }
                                function4.invoke(rowScope, composer3, 0);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            }
                        }, composer2, 54), composer2, 48);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composerStartRestartGroup, 54), composerStartRestartGroup, (i3 & 14) | 817892352 | (i3 & 896), 368);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                z4 = z3;
                modifier4 = modifier7;
            }
            scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
            if (scopeUpdateScopeEndRestartGroup != null) {
                scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda6
                    public final Object invoke(Object obj, Object obj2) {
                        return ManagerLayoutKt.ManagerButton$lambda$7(function0, modifier4, z4, function3, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                    }
                });
            }
        }
        i3 |= 48;
        modifier2 = modifier;
        i4 = i2 & 4;
        if (i4 != 0) {
            if ((i & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                z2 = z;
                if (composerStartRestartGroup.changed(z2)) {
                    i5 = 256;
                } else {
                    i5 = 128;
                }
                i3 |= i5;
            }
            if ((i2 & 8) != 0) {
                i3 |= 3072;
            } else if ((i & 3072) == 0) {
                if (composerStartRestartGroup.changedInstance(function3)) {
                    i6 = 2048;
                } else {
                    i6 = 1024;
                }
                i3 |= i6;
            }
            if ((i3 & 1171) == 1170) {
                if (i7 != 0) {
                    modifier3 = (Modifier) Modifier.Companion;
                } else {
                    modifier3 = modifier2;
                }
                if (i4 != 0) {
                    z3 = true;
                } else {
                    z3 = z2;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(1204598538, i3, -1, "com.yefeng.majmax.hookprobe.manager.ManagerButton (ManagerLayout.kt:151)");
                }
                Modifier modifier8 = modifier3;
                ButtonKt.Button(function0, SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(modifier3, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(48), 0.0f, 2, (Object) null), z3, ManagerLayout.INSTANCE.getButtonShape(), (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, PaddingKt.PaddingValues-YgX7TsA(Dp.m2987constructorimpl(16), Dp.m2987constructorimpl(12)), (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(1759007482, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerButton.1
                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                        invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(final RowScope rowScope, Composer composer2, int i8) {
                        int i9;
                        Intrinsics.checkNotNullParameter(rowScope, "$this$Button");
                        if ((i8 & 6) == 0) {
                            i9 = i8 | (composer2.changed(rowScope) ? 4 : 2);
                        } else {
                            i9 = i8;
                        }
                        if ((i9 & 19) == 18 && composer2.getSkipping()) {
                            composer2.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(1759007482, i9, -1, "com.yefeng.majmax.hookprobe.manager.ManagerButton.<anonymous> (ManagerLayout.kt:154)");
                        }
                        TextStyle labelLarge = MaterialTheme.INSTANCE.getTypography(composer2, MaterialTheme.$stable).getLabelLarge();
                        TextStyle textStyleM2489copyp1EtxEg = labelLarge.m2489copyp1EtxEg((16744447 & 1) != 0 ? labelLarge.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? labelLarge.spanStyle.getFontSize() : 0L, (16744447 & 4) != 0 ? labelLarge.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? labelLarge.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? labelLarge.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? labelLarge.spanStyle.getFontFamily() : null, (16744447 & 64) != 0 ? labelLarge.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? labelLarge.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? labelLarge.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? labelLarge.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? labelLarge.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? labelLarge.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? labelLarge.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? labelLarge.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? labelLarge.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? labelLarge.paragraphStyle.getTextAlign() : TextAlign.INSTANCE.m2873getCentere0LSkKk(), (16744447 & 65536) != 0 ? labelLarge.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? labelLarge.paragraphStyle.getLineHeight() : 0L, (16744447 & 262144) != 0 ? labelLarge.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? labelLarge.platformStyle : null, (16744447 & 1048576) != 0 ? labelLarge.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? labelLarge.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? labelLarge.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? labelLarge.paragraphStyle.getTextMotion() : null);
                        final Function3<? super RowScope, ? super Composer, ? super Integer, Unit> function4 = function3;
                        TextKt.ProvideTextStyle(textStyleM2489copyp1EtxEg, ComposableLambdaKt.rememberComposableLambda(1177568233, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerButton.1.1
                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                invoke((Composer) obj, ((Number) obj2).intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(Composer composer3, int i10) {
                                if ((i10 & 3) == 2 && composer3.getSkipping()) {
                                    composer3.skipToGroupEnd();
                                    return;
                                }
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(1177568233, i10, -1, "com.yefeng.majmax.hookprobe.manager.ManagerButton.<anonymous>.<anonymous> (ManagerLayout.kt:154)");
                                }
                                function4.invoke(rowScope, composer3, 0);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            }
                        }, composer2, 54), composer2, 48);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composerStartRestartGroup, 54), composerStartRestartGroup, (i3 & 14) | 817892352 | (i3 & 896), 368);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                z4 = z3;
                modifier4 = modifier8;
            } else {
                if (i7 != 0) {
                    modifier3 = (Modifier) Modifier.Companion;
                } else {
                    modifier3 = modifier2;
                }
                if (i4 != 0) {
                    z3 = true;
                } else {
                    z3 = z2;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(1204598538, i3, -1, "com.yefeng.majmax.hookprobe.manager.ManagerButton (ManagerLayout.kt:151)");
                }
                Modifier modifier9 = modifier3;
                ButtonKt.Button(function0, SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(modifier3, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(48), 0.0f, 2, (Object) null), z3, ManagerLayout.INSTANCE.getButtonShape(), (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, PaddingKt.PaddingValues-YgX7TsA(Dp.m2987constructorimpl(16), Dp.m2987constructorimpl(12)), (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(1759007482, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerButton.1
                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                        invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(final RowScope rowScope, Composer composer2, int i8) {
                        int i9;
                        Intrinsics.checkNotNullParameter(rowScope, "$this$Button");
                        if ((i8 & 6) == 0) {
                            i9 = i8 | (composer2.changed(rowScope) ? 4 : 2);
                        } else {
                            i9 = i8;
                        }
                        if ((i9 & 19) == 18 && composer2.getSkipping()) {
                            composer2.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(1759007482, i9, -1, "com.yefeng.majmax.hookprobe.manager.ManagerButton.<anonymous> (ManagerLayout.kt:154)");
                        }
                        TextStyle labelLarge = MaterialTheme.INSTANCE.getTypography(composer2, MaterialTheme.$stable).getLabelLarge();
                        TextStyle textStyleM2489copyp1EtxEg = labelLarge.m2489copyp1EtxEg((16744447 & 1) != 0 ? labelLarge.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? labelLarge.spanStyle.getFontSize() : 0L, (16744447 & 4) != 0 ? labelLarge.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? labelLarge.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? labelLarge.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? labelLarge.spanStyle.getFontFamily() : null, (16744447 & 64) != 0 ? labelLarge.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? labelLarge.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? labelLarge.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? labelLarge.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? labelLarge.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? labelLarge.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? labelLarge.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? labelLarge.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? labelLarge.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? labelLarge.paragraphStyle.getTextAlign() : TextAlign.INSTANCE.m2873getCentere0LSkKk(), (16744447 & 65536) != 0 ? labelLarge.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? labelLarge.paragraphStyle.getLineHeight() : 0L, (16744447 & 262144) != 0 ? labelLarge.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? labelLarge.platformStyle : null, (16744447 & 1048576) != 0 ? labelLarge.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? labelLarge.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? labelLarge.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? labelLarge.paragraphStyle.getTextMotion() : null);
                        final Function3<? super RowScope, ? super Composer, ? super Integer, Unit> function4 = function3;
                        TextKt.ProvideTextStyle(textStyleM2489copyp1EtxEg, ComposableLambdaKt.rememberComposableLambda(1177568233, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerButton.1.1
                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                invoke((Composer) obj, ((Number) obj2).intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(Composer composer3, int i10) {
                                if ((i10 & 3) == 2 && composer3.getSkipping()) {
                                    composer3.skipToGroupEnd();
                                    return;
                                }
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(1177568233, i10, -1, "com.yefeng.majmax.hookprobe.manager.ManagerButton.<anonymous>.<anonymous> (ManagerLayout.kt:154)");
                                }
                                function4.invoke(rowScope, composer3, 0);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            }
                        }, composer2, 54), composer2, 48);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composerStartRestartGroup, 54), composerStartRestartGroup, (i3 & 14) | 817892352 | (i3 & 896), 368);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                z4 = z3;
                modifier4 = modifier9;
            }
            scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
            if (scopeUpdateScopeEndRestartGroup != null) {
                scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda6
                    public final Object invoke(Object obj, Object obj2) {
                        return ManagerLayoutKt.ManagerButton$lambda$7(function0, modifier4, z4, function3, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                    }
                });
            }
        }
        i3 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
        z2 = z;
        if ((i2 & 8) != 0) {
            i3 |= 3072;
        } else if ((i & 3072) == 0) {
            if (composerStartRestartGroup.changedInstance(function3)) {
                i6 = 2048;
            } else {
                i6 = 1024;
            }
            i3 |= i6;
        }
        if ((i3 & 1171) == 1170) {
            if (i7 != 0) {
                modifier3 = (Modifier) Modifier.Companion;
            } else {
                modifier3 = modifier2;
            }
            if (i4 != 0) {
                z3 = true;
            } else {
                z3 = z2;
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1204598538, i3, -1, "com.yefeng.majmax.hookprobe.manager.ManagerButton (ManagerLayout.kt:151)");
            }
            Modifier modifier10 = modifier3;
            ButtonKt.Button(function0, SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(modifier3, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(48), 0.0f, 2, (Object) null), z3, ManagerLayout.INSTANCE.getButtonShape(), (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, PaddingKt.PaddingValues-YgX7TsA(Dp.m2987constructorimpl(16), Dp.m2987constructorimpl(12)), (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(1759007482, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerButton.1
                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                    invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(final RowScope rowScope, Composer composer2, int i8) {
                    int i9;
                    Intrinsics.checkNotNullParameter(rowScope, "$this$Button");
                    if ((i8 & 6) == 0) {
                        i9 = i8 | (composer2.changed(rowScope) ? 4 : 2);
                    } else {
                        i9 = i8;
                    }
                    if ((i9 & 19) == 18 && composer2.getSkipping()) {
                        composer2.skipToGroupEnd();
                        return;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(1759007482, i9, -1, "com.yefeng.majmax.hookprobe.manager.ManagerButton.<anonymous> (ManagerLayout.kt:154)");
                    }
                    TextStyle labelLarge = MaterialTheme.INSTANCE.getTypography(composer2, MaterialTheme.$stable).getLabelLarge();
                    TextStyle textStyleM2489copyp1EtxEg = labelLarge.m2489copyp1EtxEg((16744447 & 1) != 0 ? labelLarge.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? labelLarge.spanStyle.getFontSize() : 0L, (16744447 & 4) != 0 ? labelLarge.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? labelLarge.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? labelLarge.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? labelLarge.spanStyle.getFontFamily() : null, (16744447 & 64) != 0 ? labelLarge.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? labelLarge.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? labelLarge.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? labelLarge.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? labelLarge.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? labelLarge.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? labelLarge.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? labelLarge.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? labelLarge.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? labelLarge.paragraphStyle.getTextAlign() : TextAlign.INSTANCE.m2873getCentere0LSkKk(), (16744447 & 65536) != 0 ? labelLarge.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? labelLarge.paragraphStyle.getLineHeight() : 0L, (16744447 & 262144) != 0 ? labelLarge.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? labelLarge.platformStyle : null, (16744447 & 1048576) != 0 ? labelLarge.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? labelLarge.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? labelLarge.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? labelLarge.paragraphStyle.getTextMotion() : null);
                    final Function3<? super RowScope, ? super Composer, ? super Integer, Unit> function4 = function3;
                    TextKt.ProvideTextStyle(textStyleM2489copyp1EtxEg, ComposableLambdaKt.rememberComposableLambda(1177568233, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerButton.1.1
                        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                            invoke((Composer) obj, ((Number) obj2).intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(Composer composer3, int i10) {
                            if ((i10 & 3) == 2 && composer3.getSkipping()) {
                                composer3.skipToGroupEnd();
                                return;
                            }
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(1177568233, i10, -1, "com.yefeng.majmax.hookprobe.manager.ManagerButton.<anonymous>.<anonymous> (ManagerLayout.kt:154)");
                            }
                            function4.invoke(rowScope, composer3, 0);
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        }
                    }, composer2, 54), composer2, 48);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                }
            }, composerStartRestartGroup, 54), composerStartRestartGroup, (i3 & 14) | 817892352 | (i3 & 896), 368);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
            z4 = z3;
            modifier4 = modifier10;
        } else {
            if (i7 != 0) {
                modifier3 = (Modifier) Modifier.Companion;
            } else {
                modifier3 = modifier2;
            }
            if (i4 != 0) {
                z3 = true;
            } else {
                z3 = z2;
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1204598538, i3, -1, "com.yefeng.majmax.hookprobe.manager.ManagerButton (ManagerLayout.kt:151)");
            }
            Modifier modifier11 = modifier3;
            ButtonKt.Button(function0, SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(modifier3, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(48), 0.0f, 2, (Object) null), z3, ManagerLayout.INSTANCE.getButtonShape(), (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, PaddingKt.PaddingValues-YgX7TsA(Dp.m2987constructorimpl(16), Dp.m2987constructorimpl(12)), (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(1759007482, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerButton.1
                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                    invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(final RowScope rowScope, Composer composer2, int i8) {
                    int i9;
                    Intrinsics.checkNotNullParameter(rowScope, "$this$Button");
                    if ((i8 & 6) == 0) {
                        i9 = i8 | (composer2.changed(rowScope) ? 4 : 2);
                    } else {
                        i9 = i8;
                    }
                    if ((i9 & 19) == 18 && composer2.getSkipping()) {
                        composer2.skipToGroupEnd();
                        return;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(1759007482, i9, -1, "com.yefeng.majmax.hookprobe.manager.ManagerButton.<anonymous> (ManagerLayout.kt:154)");
                    }
                    TextStyle labelLarge = MaterialTheme.INSTANCE.getTypography(composer2, MaterialTheme.$stable).getLabelLarge();
                    TextStyle textStyleM2489copyp1EtxEg = labelLarge.m2489copyp1EtxEg((16744447 & 1) != 0 ? labelLarge.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? labelLarge.spanStyle.getFontSize() : 0L, (16744447 & 4) != 0 ? labelLarge.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? labelLarge.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? labelLarge.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? labelLarge.spanStyle.getFontFamily() : null, (16744447 & 64) != 0 ? labelLarge.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? labelLarge.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? labelLarge.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? labelLarge.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? labelLarge.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? labelLarge.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? labelLarge.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? labelLarge.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? labelLarge.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? labelLarge.paragraphStyle.getTextAlign() : TextAlign.INSTANCE.m2873getCentere0LSkKk(), (16744447 & 65536) != 0 ? labelLarge.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? labelLarge.paragraphStyle.getLineHeight() : 0L, (16744447 & 262144) != 0 ? labelLarge.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? labelLarge.platformStyle : null, (16744447 & 1048576) != 0 ? labelLarge.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? labelLarge.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? labelLarge.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? labelLarge.paragraphStyle.getTextMotion() : null);
                    final Function3<? super RowScope, ? super Composer, ? super Integer, Unit> function4 = function3;
                    TextKt.ProvideTextStyle(textStyleM2489copyp1EtxEg, ComposableLambdaKt.rememberComposableLambda(1177568233, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerButton.1.1
                        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                            invoke((Composer) obj, ((Number) obj2).intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(Composer composer3, int i10) {
                            if ((i10 & 3) == 2 && composer3.getSkipping()) {
                                composer3.skipToGroupEnd();
                                return;
                            }
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(1177568233, i10, -1, "com.yefeng.majmax.hookprobe.manager.ManagerButton.<anonymous>.<anonymous> (ManagerLayout.kt:154)");
                            }
                            function4.invoke(rowScope, composer3, 0);
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        }
                    }, composer2, 54), composer2, 48);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                }
            }, composerStartRestartGroup, 54), composerStartRestartGroup, (i3 & 14) | 817892352 | (i3 & 896), 368);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
            z4 = z3;
            modifier4 = modifier11;
        }
        scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda6
                public final Object invoke(Object obj, Object obj2) {
                    return ManagerLayoutKt.ManagerButton$lambda$7(function0, modifier4, z4, function3, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    /* JADX WARN: Code duplicated, block: B:26:0x0052  */
    /* JADX WARN: Code duplicated, block: B:27:0x0055  */
    /* JADX WARN: Code duplicated, block: B:29:0x0059  */
    /* JADX WARN: Code duplicated, block: B:31:0x0061  */
    /* JADX WARN: Code duplicated, block: B:32:0x0064  */
    /* JADX WARN: Code duplicated, block: B:37:0x006e  */
    /* JADX WARN: Code duplicated, block: B:38:0x0071  */
    /* JADX WARN: Code duplicated, block: B:40:0x0075  */
    /* JADX WARN: Code duplicated, block: B:42:0x007d  */
    /* JADX WARN: Code duplicated, block: B:43:0x0080  */
    /* JADX WARN: Code duplicated, block: B:48:0x008a  */
    /* JADX WARN: Code duplicated, block: B:49:0x008d  */
    /* JADX WARN: Code duplicated, block: B:51:0x0091  */
    /* JADX WARN: Code duplicated, block: B:53:0x0097  */
    /* JADX WARN: Code duplicated, block: B:54:0x009a  */
    /* JADX WARN: Code duplicated, block: B:58:0x00a4  */
    /* JADX WARN: Code duplicated, block: B:62:0x00b4 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:63:0x00b6  */
    /* JADX WARN: Code duplicated, block: B:64:0x00bc  */
    /* JADX WARN: Code duplicated, block: B:67:0x00c0  */
    /* JADX WARN: Code duplicated, block: B:68:0x00c3  */
    /* JADX WARN: Code duplicated, block: B:70:0x00c7  */
    /* JADX WARN: Code duplicated, block: B:71:0x00cb  */
    /* JADX WARN: Code duplicated, block: B:74:0x00d3  */
    /* JADX WARN: Code duplicated, block: B:77:0x00f7 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:79:0x010f  */
    /* JADX WARN: Code duplicated, block: B:81:0x0123  */
    /* JADX WARN: Code duplicated, block: B:82:0x0126  */
    /* JADX WARN: Code duplicated, block: B:86:0x0144  */
    /* JADX WARN: Code duplicated, block: B:87:0x0157  */
    /* JADX WARN: Code duplicated, block: B:90:0x01d8  */
    /* JADX WARN: Code duplicated, block: B:94:0x01e7  */
    /* JADX WARN: Code duplicated, block: B:96:? A[RETURN, SYNTHETIC] */
    public static final void ManagerOutlinedButton(final Function0<Unit> function0, Modifier modifier, boolean z, boolean z2, final Function3<? super RowScope, ? super Composer, ? super Integer, Unit> function3, Composer composer, final int i, final int i2) {
        int i3;
        Modifier modifier2;
        int i4;
        boolean z3;
        int i5;
        int i6;
        boolean z4;
        int i7;
        int i8;
        int i9;
        Modifier modifier3;
        boolean z5;
        boolean z6;
        float f;
        long jM375copywmQWz5c$default;
        long j;
        Composer composer2;
        final boolean z7;
        final boolean z8;
        final Modifier modifier4;
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup;
        Intrinsics.checkNotNullParameter(function0, "onClick");
        Intrinsics.checkNotNullParameter(function3, "content");
        Composer composerStartRestartGroup = composer.startRestartGroup(-97605456);
        if ((i2 & 1) != 0) {
            i3 = i | 6;
        } else if ((i & 6) == 0) {
            i3 = (composerStartRestartGroup.changedInstance(function0) ? 4 : 2) | i;
        } else {
            i3 = i;
        }
        int i10 = i2 & 2;
        if (i10 == 0) {
            if ((i & 48) == 0) {
                modifier2 = modifier;
                i3 |= composerStartRestartGroup.changed(modifier2) ? 32 : 16;
            }
            i4 = i2 & 4;
            if (i4 != 0) {
                if ((i & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                    z3 = z;
                    if (composerStartRestartGroup.changed(z3)) {
                        i5 = 256;
                    } else {
                        i5 = 128;
                    }
                    i3 |= i5;
                }
                i6 = i2 & 8;
                if (i6 != 0) {
                    if ((i & 3072) == 0) {
                        z4 = z2;
                        if (composerStartRestartGroup.changed(z4)) {
                            i7 = 2048;
                        } else {
                            i7 = 1024;
                        }
                        i3 |= i7;
                    }
                    if ((i2 & 16) != 0) {
                        i3 |= 24576;
                    } else if ((i & 24576) == 0) {
                        if (composerStartRestartGroup.changedInstance(function3)) {
                            i8 = 16384;
                        } else {
                            i8 = 8192;
                        }
                        i3 |= i8;
                    }
                    i9 = i3;
                    if ((i9 & 9363) == 9362 || !composerStartRestartGroup.getSkipping()) {
                        if (i10 != 0) {
                            modifier3 = (Modifier) Modifier.Companion;
                        } else {
                            modifier3 = modifier2;
                        }
                        if (i4 != 0) {
                            z5 = true;
                        } else {
                            z5 = z3;
                        }
                        if (i6 != 0) {
                            z6 = false;
                        } else {
                            z6 = z4;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(-97605456, i9, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton (ManagerLayout.kt:163)");
                        }
                        Modifier modifier5 = SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(modifier3, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(48), 0.0f, 2, (Object) null);
                        Shape buttonShape = ManagerLayout.INSTANCE.getButtonShape();
                        float fM2987constructorimpl = Dp.m2987constructorimpl(1);
                        if (!z6 && z5) {
                            composerStartRestartGroup.startReplaceGroup(1627193505);
                            jM375copywmQWz5c$default = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getError-0d7_KjU();
                            composerStartRestartGroup.endReplaceGroup();
                        } else {
                            composerStartRestartGroup.startReplaceGroup(1627195363);
                            long j2 = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOutline-0d7_KjU();
                            if (z5) {
                                f = 1.0f;
                            } else {
                                f = 0.12f;
                            }
                            jM375copywmQWz5c$default = Color.m375copywmQWz5c$default(j2, f, 0.0f, 0.0f, 0.0f, 14, null);
                            composerStartRestartGroup.endReplaceGroup();
                        }
                        BorderStroke borderStroke = BorderStrokeKt.BorderStroke-cXLIe8U(fM2987constructorimpl, jM375copywmQWz5c$default);
                        ButtonDefaults buttonDefaults = ButtonDefaults.INSTANCE;
                        if (z6) {
                            composerStartRestartGroup.startReplaceGroup(1627200609);
                            j = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getError-0d7_KjU();
                        } else {
                            composerStartRestartGroup.startReplaceGroup(1627201795);
                            j = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getPrimary-0d7_KjU();
                        }
                        composerStartRestartGroup.endReplaceGroup();
                        Modifier modifier6 = modifier3;
                        composer2 = composerStartRestartGroup;
                        ButtonKt.OutlinedButton(function0, modifier5, z5, buttonShape, buttonDefaults.outlinedButtonColors-ro_MJ88(0L, j, 0L, 0L, composerStartRestartGroup, ButtonDefaults.$stable << 12, 13), (ButtonElevation) null, borderStroke, PaddingKt.PaddingValues-YgX7TsA(Dp.m2987constructorimpl(16), Dp.m2987constructorimpl(12)), (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(1171303842, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerOutlinedButton.1
                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(final RowScope rowScope, Composer composer3, int i11) {
                                int i12;
                                Intrinsics.checkNotNullParameter(rowScope, "$this$OutlinedButton");
                                if ((i11 & 6) == 0) {
                                    i12 = i11 | (composer3.changed(rowScope) ? 4 : 2);
                                } else {
                                    i12 = i11;
                                }
                                if ((i12 & 19) == 18 && composer3.getSkipping()) {
                                    composer3.skipToGroupEnd();
                                    return;
                                }
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(1171303842, i12, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton.<anonymous> (ManagerLayout.kt:171)");
                                }
                                TextStyle labelLarge = MaterialTheme.INSTANCE.getTypography(composer3, MaterialTheme.$stable).getLabelLarge();
                                TextStyle textStyleM2489copyp1EtxEg = labelLarge.m2489copyp1EtxEg((16744447 & 1) != 0 ? labelLarge.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? labelLarge.spanStyle.getFontSize() : 0L, (16744447 & 4) != 0 ? labelLarge.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? labelLarge.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? labelLarge.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? labelLarge.spanStyle.getFontFamily() : null, (16744447 & 64) != 0 ? labelLarge.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? labelLarge.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? labelLarge.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? labelLarge.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? labelLarge.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? labelLarge.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? labelLarge.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? labelLarge.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? labelLarge.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? labelLarge.paragraphStyle.getTextAlign() : TextAlign.INSTANCE.m2873getCentere0LSkKk(), (16744447 & 65536) != 0 ? labelLarge.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? labelLarge.paragraphStyle.getLineHeight() : 0L, (16744447 & 262144) != 0 ? labelLarge.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? labelLarge.platformStyle : null, (16744447 & 1048576) != 0 ? labelLarge.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? labelLarge.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? labelLarge.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? labelLarge.paragraphStyle.getTextMotion() : null);
                                final Function3<RowScope, Composer, Integer, Unit> function4 = function3;
                                TextKt.ProvideTextStyle(textStyleM2489copyp1EtxEg, ComposableLambdaKt.rememberComposableLambda(-9404015, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerOutlinedButton.1.1
                                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                        invoke((Composer) obj, ((Number) obj2).intValue());
                                        return Unit.INSTANCE;
                                    }

                                    public final void invoke(Composer composer4, int i13) {
                                        if ((i13 & 3) == 2 && composer4.getSkipping()) {
                                            composer4.skipToGroupEnd();
                                            return;
                                        }
                                        if (ComposerKt.isTraceInProgress()) {
                                            ComposerKt.traceEventStart(-9404015, i13, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton.<anonymous>.<anonymous> (ManagerLayout.kt:171)");
                                        }
                                        function4.invoke(rowScope, composer4, 0);
                                        if (ComposerKt.isTraceInProgress()) {
                                            ComposerKt.traceEventEnd();
                                        }
                                    }
                                }, composer3, 54), composer3, 48);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            }
                        }, composer2, 54), composer2, (i9 & 14) | 817892352 | (i9 & 896), 288);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                        z7 = z5;
                        z8 = z6;
                        modifier4 = modifier6;
                    } else {
                        composerStartRestartGroup.skipToGroupEnd();
                        modifier4 = modifier2;
                        z7 = z3;
                        z8 = z4;
                        composer2 = composerStartRestartGroup;
                    }
                    scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
                    if (scopeUpdateScopeEndRestartGroup != null) {
                        scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda2
                            public final Object invoke(Object obj, Object obj2) {
                                return ManagerLayoutKt.ManagerOutlinedButton$lambda$8(function0, modifier4, z7, z8, function3, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                            }
                        });
                    }
                }
                i3 |= 3072;
                z4 = z2;
                if ((i2 & 16) != 0) {
                    i3 |= 24576;
                } else if ((i & 24576) == 0) {
                    if (composerStartRestartGroup.changedInstance(function3)) {
                        i8 = 16384;
                    } else {
                        i8 = 8192;
                    }
                    i3 |= i8;
                }
                i9 = i3;
                if ((i9 & 9363) == 9362) {
                    if (i10 != 0) {
                        modifier3 = (Modifier) Modifier.Companion;
                    } else {
                        modifier3 = modifier2;
                    }
                    if (i4 != 0) {
                        z5 = true;
                    } else {
                        z5 = z3;
                    }
                    if (i6 != 0) {
                        z6 = false;
                    } else {
                        z6 = z4;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(-97605456, i9, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton (ManagerLayout.kt:163)");
                    }
                    Modifier modifier7 = SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(modifier3, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(48), 0.0f, 2, (Object) null);
                    Shape buttonShape2 = ManagerLayout.INSTANCE.getButtonShape();
                    float fM2987constructorimpl2 = Dp.m2987constructorimpl(1);
                    if (!z6) {
                        composerStartRestartGroup.startReplaceGroup(1627195363);
                        long j3 = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOutline-0d7_KjU();
                        if (z5) {
                            f = 1.0f;
                        } else {
                            f = 0.12f;
                        }
                        jM375copywmQWz5c$default = Color.m375copywmQWz5c$default(j3, f, 0.0f, 0.0f, 0.0f, 14, null);
                        composerStartRestartGroup.endReplaceGroup();
                    } else {
                        composerStartRestartGroup.startReplaceGroup(1627195363);
                        long j4 = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOutline-0d7_KjU();
                        if (z5) {
                            f = 1.0f;
                        } else {
                            f = 0.12f;
                        }
                        jM375copywmQWz5c$default = Color.m375copywmQWz5c$default(j4, f, 0.0f, 0.0f, 0.0f, 14, null);
                        composerStartRestartGroup.endReplaceGroup();
                    }
                    BorderStroke borderStroke2 = BorderStrokeKt.BorderStroke-cXLIe8U(fM2987constructorimpl2, jM375copywmQWz5c$default);
                    ButtonDefaults buttonDefaults2 = ButtonDefaults.INSTANCE;
                    if (z6) {
                        composerStartRestartGroup.startReplaceGroup(1627200609);
                        j = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getError-0d7_KjU();
                    } else {
                        composerStartRestartGroup.startReplaceGroup(1627201795);
                        j = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getPrimary-0d7_KjU();
                    }
                    composerStartRestartGroup.endReplaceGroup();
                    Modifier modifier8 = modifier3;
                    composer2 = composerStartRestartGroup;
                    ButtonKt.OutlinedButton(function0, modifier7, z5, buttonShape2, buttonDefaults2.outlinedButtonColors-ro_MJ88(0L, j, 0L, 0L, composerStartRestartGroup, ButtonDefaults.$stable << 12, 13), (ButtonElevation) null, borderStroke2, PaddingKt.PaddingValues-YgX7TsA(Dp.m2987constructorimpl(16), Dp.m2987constructorimpl(12)), (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(1171303842, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerOutlinedButton.1
                        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                            invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(final RowScope rowScope, Composer composer3, int i11) {
                            int i12;
                            Intrinsics.checkNotNullParameter(rowScope, "$this$OutlinedButton");
                            if ((i11 & 6) == 0) {
                                i12 = i11 | (composer3.changed(rowScope) ? 4 : 2);
                            } else {
                                i12 = i11;
                            }
                            if ((i12 & 19) == 18 && composer3.getSkipping()) {
                                composer3.skipToGroupEnd();
                                return;
                            }
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(1171303842, i12, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton.<anonymous> (ManagerLayout.kt:171)");
                            }
                            TextStyle labelLarge = MaterialTheme.INSTANCE.getTypography(composer3, MaterialTheme.$stable).getLabelLarge();
                            TextStyle textStyleM2489copyp1EtxEg = labelLarge.m2489copyp1EtxEg((16744447 & 1) != 0 ? labelLarge.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? labelLarge.spanStyle.getFontSize() : 0L, (16744447 & 4) != 0 ? labelLarge.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? labelLarge.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? labelLarge.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? labelLarge.spanStyle.getFontFamily() : null, (16744447 & 64) != 0 ? labelLarge.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? labelLarge.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? labelLarge.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? labelLarge.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? labelLarge.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? labelLarge.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? labelLarge.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? labelLarge.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? labelLarge.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? labelLarge.paragraphStyle.getTextAlign() : TextAlign.INSTANCE.m2873getCentere0LSkKk(), (16744447 & 65536) != 0 ? labelLarge.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? labelLarge.paragraphStyle.getLineHeight() : 0L, (16744447 & 262144) != 0 ? labelLarge.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? labelLarge.platformStyle : null, (16744447 & 1048576) != 0 ? labelLarge.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? labelLarge.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? labelLarge.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? labelLarge.paragraphStyle.getTextMotion() : null);
                            final Function3<? super RowScope, ? super Composer, ? super Integer, Unit> function4 = function3;
                            TextKt.ProvideTextStyle(textStyleM2489copyp1EtxEg, ComposableLambdaKt.rememberComposableLambda(-9404015, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerOutlinedButton.1.1
                                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                    invoke((Composer) obj, ((Number) obj2).intValue());
                                    return Unit.INSTANCE;
                                }

                                public final void invoke(Composer composer4, int i13) {
                                    if ((i13 & 3) == 2 && composer4.getSkipping()) {
                                        composer4.skipToGroupEnd();
                                        return;
                                    }
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventStart(-9404015, i13, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton.<anonymous>.<anonymous> (ManagerLayout.kt:171)");
                                    }
                                    function4.invoke(rowScope, composer4, 0);
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventEnd();
                                    }
                                }
                            }, composer3, 54), composer3, 48);
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        }
                    }, composer2, 54), composer2, (i9 & 14) | 817892352 | (i9 & 896), 288);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    z7 = z5;
                    z8 = z6;
                    modifier4 = modifier8;
                } else {
                    if (i10 != 0) {
                        modifier3 = (Modifier) Modifier.Companion;
                    } else {
                        modifier3 = modifier2;
                    }
                    if (i4 != 0) {
                        z5 = true;
                    } else {
                        z5 = z3;
                    }
                    if (i6 != 0) {
                        z6 = false;
                    } else {
                        z6 = z4;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(-97605456, i9, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton (ManagerLayout.kt:163)");
                    }
                    Modifier modifier9 = SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(modifier3, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(48), 0.0f, 2, (Object) null);
                    Shape buttonShape3 = ManagerLayout.INSTANCE.getButtonShape();
                    float fM2987constructorimpl3 = Dp.m2987constructorimpl(1);
                    if (!z6) {
                        composerStartRestartGroup.startReplaceGroup(1627195363);
                        long j5 = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOutline-0d7_KjU();
                        if (z5) {
                            f = 1.0f;
                        } else {
                            f = 0.12f;
                        }
                        jM375copywmQWz5c$default = Color.m375copywmQWz5c$default(j5, f, 0.0f, 0.0f, 0.0f, 14, null);
                        composerStartRestartGroup.endReplaceGroup();
                    } else {
                        composerStartRestartGroup.startReplaceGroup(1627195363);
                        long j6 = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOutline-0d7_KjU();
                        if (z5) {
                            f = 1.0f;
                        } else {
                            f = 0.12f;
                        }
                        jM375copywmQWz5c$default = Color.m375copywmQWz5c$default(j6, f, 0.0f, 0.0f, 0.0f, 14, null);
                        composerStartRestartGroup.endReplaceGroup();
                    }
                    BorderStroke borderStroke3 = BorderStrokeKt.BorderStroke-cXLIe8U(fM2987constructorimpl3, jM375copywmQWz5c$default);
                    ButtonDefaults buttonDefaults3 = ButtonDefaults.INSTANCE;
                    if (z6) {
                        composerStartRestartGroup.startReplaceGroup(1627200609);
                        j = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getError-0d7_KjU();
                    } else {
                        composerStartRestartGroup.startReplaceGroup(1627201795);
                        j = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getPrimary-0d7_KjU();
                    }
                    composerStartRestartGroup.endReplaceGroup();
                    Modifier modifier10 = modifier3;
                    composer2 = composerStartRestartGroup;
                    ButtonKt.OutlinedButton(function0, modifier9, z5, buttonShape3, buttonDefaults3.outlinedButtonColors-ro_MJ88(0L, j, 0L, 0L, composerStartRestartGroup, ButtonDefaults.$stable << 12, 13), (ButtonElevation) null, borderStroke3, PaddingKt.PaddingValues-YgX7TsA(Dp.m2987constructorimpl(16), Dp.m2987constructorimpl(12)), (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(1171303842, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerOutlinedButton.1
                        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                            invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(final RowScope rowScope, Composer composer3, int i11) {
                            int i12;
                            Intrinsics.checkNotNullParameter(rowScope, "$this$OutlinedButton");
                            if ((i11 & 6) == 0) {
                                i12 = i11 | (composer3.changed(rowScope) ? 4 : 2);
                            } else {
                                i12 = i11;
                            }
                            if ((i12 & 19) == 18 && composer3.getSkipping()) {
                                composer3.skipToGroupEnd();
                                return;
                            }
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(1171303842, i12, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton.<anonymous> (ManagerLayout.kt:171)");
                            }
                            TextStyle labelLarge = MaterialTheme.INSTANCE.getTypography(composer3, MaterialTheme.$stable).getLabelLarge();
                            TextStyle textStyleM2489copyp1EtxEg = labelLarge.m2489copyp1EtxEg((16744447 & 1) != 0 ? labelLarge.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? labelLarge.spanStyle.getFontSize() : 0L, (16744447 & 4) != 0 ? labelLarge.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? labelLarge.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? labelLarge.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? labelLarge.spanStyle.getFontFamily() : null, (16744447 & 64) != 0 ? labelLarge.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? labelLarge.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? labelLarge.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? labelLarge.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? labelLarge.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? labelLarge.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? labelLarge.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? labelLarge.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? labelLarge.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? labelLarge.paragraphStyle.getTextAlign() : TextAlign.INSTANCE.m2873getCentere0LSkKk(), (16744447 & 65536) != 0 ? labelLarge.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? labelLarge.paragraphStyle.getLineHeight() : 0L, (16744447 & 262144) != 0 ? labelLarge.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? labelLarge.platformStyle : null, (16744447 & 1048576) != 0 ? labelLarge.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? labelLarge.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? labelLarge.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? labelLarge.paragraphStyle.getTextMotion() : null);
                            final Function3<? super RowScope, ? super Composer, ? super Integer, Unit> function4 = function3;
                            TextKt.ProvideTextStyle(textStyleM2489copyp1EtxEg, ComposableLambdaKt.rememberComposableLambda(-9404015, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerOutlinedButton.1.1
                                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                    invoke((Composer) obj, ((Number) obj2).intValue());
                                    return Unit.INSTANCE;
                                }

                                public final void invoke(Composer composer4, int i13) {
                                    if ((i13 & 3) == 2 && composer4.getSkipping()) {
                                        composer4.skipToGroupEnd();
                                        return;
                                    }
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventStart(-9404015, i13, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton.<anonymous>.<anonymous> (ManagerLayout.kt:171)");
                                    }
                                    function4.invoke(rowScope, composer4, 0);
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventEnd();
                                    }
                                }
                            }, composer3, 54), composer3, 48);
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        }
                    }, composer2, 54), composer2, (i9 & 14) | 817892352 | (i9 & 896), 288);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    z7 = z5;
                    z8 = z6;
                    modifier4 = modifier10;
                }
                scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda2
                        public final Object invoke(Object obj, Object obj2) {
                            return ManagerLayoutKt.ManagerOutlinedButton$lambda$8(function0, modifier4, z7, z8, function3, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                        }
                    });
                }
            }
            i3 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
            z3 = z;
            i6 = i2 & 8;
            if (i6 != 0) {
                if ((i & 3072) == 0) {
                    z4 = z2;
                    if (composerStartRestartGroup.changed(z4)) {
                        i7 = 2048;
                    } else {
                        i7 = 1024;
                    }
                    i3 |= i7;
                }
                if ((i2 & 16) != 0) {
                    i3 |= 24576;
                } else if ((i & 24576) == 0) {
                    if (composerStartRestartGroup.changedInstance(function3)) {
                        i8 = 16384;
                    } else {
                        i8 = 8192;
                    }
                    i3 |= i8;
                }
                i9 = i3;
                if ((i9 & 9363) == 9362) {
                    if (i10 != 0) {
                        modifier3 = (Modifier) Modifier.Companion;
                    } else {
                        modifier3 = modifier2;
                    }
                    if (i4 != 0) {
                        z5 = true;
                    } else {
                        z5 = z3;
                    }
                    if (i6 != 0) {
                        z6 = false;
                    } else {
                        z6 = z4;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(-97605456, i9, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton (ManagerLayout.kt:163)");
                    }
                    Modifier modifier11 = SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(modifier3, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(48), 0.0f, 2, (Object) null);
                    Shape buttonShape4 = ManagerLayout.INSTANCE.getButtonShape();
                    float fM2987constructorimpl4 = Dp.m2987constructorimpl(1);
                    if (!z6) {
                        composerStartRestartGroup.startReplaceGroup(1627195363);
                        long j7 = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOutline-0d7_KjU();
                        if (z5) {
                            f = 1.0f;
                        } else {
                            f = 0.12f;
                        }
                        jM375copywmQWz5c$default = Color.m375copywmQWz5c$default(j7, f, 0.0f, 0.0f, 0.0f, 14, null);
                        composerStartRestartGroup.endReplaceGroup();
                    } else {
                        composerStartRestartGroup.startReplaceGroup(1627195363);
                        long j8 = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOutline-0d7_KjU();
                        if (z5) {
                            f = 1.0f;
                        } else {
                            f = 0.12f;
                        }
                        jM375copywmQWz5c$default = Color.m375copywmQWz5c$default(j8, f, 0.0f, 0.0f, 0.0f, 14, null);
                        composerStartRestartGroup.endReplaceGroup();
                    }
                    BorderStroke borderStroke4 = BorderStrokeKt.BorderStroke-cXLIe8U(fM2987constructorimpl4, jM375copywmQWz5c$default);
                    ButtonDefaults buttonDefaults4 = ButtonDefaults.INSTANCE;
                    if (z6) {
                        composerStartRestartGroup.startReplaceGroup(1627200609);
                        j = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getError-0d7_KjU();
                    } else {
                        composerStartRestartGroup.startReplaceGroup(1627201795);
                        j = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getPrimary-0d7_KjU();
                    }
                    composerStartRestartGroup.endReplaceGroup();
                    Modifier modifier12 = modifier3;
                    composer2 = composerStartRestartGroup;
                    ButtonKt.OutlinedButton(function0, modifier11, z5, buttonShape4, buttonDefaults4.outlinedButtonColors-ro_MJ88(0L, j, 0L, 0L, composerStartRestartGroup, ButtonDefaults.$stable << 12, 13), (ButtonElevation) null, borderStroke4, PaddingKt.PaddingValues-YgX7TsA(Dp.m2987constructorimpl(16), Dp.m2987constructorimpl(12)), (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(1171303842, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerOutlinedButton.1
                        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                            invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(final RowScope rowScope, Composer composer3, int i11) {
                            int i12;
                            Intrinsics.checkNotNullParameter(rowScope, "$this$OutlinedButton");
                            if ((i11 & 6) == 0) {
                                i12 = i11 | (composer3.changed(rowScope) ? 4 : 2);
                            } else {
                                i12 = i11;
                            }
                            if ((i12 & 19) == 18 && composer3.getSkipping()) {
                                composer3.skipToGroupEnd();
                                return;
                            }
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(1171303842, i12, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton.<anonymous> (ManagerLayout.kt:171)");
                            }
                            TextStyle labelLarge = MaterialTheme.INSTANCE.getTypography(composer3, MaterialTheme.$stable).getLabelLarge();
                            TextStyle textStyleM2489copyp1EtxEg = labelLarge.m2489copyp1EtxEg((16744447 & 1) != 0 ? labelLarge.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? labelLarge.spanStyle.getFontSize() : 0L, (16744447 & 4) != 0 ? labelLarge.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? labelLarge.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? labelLarge.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? labelLarge.spanStyle.getFontFamily() : null, (16744447 & 64) != 0 ? labelLarge.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? labelLarge.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? labelLarge.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? labelLarge.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? labelLarge.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? labelLarge.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? labelLarge.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? labelLarge.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? labelLarge.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? labelLarge.paragraphStyle.getTextAlign() : TextAlign.INSTANCE.m2873getCentere0LSkKk(), (16744447 & 65536) != 0 ? labelLarge.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? labelLarge.paragraphStyle.getLineHeight() : 0L, (16744447 & 262144) != 0 ? labelLarge.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? labelLarge.platformStyle : null, (16744447 & 1048576) != 0 ? labelLarge.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? labelLarge.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? labelLarge.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? labelLarge.paragraphStyle.getTextMotion() : null);
                            final Function3<? super RowScope, ? super Composer, ? super Integer, Unit> function4 = function3;
                            TextKt.ProvideTextStyle(textStyleM2489copyp1EtxEg, ComposableLambdaKt.rememberComposableLambda(-9404015, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerOutlinedButton.1.1
                                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                    invoke((Composer) obj, ((Number) obj2).intValue());
                                    return Unit.INSTANCE;
                                }

                                public final void invoke(Composer composer4, int i13) {
                                    if ((i13 & 3) == 2 && composer4.getSkipping()) {
                                        composer4.skipToGroupEnd();
                                        return;
                                    }
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventStart(-9404015, i13, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton.<anonymous>.<anonymous> (ManagerLayout.kt:171)");
                                    }
                                    function4.invoke(rowScope, composer4, 0);
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventEnd();
                                    }
                                }
                            }, composer3, 54), composer3, 48);
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        }
                    }, composer2, 54), composer2, (i9 & 14) | 817892352 | (i9 & 896), 288);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    z7 = z5;
                    z8 = z6;
                    modifier4 = modifier12;
                } else {
                    if (i10 != 0) {
                        modifier3 = (Modifier) Modifier.Companion;
                    } else {
                        modifier3 = modifier2;
                    }
                    if (i4 != 0) {
                        z5 = true;
                    } else {
                        z5 = z3;
                    }
                    if (i6 != 0) {
                        z6 = false;
                    } else {
                        z6 = z4;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(-97605456, i9, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton (ManagerLayout.kt:163)");
                    }
                    Modifier modifier13 = SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(modifier3, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(48), 0.0f, 2, (Object) null);
                    Shape buttonShape5 = ManagerLayout.INSTANCE.getButtonShape();
                    float fM2987constructorimpl5 = Dp.m2987constructorimpl(1);
                    if (!z6) {
                        composerStartRestartGroup.startReplaceGroup(1627195363);
                        long j9 = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOutline-0d7_KjU();
                        if (z5) {
                            f = 1.0f;
                        } else {
                            f = 0.12f;
                        }
                        jM375copywmQWz5c$default = Color.m375copywmQWz5c$default(j9, f, 0.0f, 0.0f, 0.0f, 14, null);
                        composerStartRestartGroup.endReplaceGroup();
                    } else {
                        composerStartRestartGroup.startReplaceGroup(1627195363);
                        long j10 = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOutline-0d7_KjU();
                        if (z5) {
                            f = 1.0f;
                        } else {
                            f = 0.12f;
                        }
                        jM375copywmQWz5c$default = Color.m375copywmQWz5c$default(j10, f, 0.0f, 0.0f, 0.0f, 14, null);
                        composerStartRestartGroup.endReplaceGroup();
                    }
                    BorderStroke borderStroke5 = BorderStrokeKt.BorderStroke-cXLIe8U(fM2987constructorimpl5, jM375copywmQWz5c$default);
                    ButtonDefaults buttonDefaults5 = ButtonDefaults.INSTANCE;
                    if (z6) {
                        composerStartRestartGroup.startReplaceGroup(1627200609);
                        j = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getError-0d7_KjU();
                    } else {
                        composerStartRestartGroup.startReplaceGroup(1627201795);
                        j = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getPrimary-0d7_KjU();
                    }
                    composerStartRestartGroup.endReplaceGroup();
                    Modifier modifier14 = modifier3;
                    composer2 = composerStartRestartGroup;
                    ButtonKt.OutlinedButton(function0, modifier13, z5, buttonShape5, buttonDefaults5.outlinedButtonColors-ro_MJ88(0L, j, 0L, 0L, composerStartRestartGroup, ButtonDefaults.$stable << 12, 13), (ButtonElevation) null, borderStroke5, PaddingKt.PaddingValues-YgX7TsA(Dp.m2987constructorimpl(16), Dp.m2987constructorimpl(12)), (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(1171303842, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerOutlinedButton.1
                        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                            invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(final RowScope rowScope, Composer composer3, int i11) {
                            int i12;
                            Intrinsics.checkNotNullParameter(rowScope, "$this$OutlinedButton");
                            if ((i11 & 6) == 0) {
                                i12 = i11 | (composer3.changed(rowScope) ? 4 : 2);
                            } else {
                                i12 = i11;
                            }
                            if ((i12 & 19) == 18 && composer3.getSkipping()) {
                                composer3.skipToGroupEnd();
                                return;
                            }
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(1171303842, i12, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton.<anonymous> (ManagerLayout.kt:171)");
                            }
                            TextStyle labelLarge = MaterialTheme.INSTANCE.getTypography(composer3, MaterialTheme.$stable).getLabelLarge();
                            TextStyle textStyleM2489copyp1EtxEg = labelLarge.m2489copyp1EtxEg((16744447 & 1) != 0 ? labelLarge.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? labelLarge.spanStyle.getFontSize() : 0L, (16744447 & 4) != 0 ? labelLarge.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? labelLarge.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? labelLarge.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? labelLarge.spanStyle.getFontFamily() : null, (16744447 & 64) != 0 ? labelLarge.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? labelLarge.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? labelLarge.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? labelLarge.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? labelLarge.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? labelLarge.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? labelLarge.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? labelLarge.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? labelLarge.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? labelLarge.paragraphStyle.getTextAlign() : TextAlign.INSTANCE.m2873getCentere0LSkKk(), (16744447 & 65536) != 0 ? labelLarge.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? labelLarge.paragraphStyle.getLineHeight() : 0L, (16744447 & 262144) != 0 ? labelLarge.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? labelLarge.platformStyle : null, (16744447 & 1048576) != 0 ? labelLarge.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? labelLarge.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? labelLarge.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? labelLarge.paragraphStyle.getTextMotion() : null);
                            final Function3<? super RowScope, ? super Composer, ? super Integer, Unit> function4 = function3;
                            TextKt.ProvideTextStyle(textStyleM2489copyp1EtxEg, ComposableLambdaKt.rememberComposableLambda(-9404015, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerOutlinedButton.1.1
                                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                    invoke((Composer) obj, ((Number) obj2).intValue());
                                    return Unit.INSTANCE;
                                }

                                public final void invoke(Composer composer4, int i13) {
                                    if ((i13 & 3) == 2 && composer4.getSkipping()) {
                                        composer4.skipToGroupEnd();
                                        return;
                                    }
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventStart(-9404015, i13, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton.<anonymous>.<anonymous> (ManagerLayout.kt:171)");
                                    }
                                    function4.invoke(rowScope, composer4, 0);
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventEnd();
                                    }
                                }
                            }, composer3, 54), composer3, 48);
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        }
                    }, composer2, 54), composer2, (i9 & 14) | 817892352 | (i9 & 896), 288);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    z7 = z5;
                    z8 = z6;
                    modifier4 = modifier14;
                }
                scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda2
                        public final Object invoke(Object obj, Object obj2) {
                            return ManagerLayoutKt.ManagerOutlinedButton$lambda$8(function0, modifier4, z7, z8, function3, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                        }
                    });
                }
            }
            i3 |= 3072;
            z4 = z2;
            if ((i2 & 16) != 0) {
                i3 |= 24576;
            } else if ((i & 24576) == 0) {
                if (composerStartRestartGroup.changedInstance(function3)) {
                    i8 = 16384;
                } else {
                    i8 = 8192;
                }
                i3 |= i8;
            }
            i9 = i3;
            if ((i9 & 9363) == 9362) {
                if (i10 != 0) {
                    modifier3 = (Modifier) Modifier.Companion;
                } else {
                    modifier3 = modifier2;
                }
                if (i4 != 0) {
                    z5 = true;
                } else {
                    z5 = z3;
                }
                if (i6 != 0) {
                    z6 = false;
                } else {
                    z6 = z4;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(-97605456, i9, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton (ManagerLayout.kt:163)");
                }
                Modifier modifier15 = SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(modifier3, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(48), 0.0f, 2, (Object) null);
                Shape buttonShape6 = ManagerLayout.INSTANCE.getButtonShape();
                float fM2987constructorimpl6 = Dp.m2987constructorimpl(1);
                if (!z6) {
                    composerStartRestartGroup.startReplaceGroup(1627195363);
                    long j11 = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOutline-0d7_KjU();
                    if (z5) {
                        f = 1.0f;
                    } else {
                        f = 0.12f;
                    }
                    jM375copywmQWz5c$default = Color.m375copywmQWz5c$default(j11, f, 0.0f, 0.0f, 0.0f, 14, null);
                    composerStartRestartGroup.endReplaceGroup();
                } else {
                    composerStartRestartGroup.startReplaceGroup(1627195363);
                    long j12 = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOutline-0d7_KjU();
                    if (z5) {
                        f = 1.0f;
                    } else {
                        f = 0.12f;
                    }
                    jM375copywmQWz5c$default = Color.m375copywmQWz5c$default(j12, f, 0.0f, 0.0f, 0.0f, 14, null);
                    composerStartRestartGroup.endReplaceGroup();
                }
                BorderStroke borderStroke6 = BorderStrokeKt.BorderStroke-cXLIe8U(fM2987constructorimpl6, jM375copywmQWz5c$default);
                ButtonDefaults buttonDefaults6 = ButtonDefaults.INSTANCE;
                if (z6) {
                    composerStartRestartGroup.startReplaceGroup(1627200609);
                    j = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getError-0d7_KjU();
                } else {
                    composerStartRestartGroup.startReplaceGroup(1627201795);
                    j = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getPrimary-0d7_KjU();
                }
                composerStartRestartGroup.endReplaceGroup();
                Modifier modifier16 = modifier3;
                composer2 = composerStartRestartGroup;
                ButtonKt.OutlinedButton(function0, modifier15, z5, buttonShape6, buttonDefaults6.outlinedButtonColors-ro_MJ88(0L, j, 0L, 0L, composerStartRestartGroup, ButtonDefaults.$stable << 12, 13), (ButtonElevation) null, borderStroke6, PaddingKt.PaddingValues-YgX7TsA(Dp.m2987constructorimpl(16), Dp.m2987constructorimpl(12)), (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(1171303842, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerOutlinedButton.1
                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                        invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(final RowScope rowScope, Composer composer3, int i11) {
                        int i12;
                        Intrinsics.checkNotNullParameter(rowScope, "$this$OutlinedButton");
                        if ((i11 & 6) == 0) {
                            i12 = i11 | (composer3.changed(rowScope) ? 4 : 2);
                        } else {
                            i12 = i11;
                        }
                        if ((i12 & 19) == 18 && composer3.getSkipping()) {
                            composer3.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(1171303842, i12, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton.<anonymous> (ManagerLayout.kt:171)");
                        }
                        TextStyle labelLarge = MaterialTheme.INSTANCE.getTypography(composer3, MaterialTheme.$stable).getLabelLarge();
                        TextStyle textStyleM2489copyp1EtxEg = labelLarge.m2489copyp1EtxEg((16744447 & 1) != 0 ? labelLarge.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? labelLarge.spanStyle.getFontSize() : 0L, (16744447 & 4) != 0 ? labelLarge.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? labelLarge.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? labelLarge.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? labelLarge.spanStyle.getFontFamily() : null, (16744447 & 64) != 0 ? labelLarge.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? labelLarge.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? labelLarge.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? labelLarge.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? labelLarge.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? labelLarge.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? labelLarge.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? labelLarge.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? labelLarge.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? labelLarge.paragraphStyle.getTextAlign() : TextAlign.INSTANCE.m2873getCentere0LSkKk(), (16744447 & 65536) != 0 ? labelLarge.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? labelLarge.paragraphStyle.getLineHeight() : 0L, (16744447 & 262144) != 0 ? labelLarge.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? labelLarge.platformStyle : null, (16744447 & 1048576) != 0 ? labelLarge.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? labelLarge.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? labelLarge.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? labelLarge.paragraphStyle.getTextMotion() : null);
                        final Function3<? super RowScope, ? super Composer, ? super Integer, Unit> function4 = function3;
                        TextKt.ProvideTextStyle(textStyleM2489copyp1EtxEg, ComposableLambdaKt.rememberComposableLambda(-9404015, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerOutlinedButton.1.1
                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                invoke((Composer) obj, ((Number) obj2).intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(Composer composer4, int i13) {
                                if ((i13 & 3) == 2 && composer4.getSkipping()) {
                                    composer4.skipToGroupEnd();
                                    return;
                                }
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(-9404015, i13, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton.<anonymous>.<anonymous> (ManagerLayout.kt:171)");
                                }
                                function4.invoke(rowScope, composer4, 0);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            }
                        }, composer3, 54), composer3, 48);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composer2, 54), composer2, (i9 & 14) | 817892352 | (i9 & 896), 288);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                z7 = z5;
                z8 = z6;
                modifier4 = modifier16;
            } else {
                if (i10 != 0) {
                    modifier3 = (Modifier) Modifier.Companion;
                } else {
                    modifier3 = modifier2;
                }
                if (i4 != 0) {
                    z5 = true;
                } else {
                    z5 = z3;
                }
                if (i6 != 0) {
                    z6 = false;
                } else {
                    z6 = z4;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(-97605456, i9, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton (ManagerLayout.kt:163)");
                }
                Modifier modifier17 = SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(modifier3, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(48), 0.0f, 2, (Object) null);
                Shape buttonShape7 = ManagerLayout.INSTANCE.getButtonShape();
                float fM2987constructorimpl7 = Dp.m2987constructorimpl(1);
                if (!z6) {
                    composerStartRestartGroup.startReplaceGroup(1627195363);
                    long j13 = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOutline-0d7_KjU();
                    if (z5) {
                        f = 1.0f;
                    } else {
                        f = 0.12f;
                    }
                    jM375copywmQWz5c$default = Color.m375copywmQWz5c$default(j13, f, 0.0f, 0.0f, 0.0f, 14, null);
                    composerStartRestartGroup.endReplaceGroup();
                } else {
                    composerStartRestartGroup.startReplaceGroup(1627195363);
                    long j14 = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOutline-0d7_KjU();
                    if (z5) {
                        f = 1.0f;
                    } else {
                        f = 0.12f;
                    }
                    jM375copywmQWz5c$default = Color.m375copywmQWz5c$default(j14, f, 0.0f, 0.0f, 0.0f, 14, null);
                    composerStartRestartGroup.endReplaceGroup();
                }
                BorderStroke borderStroke7 = BorderStrokeKt.BorderStroke-cXLIe8U(fM2987constructorimpl7, jM375copywmQWz5c$default);
                ButtonDefaults buttonDefaults7 = ButtonDefaults.INSTANCE;
                if (z6) {
                    composerStartRestartGroup.startReplaceGroup(1627200609);
                    j = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getError-0d7_KjU();
                } else {
                    composerStartRestartGroup.startReplaceGroup(1627201795);
                    j = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getPrimary-0d7_KjU();
                }
                composerStartRestartGroup.endReplaceGroup();
                Modifier modifier18 = modifier3;
                composer2 = composerStartRestartGroup;
                ButtonKt.OutlinedButton(function0, modifier17, z5, buttonShape7, buttonDefaults7.outlinedButtonColors-ro_MJ88(0L, j, 0L, 0L, composerStartRestartGroup, ButtonDefaults.$stable << 12, 13), (ButtonElevation) null, borderStroke7, PaddingKt.PaddingValues-YgX7TsA(Dp.m2987constructorimpl(16), Dp.m2987constructorimpl(12)), (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(1171303842, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerOutlinedButton.1
                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                        invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(final RowScope rowScope, Composer composer3, int i11) {
                        int i12;
                        Intrinsics.checkNotNullParameter(rowScope, "$this$OutlinedButton");
                        if ((i11 & 6) == 0) {
                            i12 = i11 | (composer3.changed(rowScope) ? 4 : 2);
                        } else {
                            i12 = i11;
                        }
                        if ((i12 & 19) == 18 && composer3.getSkipping()) {
                            composer3.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(1171303842, i12, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton.<anonymous> (ManagerLayout.kt:171)");
                        }
                        TextStyle labelLarge = MaterialTheme.INSTANCE.getTypography(composer3, MaterialTheme.$stable).getLabelLarge();
                        TextStyle textStyleM2489copyp1EtxEg = labelLarge.m2489copyp1EtxEg((16744447 & 1) != 0 ? labelLarge.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? labelLarge.spanStyle.getFontSize() : 0L, (16744447 & 4) != 0 ? labelLarge.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? labelLarge.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? labelLarge.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? labelLarge.spanStyle.getFontFamily() : null, (16744447 & 64) != 0 ? labelLarge.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? labelLarge.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? labelLarge.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? labelLarge.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? labelLarge.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? labelLarge.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? labelLarge.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? labelLarge.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? labelLarge.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? labelLarge.paragraphStyle.getTextAlign() : TextAlign.INSTANCE.m2873getCentere0LSkKk(), (16744447 & 65536) != 0 ? labelLarge.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? labelLarge.paragraphStyle.getLineHeight() : 0L, (16744447 & 262144) != 0 ? labelLarge.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? labelLarge.platformStyle : null, (16744447 & 1048576) != 0 ? labelLarge.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? labelLarge.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? labelLarge.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? labelLarge.paragraphStyle.getTextMotion() : null);
                        final Function3<? super RowScope, ? super Composer, ? super Integer, Unit> function4 = function3;
                        TextKt.ProvideTextStyle(textStyleM2489copyp1EtxEg, ComposableLambdaKt.rememberComposableLambda(-9404015, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerOutlinedButton.1.1
                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                invoke((Composer) obj, ((Number) obj2).intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(Composer composer4, int i13) {
                                if ((i13 & 3) == 2 && composer4.getSkipping()) {
                                    composer4.skipToGroupEnd();
                                    return;
                                }
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(-9404015, i13, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton.<anonymous>.<anonymous> (ManagerLayout.kt:171)");
                                }
                                function4.invoke(rowScope, composer4, 0);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            }
                        }, composer3, 54), composer3, 48);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composer2, 54), composer2, (i9 & 14) | 817892352 | (i9 & 896), 288);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                z7 = z5;
                z8 = z6;
                modifier4 = modifier18;
            }
            scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
            if (scopeUpdateScopeEndRestartGroup != null) {
                scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda2
                    public final Object invoke(Object obj, Object obj2) {
                        return ManagerLayoutKt.ManagerOutlinedButton$lambda$8(function0, modifier4, z7, z8, function3, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                    }
                });
            }
        }
        i3 |= 48;
        modifier2 = modifier;
        i4 = i2 & 4;
        if (i4 != 0) {
            if ((i & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                z3 = z;
                if (composerStartRestartGroup.changed(z3)) {
                    i5 = 256;
                } else {
                    i5 = 128;
                }
                i3 |= i5;
            }
            i6 = i2 & 8;
            if (i6 != 0) {
                if ((i & 3072) == 0) {
                    z4 = z2;
                    if (composerStartRestartGroup.changed(z4)) {
                        i7 = 2048;
                    } else {
                        i7 = 1024;
                    }
                    i3 |= i7;
                }
                if ((i2 & 16) != 0) {
                    i3 |= 24576;
                } else if ((i & 24576) == 0) {
                    if (composerStartRestartGroup.changedInstance(function3)) {
                        i8 = 16384;
                    } else {
                        i8 = 8192;
                    }
                    i3 |= i8;
                }
                i9 = i3;
                if ((i9 & 9363) == 9362) {
                    if (i10 != 0) {
                        modifier3 = (Modifier) Modifier.Companion;
                    } else {
                        modifier3 = modifier2;
                    }
                    if (i4 != 0) {
                        z5 = true;
                    } else {
                        z5 = z3;
                    }
                    if (i6 != 0) {
                        z6 = false;
                    } else {
                        z6 = z4;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(-97605456, i9, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton (ManagerLayout.kt:163)");
                    }
                    Modifier modifier19 = SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(modifier3, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(48), 0.0f, 2, (Object) null);
                    Shape buttonShape8 = ManagerLayout.INSTANCE.getButtonShape();
                    float fM2987constructorimpl8 = Dp.m2987constructorimpl(1);
                    if (!z6) {
                        composerStartRestartGroup.startReplaceGroup(1627195363);
                        long j15 = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOutline-0d7_KjU();
                        if (z5) {
                            f = 1.0f;
                        } else {
                            f = 0.12f;
                        }
                        jM375copywmQWz5c$default = Color.m375copywmQWz5c$default(j15, f, 0.0f, 0.0f, 0.0f, 14, null);
                        composerStartRestartGroup.endReplaceGroup();
                    } else {
                        composerStartRestartGroup.startReplaceGroup(1627195363);
                        long j16 = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOutline-0d7_KjU();
                        if (z5) {
                            f = 1.0f;
                        } else {
                            f = 0.12f;
                        }
                        jM375copywmQWz5c$default = Color.m375copywmQWz5c$default(j16, f, 0.0f, 0.0f, 0.0f, 14, null);
                        composerStartRestartGroup.endReplaceGroup();
                    }
                    BorderStroke borderStroke8 = BorderStrokeKt.BorderStroke-cXLIe8U(fM2987constructorimpl8, jM375copywmQWz5c$default);
                    ButtonDefaults buttonDefaults8 = ButtonDefaults.INSTANCE;
                    if (z6) {
                        composerStartRestartGroup.startReplaceGroup(1627200609);
                        j = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getError-0d7_KjU();
                    } else {
                        composerStartRestartGroup.startReplaceGroup(1627201795);
                        j = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getPrimary-0d7_KjU();
                    }
                    composerStartRestartGroup.endReplaceGroup();
                    Modifier modifier110 = modifier3;
                    composer2 = composerStartRestartGroup;
                    ButtonKt.OutlinedButton(function0, modifier19, z5, buttonShape8, buttonDefaults8.outlinedButtonColors-ro_MJ88(0L, j, 0L, 0L, composerStartRestartGroup, ButtonDefaults.$stable << 12, 13), (ButtonElevation) null, borderStroke8, PaddingKt.PaddingValues-YgX7TsA(Dp.m2987constructorimpl(16), Dp.m2987constructorimpl(12)), (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(1171303842, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerOutlinedButton.1
                        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                            invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(final RowScope rowScope, Composer composer3, int i11) {
                            int i12;
                            Intrinsics.checkNotNullParameter(rowScope, "$this$OutlinedButton");
                            if ((i11 & 6) == 0) {
                                i12 = i11 | (composer3.changed(rowScope) ? 4 : 2);
                            } else {
                                i12 = i11;
                            }
                            if ((i12 & 19) == 18 && composer3.getSkipping()) {
                                composer3.skipToGroupEnd();
                                return;
                            }
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(1171303842, i12, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton.<anonymous> (ManagerLayout.kt:171)");
                            }
                            TextStyle labelLarge = MaterialTheme.INSTANCE.getTypography(composer3, MaterialTheme.$stable).getLabelLarge();
                            TextStyle textStyleM2489copyp1EtxEg = labelLarge.m2489copyp1EtxEg((16744447 & 1) != 0 ? labelLarge.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? labelLarge.spanStyle.getFontSize() : 0L, (16744447 & 4) != 0 ? labelLarge.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? labelLarge.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? labelLarge.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? labelLarge.spanStyle.getFontFamily() : null, (16744447 & 64) != 0 ? labelLarge.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? labelLarge.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? labelLarge.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? labelLarge.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? labelLarge.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? labelLarge.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? labelLarge.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? labelLarge.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? labelLarge.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? labelLarge.paragraphStyle.getTextAlign() : TextAlign.INSTANCE.m2873getCentere0LSkKk(), (16744447 & 65536) != 0 ? labelLarge.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? labelLarge.paragraphStyle.getLineHeight() : 0L, (16744447 & 262144) != 0 ? labelLarge.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? labelLarge.platformStyle : null, (16744447 & 1048576) != 0 ? labelLarge.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? labelLarge.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? labelLarge.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? labelLarge.paragraphStyle.getTextMotion() : null);
                            final Function3<? super RowScope, ? super Composer, ? super Integer, Unit> function4 = function3;
                            TextKt.ProvideTextStyle(textStyleM2489copyp1EtxEg, ComposableLambdaKt.rememberComposableLambda(-9404015, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerOutlinedButton.1.1
                                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                    invoke((Composer) obj, ((Number) obj2).intValue());
                                    return Unit.INSTANCE;
                                }

                                public final void invoke(Composer composer4, int i13) {
                                    if ((i13 & 3) == 2 && composer4.getSkipping()) {
                                        composer4.skipToGroupEnd();
                                        return;
                                    }
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventStart(-9404015, i13, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton.<anonymous>.<anonymous> (ManagerLayout.kt:171)");
                                    }
                                    function4.invoke(rowScope, composer4, 0);
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventEnd();
                                    }
                                }
                            }, composer3, 54), composer3, 48);
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        }
                    }, composer2, 54), composer2, (i9 & 14) | 817892352 | (i9 & 896), 288);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    z7 = z5;
                    z8 = z6;
                    modifier4 = modifier110;
                } else {
                    if (i10 != 0) {
                        modifier3 = (Modifier) Modifier.Companion;
                    } else {
                        modifier3 = modifier2;
                    }
                    if (i4 != 0) {
                        z5 = true;
                    } else {
                        z5 = z3;
                    }
                    if (i6 != 0) {
                        z6 = false;
                    } else {
                        z6 = z4;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(-97605456, i9, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton (ManagerLayout.kt:163)");
                    }
                    Modifier modifier111 = SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(modifier3, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(48), 0.0f, 2, (Object) null);
                    Shape buttonShape9 = ManagerLayout.INSTANCE.getButtonShape();
                    float fM2987constructorimpl9 = Dp.m2987constructorimpl(1);
                    if (!z6) {
                        composerStartRestartGroup.startReplaceGroup(1627195363);
                        long j17 = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOutline-0d7_KjU();
                        if (z5) {
                            f = 1.0f;
                        } else {
                            f = 0.12f;
                        }
                        jM375copywmQWz5c$default = Color.m375copywmQWz5c$default(j17, f, 0.0f, 0.0f, 0.0f, 14, null);
                        composerStartRestartGroup.endReplaceGroup();
                    } else {
                        composerStartRestartGroup.startReplaceGroup(1627195363);
                        long j18 = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOutline-0d7_KjU();
                        if (z5) {
                            f = 1.0f;
                        } else {
                            f = 0.12f;
                        }
                        jM375copywmQWz5c$default = Color.m375copywmQWz5c$default(j18, f, 0.0f, 0.0f, 0.0f, 14, null);
                        composerStartRestartGroup.endReplaceGroup();
                    }
                    BorderStroke borderStroke9 = BorderStrokeKt.BorderStroke-cXLIe8U(fM2987constructorimpl9, jM375copywmQWz5c$default);
                    ButtonDefaults buttonDefaults9 = ButtonDefaults.INSTANCE;
                    if (z6) {
                        composerStartRestartGroup.startReplaceGroup(1627200609);
                        j = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getError-0d7_KjU();
                    } else {
                        composerStartRestartGroup.startReplaceGroup(1627201795);
                        j = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getPrimary-0d7_KjU();
                    }
                    composerStartRestartGroup.endReplaceGroup();
                    Modifier modifier112 = modifier3;
                    composer2 = composerStartRestartGroup;
                    ButtonKt.OutlinedButton(function0, modifier111, z5, buttonShape9, buttonDefaults9.outlinedButtonColors-ro_MJ88(0L, j, 0L, 0L, composerStartRestartGroup, ButtonDefaults.$stable << 12, 13), (ButtonElevation) null, borderStroke9, PaddingKt.PaddingValues-YgX7TsA(Dp.m2987constructorimpl(16), Dp.m2987constructorimpl(12)), (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(1171303842, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerOutlinedButton.1
                        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                            invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(final RowScope rowScope, Composer composer3, int i11) {
                            int i12;
                            Intrinsics.checkNotNullParameter(rowScope, "$this$OutlinedButton");
                            if ((i11 & 6) == 0) {
                                i12 = i11 | (composer3.changed(rowScope) ? 4 : 2);
                            } else {
                                i12 = i11;
                            }
                            if ((i12 & 19) == 18 && composer3.getSkipping()) {
                                composer3.skipToGroupEnd();
                                return;
                            }
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(1171303842, i12, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton.<anonymous> (ManagerLayout.kt:171)");
                            }
                            TextStyle labelLarge = MaterialTheme.INSTANCE.getTypography(composer3, MaterialTheme.$stable).getLabelLarge();
                            TextStyle textStyleM2489copyp1EtxEg = labelLarge.m2489copyp1EtxEg((16744447 & 1) != 0 ? labelLarge.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? labelLarge.spanStyle.getFontSize() : 0L, (16744447 & 4) != 0 ? labelLarge.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? labelLarge.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? labelLarge.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? labelLarge.spanStyle.getFontFamily() : null, (16744447 & 64) != 0 ? labelLarge.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? labelLarge.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? labelLarge.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? labelLarge.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? labelLarge.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? labelLarge.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? labelLarge.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? labelLarge.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? labelLarge.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? labelLarge.paragraphStyle.getTextAlign() : TextAlign.INSTANCE.m2873getCentere0LSkKk(), (16744447 & 65536) != 0 ? labelLarge.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? labelLarge.paragraphStyle.getLineHeight() : 0L, (16744447 & 262144) != 0 ? labelLarge.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? labelLarge.platformStyle : null, (16744447 & 1048576) != 0 ? labelLarge.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? labelLarge.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? labelLarge.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? labelLarge.paragraphStyle.getTextMotion() : null);
                            final Function3<? super RowScope, ? super Composer, ? super Integer, Unit> function4 = function3;
                            TextKt.ProvideTextStyle(textStyleM2489copyp1EtxEg, ComposableLambdaKt.rememberComposableLambda(-9404015, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerOutlinedButton.1.1
                                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                    invoke((Composer) obj, ((Number) obj2).intValue());
                                    return Unit.INSTANCE;
                                }

                                public final void invoke(Composer composer4, int i13) {
                                    if ((i13 & 3) == 2 && composer4.getSkipping()) {
                                        composer4.skipToGroupEnd();
                                        return;
                                    }
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventStart(-9404015, i13, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton.<anonymous>.<anonymous> (ManagerLayout.kt:171)");
                                    }
                                    function4.invoke(rowScope, composer4, 0);
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventEnd();
                                    }
                                }
                            }, composer3, 54), composer3, 48);
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        }
                    }, composer2, 54), composer2, (i9 & 14) | 817892352 | (i9 & 896), 288);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    z7 = z5;
                    z8 = z6;
                    modifier4 = modifier112;
                }
                scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda2
                        public final Object invoke(Object obj, Object obj2) {
                            return ManagerLayoutKt.ManagerOutlinedButton$lambda$8(function0, modifier4, z7, z8, function3, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                        }
                    });
                }
            }
            i3 |= 3072;
            z4 = z2;
            if ((i2 & 16) != 0) {
                i3 |= 24576;
            } else if ((i & 24576) == 0) {
                if (composerStartRestartGroup.changedInstance(function3)) {
                    i8 = 16384;
                } else {
                    i8 = 8192;
                }
                i3 |= i8;
            }
            i9 = i3;
            if ((i9 & 9363) == 9362) {
                if (i10 != 0) {
                    modifier3 = (Modifier) Modifier.Companion;
                } else {
                    modifier3 = modifier2;
                }
                if (i4 != 0) {
                    z5 = true;
                } else {
                    z5 = z3;
                }
                if (i6 != 0) {
                    z6 = false;
                } else {
                    z6 = z4;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(-97605456, i9, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton (ManagerLayout.kt:163)");
                }
                Modifier modifier113 = SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(modifier3, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(48), 0.0f, 2, (Object) null);
                Shape buttonShape10 = ManagerLayout.INSTANCE.getButtonShape();
                float fM2987constructorimpl10 = Dp.m2987constructorimpl(1);
                if (!z6) {
                    composerStartRestartGroup.startReplaceGroup(1627195363);
                    long j19 = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOutline-0d7_KjU();
                    if (z5) {
                        f = 1.0f;
                    } else {
                        f = 0.12f;
                    }
                    jM375copywmQWz5c$default = Color.m375copywmQWz5c$default(j19, f, 0.0f, 0.0f, 0.0f, 14, null);
                    composerStartRestartGroup.endReplaceGroup();
                } else {
                    composerStartRestartGroup.startReplaceGroup(1627195363);
                    long j110 = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOutline-0d7_KjU();
                    if (z5) {
                        f = 1.0f;
                    } else {
                        f = 0.12f;
                    }
                    jM375copywmQWz5c$default = Color.m375copywmQWz5c$default(j110, f, 0.0f, 0.0f, 0.0f, 14, null);
                    composerStartRestartGroup.endReplaceGroup();
                }
                BorderStroke borderStroke10 = BorderStrokeKt.BorderStroke-cXLIe8U(fM2987constructorimpl10, jM375copywmQWz5c$default);
                ButtonDefaults buttonDefaults10 = ButtonDefaults.INSTANCE;
                if (z6) {
                    composerStartRestartGroup.startReplaceGroup(1627200609);
                    j = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getError-0d7_KjU();
                } else {
                    composerStartRestartGroup.startReplaceGroup(1627201795);
                    j = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getPrimary-0d7_KjU();
                }
                composerStartRestartGroup.endReplaceGroup();
                Modifier modifier114 = modifier3;
                composer2 = composerStartRestartGroup;
                ButtonKt.OutlinedButton(function0, modifier113, z5, buttonShape10, buttonDefaults10.outlinedButtonColors-ro_MJ88(0L, j, 0L, 0L, composerStartRestartGroup, ButtonDefaults.$stable << 12, 13), (ButtonElevation) null, borderStroke10, PaddingKt.PaddingValues-YgX7TsA(Dp.m2987constructorimpl(16), Dp.m2987constructorimpl(12)), (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(1171303842, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerOutlinedButton.1
                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                        invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(final RowScope rowScope, Composer composer3, int i11) {
                        int i12;
                        Intrinsics.checkNotNullParameter(rowScope, "$this$OutlinedButton");
                        if ((i11 & 6) == 0) {
                            i12 = i11 | (composer3.changed(rowScope) ? 4 : 2);
                        } else {
                            i12 = i11;
                        }
                        if ((i12 & 19) == 18 && composer3.getSkipping()) {
                            composer3.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(1171303842, i12, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton.<anonymous> (ManagerLayout.kt:171)");
                        }
                        TextStyle labelLarge = MaterialTheme.INSTANCE.getTypography(composer3, MaterialTheme.$stable).getLabelLarge();
                        TextStyle textStyleM2489copyp1EtxEg = labelLarge.m2489copyp1EtxEg((16744447 & 1) != 0 ? labelLarge.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? labelLarge.spanStyle.getFontSize() : 0L, (16744447 & 4) != 0 ? labelLarge.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? labelLarge.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? labelLarge.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? labelLarge.spanStyle.getFontFamily() : null, (16744447 & 64) != 0 ? labelLarge.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? labelLarge.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? labelLarge.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? labelLarge.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? labelLarge.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? labelLarge.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? labelLarge.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? labelLarge.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? labelLarge.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? labelLarge.paragraphStyle.getTextAlign() : TextAlign.INSTANCE.m2873getCentere0LSkKk(), (16744447 & 65536) != 0 ? labelLarge.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? labelLarge.paragraphStyle.getLineHeight() : 0L, (16744447 & 262144) != 0 ? labelLarge.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? labelLarge.platformStyle : null, (16744447 & 1048576) != 0 ? labelLarge.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? labelLarge.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? labelLarge.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? labelLarge.paragraphStyle.getTextMotion() : null);
                        final Function3<? super RowScope, ? super Composer, ? super Integer, Unit> function4 = function3;
                        TextKt.ProvideTextStyle(textStyleM2489copyp1EtxEg, ComposableLambdaKt.rememberComposableLambda(-9404015, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerOutlinedButton.1.1
                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                invoke((Composer) obj, ((Number) obj2).intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(Composer composer4, int i13) {
                                if ((i13 & 3) == 2 && composer4.getSkipping()) {
                                    composer4.skipToGroupEnd();
                                    return;
                                }
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(-9404015, i13, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton.<anonymous>.<anonymous> (ManagerLayout.kt:171)");
                                }
                                function4.invoke(rowScope, composer4, 0);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            }
                        }, composer3, 54), composer3, 48);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composer2, 54), composer2, (i9 & 14) | 817892352 | (i9 & 896), 288);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                z7 = z5;
                z8 = z6;
                modifier4 = modifier114;
            } else {
                if (i10 != 0) {
                    modifier3 = (Modifier) Modifier.Companion;
                } else {
                    modifier3 = modifier2;
                }
                if (i4 != 0) {
                    z5 = true;
                } else {
                    z5 = z3;
                }
                if (i6 != 0) {
                    z6 = false;
                } else {
                    z6 = z4;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(-97605456, i9, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton (ManagerLayout.kt:163)");
                }
                Modifier modifier115 = SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(modifier3, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(48), 0.0f, 2, (Object) null);
                Shape buttonShape11 = ManagerLayout.INSTANCE.getButtonShape();
                float fM2987constructorimpl11 = Dp.m2987constructorimpl(1);
                if (!z6) {
                    composerStartRestartGroup.startReplaceGroup(1627195363);
                    long j111 = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOutline-0d7_KjU();
                    if (z5) {
                        f = 1.0f;
                    } else {
                        f = 0.12f;
                    }
                    jM375copywmQWz5c$default = Color.m375copywmQWz5c$default(j111, f, 0.0f, 0.0f, 0.0f, 14, null);
                    composerStartRestartGroup.endReplaceGroup();
                } else {
                    composerStartRestartGroup.startReplaceGroup(1627195363);
                    long j112 = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOutline-0d7_KjU();
                    if (z5) {
                        f = 1.0f;
                    } else {
                        f = 0.12f;
                    }
                    jM375copywmQWz5c$default = Color.m375copywmQWz5c$default(j112, f, 0.0f, 0.0f, 0.0f, 14, null);
                    composerStartRestartGroup.endReplaceGroup();
                }
                BorderStroke borderStroke11 = BorderStrokeKt.BorderStroke-cXLIe8U(fM2987constructorimpl11, jM375copywmQWz5c$default);
                ButtonDefaults buttonDefaults11 = ButtonDefaults.INSTANCE;
                if (z6) {
                    composerStartRestartGroup.startReplaceGroup(1627200609);
                    j = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getError-0d7_KjU();
                } else {
                    composerStartRestartGroup.startReplaceGroup(1627201795);
                    j = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getPrimary-0d7_KjU();
                }
                composerStartRestartGroup.endReplaceGroup();
                Modifier modifier116 = modifier3;
                composer2 = composerStartRestartGroup;
                ButtonKt.OutlinedButton(function0, modifier115, z5, buttonShape11, buttonDefaults11.outlinedButtonColors-ro_MJ88(0L, j, 0L, 0L, composerStartRestartGroup, ButtonDefaults.$stable << 12, 13), (ButtonElevation) null, borderStroke11, PaddingKt.PaddingValues-YgX7TsA(Dp.m2987constructorimpl(16), Dp.m2987constructorimpl(12)), (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(1171303842, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerOutlinedButton.1
                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                        invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(final RowScope rowScope, Composer composer3, int i11) {
                        int i12;
                        Intrinsics.checkNotNullParameter(rowScope, "$this$OutlinedButton");
                        if ((i11 & 6) == 0) {
                            i12 = i11 | (composer3.changed(rowScope) ? 4 : 2);
                        } else {
                            i12 = i11;
                        }
                        if ((i12 & 19) == 18 && composer3.getSkipping()) {
                            composer3.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(1171303842, i12, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton.<anonymous> (ManagerLayout.kt:171)");
                        }
                        TextStyle labelLarge = MaterialTheme.INSTANCE.getTypography(composer3, MaterialTheme.$stable).getLabelLarge();
                        TextStyle textStyleM2489copyp1EtxEg = labelLarge.m2489copyp1EtxEg((16744447 & 1) != 0 ? labelLarge.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? labelLarge.spanStyle.getFontSize() : 0L, (16744447 & 4) != 0 ? labelLarge.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? labelLarge.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? labelLarge.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? labelLarge.spanStyle.getFontFamily() : null, (16744447 & 64) != 0 ? labelLarge.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? labelLarge.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? labelLarge.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? labelLarge.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? labelLarge.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? labelLarge.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? labelLarge.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? labelLarge.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? labelLarge.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? labelLarge.paragraphStyle.getTextAlign() : TextAlign.INSTANCE.m2873getCentere0LSkKk(), (16744447 & 65536) != 0 ? labelLarge.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? labelLarge.paragraphStyle.getLineHeight() : 0L, (16744447 & 262144) != 0 ? labelLarge.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? labelLarge.platformStyle : null, (16744447 & 1048576) != 0 ? labelLarge.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? labelLarge.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? labelLarge.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? labelLarge.paragraphStyle.getTextMotion() : null);
                        final Function3<? super RowScope, ? super Composer, ? super Integer, Unit> function4 = function3;
                        TextKt.ProvideTextStyle(textStyleM2489copyp1EtxEg, ComposableLambdaKt.rememberComposableLambda(-9404015, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerOutlinedButton.1.1
                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                invoke((Composer) obj, ((Number) obj2).intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(Composer composer4, int i13) {
                                if ((i13 & 3) == 2 && composer4.getSkipping()) {
                                    composer4.skipToGroupEnd();
                                    return;
                                }
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(-9404015, i13, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton.<anonymous>.<anonymous> (ManagerLayout.kt:171)");
                                }
                                function4.invoke(rowScope, composer4, 0);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            }
                        }, composer3, 54), composer3, 48);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composer2, 54), composer2, (i9 & 14) | 817892352 | (i9 & 896), 288);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                z7 = z5;
                z8 = z6;
                modifier4 = modifier116;
            }
            scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
            if (scopeUpdateScopeEndRestartGroup != null) {
                scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda2
                    public final Object invoke(Object obj, Object obj2) {
                        return ManagerLayoutKt.ManagerOutlinedButton$lambda$8(function0, modifier4, z7, z8, function3, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                    }
                });
            }
        }
        i3 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
        z3 = z;
        i6 = i2 & 8;
        if (i6 != 0) {
            if ((i & 3072) == 0) {
                z4 = z2;
                if (composerStartRestartGroup.changed(z4)) {
                    i7 = 2048;
                } else {
                    i7 = 1024;
                }
                i3 |= i7;
            }
            if ((i2 & 16) != 0) {
                i3 |= 24576;
            } else if ((i & 24576) == 0) {
                if (composerStartRestartGroup.changedInstance(function3)) {
                    i8 = 16384;
                } else {
                    i8 = 8192;
                }
                i3 |= i8;
            }
            i9 = i3;
            if ((i9 & 9363) == 9362) {
                if (i10 != 0) {
                    modifier3 = (Modifier) Modifier.Companion;
                } else {
                    modifier3 = modifier2;
                }
                if (i4 != 0) {
                    z5 = true;
                } else {
                    z5 = z3;
                }
                if (i6 != 0) {
                    z6 = false;
                } else {
                    z6 = z4;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(-97605456, i9, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton (ManagerLayout.kt:163)");
                }
                Modifier modifier117 = SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(modifier3, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(48), 0.0f, 2, (Object) null);
                Shape buttonShape12 = ManagerLayout.INSTANCE.getButtonShape();
                float fM2987constructorimpl12 = Dp.m2987constructorimpl(1);
                if (!z6) {
                    composerStartRestartGroup.startReplaceGroup(1627195363);
                    long j113 = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOutline-0d7_KjU();
                    if (z5) {
                        f = 1.0f;
                    } else {
                        f = 0.12f;
                    }
                    jM375copywmQWz5c$default = Color.m375copywmQWz5c$default(j113, f, 0.0f, 0.0f, 0.0f, 14, null);
                    composerStartRestartGroup.endReplaceGroup();
                } else {
                    composerStartRestartGroup.startReplaceGroup(1627195363);
                    long j114 = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOutline-0d7_KjU();
                    if (z5) {
                        f = 1.0f;
                    } else {
                        f = 0.12f;
                    }
                    jM375copywmQWz5c$default = Color.m375copywmQWz5c$default(j114, f, 0.0f, 0.0f, 0.0f, 14, null);
                    composerStartRestartGroup.endReplaceGroup();
                }
                BorderStroke borderStroke12 = BorderStrokeKt.BorderStroke-cXLIe8U(fM2987constructorimpl12, jM375copywmQWz5c$default);
                ButtonDefaults buttonDefaults12 = ButtonDefaults.INSTANCE;
                if (z6) {
                    composerStartRestartGroup.startReplaceGroup(1627200609);
                    j = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getError-0d7_KjU();
                } else {
                    composerStartRestartGroup.startReplaceGroup(1627201795);
                    j = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getPrimary-0d7_KjU();
                }
                composerStartRestartGroup.endReplaceGroup();
                Modifier modifier118 = modifier3;
                composer2 = composerStartRestartGroup;
                ButtonKt.OutlinedButton(function0, modifier117, z5, buttonShape12, buttonDefaults12.outlinedButtonColors-ro_MJ88(0L, j, 0L, 0L, composerStartRestartGroup, ButtonDefaults.$stable << 12, 13), (ButtonElevation) null, borderStroke12, PaddingKt.PaddingValues-YgX7TsA(Dp.m2987constructorimpl(16), Dp.m2987constructorimpl(12)), (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(1171303842, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerOutlinedButton.1
                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                        invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(final RowScope rowScope, Composer composer3, int i11) {
                        int i12;
                        Intrinsics.checkNotNullParameter(rowScope, "$this$OutlinedButton");
                        if ((i11 & 6) == 0) {
                            i12 = i11 | (composer3.changed(rowScope) ? 4 : 2);
                        } else {
                            i12 = i11;
                        }
                        if ((i12 & 19) == 18 && composer3.getSkipping()) {
                            composer3.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(1171303842, i12, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton.<anonymous> (ManagerLayout.kt:171)");
                        }
                        TextStyle labelLarge = MaterialTheme.INSTANCE.getTypography(composer3, MaterialTheme.$stable).getLabelLarge();
                        TextStyle textStyleM2489copyp1EtxEg = labelLarge.m2489copyp1EtxEg((16744447 & 1) != 0 ? labelLarge.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? labelLarge.spanStyle.getFontSize() : 0L, (16744447 & 4) != 0 ? labelLarge.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? labelLarge.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? labelLarge.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? labelLarge.spanStyle.getFontFamily() : null, (16744447 & 64) != 0 ? labelLarge.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? labelLarge.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? labelLarge.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? labelLarge.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? labelLarge.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? labelLarge.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? labelLarge.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? labelLarge.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? labelLarge.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? labelLarge.paragraphStyle.getTextAlign() : TextAlign.INSTANCE.m2873getCentere0LSkKk(), (16744447 & 65536) != 0 ? labelLarge.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? labelLarge.paragraphStyle.getLineHeight() : 0L, (16744447 & 262144) != 0 ? labelLarge.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? labelLarge.platformStyle : null, (16744447 & 1048576) != 0 ? labelLarge.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? labelLarge.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? labelLarge.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? labelLarge.paragraphStyle.getTextMotion() : null);
                        final Function3<? super RowScope, ? super Composer, ? super Integer, Unit> function4 = function3;
                        TextKt.ProvideTextStyle(textStyleM2489copyp1EtxEg, ComposableLambdaKt.rememberComposableLambda(-9404015, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerOutlinedButton.1.1
                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                invoke((Composer) obj, ((Number) obj2).intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(Composer composer4, int i13) {
                                if ((i13 & 3) == 2 && composer4.getSkipping()) {
                                    composer4.skipToGroupEnd();
                                    return;
                                }
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(-9404015, i13, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton.<anonymous>.<anonymous> (ManagerLayout.kt:171)");
                                }
                                function4.invoke(rowScope, composer4, 0);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            }
                        }, composer3, 54), composer3, 48);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composer2, 54), composer2, (i9 & 14) | 817892352 | (i9 & 896), 288);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                z7 = z5;
                z8 = z6;
                modifier4 = modifier118;
            } else {
                if (i10 != 0) {
                    modifier3 = (Modifier) Modifier.Companion;
                } else {
                    modifier3 = modifier2;
                }
                if (i4 != 0) {
                    z5 = true;
                } else {
                    z5 = z3;
                }
                if (i6 != 0) {
                    z6 = false;
                } else {
                    z6 = z4;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(-97605456, i9, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton (ManagerLayout.kt:163)");
                }
                Modifier modifier119 = SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(modifier3, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(48), 0.0f, 2, (Object) null);
                Shape buttonShape13 = ManagerLayout.INSTANCE.getButtonShape();
                float fM2987constructorimpl13 = Dp.m2987constructorimpl(1);
                if (!z6) {
                    composerStartRestartGroup.startReplaceGroup(1627195363);
                    long j115 = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOutline-0d7_KjU();
                    if (z5) {
                        f = 1.0f;
                    } else {
                        f = 0.12f;
                    }
                    jM375copywmQWz5c$default = Color.m375copywmQWz5c$default(j115, f, 0.0f, 0.0f, 0.0f, 14, null);
                    composerStartRestartGroup.endReplaceGroup();
                } else {
                    composerStartRestartGroup.startReplaceGroup(1627195363);
                    long j116 = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOutline-0d7_KjU();
                    if (z5) {
                        f = 1.0f;
                    } else {
                        f = 0.12f;
                    }
                    jM375copywmQWz5c$default = Color.m375copywmQWz5c$default(j116, f, 0.0f, 0.0f, 0.0f, 14, null);
                    composerStartRestartGroup.endReplaceGroup();
                }
                BorderStroke borderStroke13 = BorderStrokeKt.BorderStroke-cXLIe8U(fM2987constructorimpl13, jM375copywmQWz5c$default);
                ButtonDefaults buttonDefaults13 = ButtonDefaults.INSTANCE;
                if (z6) {
                    composerStartRestartGroup.startReplaceGroup(1627200609);
                    j = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getError-0d7_KjU();
                } else {
                    composerStartRestartGroup.startReplaceGroup(1627201795);
                    j = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getPrimary-0d7_KjU();
                }
                composerStartRestartGroup.endReplaceGroup();
                Modifier modifier1110 = modifier3;
                composer2 = composerStartRestartGroup;
                ButtonKt.OutlinedButton(function0, modifier119, z5, buttonShape13, buttonDefaults13.outlinedButtonColors-ro_MJ88(0L, j, 0L, 0L, composerStartRestartGroup, ButtonDefaults.$stable << 12, 13), (ButtonElevation) null, borderStroke13, PaddingKt.PaddingValues-YgX7TsA(Dp.m2987constructorimpl(16), Dp.m2987constructorimpl(12)), (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(1171303842, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerOutlinedButton.1
                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                        invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(final RowScope rowScope, Composer composer3, int i11) {
                        int i12;
                        Intrinsics.checkNotNullParameter(rowScope, "$this$OutlinedButton");
                        if ((i11 & 6) == 0) {
                            i12 = i11 | (composer3.changed(rowScope) ? 4 : 2);
                        } else {
                            i12 = i11;
                        }
                        if ((i12 & 19) == 18 && composer3.getSkipping()) {
                            composer3.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(1171303842, i12, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton.<anonymous> (ManagerLayout.kt:171)");
                        }
                        TextStyle labelLarge = MaterialTheme.INSTANCE.getTypography(composer3, MaterialTheme.$stable).getLabelLarge();
                        TextStyle textStyleM2489copyp1EtxEg = labelLarge.m2489copyp1EtxEg((16744447 & 1) != 0 ? labelLarge.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? labelLarge.spanStyle.getFontSize() : 0L, (16744447 & 4) != 0 ? labelLarge.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? labelLarge.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? labelLarge.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? labelLarge.spanStyle.getFontFamily() : null, (16744447 & 64) != 0 ? labelLarge.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? labelLarge.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? labelLarge.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? labelLarge.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? labelLarge.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? labelLarge.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? labelLarge.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? labelLarge.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? labelLarge.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? labelLarge.paragraphStyle.getTextAlign() : TextAlign.INSTANCE.m2873getCentere0LSkKk(), (16744447 & 65536) != 0 ? labelLarge.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? labelLarge.paragraphStyle.getLineHeight() : 0L, (16744447 & 262144) != 0 ? labelLarge.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? labelLarge.platformStyle : null, (16744447 & 1048576) != 0 ? labelLarge.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? labelLarge.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? labelLarge.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? labelLarge.paragraphStyle.getTextMotion() : null);
                        final Function3<? super RowScope, ? super Composer, ? super Integer, Unit> function4 = function3;
                        TextKt.ProvideTextStyle(textStyleM2489copyp1EtxEg, ComposableLambdaKt.rememberComposableLambda(-9404015, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerOutlinedButton.1.1
                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                invoke((Composer) obj, ((Number) obj2).intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(Composer composer4, int i13) {
                                if ((i13 & 3) == 2 && composer4.getSkipping()) {
                                    composer4.skipToGroupEnd();
                                    return;
                                }
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(-9404015, i13, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton.<anonymous>.<anonymous> (ManagerLayout.kt:171)");
                                }
                                function4.invoke(rowScope, composer4, 0);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            }
                        }, composer3, 54), composer3, 48);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composer2, 54), composer2, (i9 & 14) | 817892352 | (i9 & 896), 288);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                z7 = z5;
                z8 = z6;
                modifier4 = modifier1110;
            }
            scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
            if (scopeUpdateScopeEndRestartGroup != null) {
                scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda2
                    public final Object invoke(Object obj, Object obj2) {
                        return ManagerLayoutKt.ManagerOutlinedButton$lambda$8(function0, modifier4, z7, z8, function3, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                    }
                });
            }
        }
        i3 |= 3072;
        z4 = z2;
        if ((i2 & 16) != 0) {
            i3 |= 24576;
        } else if ((i & 24576) == 0) {
            if (composerStartRestartGroup.changedInstance(function3)) {
                i8 = 16384;
            } else {
                i8 = 8192;
            }
            i3 |= i8;
        }
        i9 = i3;
        if ((i9 & 9363) == 9362) {
            if (i10 != 0) {
                modifier3 = (Modifier) Modifier.Companion;
            } else {
                modifier3 = modifier2;
            }
            if (i4 != 0) {
                z5 = true;
            } else {
                z5 = z3;
            }
            if (i6 != 0) {
                z6 = false;
            } else {
                z6 = z4;
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-97605456, i9, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton (ManagerLayout.kt:163)");
            }
            Modifier modifier1111 = SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(modifier3, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(48), 0.0f, 2, (Object) null);
            Shape buttonShape14 = ManagerLayout.INSTANCE.getButtonShape();
            float fM2987constructorimpl14 = Dp.m2987constructorimpl(1);
            if (!z6) {
                composerStartRestartGroup.startReplaceGroup(1627195363);
                long j117 = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOutline-0d7_KjU();
                if (z5) {
                    f = 1.0f;
                } else {
                    f = 0.12f;
                }
                jM375copywmQWz5c$default = Color.m375copywmQWz5c$default(j117, f, 0.0f, 0.0f, 0.0f, 14, null);
                composerStartRestartGroup.endReplaceGroup();
            } else {
                composerStartRestartGroup.startReplaceGroup(1627195363);
                long j118 = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOutline-0d7_KjU();
                if (z5) {
                    f = 1.0f;
                } else {
                    f = 0.12f;
                }
                jM375copywmQWz5c$default = Color.m375copywmQWz5c$default(j118, f, 0.0f, 0.0f, 0.0f, 14, null);
                composerStartRestartGroup.endReplaceGroup();
            }
            BorderStroke borderStroke14 = BorderStrokeKt.BorderStroke-cXLIe8U(fM2987constructorimpl14, jM375copywmQWz5c$default);
            ButtonDefaults buttonDefaults14 = ButtonDefaults.INSTANCE;
            if (z6) {
                composerStartRestartGroup.startReplaceGroup(1627200609);
                j = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getError-0d7_KjU();
            } else {
                composerStartRestartGroup.startReplaceGroup(1627201795);
                j = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getPrimary-0d7_KjU();
            }
            composerStartRestartGroup.endReplaceGroup();
            Modifier modifier1112 = modifier3;
            composer2 = composerStartRestartGroup;
            ButtonKt.OutlinedButton(function0, modifier1111, z5, buttonShape14, buttonDefaults14.outlinedButtonColors-ro_MJ88(0L, j, 0L, 0L, composerStartRestartGroup, ButtonDefaults.$stable << 12, 13), (ButtonElevation) null, borderStroke14, PaddingKt.PaddingValues-YgX7TsA(Dp.m2987constructorimpl(16), Dp.m2987constructorimpl(12)), (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(1171303842, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerOutlinedButton.1
                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                    invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(final RowScope rowScope, Composer composer3, int i11) {
                    int i12;
                    Intrinsics.checkNotNullParameter(rowScope, "$this$OutlinedButton");
                    if ((i11 & 6) == 0) {
                        i12 = i11 | (composer3.changed(rowScope) ? 4 : 2);
                    } else {
                        i12 = i11;
                    }
                    if ((i12 & 19) == 18 && composer3.getSkipping()) {
                        composer3.skipToGroupEnd();
                        return;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(1171303842, i12, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton.<anonymous> (ManagerLayout.kt:171)");
                    }
                    TextStyle labelLarge = MaterialTheme.INSTANCE.getTypography(composer3, MaterialTheme.$stable).getLabelLarge();
                    TextStyle textStyleM2489copyp1EtxEg = labelLarge.m2489copyp1EtxEg((16744447 & 1) != 0 ? labelLarge.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? labelLarge.spanStyle.getFontSize() : 0L, (16744447 & 4) != 0 ? labelLarge.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? labelLarge.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? labelLarge.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? labelLarge.spanStyle.getFontFamily() : null, (16744447 & 64) != 0 ? labelLarge.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? labelLarge.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? labelLarge.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? labelLarge.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? labelLarge.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? labelLarge.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? labelLarge.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? labelLarge.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? labelLarge.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? labelLarge.paragraphStyle.getTextAlign() : TextAlign.INSTANCE.m2873getCentere0LSkKk(), (16744447 & 65536) != 0 ? labelLarge.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? labelLarge.paragraphStyle.getLineHeight() : 0L, (16744447 & 262144) != 0 ? labelLarge.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? labelLarge.platformStyle : null, (16744447 & 1048576) != 0 ? labelLarge.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? labelLarge.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? labelLarge.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? labelLarge.paragraphStyle.getTextMotion() : null);
                    final Function3<? super RowScope, ? super Composer, ? super Integer, Unit> function4 = function3;
                    TextKt.ProvideTextStyle(textStyleM2489copyp1EtxEg, ComposableLambdaKt.rememberComposableLambda(-9404015, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerOutlinedButton.1.1
                        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                            invoke((Composer) obj, ((Number) obj2).intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(Composer composer4, int i13) {
                            if ((i13 & 3) == 2 && composer4.getSkipping()) {
                                composer4.skipToGroupEnd();
                                return;
                            }
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(-9404015, i13, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton.<anonymous>.<anonymous> (ManagerLayout.kt:171)");
                            }
                            function4.invoke(rowScope, composer4, 0);
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        }
                    }, composer3, 54), composer3, 48);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                }
            }, composer2, 54), composer2, (i9 & 14) | 817892352 | (i9 & 896), 288);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
            z7 = z5;
            z8 = z6;
            modifier4 = modifier1112;
        } else {
            if (i10 != 0) {
                modifier3 = (Modifier) Modifier.Companion;
            } else {
                modifier3 = modifier2;
            }
            if (i4 != 0) {
                z5 = true;
            } else {
                z5 = z3;
            }
            if (i6 != 0) {
                z6 = false;
            } else {
                z6 = z4;
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-97605456, i9, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton (ManagerLayout.kt:163)");
            }
            Modifier modifier1113 = SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(modifier3, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(48), 0.0f, 2, (Object) null);
            Shape buttonShape15 = ManagerLayout.INSTANCE.getButtonShape();
            float fM2987constructorimpl15 = Dp.m2987constructorimpl(1);
            if (!z6) {
                composerStartRestartGroup.startReplaceGroup(1627195363);
                long j119 = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOutline-0d7_KjU();
                if (z5) {
                    f = 1.0f;
                } else {
                    f = 0.12f;
                }
                jM375copywmQWz5c$default = Color.m375copywmQWz5c$default(j119, f, 0.0f, 0.0f, 0.0f, 14, null);
                composerStartRestartGroup.endReplaceGroup();
            } else {
                composerStartRestartGroup.startReplaceGroup(1627195363);
                long j1110 = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOutline-0d7_KjU();
                if (z5) {
                    f = 1.0f;
                } else {
                    f = 0.12f;
                }
                jM375copywmQWz5c$default = Color.m375copywmQWz5c$default(j1110, f, 0.0f, 0.0f, 0.0f, 14, null);
                composerStartRestartGroup.endReplaceGroup();
            }
            BorderStroke borderStroke15 = BorderStrokeKt.BorderStroke-cXLIe8U(fM2987constructorimpl15, jM375copywmQWz5c$default);
            ButtonDefaults buttonDefaults15 = ButtonDefaults.INSTANCE;
            if (z6) {
                composerStartRestartGroup.startReplaceGroup(1627200609);
                j = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getError-0d7_KjU();
            } else {
                composerStartRestartGroup.startReplaceGroup(1627201795);
                j = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getPrimary-0d7_KjU();
            }
            composerStartRestartGroup.endReplaceGroup();
            Modifier modifier1114 = modifier3;
            composer2 = composerStartRestartGroup;
            ButtonKt.OutlinedButton(function0, modifier1113, z5, buttonShape15, buttonDefaults15.outlinedButtonColors-ro_MJ88(0L, j, 0L, 0L, composerStartRestartGroup, ButtonDefaults.$stable << 12, 13), (ButtonElevation) null, borderStroke15, PaddingKt.PaddingValues-YgX7TsA(Dp.m2987constructorimpl(16), Dp.m2987constructorimpl(12)), (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(1171303842, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerOutlinedButton.1
                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                    invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(final RowScope rowScope, Composer composer3, int i11) {
                    int i12;
                    Intrinsics.checkNotNullParameter(rowScope, "$this$OutlinedButton");
                    if ((i11 & 6) == 0) {
                        i12 = i11 | (composer3.changed(rowScope) ? 4 : 2);
                    } else {
                        i12 = i11;
                    }
                    if ((i12 & 19) == 18 && composer3.getSkipping()) {
                        composer3.skipToGroupEnd();
                        return;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(1171303842, i12, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton.<anonymous> (ManagerLayout.kt:171)");
                    }
                    TextStyle labelLarge = MaterialTheme.INSTANCE.getTypography(composer3, MaterialTheme.$stable).getLabelLarge();
                    TextStyle textStyleM2489copyp1EtxEg = labelLarge.m2489copyp1EtxEg((16744447 & 1) != 0 ? labelLarge.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? labelLarge.spanStyle.getFontSize() : 0L, (16744447 & 4) != 0 ? labelLarge.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? labelLarge.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? labelLarge.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? labelLarge.spanStyle.getFontFamily() : null, (16744447 & 64) != 0 ? labelLarge.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? labelLarge.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? labelLarge.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? labelLarge.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? labelLarge.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? labelLarge.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? labelLarge.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? labelLarge.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? labelLarge.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? labelLarge.paragraphStyle.getTextAlign() : TextAlign.INSTANCE.m2873getCentere0LSkKk(), (16744447 & 65536) != 0 ? labelLarge.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? labelLarge.paragraphStyle.getLineHeight() : 0L, (16744447 & 262144) != 0 ? labelLarge.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? labelLarge.platformStyle : null, (16744447 & 1048576) != 0 ? labelLarge.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? labelLarge.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? labelLarge.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? labelLarge.paragraphStyle.getTextMotion() : null);
                    final Function3<? super RowScope, ? super Composer, ? super Integer, Unit> function4 = function3;
                    TextKt.ProvideTextStyle(textStyleM2489copyp1EtxEg, ComposableLambdaKt.rememberComposableLambda(-9404015, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerOutlinedButton.1.1
                        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                            invoke((Composer) obj, ((Number) obj2).intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(Composer composer4, int i13) {
                            if ((i13 & 3) == 2 && composer4.getSkipping()) {
                                composer4.skipToGroupEnd();
                                return;
                            }
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(-9404015, i13, -1, "com.yefeng.majmax.hookprobe.manager.ManagerOutlinedButton.<anonymous>.<anonymous> (ManagerLayout.kt:171)");
                            }
                            function4.invoke(rowScope, composer4, 0);
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        }
                    }, composer3, 54), composer3, 48);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                }
            }, composer2, 54), composer2, (i9 & 14) | 817892352 | (i9 & 896), 288);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
            z7 = z5;
            z8 = z6;
            modifier4 = modifier1114;
        }
        scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda2
                public final Object invoke(Object obj, Object obj2) {
                    return ManagerLayoutKt.ManagerOutlinedButton$lambda$8(function0, modifier4, z7, z8, function3, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    /* JADX WARN: Code duplicated, block: B:26:0x0052  */
    /* JADX WARN: Code duplicated, block: B:27:0x0055  */
    /* JADX WARN: Code duplicated, block: B:29:0x0059  */
    /* JADX WARN: Code duplicated, block: B:31:0x0061  */
    /* JADX WARN: Code duplicated, block: B:32:0x0064  */
    /* JADX WARN: Code duplicated, block: B:37:0x006e  */
    /* JADX WARN: Code duplicated, block: B:38:0x0071  */
    /* JADX WARN: Code duplicated, block: B:40:0x0075  */
    /* JADX WARN: Code duplicated, block: B:42:0x007b  */
    /* JADX WARN: Code duplicated, block: B:43:0x007e  */
    /* JADX WARN: Code duplicated, block: B:47:0x0087  */
    /* JADX WARN: Code duplicated, block: B:51:0x0097 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:52:0x0099  */
    /* JADX WARN: Code duplicated, block: B:53:0x009f  */
    /* JADX WARN: Code duplicated, block: B:56:0x00a3  */
    /* JADX WARN: Code duplicated, block: B:57:0x00a6  */
    /* JADX WARN: Code duplicated, block: B:60:0x00ae  */
    /* JADX WARN: Code duplicated, block: B:63:0x011a  */
    /* JADX WARN: Code duplicated, block: B:67:0x0127  */
    /* JADX WARN: Code duplicated, block: B:69:? A[RETURN, SYNTHETIC] */
    public static final void ManagerTextButton(final Function0<Unit> function0, Modifier modifier, boolean z, final Function3<? super RowScope, ? super Composer, ? super Integer, Unit> function3, Composer composer, final int i, final int i2) {
        int i3;
        Modifier modifier2;
        int i4;
        boolean z2;
        int i5;
        int i6;
        Modifier modifier3;
        boolean z3;
        final boolean z4;
        final Modifier modifier4;
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup;
        Intrinsics.checkNotNullParameter(function0, "onClick");
        Intrinsics.checkNotNullParameter(function3, "content");
        Composer composerStartRestartGroup = composer.startRestartGroup(-1704524329);
        if ((i2 & 1) != 0) {
            i3 = i | 6;
        } else if ((i & 6) == 0) {
            i3 = (composerStartRestartGroup.changedInstance(function0) ? 4 : 2) | i;
        } else {
            i3 = i;
        }
        int i7 = i2 & 2;
        if (i7 == 0) {
            if ((i & 48) == 0) {
                modifier2 = modifier;
                i3 |= composerStartRestartGroup.changed(modifier2) ? 32 : 16;
            }
            i4 = i2 & 4;
            if (i4 != 0) {
                if ((i & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                    z2 = z;
                    if (composerStartRestartGroup.changed(z2)) {
                        i5 = 256;
                    } else {
                        i5 = 128;
                    }
                    i3 |= i5;
                }
                if ((i2 & 8) != 0) {
                    i3 |= 3072;
                } else if ((i & 3072) == 0) {
                    if (composerStartRestartGroup.changedInstance(function3)) {
                        i6 = 2048;
                    } else {
                        i6 = 1024;
                    }
                    i3 |= i6;
                }
                if ((i3 & 1171) == 1170 || !composerStartRestartGroup.getSkipping()) {
                    if (i7 != 0) {
                        modifier3 = (Modifier) Modifier.Companion;
                    } else {
                        modifier3 = modifier2;
                    }
                    if (i4 != 0) {
                        z3 = true;
                    } else {
                        z3 = z2;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(-1704524329, i3, -1, "com.yefeng.majmax.hookprobe.manager.ManagerTextButton (ManagerLayout.kt:179)");
                    }
                    Modifier modifier5 = modifier3;
                    ButtonKt.TextButton(function0, SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(modifier3, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(48), 0.0f, 2, (Object) null), z3, ManagerLayout.INSTANCE.getButtonShape(), (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, PaddingKt.PaddingValues-YgX7TsA(Dp.m2987constructorimpl(16), Dp.m2987constructorimpl(12)), (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(966765012, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerTextButton.1
                        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                            invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(final RowScope rowScope, Composer composer2, int i8) {
                            int i9;
                            Intrinsics.checkNotNullParameter(rowScope, "$this$TextButton");
                            if ((i8 & 6) == 0) {
                                i9 = i8 | (composer2.changed(rowScope) ? 4 : 2);
                            } else {
                                i9 = i8;
                            }
                            if ((i9 & 19) == 18 && composer2.getSkipping()) {
                                composer2.skipToGroupEnd();
                                return;
                            }
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(966765012, i9, -1, "com.yefeng.majmax.hookprobe.manager.ManagerTextButton.<anonymous> (ManagerLayout.kt:182)");
                            }
                            TextStyle labelLarge = MaterialTheme.INSTANCE.getTypography(composer2, MaterialTheme.$stable).getLabelLarge();
                            TextStyle textStyleM2489copyp1EtxEg = labelLarge.m2489copyp1EtxEg((16744447 & 1) != 0 ? labelLarge.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? labelLarge.spanStyle.getFontSize() : 0L, (16744447 & 4) != 0 ? labelLarge.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? labelLarge.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? labelLarge.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? labelLarge.spanStyle.getFontFamily() : null, (16744447 & 64) != 0 ? labelLarge.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? labelLarge.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? labelLarge.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? labelLarge.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? labelLarge.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? labelLarge.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? labelLarge.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? labelLarge.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? labelLarge.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? labelLarge.paragraphStyle.getTextAlign() : TextAlign.INSTANCE.m2873getCentere0LSkKk(), (16744447 & 65536) != 0 ? labelLarge.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? labelLarge.paragraphStyle.getLineHeight() : 0L, (16744447 & 262144) != 0 ? labelLarge.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? labelLarge.platformStyle : null, (16744447 & 1048576) != 0 ? labelLarge.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? labelLarge.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? labelLarge.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? labelLarge.paragraphStyle.getTextMotion() : null);
                            final Function3<RowScope, Composer, Integer, Unit> function4 = function3;
                            TextKt.ProvideTextStyle(textStyleM2489copyp1EtxEg, ComposableLambdaKt.rememberComposableLambda(1676360643, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerTextButton.1.1
                                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                    invoke((Composer) obj, ((Number) obj2).intValue());
                                    return Unit.INSTANCE;
                                }

                                public final void invoke(Composer composer3, int i10) {
                                    if ((i10 & 3) == 2 && composer3.getSkipping()) {
                                        composer3.skipToGroupEnd();
                                        return;
                                    }
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventStart(1676360643, i10, -1, "com.yefeng.majmax.hookprobe.manager.ManagerTextButton.<anonymous>.<anonymous> (ManagerLayout.kt:182)");
                                    }
                                    function4.invoke(rowScope, composer3, 0);
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventEnd();
                                    }
                                }
                            }, composer2, 54), composer2, 48);
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        }
                    }, composerStartRestartGroup, 54), composerStartRestartGroup, (i3 & 14) | 817892352 | (i3 & 896), 368);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    z4 = z3;
                    modifier4 = modifier5;
                } else {
                    composerStartRestartGroup.skipToGroupEnd();
                    modifier4 = modifier2;
                    z4 = z2;
                }
                scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda4
                        public final Object invoke(Object obj, Object obj2) {
                            return ManagerLayoutKt.ManagerTextButton$lambda$9(function0, modifier4, z4, function3, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                        }
                    });
                }
            }
            i3 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
            z2 = z;
            if ((i2 & 8) != 0) {
                i3 |= 3072;
            } else if ((i & 3072) == 0) {
                if (composerStartRestartGroup.changedInstance(function3)) {
                    i6 = 2048;
                } else {
                    i6 = 1024;
                }
                i3 |= i6;
            }
            if ((i3 & 1171) == 1170) {
                if (i7 != 0) {
                    modifier3 = (Modifier) Modifier.Companion;
                } else {
                    modifier3 = modifier2;
                }
                if (i4 != 0) {
                    z3 = true;
                } else {
                    z3 = z2;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(-1704524329, i3, -1, "com.yefeng.majmax.hookprobe.manager.ManagerTextButton (ManagerLayout.kt:179)");
                }
                Modifier modifier6 = modifier3;
                ButtonKt.TextButton(function0, SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(modifier3, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(48), 0.0f, 2, (Object) null), z3, ManagerLayout.INSTANCE.getButtonShape(), (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, PaddingKt.PaddingValues-YgX7TsA(Dp.m2987constructorimpl(16), Dp.m2987constructorimpl(12)), (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(966765012, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerTextButton.1
                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                        invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(final RowScope rowScope, Composer composer2, int i8) {
                        int i9;
                        Intrinsics.checkNotNullParameter(rowScope, "$this$TextButton");
                        if ((i8 & 6) == 0) {
                            i9 = i8 | (composer2.changed(rowScope) ? 4 : 2);
                        } else {
                            i9 = i8;
                        }
                        if ((i9 & 19) == 18 && composer2.getSkipping()) {
                            composer2.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(966765012, i9, -1, "com.yefeng.majmax.hookprobe.manager.ManagerTextButton.<anonymous> (ManagerLayout.kt:182)");
                        }
                        TextStyle labelLarge = MaterialTheme.INSTANCE.getTypography(composer2, MaterialTheme.$stable).getLabelLarge();
                        TextStyle textStyleM2489copyp1EtxEg = labelLarge.m2489copyp1EtxEg((16744447 & 1) != 0 ? labelLarge.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? labelLarge.spanStyle.getFontSize() : 0L, (16744447 & 4) != 0 ? labelLarge.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? labelLarge.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? labelLarge.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? labelLarge.spanStyle.getFontFamily() : null, (16744447 & 64) != 0 ? labelLarge.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? labelLarge.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? labelLarge.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? labelLarge.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? labelLarge.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? labelLarge.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? labelLarge.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? labelLarge.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? labelLarge.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? labelLarge.paragraphStyle.getTextAlign() : TextAlign.INSTANCE.m2873getCentere0LSkKk(), (16744447 & 65536) != 0 ? labelLarge.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? labelLarge.paragraphStyle.getLineHeight() : 0L, (16744447 & 262144) != 0 ? labelLarge.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? labelLarge.platformStyle : null, (16744447 & 1048576) != 0 ? labelLarge.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? labelLarge.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? labelLarge.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? labelLarge.paragraphStyle.getTextMotion() : null);
                        final Function3<? super RowScope, ? super Composer, ? super Integer, Unit> function4 = function3;
                        TextKt.ProvideTextStyle(textStyleM2489copyp1EtxEg, ComposableLambdaKt.rememberComposableLambda(1676360643, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerTextButton.1.1
                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                invoke((Composer) obj, ((Number) obj2).intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(Composer composer3, int i10) {
                                if ((i10 & 3) == 2 && composer3.getSkipping()) {
                                    composer3.skipToGroupEnd();
                                    return;
                                }
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(1676360643, i10, -1, "com.yefeng.majmax.hookprobe.manager.ManagerTextButton.<anonymous>.<anonymous> (ManagerLayout.kt:182)");
                                }
                                function4.invoke(rowScope, composer3, 0);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            }
                        }, composer2, 54), composer2, 48);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composerStartRestartGroup, 54), composerStartRestartGroup, (i3 & 14) | 817892352 | (i3 & 896), 368);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                z4 = z3;
                modifier4 = modifier6;
            } else {
                if (i7 != 0) {
                    modifier3 = (Modifier) Modifier.Companion;
                } else {
                    modifier3 = modifier2;
                }
                if (i4 != 0) {
                    z3 = true;
                } else {
                    z3 = z2;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(-1704524329, i3, -1, "com.yefeng.majmax.hookprobe.manager.ManagerTextButton (ManagerLayout.kt:179)");
                }
                Modifier modifier7 = modifier3;
                ButtonKt.TextButton(function0, SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(modifier3, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(48), 0.0f, 2, (Object) null), z3, ManagerLayout.INSTANCE.getButtonShape(), (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, PaddingKt.PaddingValues-YgX7TsA(Dp.m2987constructorimpl(16), Dp.m2987constructorimpl(12)), (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(966765012, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerTextButton.1
                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                        invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(final RowScope rowScope, Composer composer2, int i8) {
                        int i9;
                        Intrinsics.checkNotNullParameter(rowScope, "$this$TextButton");
                        if ((i8 & 6) == 0) {
                            i9 = i8 | (composer2.changed(rowScope) ? 4 : 2);
                        } else {
                            i9 = i8;
                        }
                        if ((i9 & 19) == 18 && composer2.getSkipping()) {
                            composer2.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(966765012, i9, -1, "com.yefeng.majmax.hookprobe.manager.ManagerTextButton.<anonymous> (ManagerLayout.kt:182)");
                        }
                        TextStyle labelLarge = MaterialTheme.INSTANCE.getTypography(composer2, MaterialTheme.$stable).getLabelLarge();
                        TextStyle textStyleM2489copyp1EtxEg = labelLarge.m2489copyp1EtxEg((16744447 & 1) != 0 ? labelLarge.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? labelLarge.spanStyle.getFontSize() : 0L, (16744447 & 4) != 0 ? labelLarge.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? labelLarge.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? labelLarge.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? labelLarge.spanStyle.getFontFamily() : null, (16744447 & 64) != 0 ? labelLarge.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? labelLarge.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? labelLarge.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? labelLarge.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? labelLarge.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? labelLarge.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? labelLarge.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? labelLarge.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? labelLarge.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? labelLarge.paragraphStyle.getTextAlign() : TextAlign.INSTANCE.m2873getCentere0LSkKk(), (16744447 & 65536) != 0 ? labelLarge.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? labelLarge.paragraphStyle.getLineHeight() : 0L, (16744447 & 262144) != 0 ? labelLarge.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? labelLarge.platformStyle : null, (16744447 & 1048576) != 0 ? labelLarge.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? labelLarge.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? labelLarge.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? labelLarge.paragraphStyle.getTextMotion() : null);
                        final Function3<? super RowScope, ? super Composer, ? super Integer, Unit> function4 = function3;
                        TextKt.ProvideTextStyle(textStyleM2489copyp1EtxEg, ComposableLambdaKt.rememberComposableLambda(1676360643, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerTextButton.1.1
                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                invoke((Composer) obj, ((Number) obj2).intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(Composer composer3, int i10) {
                                if ((i10 & 3) == 2 && composer3.getSkipping()) {
                                    composer3.skipToGroupEnd();
                                    return;
                                }
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(1676360643, i10, -1, "com.yefeng.majmax.hookprobe.manager.ManagerTextButton.<anonymous>.<anonymous> (ManagerLayout.kt:182)");
                                }
                                function4.invoke(rowScope, composer3, 0);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            }
                        }, composer2, 54), composer2, 48);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composerStartRestartGroup, 54), composerStartRestartGroup, (i3 & 14) | 817892352 | (i3 & 896), 368);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                z4 = z3;
                modifier4 = modifier7;
            }
            scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
            if (scopeUpdateScopeEndRestartGroup != null) {
                scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda4
                    public final Object invoke(Object obj, Object obj2) {
                        return ManagerLayoutKt.ManagerTextButton$lambda$9(function0, modifier4, z4, function3, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                    }
                });
            }
        }
        i3 |= 48;
        modifier2 = modifier;
        i4 = i2 & 4;
        if (i4 != 0) {
            if ((i & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                z2 = z;
                if (composerStartRestartGroup.changed(z2)) {
                    i5 = 256;
                } else {
                    i5 = 128;
                }
                i3 |= i5;
            }
            if ((i2 & 8) != 0) {
                i3 |= 3072;
            } else if ((i & 3072) == 0) {
                if (composerStartRestartGroup.changedInstance(function3)) {
                    i6 = 2048;
                } else {
                    i6 = 1024;
                }
                i3 |= i6;
            }
            if ((i3 & 1171) == 1170) {
                if (i7 != 0) {
                    modifier3 = (Modifier) Modifier.Companion;
                } else {
                    modifier3 = modifier2;
                }
                if (i4 != 0) {
                    z3 = true;
                } else {
                    z3 = z2;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(-1704524329, i3, -1, "com.yefeng.majmax.hookprobe.manager.ManagerTextButton (ManagerLayout.kt:179)");
                }
                Modifier modifier8 = modifier3;
                ButtonKt.TextButton(function0, SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(modifier3, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(48), 0.0f, 2, (Object) null), z3, ManagerLayout.INSTANCE.getButtonShape(), (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, PaddingKt.PaddingValues-YgX7TsA(Dp.m2987constructorimpl(16), Dp.m2987constructorimpl(12)), (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(966765012, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerTextButton.1
                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                        invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(final RowScope rowScope, Composer composer2, int i8) {
                        int i9;
                        Intrinsics.checkNotNullParameter(rowScope, "$this$TextButton");
                        if ((i8 & 6) == 0) {
                            i9 = i8 | (composer2.changed(rowScope) ? 4 : 2);
                        } else {
                            i9 = i8;
                        }
                        if ((i9 & 19) == 18 && composer2.getSkipping()) {
                            composer2.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(966765012, i9, -1, "com.yefeng.majmax.hookprobe.manager.ManagerTextButton.<anonymous> (ManagerLayout.kt:182)");
                        }
                        TextStyle labelLarge = MaterialTheme.INSTANCE.getTypography(composer2, MaterialTheme.$stable).getLabelLarge();
                        TextStyle textStyleM2489copyp1EtxEg = labelLarge.m2489copyp1EtxEg((16744447 & 1) != 0 ? labelLarge.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? labelLarge.spanStyle.getFontSize() : 0L, (16744447 & 4) != 0 ? labelLarge.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? labelLarge.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? labelLarge.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? labelLarge.spanStyle.getFontFamily() : null, (16744447 & 64) != 0 ? labelLarge.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? labelLarge.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? labelLarge.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? labelLarge.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? labelLarge.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? labelLarge.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? labelLarge.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? labelLarge.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? labelLarge.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? labelLarge.paragraphStyle.getTextAlign() : TextAlign.INSTANCE.m2873getCentere0LSkKk(), (16744447 & 65536) != 0 ? labelLarge.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? labelLarge.paragraphStyle.getLineHeight() : 0L, (16744447 & 262144) != 0 ? labelLarge.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? labelLarge.platformStyle : null, (16744447 & 1048576) != 0 ? labelLarge.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? labelLarge.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? labelLarge.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? labelLarge.paragraphStyle.getTextMotion() : null);
                        final Function3<? super RowScope, ? super Composer, ? super Integer, Unit> function4 = function3;
                        TextKt.ProvideTextStyle(textStyleM2489copyp1EtxEg, ComposableLambdaKt.rememberComposableLambda(1676360643, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerTextButton.1.1
                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                invoke((Composer) obj, ((Number) obj2).intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(Composer composer3, int i10) {
                                if ((i10 & 3) == 2 && composer3.getSkipping()) {
                                    composer3.skipToGroupEnd();
                                    return;
                                }
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(1676360643, i10, -1, "com.yefeng.majmax.hookprobe.manager.ManagerTextButton.<anonymous>.<anonymous> (ManagerLayout.kt:182)");
                                }
                                function4.invoke(rowScope, composer3, 0);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            }
                        }, composer2, 54), composer2, 48);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composerStartRestartGroup, 54), composerStartRestartGroup, (i3 & 14) | 817892352 | (i3 & 896), 368);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                z4 = z3;
                modifier4 = modifier8;
            } else {
                if (i7 != 0) {
                    modifier3 = (Modifier) Modifier.Companion;
                } else {
                    modifier3 = modifier2;
                }
                if (i4 != 0) {
                    z3 = true;
                } else {
                    z3 = z2;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(-1704524329, i3, -1, "com.yefeng.majmax.hookprobe.manager.ManagerTextButton (ManagerLayout.kt:179)");
                }
                Modifier modifier9 = modifier3;
                ButtonKt.TextButton(function0, SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(modifier3, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(48), 0.0f, 2, (Object) null), z3, ManagerLayout.INSTANCE.getButtonShape(), (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, PaddingKt.PaddingValues-YgX7TsA(Dp.m2987constructorimpl(16), Dp.m2987constructorimpl(12)), (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(966765012, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerTextButton.1
                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                        invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(final RowScope rowScope, Composer composer2, int i8) {
                        int i9;
                        Intrinsics.checkNotNullParameter(rowScope, "$this$TextButton");
                        if ((i8 & 6) == 0) {
                            i9 = i8 | (composer2.changed(rowScope) ? 4 : 2);
                        } else {
                            i9 = i8;
                        }
                        if ((i9 & 19) == 18 && composer2.getSkipping()) {
                            composer2.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(966765012, i9, -1, "com.yefeng.majmax.hookprobe.manager.ManagerTextButton.<anonymous> (ManagerLayout.kt:182)");
                        }
                        TextStyle labelLarge = MaterialTheme.INSTANCE.getTypography(composer2, MaterialTheme.$stable).getLabelLarge();
                        TextStyle textStyleM2489copyp1EtxEg = labelLarge.m2489copyp1EtxEg((16744447 & 1) != 0 ? labelLarge.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? labelLarge.spanStyle.getFontSize() : 0L, (16744447 & 4) != 0 ? labelLarge.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? labelLarge.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? labelLarge.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? labelLarge.spanStyle.getFontFamily() : null, (16744447 & 64) != 0 ? labelLarge.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? labelLarge.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? labelLarge.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? labelLarge.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? labelLarge.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? labelLarge.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? labelLarge.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? labelLarge.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? labelLarge.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? labelLarge.paragraphStyle.getTextAlign() : TextAlign.INSTANCE.m2873getCentere0LSkKk(), (16744447 & 65536) != 0 ? labelLarge.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? labelLarge.paragraphStyle.getLineHeight() : 0L, (16744447 & 262144) != 0 ? labelLarge.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? labelLarge.platformStyle : null, (16744447 & 1048576) != 0 ? labelLarge.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? labelLarge.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? labelLarge.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? labelLarge.paragraphStyle.getTextMotion() : null);
                        final Function3<? super RowScope, ? super Composer, ? super Integer, Unit> function4 = function3;
                        TextKt.ProvideTextStyle(textStyleM2489copyp1EtxEg, ComposableLambdaKt.rememberComposableLambda(1676360643, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerTextButton.1.1
                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                invoke((Composer) obj, ((Number) obj2).intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(Composer composer3, int i10) {
                                if ((i10 & 3) == 2 && composer3.getSkipping()) {
                                    composer3.skipToGroupEnd();
                                    return;
                                }
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(1676360643, i10, -1, "com.yefeng.majmax.hookprobe.manager.ManagerTextButton.<anonymous>.<anonymous> (ManagerLayout.kt:182)");
                                }
                                function4.invoke(rowScope, composer3, 0);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                            }
                        }, composer2, 54), composer2, 48);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composerStartRestartGroup, 54), composerStartRestartGroup, (i3 & 14) | 817892352 | (i3 & 896), 368);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                z4 = z3;
                modifier4 = modifier9;
            }
            scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
            if (scopeUpdateScopeEndRestartGroup != null) {
                scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda4
                    public final Object invoke(Object obj, Object obj2) {
                        return ManagerLayoutKt.ManagerTextButton$lambda$9(function0, modifier4, z4, function3, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                    }
                });
            }
        }
        i3 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
        z2 = z;
        if ((i2 & 8) != 0) {
            i3 |= 3072;
        } else if ((i & 3072) == 0) {
            if (composerStartRestartGroup.changedInstance(function3)) {
                i6 = 2048;
            } else {
                i6 = 1024;
            }
            i3 |= i6;
        }
        if ((i3 & 1171) == 1170) {
            if (i7 != 0) {
                modifier3 = (Modifier) Modifier.Companion;
            } else {
                modifier3 = modifier2;
            }
            if (i4 != 0) {
                z3 = true;
            } else {
                z3 = z2;
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1704524329, i3, -1, "com.yefeng.majmax.hookprobe.manager.ManagerTextButton (ManagerLayout.kt:179)");
            }
            Modifier modifier10 = modifier3;
            ButtonKt.TextButton(function0, SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(modifier3, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(48), 0.0f, 2, (Object) null), z3, ManagerLayout.INSTANCE.getButtonShape(), (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, PaddingKt.PaddingValues-YgX7TsA(Dp.m2987constructorimpl(16), Dp.m2987constructorimpl(12)), (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(966765012, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerTextButton.1
                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                    invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(final RowScope rowScope, Composer composer2, int i8) {
                    int i9;
                    Intrinsics.checkNotNullParameter(rowScope, "$this$TextButton");
                    if ((i8 & 6) == 0) {
                        i9 = i8 | (composer2.changed(rowScope) ? 4 : 2);
                    } else {
                        i9 = i8;
                    }
                    if ((i9 & 19) == 18 && composer2.getSkipping()) {
                        composer2.skipToGroupEnd();
                        return;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(966765012, i9, -1, "com.yefeng.majmax.hookprobe.manager.ManagerTextButton.<anonymous> (ManagerLayout.kt:182)");
                    }
                    TextStyle labelLarge = MaterialTheme.INSTANCE.getTypography(composer2, MaterialTheme.$stable).getLabelLarge();
                    TextStyle textStyleM2489copyp1EtxEg = labelLarge.m2489copyp1EtxEg((16744447 & 1) != 0 ? labelLarge.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? labelLarge.spanStyle.getFontSize() : 0L, (16744447 & 4) != 0 ? labelLarge.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? labelLarge.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? labelLarge.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? labelLarge.spanStyle.getFontFamily() : null, (16744447 & 64) != 0 ? labelLarge.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? labelLarge.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? labelLarge.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? labelLarge.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? labelLarge.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? labelLarge.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? labelLarge.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? labelLarge.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? labelLarge.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? labelLarge.paragraphStyle.getTextAlign() : TextAlign.INSTANCE.m2873getCentere0LSkKk(), (16744447 & 65536) != 0 ? labelLarge.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? labelLarge.paragraphStyle.getLineHeight() : 0L, (16744447 & 262144) != 0 ? labelLarge.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? labelLarge.platformStyle : null, (16744447 & 1048576) != 0 ? labelLarge.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? labelLarge.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? labelLarge.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? labelLarge.paragraphStyle.getTextMotion() : null);
                    final Function3<? super RowScope, ? super Composer, ? super Integer, Unit> function4 = function3;
                    TextKt.ProvideTextStyle(textStyleM2489copyp1EtxEg, ComposableLambdaKt.rememberComposableLambda(1676360643, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerTextButton.1.1
                        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                            invoke((Composer) obj, ((Number) obj2).intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(Composer composer3, int i10) {
                            if ((i10 & 3) == 2 && composer3.getSkipping()) {
                                composer3.skipToGroupEnd();
                                return;
                            }
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(1676360643, i10, -1, "com.yefeng.majmax.hookprobe.manager.ManagerTextButton.<anonymous>.<anonymous> (ManagerLayout.kt:182)");
                            }
                            function4.invoke(rowScope, composer3, 0);
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        }
                    }, composer2, 54), composer2, 48);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                }
            }, composerStartRestartGroup, 54), composerStartRestartGroup, (i3 & 14) | 817892352 | (i3 & 896), 368);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
            z4 = z3;
            modifier4 = modifier10;
        } else {
            if (i7 != 0) {
                modifier3 = (Modifier) Modifier.Companion;
            } else {
                modifier3 = modifier2;
            }
            if (i4 != 0) {
                z3 = true;
            } else {
                z3 = z2;
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1704524329, i3, -1, "com.yefeng.majmax.hookprobe.manager.ManagerTextButton (ManagerLayout.kt:179)");
            }
            Modifier modifier11 = modifier3;
            ButtonKt.TextButton(function0, SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(modifier3, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(48), 0.0f, 2, (Object) null), z3, ManagerLayout.INSTANCE.getButtonShape(), (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, PaddingKt.PaddingValues-YgX7TsA(Dp.m2987constructorimpl(16), Dp.m2987constructorimpl(12)), (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(966765012, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerTextButton.1
                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                    invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(final RowScope rowScope, Composer composer2, int i8) {
                    int i9;
                    Intrinsics.checkNotNullParameter(rowScope, "$this$TextButton");
                    if ((i8 & 6) == 0) {
                        i9 = i8 | (composer2.changed(rowScope) ? 4 : 2);
                    } else {
                        i9 = i8;
                    }
                    if ((i9 & 19) == 18 && composer2.getSkipping()) {
                        composer2.skipToGroupEnd();
                        return;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(966765012, i9, -1, "com.yefeng.majmax.hookprobe.manager.ManagerTextButton.<anonymous> (ManagerLayout.kt:182)");
                    }
                    TextStyle labelLarge = MaterialTheme.INSTANCE.getTypography(composer2, MaterialTheme.$stable).getLabelLarge();
                    TextStyle textStyleM2489copyp1EtxEg = labelLarge.m2489copyp1EtxEg((16744447 & 1) != 0 ? labelLarge.spanStyle.m2412getColor0d7_KjU() : 0L, (16744447 & 2) != 0 ? labelLarge.spanStyle.getFontSize() : 0L, (16744447 & 4) != 0 ? labelLarge.spanStyle.getFontWeight() : null, (16744447 & 8) != 0 ? labelLarge.spanStyle.getFontStyle() : null, (16744447 & 16) != 0 ? labelLarge.spanStyle.getFontSynthesis() : null, (16744447 & 32) != 0 ? labelLarge.spanStyle.getFontFamily() : null, (16744447 & 64) != 0 ? labelLarge.spanStyle.getFontFeatureSettings() : null, (16744447 & 128) != 0 ? labelLarge.spanStyle.getLetterSpacing() : 0L, (16744447 & 256) != 0 ? labelLarge.spanStyle.getBaselineShift() : null, (16744447 & 512) != 0 ? labelLarge.spanStyle.getTextGeometricTransform() : null, (16744447 & 1024) != 0 ? labelLarge.spanStyle.getLocaleList() : null, (16744447 & 2048) != 0 ? labelLarge.spanStyle.getBackground() : 0L, (16744447 & 4096) != 0 ? labelLarge.spanStyle.getTextDecoration() : null, (16744447 & 8192) != 0 ? labelLarge.spanStyle.getShadow() : null, (16744447 & 16384) != 0 ? labelLarge.spanStyle.getDrawStyle() : null, (16744447 & 32768) != 0 ? labelLarge.paragraphStyle.getTextAlign() : TextAlign.INSTANCE.m2873getCentere0LSkKk(), (16744447 & 65536) != 0 ? labelLarge.paragraphStyle.getTextDirection() : 0, (16744447 & 131072) != 0 ? labelLarge.paragraphStyle.getLineHeight() : 0L, (16744447 & 262144) != 0 ? labelLarge.paragraphStyle.getTextIndent() : null, (16744447 & 524288) != 0 ? labelLarge.platformStyle : null, (16744447 & 1048576) != 0 ? labelLarge.paragraphStyle.getLineHeightStyle() : null, (16744447 & 2097152) != 0 ? labelLarge.paragraphStyle.getLineBreak() : 0, (16744447 & 4194304) != 0 ? labelLarge.paragraphStyle.getHyphens() : 0, (16744447 & 8388608) != 0 ? labelLarge.paragraphStyle.getTextMotion() : null);
                    final Function3<? super RowScope, ? super Composer, ? super Integer, Unit> function4 = function3;
                    TextKt.ProvideTextStyle(textStyleM2489copyp1EtxEg, ComposableLambdaKt.rememberComposableLambda(1676360643, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerTextButton.1.1
                        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                            invoke((Composer) obj, ((Number) obj2).intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(Composer composer3, int i10) {
                            if ((i10 & 3) == 2 && composer3.getSkipping()) {
                                composer3.skipToGroupEnd();
                                return;
                            }
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(1676360643, i10, -1, "com.yefeng.majmax.hookprobe.manager.ManagerTextButton.<anonymous>.<anonymous> (ManagerLayout.kt:182)");
                            }
                            function4.invoke(rowScope, composer3, 0);
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        }
                    }, composer2, 54), composer2, 48);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                }
            }, composerStartRestartGroup, 54), composerStartRestartGroup, (i3 & 14) | 817892352 | (i3 & 896), 368);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
            z4 = z3;
            modifier4 = modifier11;
        }
        scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda4
                public final Object invoke(Object obj, Object obj2) {
                    return ManagerLayoutKt.ManagerTextButton$lambda$9(function0, modifier4, z4, function3, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    /* JADX INFO: renamed from: ManagerDisclosure-3IgeMak, reason: not valid java name */
    public static final void m3560ManagerDisclosure3IgeMak(final String str, long j, final Function3<? super ColumnScope, ? super Composer, ? super Integer, Unit> function3, Composer composer, final int i, final int i2) {
        int i3;
        long j2;
        Intrinsics.checkNotNullParameter(str, "title");
        Intrinsics.checkNotNullParameter(function3, "content");
        Composer composerStartRestartGroup = composer.startRestartGroup(-672192604);
        if ((i2 & 1) != 0) {
            i3 = i | 6;
        } else if ((i & 6) == 0) {
            i3 = (composerStartRestartGroup.changed(str) ? 4 : 2) | i;
        } else {
            i3 = i;
        }
        if ((i & 48) == 0) {
            if ((i2 & 2) == 0) {
                j2 = j;
                int i4 = composerStartRestartGroup.changed(j2) ? 32 : 16;
                i3 |= i4;
            } else {
                j2 = j;
            }
            i3 |= i4;
        } else {
            j2 = j;
        }
        if ((i2 & 4) != 0) {
            i3 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
        } else if ((i & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
            i3 |= composerStartRestartGroup.changedInstance(function3) ? 256 : 128;
        }
        if ((i3 & 147) != 146 || !composerStartRestartGroup.getSkipping()) {
            composerStartRestartGroup.startDefaults();
            if ((i & 1) != 0 && !composerStartRestartGroup.getDefaultsInvalid()) {
                composerStartRestartGroup.skipToGroupEnd();
                if ((i2 & 2) != 0) {
                    i3 &= -113;
                }
            } else if ((i2 & 2) != 0) {
                j2 = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getPrimary-0d7_KjU();
                i3 &= -113;
            }
            long j3 = j2;
            composerStartRestartGroup.endDefaults();
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-672192604, i3, -1, "com.yefeng.majmax.hookprobe.manager.ManagerDisclosure (ManagerLayout.kt:188)");
            }
            Object[] objArr = new Object[0];
            composerStartRestartGroup.startReplaceGroup(1402724206);
            Object objRememberedValue = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue == Composer.Companion.getEmpty()) {
                objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda9
                    public final Object invoke() {
                        return ManagerLayoutKt.ManagerDisclosure_3IgeMak$lambda$11$lambda$10();
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
            }
            composerStartRestartGroup.endReplaceGroup();
            final MutableState mutableState = (MutableState) RememberSaveableKt.rememberSaveable(objArr, (Saver) null, (String) null, (Function0) objRememberedValue, composerStartRestartGroup, 3072, 6);
            State stateAnimateFloatAsState = AnimateAsStateKt.animateFloatAsState(ManagerDisclosure_3IgeMak$lambda$12(mutableState) ? 180.0f : 0.0f, (AnimationSpec) null, 0.0f, "disclosure", (Function1) null, composerStartRestartGroup, 3072, 22);
            Modifier modifierFillMaxWidth$default = SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -483455358, "CC(Column)P(2,3,1)86@4330L61,87@4396L133:Column.kt#2w3rfo");
            MeasurePolicy measurePolicyColumnMeasurePolicy = ColumnKt.columnMeasurePolicy(Arrangement.INSTANCE.getTop(), Alignment.Companion.getStart(), composerStartRestartGroup, 0);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
            int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
            CompositionLocalMap currentCompositionLocalMap = composerStartRestartGroup.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifierFillMaxWidth$default);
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
            Updater.set-impl(composer2, measurePolicyColumnMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
            Updater.set-impl(composer2, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
            Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
            if (composer2.getInserting() || !Intrinsics.areEqual(composer2.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                composer2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                composer2.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
            }
            Updater.set-impl(composer2, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -384784025, "C88@4444L9:Column.kt#2w3rfo");
            ColumnScope columnScope = ColumnScopeInstance.INSTANCE;
            DividerKt.HorizontalDivider-9IZ8Weo((Modifier) null, 0.0f, MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getOutlineVariant-0d7_KjU(), composerStartRestartGroup, 0, 3);
            composerStartRestartGroup.startReplaceGroup(-1469728276);
            boolean zChanged = composerStartRestartGroup.changed(mutableState);
            Object objRememberedValue2 = composerStartRestartGroup.rememberedValue();
            if (zChanged || objRememberedValue2 == Composer.Companion.getEmpty()) {
                objRememberedValue2 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda10
                    public final Object invoke() {
                        return ManagerLayoutKt.ManagerDisclosure_3IgeMak$lambda$17$lambda$16$lambda$15(mutableState);
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue2);
            }
            composerStartRestartGroup.endReplaceGroup();
            ButtonKt.TextButton((Function0) objRememberedValue2, SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(48), 0.0f, 2, (Object) null), false, (Shape) null, (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, (PaddingValues) null, (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(1485051735, true, new ManagerLayoutKt$ManagerDisclosure$1$2(str, j3, stateAnimateFloatAsState), composerStartRestartGroup, 54), composerStartRestartGroup, 805306416, 508);
            AnimatedVisibilityKt.AnimatedVisibility(ManagerDisclosure_3IgeMak$lambda$12(mutableState), (Modifier) null, (EnterTransition) null, (ExitTransition) null, (String) null, ComposableLambdaKt.rememberComposableLambda(2011470322, true, new Function3<AnimatedVisibilityScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$ManagerDisclosure$1$3
                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                    invoke((AnimatedVisibilityScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(AnimatedVisibilityScope animatedVisibilityScope, Composer composer3, int i5) {
                    Intrinsics.checkNotNullParameter(animatedVisibilityScope, "$this$AnimatedVisibility");
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(2011470322, i5, -1, "com.yefeng.majmax.hookprobe.manager.ManagerDisclosure.<anonymous>.<anonymous> (ManagerLayout.kt:200)");
                    }
                    Modifier modifierFillMaxWidth$default2 = SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null);
                    Arrangement.Vertical vertical = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(8));
                    Function3<ColumnScope, Composer, Integer, Unit> function4 = function3;
                    ComposerKt.sourceInformationMarkerStart(composer3, -483455358, "CC(Column)P(2,3,1)86@4330L61,87@4396L133:Column.kt#2w3rfo");
                    MeasurePolicy measurePolicyColumnMeasurePolicy2 = ColumnKt.columnMeasurePolicy(vertical, Alignment.Companion.getStart(), composer3, 6);
                    ComposerKt.sourceInformationMarkerStart(composer3, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                    int currentCompositeKeyHash2 = ComposablesKt.getCurrentCompositeKeyHash(composer3, 0);
                    CompositionLocalMap currentCompositionLocalMap2 = composer3.getCurrentCompositionLocalMap();
                    Modifier modifierMaterializeModifier2 = ComposedModifierKt.materializeModifier(composer3, modifierFillMaxWidth$default2);
                    Function0<ComposeUiNode> constructor2 = ComposeUiNode.INSTANCE.getConstructor();
                    ComposerKt.sourceInformationMarkerStart(composer3, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                    if (!(composer3.getApplier() instanceof Applier)) {
                        ComposablesKt.invalidApplier();
                    }
                    composer3.startReusableNode();
                    if (composer3.getInserting()) {
                        composer3.createNode(constructor2);
                    } else {
                        composer3.useNode();
                    }
                    Composer composer4 = Updater.constructor-impl(composer3);
                    Updater.set-impl(composer4, measurePolicyColumnMeasurePolicy2, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                    Updater.set-impl(composer4, currentCompositionLocalMap2, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                    Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash2 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                    if (composer4.getInserting() || !Intrinsics.areEqual(composer4.rememberedValue(), Integer.valueOf(currentCompositeKeyHash2))) {
                        composer4.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                        composer4.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
                    }
                    Updater.set-impl(composer4, modifierMaterializeModifier2, ComposeUiNode.INSTANCE.getSetModifier());
                    ComposerKt.sourceInformationMarkerStart(composer3, -384784025, "C88@4444L9:Column.kt#2w3rfo");
                    function4.invoke(ColumnScopeInstance.INSTANCE, composer3, 6);
                    ComposerKt.sourceInformationMarkerEnd(composer3);
                    composer3.endNode();
                    ComposerKt.sourceInformationMarkerEnd(composer3);
                    ComposerKt.sourceInformationMarkerEnd(composer3);
                    ComposerKt.sourceInformationMarkerEnd(composer3);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                }
            }, composerStartRestartGroup, 54), composerStartRestartGroup, ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE, 30);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            composerStartRestartGroup.endNode();
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
            j2 = j3;
        } else {
            composerStartRestartGroup.skipToGroupEnd();
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            final long j4 = j2;
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda11
                public final Object invoke(Object obj, Object obj2) {
                    return ManagerLayoutKt.ManagerDisclosure_3IgeMak$lambda$18(str, j4, function3, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final MutableState ManagerDisclosure_3IgeMak$lambda$11$lambda$10() {
        return SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
    }

    private static final boolean ManagerDisclosure_3IgeMak$lambda$12(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    private static final void ManagerDisclosure_3IgeMak$lambda$13(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit ManagerDisclosure_3IgeMak$lambda$17$lambda$16$lambda$15(MutableState mutableState) {
        ManagerDisclosure_3IgeMak$lambda$13(mutableState, !ManagerDisclosure_3IgeMak$lambda$12(mutableState));
        return Unit.INSTANCE;
    }

    /* JADX WARN: Code duplicated, block: B:26:0x004b  */
    /* JADX WARN: Code duplicated, block: B:28:0x004f  */
    /* JADX WARN: Code duplicated, block: B:30:0x0057  */
    /* JADX WARN: Code duplicated, block: B:31:0x005a  */
    /* JADX WARN: Code duplicated, block: B:34:0x0060  */
    /* JADX WARN: Code duplicated, block: B:41:0x0077  */
    /* JADX WARN: Code duplicated, block: B:43:0x007e  */
    /* JADX WARN: Code duplicated, block: B:50:0x0093 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:51:0x0095  */
    /* JADX WARN: Code duplicated, block: B:52:0x0097  */
    /* JADX WARN: Code duplicated, block: B:55:0x009c A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:56:0x009e  */
    /* JADX WARN: Code duplicated, block: B:57:0x00a1  */
    /* JADX WARN: Code duplicated, block: B:59:0x00a8  */
    /* JADX WARN: Code duplicated, block: B:63:0x00b8  */
    /* JADX WARN: Code duplicated, block: B:66:0x00da A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:67:0x00dc A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:68:0x00de A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:69:0x00e0  */
    /* JADX WARN: Code duplicated, block: B:70:0x00e5  */
    /* JADX WARN: Code duplicated, block: B:72:0x00eb  */
    /* JADX WARN: Code duplicated, block: B:73:0x00f0  */
    /* JADX WARN: Code duplicated, block: B:74:0x00f5  */
    /* JADX WARN: Code duplicated, block: B:77:0x0103 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:78:0x0105 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:79:0x0107 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:80:0x0109  */
    /* JADX WARN: Code duplicated, block: B:81:0x010e  */
    /* JADX WARN: Code duplicated, block: B:83:0x0114  */
    /* JADX WARN: Code duplicated, block: B:84:0x0119  */
    /* JADX WARN: Code duplicated, block: B:85:0x011e  */
    /* JADX WARN: Code duplicated, block: B:88:0x0150  */
    /* JADX WARN: Code duplicated, block: B:91:0x0159  */
    /* JADX WARN: Code duplicated, block: B:93:? A[RETURN, SYNTHETIC] */
    public static final void ManagerBadge(final String str, boolean z, BadgeTone badgeTone, Composer composer, final int i, final int i2) {
        int i3;
        boolean z2;
        BadgeTone badgeTone2;
        boolean z3;
        BadgeTone badgeTone3;
        int i4;
        boolean z4;
        BadgeTone badgeTone4;
        ColorScheme colorScheme;
        int i5;
        long j;
        int i6;
        long j2;
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup;
        Intrinsics.checkNotNullParameter(str, "text");
        Composer composerStartRestartGroup = composer.startRestartGroup(-572116274);
        if ((i2 & 1) != 0) {
            i3 = i | 6;
        } else if ((i & 6) == 0) {
            i3 = (composerStartRestartGroup.changed(str) ? 4 : 2) | i;
        } else {
            i3 = i;
        }
        int i7 = i2 & 2;
        if (i7 == 0) {
            if ((i & 48) == 0) {
                z2 = z;
                i3 |= composerStartRestartGroup.changed(z2) ? 32 : 16;
            }
            if ((i & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                if ((i2 & 4) == 0) {
                    badgeTone2 = badgeTone;
                    int i8 = composerStartRestartGroup.changed(badgeTone2) ? 256 : 128;
                    i3 |= i8;
                } else {
                    badgeTone2 = badgeTone;
                }
                i3 |= i8;
            } else {
                badgeTone2 = badgeTone;
            }
            if ((i3 & 147) == 146 || !composerStartRestartGroup.getSkipping()) {
                composerStartRestartGroup.startDefaults();
                if ((i & 1) != 0 || composerStartRestartGroup.getDefaultsInvalid()) {
                    if (i7 != 0) {
                        z3 = false;
                    } else {
                        z3 = z2;
                    }
                    if ((i2 & 4) != 0) {
                        if (z3) {
                            badgeTone4 = BadgeTone.Warning;
                        } else {
                            badgeTone4 = BadgeTone.Neutral;
                        }
                        i3 &= -897;
                        badgeTone3 = badgeTone4;
                    } else {
                        badgeTone3 = badgeTone2;
                    }
                    boolean z5 = z3;
                    i4 = i3;
                    z4 = z5;
                } else {
                    composerStartRestartGroup.skipToGroupEnd();
                    if ((i2 & 4) != 0) {
                        i3 &= -897;
                    }
                    i4 = i3;
                    z4 = z2;
                    badgeTone3 = badgeTone2;
                }
                composerStartRestartGroup.endDefaults();
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(-572116274, i4, -1, "com.yefeng.majmax.hookprobe.manager.ManagerBadge (ManagerLayout.kt:206)");
                }
                colorScheme = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable);
                Shape shapeRoundedCornerShape = RoundedCornerShapeKt.RoundedCornerShape(50);
                i5 = WhenMappings.$EnumSwitchMapping$0[badgeTone3.ordinal()];
                if (i5 == 1) {
                    j = colorScheme.getSurfaceVariant-0d7_KjU();
                } else if (i5 == 2) {
                    j = colorScheme.getPrimaryContainer-0d7_KjU();
                } else if (i5 == 3) {
                    j = colorScheme.getTertiaryContainer-0d7_KjU();
                } else {
                    if (i5 != 4) {
                        throw new NoWhenBranchMatchedException();
                    }
                    j = colorScheme.getErrorContainer-0d7_KjU();
                }
                i6 = WhenMappings.$EnumSwitchMapping$0[badgeTone3.ordinal()];
                if (i6 == 1) {
                    j2 = colorScheme.getOnSurfaceVariant-0d7_KjU();
                } else if (i6 == 2) {
                    j2 = colorScheme.getOnPrimaryContainer-0d7_KjU();
                } else if (i6 == 3) {
                    j2 = colorScheme.getOnTertiaryContainer-0d7_KjU();
                } else {
                    if (i6 != 4) {
                        throw new NoWhenBranchMatchedException();
                    }
                    j2 = colorScheme.getOnErrorContainer-0d7_KjU();
                }
                SurfaceKt.Surface-T9BRK9s((Modifier) null, shapeRoundedCornerShape, j, j2, 0.0f, 0.0f, (BorderStroke) null, ComposableLambdaKt.rememberComposableLambda(80831955, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerBadge.1
                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                        invoke((Composer) obj, ((Number) obj2).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(Composer composer2, int i9) {
                        if ((i9 & 3) == 2 && composer2.getSkipping()) {
                            composer2.skipToGroupEnd();
                            return;
                        }
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(80831955, i9, -1, "com.yefeng.majmax.hookprobe.manager.ManagerBadge.<anonymous> (ManagerLayout.kt:221)");
                        }
                        TextKt.Text--4IGK_g(str, PaddingKt.padding-VpY3zN4(Modifier.Companion, Dp.m2987constructorimpl(12), Dp.m2987constructorimpl(5)), 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer2, MaterialTheme.$stable).getLabelMedium(), composer2, 48, 0, 65532);
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                    }
                }, composerStartRestartGroup, 54), composerStartRestartGroup, 12582912, 113);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
            } else {
                composerStartRestartGroup.skipToGroupEnd();
                z4 = z2;
                badgeTone3 = badgeTone2;
            }
            scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
            if (scopeUpdateScopeEndRestartGroup != null) {
                final boolean z6 = z4;
                final BadgeTone badgeTone5 = badgeTone3;
                scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda8
                    public final Object invoke(Object obj, Object obj2) {
                        return ManagerLayoutKt.ManagerBadge$lambda$19(str, z6, badgeTone5, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                    }
                });
            }
        }
        i3 |= 48;
        z2 = z;
        if ((i & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
            if ((i2 & 4) == 0) {
                badgeTone2 = badgeTone;
                if (composerStartRestartGroup.changed(badgeTone2)) {
                }
                i3 |= i8;
            } else {
                badgeTone2 = badgeTone;
            }
            i3 |= i8;
        } else {
            badgeTone2 = badgeTone;
        }
        if ((i3 & 147) == 146) {
            composerStartRestartGroup.startDefaults();
            if ((i & 1) != 0) {
                if (i7 != 0) {
                    z3 = false;
                } else {
                    z3 = z2;
                }
                if ((i2 & 4) != 0) {
                    if (z3) {
                        badgeTone4 = BadgeTone.Warning;
                    } else {
                        badgeTone4 = BadgeTone.Neutral;
                    }
                    i3 &= -897;
                    badgeTone3 = badgeTone4;
                } else {
                    badgeTone3 = badgeTone2;
                }
                boolean z7 = z3;
                i4 = i3;
                z4 = z7;
            } else {
                if (i7 != 0) {
                    z3 = false;
                } else {
                    z3 = z2;
                }
                if ((i2 & 4) != 0) {
                    if (z3) {
                        badgeTone4 = BadgeTone.Warning;
                    } else {
                        badgeTone4 = BadgeTone.Neutral;
                    }
                    i3 &= -897;
                    badgeTone3 = badgeTone4;
                } else {
                    badgeTone3 = badgeTone2;
                }
                boolean z8 = z3;
                i4 = i3;
                z4 = z8;
            }
            composerStartRestartGroup.endDefaults();
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-572116274, i4, -1, "com.yefeng.majmax.hookprobe.manager.ManagerBadge (ManagerLayout.kt:206)");
            }
            colorScheme = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable);
            Shape shapeRoundedCornerShape2 = RoundedCornerShapeKt.RoundedCornerShape(50);
            i5 = WhenMappings.$EnumSwitchMapping$0[badgeTone3.ordinal()];
            if (i5 == 1) {
                j = colorScheme.getSurfaceVariant-0d7_KjU();
            } else if (i5 == 2) {
                j = colorScheme.getPrimaryContainer-0d7_KjU();
            } else if (i5 == 3) {
                j = colorScheme.getTertiaryContainer-0d7_KjU();
            } else {
                if (i5 != 4) {
                    throw new NoWhenBranchMatchedException();
                }
                j = colorScheme.getErrorContainer-0d7_KjU();
            }
            i6 = WhenMappings.$EnumSwitchMapping$0[badgeTone3.ordinal()];
            if (i6 == 1) {
                j2 = colorScheme.getOnSurfaceVariant-0d7_KjU();
            } else if (i6 == 2) {
                j2 = colorScheme.getOnPrimaryContainer-0d7_KjU();
            } else if (i6 == 3) {
                j2 = colorScheme.getOnTertiaryContainer-0d7_KjU();
            } else {
                if (i6 != 4) {
                    throw new NoWhenBranchMatchedException();
                }
                j2 = colorScheme.getOnErrorContainer-0d7_KjU();
            }
            SurfaceKt.Surface-T9BRK9s((Modifier) null, shapeRoundedCornerShape2, j, j2, 0.0f, 0.0f, (BorderStroke) null, ComposableLambdaKt.rememberComposableLambda(80831955, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerBadge.1
                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer2, int i9) {
                    if ((i9 & 3) == 2 && composer2.getSkipping()) {
                        composer2.skipToGroupEnd();
                        return;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(80831955, i9, -1, "com.yefeng.majmax.hookprobe.manager.ManagerBadge.<anonymous> (ManagerLayout.kt:221)");
                    }
                    TextKt.Text--4IGK_g(str, PaddingKt.padding-VpY3zN4(Modifier.Companion, Dp.m2987constructorimpl(12), Dp.m2987constructorimpl(5)), 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer2, MaterialTheme.$stable).getLabelMedium(), composer2, 48, 0, 65532);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                }
            }, composerStartRestartGroup, 54), composerStartRestartGroup, 12582912, 113);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            composerStartRestartGroup.startDefaults();
            if ((i & 1) != 0) {
                if (i7 != 0) {
                    z3 = false;
                } else {
                    z3 = z2;
                }
                if ((i2 & 4) != 0) {
                    if (z3) {
                        badgeTone4 = BadgeTone.Warning;
                    } else {
                        badgeTone4 = BadgeTone.Neutral;
                    }
                    i3 &= -897;
                    badgeTone3 = badgeTone4;
                } else {
                    badgeTone3 = badgeTone2;
                }
                boolean z9 = z3;
                i4 = i3;
                z4 = z9;
            } else {
                if (i7 != 0) {
                    z3 = false;
                } else {
                    z3 = z2;
                }
                if ((i2 & 4) != 0) {
                    if (z3) {
                        badgeTone4 = BadgeTone.Warning;
                    } else {
                        badgeTone4 = BadgeTone.Neutral;
                    }
                    i3 &= -897;
                    badgeTone3 = badgeTone4;
                } else {
                    badgeTone3 = badgeTone2;
                }
                boolean z10 = z3;
                i4 = i3;
                z4 = z10;
            }
            composerStartRestartGroup.endDefaults();
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-572116274, i4, -1, "com.yefeng.majmax.hookprobe.manager.ManagerBadge (ManagerLayout.kt:206)");
            }
            colorScheme = MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable);
            Shape shapeRoundedCornerShape3 = RoundedCornerShapeKt.RoundedCornerShape(50);
            i5 = WhenMappings.$EnumSwitchMapping$0[badgeTone3.ordinal()];
            if (i5 == 1) {
                j = colorScheme.getSurfaceVariant-0d7_KjU();
            } else if (i5 == 2) {
                j = colorScheme.getPrimaryContainer-0d7_KjU();
            } else if (i5 == 3) {
                j = colorScheme.getTertiaryContainer-0d7_KjU();
            } else {
                if (i5 != 4) {
                    throw new NoWhenBranchMatchedException();
                }
                j = colorScheme.getErrorContainer-0d7_KjU();
            }
            i6 = WhenMappings.$EnumSwitchMapping$0[badgeTone3.ordinal()];
            if (i6 == 1) {
                j2 = colorScheme.getOnSurfaceVariant-0d7_KjU();
            } else if (i6 == 2) {
                j2 = colorScheme.getOnPrimaryContainer-0d7_KjU();
            } else if (i6 == 3) {
                j2 = colorScheme.getOnTertiaryContainer-0d7_KjU();
            } else {
                if (i6 != 4) {
                    throw new NoWhenBranchMatchedException();
                }
                j2 = colorScheme.getOnErrorContainer-0d7_KjU();
            }
            SurfaceKt.Surface-T9BRK9s((Modifier) null, shapeRoundedCornerShape3, j, j2, 0.0f, 0.0f, (BorderStroke) null, ComposableLambdaKt.rememberComposableLambda(80831955, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt.ManagerBadge.1
                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer2, int i9) {
                    if ((i9 & 3) == 2 && composer2.getSkipping()) {
                        composer2.skipToGroupEnd();
                        return;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(80831955, i9, -1, "com.yefeng.majmax.hookprobe.manager.ManagerBadge.<anonymous> (ManagerLayout.kt:221)");
                    }
                    TextKt.Text--4IGK_g(str, PaddingKt.padding-VpY3zN4(Modifier.Companion, Dp.m2987constructorimpl(12), Dp.m2987constructorimpl(5)), 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer2, MaterialTheme.$stable).getLabelMedium(), composer2, 48, 0, 65532);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                }
            }, composerStartRestartGroup, 54), composerStartRestartGroup, 12582912, 113);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            final boolean z11 = z4;
            final BadgeTone badgeTone6 = badgeTone3;
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda8
                public final Object invoke(Object obj, Object obj2) {
                    return ManagerLayoutKt.ManagerBadge$lambda$19(str, z11, badgeTone6, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    /* JADX WARN: Code duplicated, block: B:102:0x034b  */
    /* JADX WARN: Code duplicated, block: B:105:0x038b  */
    /* JADX WARN: Code duplicated, block: B:109:0x0397  */
    /* JADX WARN: Code duplicated, block: B:111:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:26:0x0058  */
    /* JADX WARN: Code duplicated, block: B:27:0x005b  */
    /* JADX WARN: Code duplicated, block: B:29:0x005f  */
    /* JADX WARN: Code duplicated, block: B:31:0x0065  */
    /* JADX WARN: Code duplicated, block: B:32:0x0068  */
    /* JADX WARN: Code duplicated, block: B:36:0x006f  */
    /* JADX WARN: Code duplicated, block: B:37:0x0072  */
    /* JADX WARN: Code duplicated, block: B:39:0x0076  */
    /* JADX WARN: Code duplicated, block: B:41:0x007c  */
    /* JADX WARN: Code duplicated, block: B:42:0x007f  */
    /* JADX WARN: Code duplicated, block: B:46:0x0086  */
    /* JADX WARN: Code duplicated, block: B:47:0x0089  */
    /* JADX WARN: Code duplicated, block: B:49:0x008d  */
    /* JADX WARN: Code duplicated, block: B:51:0x0095  */
    /* JADX WARN: Code duplicated, block: B:52:0x0098  */
    /* JADX WARN: Code duplicated, block: B:57:0x00a5  */
    /* JADX WARN: Code duplicated, block: B:61:0x00b4  */
    /* JADX WARN: Code duplicated, block: B:63:0x00b7  */
    /* JADX WARN: Code duplicated, block: B:64:0x00ba  */
    /* JADX WARN: Code duplicated, block: B:66:0x00be  */
    /* JADX WARN: Code duplicated, block: B:67:0x00c0  */
    /* JADX WARN: Code duplicated, block: B:70:0x00c7  */
    /* JADX WARN: Code duplicated, block: B:73:0x0157  */
    /* JADX WARN: Code duplicated, block: B:76:0x0163  */
    /* JADX WARN: Code duplicated, block: B:77:0x0167  */
    /* JADX WARN: Code duplicated, block: B:80:0x018c  */
    /* JADX WARN: Code duplicated, block: B:82:0x019a  */
    /* JADX WARN: Code duplicated, block: B:85:0x023a  */
    /* JADX WARN: Code duplicated, block: B:88:0x0246  */
    /* JADX WARN: Code duplicated, block: B:89:0x024a  */
    /* JADX WARN: Code duplicated, block: B:92:0x026f  */
    /* JADX WARN: Code duplicated, block: B:94:0x027d  */
    /* JADX WARN: Code duplicated, block: B:98:0x02ee  */
    public static final void ManagerSettingRow(final String str, String str2, final ImageVector imageVector, final Function0<Unit> function0, Function2<? super Composer, ? super Integer, Unit> function2, Composer composer, final int i, final int i2) {
        int i3;
        String str3;
        int i4;
        int i5;
        int i6;
        Function2<? super Composer, ? super Integer, Unit> function3;
        int i7;
        int i8;
        String str4;
        Function2<? super Composer, ? super Integer, Unit> function4;
        int currentCompositeKeyHash;
        Function0<ComposeUiNode> constructor;
        Composer composer2;
        Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash;
        int currentCompositeKeyHash2;
        Function0<ComposeUiNode> constructor2;
        Composer composer3;
        Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash2;
        Function2<? super Composer, ? super Integer, Unit> function5;
        Composer composer4;
        final Function2<? super Composer, ? super Integer, Unit> function6;
        final String str5;
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup;
        Intrinsics.checkNotNullParameter(str, "title");
        Intrinsics.checkNotNullParameter(imageVector, NodeValue.Application.ICON);
        Intrinsics.checkNotNullParameter(function0, "onClick");
        Composer composerStartRestartGroup = composer.startRestartGroup(1673666654);
        if ((i2 & 1) != 0) {
            i3 = i | 6;
        } else if ((i & 6) == 0) {
            i3 = (composerStartRestartGroup.changed(str) ? 4 : 2) | i;
        } else {
            i3 = i;
        }
        int i9 = i2 & 2;
        if (i9 == 0) {
            if ((i & 48) == 0) {
                str3 = str2;
                i3 |= composerStartRestartGroup.changed(str3) ? 32 : 16;
            }
            if ((i2 & 4) != 0) {
                i3 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
            } else if ((i & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                if (composerStartRestartGroup.changed(imageVector)) {
                    i4 = 256;
                } else {
                    i4 = 128;
                }
                i3 |= i4;
            }
            if ((i2 & 8) != 0) {
                i3 |= 3072;
            } else if ((i & 3072) == 0) {
                if (composerStartRestartGroup.changedInstance(function0)) {
                    i5 = 2048;
                } else {
                    i5 = 1024;
                }
                i3 |= i5;
            }
            i6 = i2 & 16;
            if (i6 != 0) {
                if ((i & 24576) == 0) {
                    function3 = function2;
                    if (composerStartRestartGroup.changedInstance(function3)) {
                        i7 = 16384;
                    } else {
                        i7 = 8192;
                    }
                    i3 |= i7;
                }
                i8 = i3;
                if ((i8 & 9363) == 9362 || !composerStartRestartGroup.getSkipping()) {
                    if (i9 != 0) {
                        str4 = null;
                    } else {
                        str4 = str3;
                    }
                    if (i6 != 0) {
                        function4 = null;
                    } else {
                        function4 = function3;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(1673666654, i8, -1, "com.yefeng.majmax.hookprobe.manager.ManagerSettingRow (ManagerLayout.kt:229)");
                    }
                    Modifier modifier = PaddingKt.padding-VpY3zN4$default(ClickableKt.clickable-XHw0xAI$default(SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(56), 0.0f, 2, (Object) null), false, (String) null, Role.m2246boximpl(Role.INSTANCE.m2253getButtono7Vup1c()), function0, 3, (Object) null), 0.0f, Dp.m2987constructorimpl(8), 1, (Object) null);
                    Alignment.Vertical centerVertically = Alignment.Companion.getCenterVertically();
                    Arrangement.Horizontal horizontal = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(12));
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 693286680, "CC(Row)P(2,1,3)99@5018L58,100@5081L130:Row.kt#2w3rfo");
                    MeasurePolicy measurePolicyRowMeasurePolicy = RowKt.rowMeasurePolicy(horizontal, centerVertically, composerStartRestartGroup, 54);
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                    currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
                    CompositionLocalMap currentCompositionLocalMap = composerStartRestartGroup.getCurrentCompositionLocalMap();
                    Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifier);
                    constructor = ComposeUiNode.INSTANCE.getConstructor();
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
                    composer2 = Updater.constructor-impl(composerStartRestartGroup);
                    Updater.set-impl(composer2, measurePolicyRowMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                    Updater.set-impl(composer2, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                    setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                    if (!composer2.getInserting() || !Intrinsics.areEqual(composer2.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                        composer2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                        composer2.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                    }
                    Updater.set-impl(composer2, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -407840262, "C101@5126L9:Row.kt#2w3rfo");
                    RowScope rowScope = RowScopeInstance.INSTANCE;
                    IconKt.Icon-ww6aTOc(imageVector, (String) null, (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getPrimary-0d7_KjU(), composerStartRestartGroup, ((i8 >> 6) & 14) | 48, 4);
                    Modifier modifierWeight$default = RowScope.weight$default(rowScope, Modifier.Companion, 1.0f, false, 2, (Object) null);
                    Arrangement.Vertical vertical = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(4));
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -483455358, "CC(Column)P(2,3,1)86@4330L61,87@4396L133:Column.kt#2w3rfo");
                    MeasurePolicy measurePolicyColumnMeasurePolicy = ColumnKt.columnMeasurePolicy(vertical, Alignment.Companion.getStart(), composerStartRestartGroup, 6);
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                    currentCompositeKeyHash2 = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
                    CompositionLocalMap currentCompositionLocalMap2 = composerStartRestartGroup.getCurrentCompositionLocalMap();
                    Modifier modifierMaterializeModifier2 = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifierWeight$default);
                    constructor2 = ComposeUiNode.INSTANCE.getConstructor();
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                    if (!(composerStartRestartGroup.getApplier() instanceof Applier)) {
                        ComposablesKt.invalidApplier();
                    }
                    composerStartRestartGroup.startReusableNode();
                    if (composerStartRestartGroup.getInserting()) {
                        composerStartRestartGroup.createNode(constructor2);
                    } else {
                        composerStartRestartGroup.useNode();
                    }
                    composer3 = Updater.constructor-impl(composerStartRestartGroup);
                    Updater.set-impl(composer3, measurePolicyColumnMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                    Updater.set-impl(composer3, currentCompositionLocalMap2, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                    setCompositeKeyHash2 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                    if (!composer3.getInserting() || !Intrinsics.areEqual(composer3.rememberedValue(), Integer.valueOf(currentCompositeKeyHash2))) {
                        composer3.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                        composer3.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
                    }
                    Updater.set-impl(composer3, modifierMaterializeModifier2, ComposeUiNode.INSTANCE.getSetModifier());
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -384784025, "C88@4444L9:Column.kt#2w3rfo");
                    ColumnScope columnScope = ColumnScopeInstance.INSTANCE;
                    function5 = function4;
                    TextKt.Text--4IGK_g(str, (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composerStartRestartGroup, MaterialTheme.$stable).getBodyLarge(), composerStartRestartGroup, i8 & 14, 0, 65534);
                    composer4 = composerStartRestartGroup;
                    composer4.startReplaceGroup(1139845552);
                    if (str4 != null) {
                        TextKt.Text--4IGK_g(str4, (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer4, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer4, MaterialTheme.$stable).getBodySmall(), composer4, 0, 0, 65530);
                        Unit unit = Unit.INSTANCE;
                        Unit unit2 = Unit.INSTANCE;
                    }
                    composer4.endReplaceGroup();
                    ComposerKt.sourceInformationMarkerEnd(composer4);
                    composer4.endNode();
                    ComposerKt.sourceInformationMarkerEnd(composer4);
                    ComposerKt.sourceInformationMarkerEnd(composer4);
                    ComposerKt.sourceInformationMarkerEnd(composer4);
                    composer4.startReplaceGroup(-1971454887);
                    if (function5 != null) {
                        function5.invoke(composer4, Integer.valueOf((i8 >> 12) & 14));
                        Unit unit3 = Unit.INSTANCE;
                    }
                    composer4.endReplaceGroup();
                    IconKt.Icon-ww6aTOc(KeyboardArrowRightKt.getKeyboardArrowRight(Icons.AutoMirrored.Filled.INSTANCE), (String) null, (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer4, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), composer4, 48, 4);
                    ComposerKt.sourceInformationMarkerEnd(composer4);
                    composer4.endNode();
                    ComposerKt.sourceInformationMarkerEnd(composer4);
                    ComposerKt.sourceInformationMarkerEnd(composer4);
                    ComposerKt.sourceInformationMarkerEnd(composer4);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    function6 = function5;
                    str5 = str4;
                } else {
                    composerStartRestartGroup.skipToGroupEnd();
                    str5 = str3;
                    function6 = function3;
                    composer4 = composerStartRestartGroup;
                }
                scopeUpdateScopeEndRestartGroup = composer4.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda5
                        public final Object invoke(Object obj, Object obj2) {
                            return ManagerLayoutKt.ManagerSettingRow$lambda$23(str, str5, imageVector, function0, function6, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                        }
                    });
                }
            }
            i3 |= 24576;
            function3 = function2;
            i8 = i3;
            if ((i8 & 9363) == 9362) {
                if (i9 != 0) {
                    str4 = null;
                } else {
                    str4 = str3;
                }
                if (i6 != 0) {
                    function4 = null;
                } else {
                    function4 = function3;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(1673666654, i8, -1, "com.yefeng.majmax.hookprobe.manager.ManagerSettingRow (ManagerLayout.kt:229)");
                }
                Modifier modifier2 = PaddingKt.padding-VpY3zN4$default(ClickableKt.clickable-XHw0xAI$default(SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(56), 0.0f, 2, (Object) null), false, (String) null, Role.m2246boximpl(Role.INSTANCE.m2253getButtono7Vup1c()), function0, 3, (Object) null), 0.0f, Dp.m2987constructorimpl(8), 1, (Object) null);
                Alignment.Vertical centerVertically2 = Alignment.Companion.getCenterVertically();
                Arrangement.Horizontal horizontal2 = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(12));
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 693286680, "CC(Row)P(2,1,3)99@5018L58,100@5081L130:Row.kt#2w3rfo");
                MeasurePolicy measurePolicyRowMeasurePolicy2 = RowKt.rowMeasurePolicy(horizontal2, centerVertically2, composerStartRestartGroup, 54);
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
                CompositionLocalMap currentCompositionLocalMap3 = composerStartRestartGroup.getCurrentCompositionLocalMap();
                Modifier modifierMaterializeModifier3 = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifier2);
                constructor = ComposeUiNode.INSTANCE.getConstructor();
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
                composer2 = Updater.constructor-impl(composerStartRestartGroup);
                Updater.set-impl(composer2, measurePolicyRowMeasurePolicy2, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                Updater.set-impl(composer2, currentCompositionLocalMap3, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                if (!composer2.getInserting()) {
                    composer2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                    composer2.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                } else {
                    composer2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                    composer2.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                }
                Updater.set-impl(composer2, modifierMaterializeModifier3, ComposeUiNode.INSTANCE.getSetModifier());
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -407840262, "C101@5126L9:Row.kt#2w3rfo");
                RowScope rowScope2 = RowScopeInstance.INSTANCE;
                IconKt.Icon-ww6aTOc(imageVector, (String) null, (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getPrimary-0d7_KjU(), composerStartRestartGroup, ((i8 >> 6) & 14) | 48, 4);
                Modifier modifierWeight$default2 = RowScope.weight$default(rowScope2, Modifier.Companion, 1.0f, false, 2, (Object) null);
                Arrangement.Vertical vertical2 = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(4));
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -483455358, "CC(Column)P(2,3,1)86@4330L61,87@4396L133:Column.kt#2w3rfo");
                MeasurePolicy measurePolicyColumnMeasurePolicy2 = ColumnKt.columnMeasurePolicy(vertical2, Alignment.Companion.getStart(), composerStartRestartGroup, 6);
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                currentCompositeKeyHash2 = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
                CompositionLocalMap currentCompositionLocalMap4 = composerStartRestartGroup.getCurrentCompositionLocalMap();
                Modifier modifierMaterializeModifier4 = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifierWeight$default2);
                constructor2 = ComposeUiNode.INSTANCE.getConstructor();
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                if (!(composerStartRestartGroup.getApplier() instanceof Applier)) {
                    ComposablesKt.invalidApplier();
                }
                composerStartRestartGroup.startReusableNode();
                if (composerStartRestartGroup.getInserting()) {
                    composerStartRestartGroup.createNode(constructor2);
                } else {
                    composerStartRestartGroup.useNode();
                }
                composer3 = Updater.constructor-impl(composerStartRestartGroup);
                Updater.set-impl(composer3, measurePolicyColumnMeasurePolicy2, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                Updater.set-impl(composer3, currentCompositionLocalMap4, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                setCompositeKeyHash2 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                if (!composer3.getInserting()) {
                    composer3.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                    composer3.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
                } else {
                    composer3.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                    composer3.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
                }
                Updater.set-impl(composer3, modifierMaterializeModifier4, ComposeUiNode.INSTANCE.getSetModifier());
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -384784025, "C88@4444L9:Column.kt#2w3rfo");
                ColumnScope columnScope2 = ColumnScopeInstance.INSTANCE;
                function5 = function4;
                TextKt.Text--4IGK_g(str, (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composerStartRestartGroup, MaterialTheme.$stable).getBodyLarge(), composerStartRestartGroup, i8 & 14, 0, 65534);
                composer4 = composerStartRestartGroup;
                composer4.startReplaceGroup(1139845552);
                if (str4 != null) {
                    TextKt.Text--4IGK_g(str4, (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer4, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer4, MaterialTheme.$stable).getBodySmall(), composer4, 0, 0, 65530);
                    Unit unit4 = Unit.INSTANCE;
                    Unit unit5 = Unit.INSTANCE;
                }
                composer4.endReplaceGroup();
                ComposerKt.sourceInformationMarkerEnd(composer4);
                composer4.endNode();
                ComposerKt.sourceInformationMarkerEnd(composer4);
                ComposerKt.sourceInformationMarkerEnd(composer4);
                ComposerKt.sourceInformationMarkerEnd(composer4);
                composer4.startReplaceGroup(-1971454887);
                if (function5 != null) {
                    function5.invoke(composer4, Integer.valueOf((i8 >> 12) & 14));
                    Unit unit6 = Unit.INSTANCE;
                }
                composer4.endReplaceGroup();
                IconKt.Icon-ww6aTOc(KeyboardArrowRightKt.getKeyboardArrowRight(Icons.AutoMirrored.Filled.INSTANCE), (String) null, (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer4, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), composer4, 48, 4);
                ComposerKt.sourceInformationMarkerEnd(composer4);
                composer4.endNode();
                ComposerKt.sourceInformationMarkerEnd(composer4);
                ComposerKt.sourceInformationMarkerEnd(composer4);
                ComposerKt.sourceInformationMarkerEnd(composer4);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                function6 = function5;
                str5 = str4;
            } else {
                if (i9 != 0) {
                    str4 = null;
                } else {
                    str4 = str3;
                }
                if (i6 != 0) {
                    function4 = null;
                } else {
                    function4 = function3;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(1673666654, i8, -1, "com.yefeng.majmax.hookprobe.manager.ManagerSettingRow (ManagerLayout.kt:229)");
                }
                Modifier modifier3 = PaddingKt.padding-VpY3zN4$default(ClickableKt.clickable-XHw0xAI$default(SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(56), 0.0f, 2, (Object) null), false, (String) null, Role.m2246boximpl(Role.INSTANCE.m2253getButtono7Vup1c()), function0, 3, (Object) null), 0.0f, Dp.m2987constructorimpl(8), 1, (Object) null);
                Alignment.Vertical centerVertically3 = Alignment.Companion.getCenterVertically();
                Arrangement.Horizontal horizontal3 = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(12));
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 693286680, "CC(Row)P(2,1,3)99@5018L58,100@5081L130:Row.kt#2w3rfo");
                MeasurePolicy measurePolicyRowMeasurePolicy3 = RowKt.rowMeasurePolicy(horizontal3, centerVertically3, composerStartRestartGroup, 54);
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
                CompositionLocalMap currentCompositionLocalMap5 = composerStartRestartGroup.getCurrentCompositionLocalMap();
                Modifier modifierMaterializeModifier5 = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifier3);
                constructor = ComposeUiNode.INSTANCE.getConstructor();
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
                composer2 = Updater.constructor-impl(composerStartRestartGroup);
                Updater.set-impl(composer2, measurePolicyRowMeasurePolicy3, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                Updater.set-impl(composer2, currentCompositionLocalMap5, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                if (!composer2.getInserting()) {
                    composer2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                    composer2.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                } else {
                    composer2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                    composer2.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                }
                Updater.set-impl(composer2, modifierMaterializeModifier5, ComposeUiNode.INSTANCE.getSetModifier());
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -407840262, "C101@5126L9:Row.kt#2w3rfo");
                RowScope rowScope3 = RowScopeInstance.INSTANCE;
                IconKt.Icon-ww6aTOc(imageVector, (String) null, (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getPrimary-0d7_KjU(), composerStartRestartGroup, ((i8 >> 6) & 14) | 48, 4);
                Modifier modifierWeight$default3 = RowScope.weight$default(rowScope3, Modifier.Companion, 1.0f, false, 2, (Object) null);
                Arrangement.Vertical vertical3 = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(4));
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -483455358, "CC(Column)P(2,3,1)86@4330L61,87@4396L133:Column.kt#2w3rfo");
                MeasurePolicy measurePolicyColumnMeasurePolicy3 = ColumnKt.columnMeasurePolicy(vertical3, Alignment.Companion.getStart(), composerStartRestartGroup, 6);
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                currentCompositeKeyHash2 = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
                CompositionLocalMap currentCompositionLocalMap6 = composerStartRestartGroup.getCurrentCompositionLocalMap();
                Modifier modifierMaterializeModifier6 = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifierWeight$default3);
                constructor2 = ComposeUiNode.INSTANCE.getConstructor();
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                if (!(composerStartRestartGroup.getApplier() instanceof Applier)) {
                    ComposablesKt.invalidApplier();
                }
                composerStartRestartGroup.startReusableNode();
                if (composerStartRestartGroup.getInserting()) {
                    composerStartRestartGroup.createNode(constructor2);
                } else {
                    composerStartRestartGroup.useNode();
                }
                composer3 = Updater.constructor-impl(composerStartRestartGroup);
                Updater.set-impl(composer3, measurePolicyColumnMeasurePolicy3, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                Updater.set-impl(composer3, currentCompositionLocalMap6, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                setCompositeKeyHash2 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                if (!composer3.getInserting()) {
                    composer3.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                    composer3.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
                } else {
                    composer3.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                    composer3.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
                }
                Updater.set-impl(composer3, modifierMaterializeModifier6, ComposeUiNode.INSTANCE.getSetModifier());
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -384784025, "C88@4444L9:Column.kt#2w3rfo");
                ColumnScope columnScope3 = ColumnScopeInstance.INSTANCE;
                function5 = function4;
                TextKt.Text--4IGK_g(str, (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composerStartRestartGroup, MaterialTheme.$stable).getBodyLarge(), composerStartRestartGroup, i8 & 14, 0, 65534);
                composer4 = composerStartRestartGroup;
                composer4.startReplaceGroup(1139845552);
                if (str4 != null) {
                    TextKt.Text--4IGK_g(str4, (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer4, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer4, MaterialTheme.$stable).getBodySmall(), composer4, 0, 0, 65530);
                    Unit unit7 = Unit.INSTANCE;
                    Unit unit8 = Unit.INSTANCE;
                }
                composer4.endReplaceGroup();
                ComposerKt.sourceInformationMarkerEnd(composer4);
                composer4.endNode();
                ComposerKt.sourceInformationMarkerEnd(composer4);
                ComposerKt.sourceInformationMarkerEnd(composer4);
                ComposerKt.sourceInformationMarkerEnd(composer4);
                composer4.startReplaceGroup(-1971454887);
                if (function5 != null) {
                    function5.invoke(composer4, Integer.valueOf((i8 >> 12) & 14));
                    Unit unit9 = Unit.INSTANCE;
                }
                composer4.endReplaceGroup();
                IconKt.Icon-ww6aTOc(KeyboardArrowRightKt.getKeyboardArrowRight(Icons.AutoMirrored.Filled.INSTANCE), (String) null, (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer4, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), composer4, 48, 4);
                ComposerKt.sourceInformationMarkerEnd(composer4);
                composer4.endNode();
                ComposerKt.sourceInformationMarkerEnd(composer4);
                ComposerKt.sourceInformationMarkerEnd(composer4);
                ComposerKt.sourceInformationMarkerEnd(composer4);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                function6 = function5;
                str5 = str4;
            }
            scopeUpdateScopeEndRestartGroup = composer4.endRestartGroup();
            if (scopeUpdateScopeEndRestartGroup != null) {
                scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda5
                    public final Object invoke(Object obj, Object obj2) {
                        return ManagerLayoutKt.ManagerSettingRow$lambda$23(str, str5, imageVector, function0, function6, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                    }
                });
            }
        }
        i3 |= 48;
        str3 = str2;
        if ((i2 & 4) != 0) {
            i3 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
        } else if ((i & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
            if (composerStartRestartGroup.changed(imageVector)) {
                i4 = 256;
            } else {
                i4 = 128;
            }
            i3 |= i4;
        }
        if ((i2 & 8) != 0) {
            i3 |= 3072;
        } else if ((i & 3072) == 0) {
            if (composerStartRestartGroup.changedInstance(function0)) {
                i5 = 2048;
            } else {
                i5 = 1024;
            }
            i3 |= i5;
        }
        i6 = i2 & 16;
        if (i6 != 0) {
            if ((i & 24576) == 0) {
                function3 = function2;
                if (composerStartRestartGroup.changedInstance(function3)) {
                    i7 = 16384;
                } else {
                    i7 = 8192;
                }
                i3 |= i7;
            }
            i8 = i3;
            if ((i8 & 9363) == 9362) {
                if (i9 != 0) {
                    str4 = null;
                } else {
                    str4 = str3;
                }
                if (i6 != 0) {
                    function4 = null;
                } else {
                    function4 = function3;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(1673666654, i8, -1, "com.yefeng.majmax.hookprobe.manager.ManagerSettingRow (ManagerLayout.kt:229)");
                }
                Modifier modifier4 = PaddingKt.padding-VpY3zN4$default(ClickableKt.clickable-XHw0xAI$default(SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(56), 0.0f, 2, (Object) null), false, (String) null, Role.m2246boximpl(Role.INSTANCE.m2253getButtono7Vup1c()), function0, 3, (Object) null), 0.0f, Dp.m2987constructorimpl(8), 1, (Object) null);
                Alignment.Vertical centerVertically4 = Alignment.Companion.getCenterVertically();
                Arrangement.Horizontal horizontal4 = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(12));
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 693286680, "CC(Row)P(2,1,3)99@5018L58,100@5081L130:Row.kt#2w3rfo");
                MeasurePolicy measurePolicyRowMeasurePolicy4 = RowKt.rowMeasurePolicy(horizontal4, centerVertically4, composerStartRestartGroup, 54);
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
                CompositionLocalMap currentCompositionLocalMap7 = composerStartRestartGroup.getCurrentCompositionLocalMap();
                Modifier modifierMaterializeModifier7 = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifier4);
                constructor = ComposeUiNode.INSTANCE.getConstructor();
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
                composer2 = Updater.constructor-impl(composerStartRestartGroup);
                Updater.set-impl(composer2, measurePolicyRowMeasurePolicy4, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                Updater.set-impl(composer2, currentCompositionLocalMap7, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                if (!composer2.getInserting()) {
                    composer2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                    composer2.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                } else {
                    composer2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                    composer2.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                }
                Updater.set-impl(composer2, modifierMaterializeModifier7, ComposeUiNode.INSTANCE.getSetModifier());
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -407840262, "C101@5126L9:Row.kt#2w3rfo");
                RowScope rowScope4 = RowScopeInstance.INSTANCE;
                IconKt.Icon-ww6aTOc(imageVector, (String) null, (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getPrimary-0d7_KjU(), composerStartRestartGroup, ((i8 >> 6) & 14) | 48, 4);
                Modifier modifierWeight$default4 = RowScope.weight$default(rowScope4, Modifier.Companion, 1.0f, false, 2, (Object) null);
                Arrangement.Vertical vertical4 = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(4));
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -483455358, "CC(Column)P(2,3,1)86@4330L61,87@4396L133:Column.kt#2w3rfo");
                MeasurePolicy measurePolicyColumnMeasurePolicy4 = ColumnKt.columnMeasurePolicy(vertical4, Alignment.Companion.getStart(), composerStartRestartGroup, 6);
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                currentCompositeKeyHash2 = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
                CompositionLocalMap currentCompositionLocalMap8 = composerStartRestartGroup.getCurrentCompositionLocalMap();
                Modifier modifierMaterializeModifier8 = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifierWeight$default4);
                constructor2 = ComposeUiNode.INSTANCE.getConstructor();
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                if (!(composerStartRestartGroup.getApplier() instanceof Applier)) {
                    ComposablesKt.invalidApplier();
                }
                composerStartRestartGroup.startReusableNode();
                if (composerStartRestartGroup.getInserting()) {
                    composerStartRestartGroup.createNode(constructor2);
                } else {
                    composerStartRestartGroup.useNode();
                }
                composer3 = Updater.constructor-impl(composerStartRestartGroup);
                Updater.set-impl(composer3, measurePolicyColumnMeasurePolicy4, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                Updater.set-impl(composer3, currentCompositionLocalMap8, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                setCompositeKeyHash2 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                if (!composer3.getInserting()) {
                    composer3.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                    composer3.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
                } else {
                    composer3.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                    composer3.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
                }
                Updater.set-impl(composer3, modifierMaterializeModifier8, ComposeUiNode.INSTANCE.getSetModifier());
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -384784025, "C88@4444L9:Column.kt#2w3rfo");
                ColumnScope columnScope4 = ColumnScopeInstance.INSTANCE;
                function5 = function4;
                TextKt.Text--4IGK_g(str, (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composerStartRestartGroup, MaterialTheme.$stable).getBodyLarge(), composerStartRestartGroup, i8 & 14, 0, 65534);
                composer4 = composerStartRestartGroup;
                composer4.startReplaceGroup(1139845552);
                if (str4 != null) {
                    TextKt.Text--4IGK_g(str4, (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer4, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer4, MaterialTheme.$stable).getBodySmall(), composer4, 0, 0, 65530);
                    Unit unit10 = Unit.INSTANCE;
                    Unit unit11 = Unit.INSTANCE;
                }
                composer4.endReplaceGroup();
                ComposerKt.sourceInformationMarkerEnd(composer4);
                composer4.endNode();
                ComposerKt.sourceInformationMarkerEnd(composer4);
                ComposerKt.sourceInformationMarkerEnd(composer4);
                ComposerKt.sourceInformationMarkerEnd(composer4);
                composer4.startReplaceGroup(-1971454887);
                if (function5 != null) {
                    function5.invoke(composer4, Integer.valueOf((i8 >> 12) & 14));
                    Unit unit12 = Unit.INSTANCE;
                }
                composer4.endReplaceGroup();
                IconKt.Icon-ww6aTOc(KeyboardArrowRightKt.getKeyboardArrowRight(Icons.AutoMirrored.Filled.INSTANCE), (String) null, (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer4, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), composer4, 48, 4);
                ComposerKt.sourceInformationMarkerEnd(composer4);
                composer4.endNode();
                ComposerKt.sourceInformationMarkerEnd(composer4);
                ComposerKt.sourceInformationMarkerEnd(composer4);
                ComposerKt.sourceInformationMarkerEnd(composer4);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                function6 = function5;
                str5 = str4;
            } else {
                if (i9 != 0) {
                    str4 = null;
                } else {
                    str4 = str3;
                }
                if (i6 != 0) {
                    function4 = null;
                } else {
                    function4 = function3;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(1673666654, i8, -1, "com.yefeng.majmax.hookprobe.manager.ManagerSettingRow (ManagerLayout.kt:229)");
                }
                Modifier modifier5 = PaddingKt.padding-VpY3zN4$default(ClickableKt.clickable-XHw0xAI$default(SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(56), 0.0f, 2, (Object) null), false, (String) null, Role.m2246boximpl(Role.INSTANCE.m2253getButtono7Vup1c()), function0, 3, (Object) null), 0.0f, Dp.m2987constructorimpl(8), 1, (Object) null);
                Alignment.Vertical centerVertically5 = Alignment.Companion.getCenterVertically();
                Arrangement.Horizontal horizontal5 = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(12));
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 693286680, "CC(Row)P(2,1,3)99@5018L58,100@5081L130:Row.kt#2w3rfo");
                MeasurePolicy measurePolicyRowMeasurePolicy5 = RowKt.rowMeasurePolicy(horizontal5, centerVertically5, composerStartRestartGroup, 54);
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
                CompositionLocalMap currentCompositionLocalMap9 = composerStartRestartGroup.getCurrentCompositionLocalMap();
                Modifier modifierMaterializeModifier9 = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifier5);
                constructor = ComposeUiNode.INSTANCE.getConstructor();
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
                composer2 = Updater.constructor-impl(composerStartRestartGroup);
                Updater.set-impl(composer2, measurePolicyRowMeasurePolicy5, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                Updater.set-impl(composer2, currentCompositionLocalMap9, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                if (!composer2.getInserting()) {
                    composer2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                    composer2.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                } else {
                    composer2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                    composer2.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                }
                Updater.set-impl(composer2, modifierMaterializeModifier9, ComposeUiNode.INSTANCE.getSetModifier());
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -407840262, "C101@5126L9:Row.kt#2w3rfo");
                RowScope rowScope5 = RowScopeInstance.INSTANCE;
                IconKt.Icon-ww6aTOc(imageVector, (String) null, (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getPrimary-0d7_KjU(), composerStartRestartGroup, ((i8 >> 6) & 14) | 48, 4);
                Modifier modifierWeight$default5 = RowScope.weight$default(rowScope5, Modifier.Companion, 1.0f, false, 2, (Object) null);
                Arrangement.Vertical vertical5 = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(4));
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -483455358, "CC(Column)P(2,3,1)86@4330L61,87@4396L133:Column.kt#2w3rfo");
                MeasurePolicy measurePolicyColumnMeasurePolicy5 = ColumnKt.columnMeasurePolicy(vertical5, Alignment.Companion.getStart(), composerStartRestartGroup, 6);
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                currentCompositeKeyHash2 = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
                CompositionLocalMap currentCompositionLocalMap10 = composerStartRestartGroup.getCurrentCompositionLocalMap();
                Modifier modifierMaterializeModifier10 = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifierWeight$default5);
                constructor2 = ComposeUiNode.INSTANCE.getConstructor();
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                if (!(composerStartRestartGroup.getApplier() instanceof Applier)) {
                    ComposablesKt.invalidApplier();
                }
                composerStartRestartGroup.startReusableNode();
                if (composerStartRestartGroup.getInserting()) {
                    composerStartRestartGroup.createNode(constructor2);
                } else {
                    composerStartRestartGroup.useNode();
                }
                composer3 = Updater.constructor-impl(composerStartRestartGroup);
                Updater.set-impl(composer3, measurePolicyColumnMeasurePolicy5, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                Updater.set-impl(composer3, currentCompositionLocalMap10, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                setCompositeKeyHash2 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                if (!composer3.getInserting()) {
                    composer3.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                    composer3.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
                } else {
                    composer3.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                    composer3.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
                }
                Updater.set-impl(composer3, modifierMaterializeModifier10, ComposeUiNode.INSTANCE.getSetModifier());
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -384784025, "C88@4444L9:Column.kt#2w3rfo");
                ColumnScope columnScope5 = ColumnScopeInstance.INSTANCE;
                function5 = function4;
                TextKt.Text--4IGK_g(str, (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composerStartRestartGroup, MaterialTheme.$stable).getBodyLarge(), composerStartRestartGroup, i8 & 14, 0, 65534);
                composer4 = composerStartRestartGroup;
                composer4.startReplaceGroup(1139845552);
                if (str4 != null) {
                    TextKt.Text--4IGK_g(str4, (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer4, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer4, MaterialTheme.$stable).getBodySmall(), composer4, 0, 0, 65530);
                    Unit unit13 = Unit.INSTANCE;
                    Unit unit14 = Unit.INSTANCE;
                }
                composer4.endReplaceGroup();
                ComposerKt.sourceInformationMarkerEnd(composer4);
                composer4.endNode();
                ComposerKt.sourceInformationMarkerEnd(composer4);
                ComposerKt.sourceInformationMarkerEnd(composer4);
                ComposerKt.sourceInformationMarkerEnd(composer4);
                composer4.startReplaceGroup(-1971454887);
                if (function5 != null) {
                    function5.invoke(composer4, Integer.valueOf((i8 >> 12) & 14));
                    Unit unit15 = Unit.INSTANCE;
                }
                composer4.endReplaceGroup();
                IconKt.Icon-ww6aTOc(KeyboardArrowRightKt.getKeyboardArrowRight(Icons.AutoMirrored.Filled.INSTANCE), (String) null, (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer4, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), composer4, 48, 4);
                ComposerKt.sourceInformationMarkerEnd(composer4);
                composer4.endNode();
                ComposerKt.sourceInformationMarkerEnd(composer4);
                ComposerKt.sourceInformationMarkerEnd(composer4);
                ComposerKt.sourceInformationMarkerEnd(composer4);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                function6 = function5;
                str5 = str4;
            }
            scopeUpdateScopeEndRestartGroup = composer4.endRestartGroup();
            if (scopeUpdateScopeEndRestartGroup != null) {
                scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda5
                    public final Object invoke(Object obj, Object obj2) {
                        return ManagerLayoutKt.ManagerSettingRow$lambda$23(str, str5, imageVector, function0, function6, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                    }
                });
            }
        }
        i3 |= 24576;
        function3 = function2;
        i8 = i3;
        if ((i8 & 9363) == 9362) {
            if (i9 != 0) {
                str4 = null;
            } else {
                str4 = str3;
            }
            if (i6 != 0) {
                function4 = null;
            } else {
                function4 = function3;
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1673666654, i8, -1, "com.yefeng.majmax.hookprobe.manager.ManagerSettingRow (ManagerLayout.kt:229)");
            }
            Modifier modifier6 = PaddingKt.padding-VpY3zN4$default(ClickableKt.clickable-XHw0xAI$default(SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(56), 0.0f, 2, (Object) null), false, (String) null, Role.m2246boximpl(Role.INSTANCE.m2253getButtono7Vup1c()), function0, 3, (Object) null), 0.0f, Dp.m2987constructorimpl(8), 1, (Object) null);
            Alignment.Vertical centerVertically6 = Alignment.Companion.getCenterVertically();
            Arrangement.Horizontal horizontal6 = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(12));
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 693286680, "CC(Row)P(2,1,3)99@5018L58,100@5081L130:Row.kt#2w3rfo");
            MeasurePolicy measurePolicyRowMeasurePolicy6 = RowKt.rowMeasurePolicy(horizontal6, centerVertically6, composerStartRestartGroup, 54);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
            currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
            CompositionLocalMap currentCompositionLocalMap11 = composerStartRestartGroup.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier11 = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifier6);
            constructor = ComposeUiNode.INSTANCE.getConstructor();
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
            composer2 = Updater.constructor-impl(composerStartRestartGroup);
            Updater.set-impl(composer2, measurePolicyRowMeasurePolicy6, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
            Updater.set-impl(composer2, currentCompositionLocalMap11, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
            setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
            if (!composer2.getInserting()) {
                composer2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                composer2.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
            } else {
                composer2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                composer2.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
            }
            Updater.set-impl(composer2, modifierMaterializeModifier11, ComposeUiNode.INSTANCE.getSetModifier());
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -407840262, "C101@5126L9:Row.kt#2w3rfo");
            RowScope rowScope6 = RowScopeInstance.INSTANCE;
            IconKt.Icon-ww6aTOc(imageVector, (String) null, (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getPrimary-0d7_KjU(), composerStartRestartGroup, ((i8 >> 6) & 14) | 48, 4);
            Modifier modifierWeight$default6 = RowScope.weight$default(rowScope6, Modifier.Companion, 1.0f, false, 2, (Object) null);
            Arrangement.Vertical vertical6 = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(4));
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -483455358, "CC(Column)P(2,3,1)86@4330L61,87@4396L133:Column.kt#2w3rfo");
            MeasurePolicy measurePolicyColumnMeasurePolicy6 = ColumnKt.columnMeasurePolicy(vertical6, Alignment.Companion.getStart(), composerStartRestartGroup, 6);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
            currentCompositeKeyHash2 = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
            CompositionLocalMap currentCompositionLocalMap12 = composerStartRestartGroup.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier12 = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifierWeight$default6);
            constructor2 = ComposeUiNode.INSTANCE.getConstructor();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
            if (!(composerStartRestartGroup.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            composerStartRestartGroup.startReusableNode();
            if (composerStartRestartGroup.getInserting()) {
                composerStartRestartGroup.createNode(constructor2);
            } else {
                composerStartRestartGroup.useNode();
            }
            composer3 = Updater.constructor-impl(composerStartRestartGroup);
            Updater.set-impl(composer3, measurePolicyColumnMeasurePolicy6, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
            Updater.set-impl(composer3, currentCompositionLocalMap12, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
            setCompositeKeyHash2 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
            if (!composer3.getInserting()) {
                composer3.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                composer3.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
            } else {
                composer3.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                composer3.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
            }
            Updater.set-impl(composer3, modifierMaterializeModifier12, ComposeUiNode.INSTANCE.getSetModifier());
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -384784025, "C88@4444L9:Column.kt#2w3rfo");
            ColumnScope columnScope6 = ColumnScopeInstance.INSTANCE;
            function5 = function4;
            TextKt.Text--4IGK_g(str, (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composerStartRestartGroup, MaterialTheme.$stable).getBodyLarge(), composerStartRestartGroup, i8 & 14, 0, 65534);
            composer4 = composerStartRestartGroup;
            composer4.startReplaceGroup(1139845552);
            if (str4 != null) {
                TextKt.Text--4IGK_g(str4, (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer4, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer4, MaterialTheme.$stable).getBodySmall(), composer4, 0, 0, 65530);
                Unit unit16 = Unit.INSTANCE;
                Unit unit17 = Unit.INSTANCE;
            }
            composer4.endReplaceGroup();
            ComposerKt.sourceInformationMarkerEnd(composer4);
            composer4.endNode();
            ComposerKt.sourceInformationMarkerEnd(composer4);
            ComposerKt.sourceInformationMarkerEnd(composer4);
            ComposerKt.sourceInformationMarkerEnd(composer4);
            composer4.startReplaceGroup(-1971454887);
            if (function5 != null) {
                function5.invoke(composer4, Integer.valueOf((i8 >> 12) & 14));
                Unit unit18 = Unit.INSTANCE;
            }
            composer4.endReplaceGroup();
            IconKt.Icon-ww6aTOc(KeyboardArrowRightKt.getKeyboardArrowRight(Icons.AutoMirrored.Filled.INSTANCE), (String) null, (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer4, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), composer4, 48, 4);
            ComposerKt.sourceInformationMarkerEnd(composer4);
            composer4.endNode();
            ComposerKt.sourceInformationMarkerEnd(composer4);
            ComposerKt.sourceInformationMarkerEnd(composer4);
            ComposerKt.sourceInformationMarkerEnd(composer4);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
            function6 = function5;
            str5 = str4;
        } else {
            if (i9 != 0) {
                str4 = null;
            } else {
                str4 = str3;
            }
            if (i6 != 0) {
                function4 = null;
            } else {
                function4 = function3;
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1673666654, i8, -1, "com.yefeng.majmax.hookprobe.manager.ManagerSettingRow (ManagerLayout.kt:229)");
            }
            Modifier modifier7 = PaddingKt.padding-VpY3zN4$default(ClickableKt.clickable-XHw0xAI$default(SizeKt.heightIn-VpY3zN4$default(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), Dp.m2987constructorimpl(56), 0.0f, 2, (Object) null), false, (String) null, Role.m2246boximpl(Role.INSTANCE.m2253getButtono7Vup1c()), function0, 3, (Object) null), 0.0f, Dp.m2987constructorimpl(8), 1, (Object) null);
            Alignment.Vertical centerVertically7 = Alignment.Companion.getCenterVertically();
            Arrangement.Horizontal horizontal7 = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(12));
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 693286680, "CC(Row)P(2,1,3)99@5018L58,100@5081L130:Row.kt#2w3rfo");
            MeasurePolicy measurePolicyRowMeasurePolicy7 = RowKt.rowMeasurePolicy(horizontal7, centerVertically7, composerStartRestartGroup, 54);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
            currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
            CompositionLocalMap currentCompositionLocalMap13 = composerStartRestartGroup.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier13 = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifier7);
            constructor = ComposeUiNode.INSTANCE.getConstructor();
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
            composer2 = Updater.constructor-impl(composerStartRestartGroup);
            Updater.set-impl(composer2, measurePolicyRowMeasurePolicy7, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
            Updater.set-impl(composer2, currentCompositionLocalMap13, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
            setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
            if (!composer2.getInserting()) {
                composer2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                composer2.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
            } else {
                composer2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                composer2.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
            }
            Updater.set-impl(composer2, modifierMaterializeModifier13, ComposeUiNode.INSTANCE.getSetModifier());
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -407840262, "C101@5126L9:Row.kt#2w3rfo");
            RowScope rowScope7 = RowScopeInstance.INSTANCE;
            IconKt.Icon-ww6aTOc(imageVector, (String) null, (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composerStartRestartGroup, MaterialTheme.$stable).getPrimary-0d7_KjU(), composerStartRestartGroup, ((i8 >> 6) & 14) | 48, 4);
            Modifier modifierWeight$default7 = RowScope.weight$default(rowScope7, Modifier.Companion, 1.0f, false, 2, (Object) null);
            Arrangement.Vertical vertical7 = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(4));
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -483455358, "CC(Column)P(2,3,1)86@4330L61,87@4396L133:Column.kt#2w3rfo");
            MeasurePolicy measurePolicyColumnMeasurePolicy7 = ColumnKt.columnMeasurePolicy(vertical7, Alignment.Companion.getStart(), composerStartRestartGroup, 6);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
            currentCompositeKeyHash2 = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
            CompositionLocalMap currentCompositionLocalMap14 = composerStartRestartGroup.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier14 = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifierWeight$default7);
            constructor2 = ComposeUiNode.INSTANCE.getConstructor();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
            if (!(composerStartRestartGroup.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            composerStartRestartGroup.startReusableNode();
            if (composerStartRestartGroup.getInserting()) {
                composerStartRestartGroup.createNode(constructor2);
            } else {
                composerStartRestartGroup.useNode();
            }
            composer3 = Updater.constructor-impl(composerStartRestartGroup);
            Updater.set-impl(composer3, measurePolicyColumnMeasurePolicy7, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
            Updater.set-impl(composer3, currentCompositionLocalMap14, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
            setCompositeKeyHash2 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
            if (!composer3.getInserting()) {
                composer3.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                composer3.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
            } else {
                composer3.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                composer3.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
            }
            Updater.set-impl(composer3, modifierMaterializeModifier14, ComposeUiNode.INSTANCE.getSetModifier());
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -384784025, "C88@4444L9:Column.kt#2w3rfo");
            ColumnScope columnScope7 = ColumnScopeInstance.INSTANCE;
            function5 = function4;
            TextKt.Text--4IGK_g(str, (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composerStartRestartGroup, MaterialTheme.$stable).getBodyLarge(), composerStartRestartGroup, i8 & 14, 0, 65534);
            composer4 = composerStartRestartGroup;
            composer4.startReplaceGroup(1139845552);
            if (str4 != null) {
                TextKt.Text--4IGK_g(str4, (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer4, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer4, MaterialTheme.$stable).getBodySmall(), composer4, 0, 0, 65530);
                Unit unit19 = Unit.INSTANCE;
                Unit unit110 = Unit.INSTANCE;
            }
            composer4.endReplaceGroup();
            ComposerKt.sourceInformationMarkerEnd(composer4);
            composer4.endNode();
            ComposerKt.sourceInformationMarkerEnd(composer4);
            ComposerKt.sourceInformationMarkerEnd(composer4);
            ComposerKt.sourceInformationMarkerEnd(composer4);
            composer4.startReplaceGroup(-1971454887);
            if (function5 != null) {
                function5.invoke(composer4, Integer.valueOf((i8 >> 12) & 14));
                Unit unit111 = Unit.INSTANCE;
            }
            composer4.endReplaceGroup();
            IconKt.Icon-ww6aTOc(KeyboardArrowRightKt.getKeyboardArrowRight(Icons.AutoMirrored.Filled.INSTANCE), (String) null, (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer4, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), composer4, 48, 4);
            ComposerKt.sourceInformationMarkerEnd(composer4);
            composer4.endNode();
            ComposerKt.sourceInformationMarkerEnd(composer4);
            ComposerKt.sourceInformationMarkerEnd(composer4);
            ComposerKt.sourceInformationMarkerEnd(composer4);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
            function6 = function5;
            str5 = str4;
        }
        scopeUpdateScopeEndRestartGroup = composer4.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda5
                public final Object invoke(Object obj, Object obj2) {
                    return ManagerLayoutKt.ManagerSettingRow$lambda$23(str, str5, imageVector, function0, function6, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    /* JADX WARN: Code duplicated, block: B:36:0x0069  */
    /* JADX WARN: Code duplicated, block: B:37:0x006c  */
    /* JADX WARN: Code duplicated, block: B:39:0x0070  */
    /* JADX WARN: Code duplicated, block: B:41:0x0078  */
    /* JADX WARN: Code duplicated, block: B:42:0x007b  */
    /* JADX WARN: Code duplicated, block: B:47:0x0085  */
    /* JADX WARN: Code duplicated, block: B:48:0x0088  */
    /* JADX WARN: Code duplicated, block: B:50:0x008c  */
    /* JADX WARN: Code duplicated, block: B:52:0x0092  */
    /* JADX WARN: Code duplicated, block: B:53:0x0095  */
    /* JADX WARN: Code duplicated, block: B:57:0x009e  */
    /* JADX WARN: Code duplicated, block: B:61:0x00ac A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:62:0x00ae  */
    /* JADX WARN: Code duplicated, block: B:63:0x00b4  */
    /* JADX WARN: Code duplicated, block: B:65:0x00b7  */
    /* JADX WARN: Code duplicated, block: B:66:0x00ba  */
    /* JADX WARN: Code duplicated, block: B:69:0x00c1  */
    /* JADX WARN: Code duplicated, block: B:71:0x00c9  */
    /* JADX WARN: Code duplicated, block: B:72:0x00e2  */
    /* JADX WARN: Code duplicated, block: B:75:0x0108  */
    /* JADX WARN: Code duplicated, block: B:79:0x0113  */
    /* JADX WARN: Code duplicated, block: B:81:? A[RETURN, SYNTHETIC] */
    public static final void ManagerModeButton(final boolean z, final Function0<Unit> function0, Modifier modifier, boolean z2, final Function3<? super RowScope, ? super Composer, ? super Integer, Unit> function3, Composer composer, final int i, final int i2) {
        int i3;
        Modifier modifier2;
        int i4;
        boolean z3;
        int i5;
        int i6;
        Modifier modifier3;
        boolean z4;
        final Modifier modifier4;
        final boolean z5;
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup;
        Intrinsics.checkNotNullParameter(function0, "onClick");
        Intrinsics.checkNotNullParameter(function3, "content");
        Composer composerStartRestartGroup = composer.startRestartGroup(1763386281);
        if ((i2 & 1) != 0) {
            i3 = i | 6;
        } else if ((i & 6) == 0) {
            i3 = (composerStartRestartGroup.changed(z) ? 4 : 2) | i;
        } else {
            i3 = i;
        }
        if ((i2 & 2) != 0) {
            i3 |= 48;
        } else if ((i & 48) == 0) {
            i3 |= composerStartRestartGroup.changedInstance(function0) ? 32 : 16;
        }
        int i7 = i2 & 4;
        if (i7 == 0) {
            if ((i & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                modifier2 = modifier;
                i3 |= composerStartRestartGroup.changed(modifier2) ? 256 : 128;
            }
            i4 = i2 & 8;
            if (i4 != 0) {
                if ((i & 3072) == 0) {
                    z3 = z2;
                    if (composerStartRestartGroup.changed(z3)) {
                        i5 = 2048;
                    } else {
                        i5 = 1024;
                    }
                    i3 |= i5;
                }
                if ((i2 & 16) != 0) {
                    i3 |= 24576;
                } else if ((i & 24576) == 0) {
                    if (composerStartRestartGroup.changedInstance(function3)) {
                        i6 = 16384;
                    } else {
                        i6 = 8192;
                    }
                    i3 |= i6;
                }
                if ((i3 & 9363) == 9362 || !composerStartRestartGroup.getSkipping()) {
                    if (i7 != 0) {
                        modifier3 = (Modifier) Modifier.Companion;
                    } else {
                        modifier3 = modifier2;
                    }
                    if (i4 != 0) {
                        z4 = true;
                    } else {
                        z4 = z3;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(1763386281, i3, -1, "com.yefeng.majmax.hookprobe.manager.ManagerModeButton (ManagerLayout.kt:247)");
                    }
                    if (z) {
                        composerStartRestartGroup.startReplaceGroup(579678863);
                        ManagerButton(function0, modifier3, z4, function3, composerStartRestartGroup, (i3 >> 3) & 8190, 0);
                        composerStartRestartGroup.endReplaceGroup();
                    } else {
                        composerStartRestartGroup.startReplaceGroup(579680801);
                        ManagerOutlinedButton(function0, modifier3, z4, false, function3, composerStartRestartGroup, ((i3 >> 3) & 1022) | (i3 & 57344), 8);
                        composerStartRestartGroup.endReplaceGroup();
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    modifier4 = modifier3;
                    z5 = z4;
                } else {
                    composerStartRestartGroup.skipToGroupEnd();
                    modifier4 = modifier2;
                    z5 = z3;
                }
                scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda1
                        public final Object invoke(Object obj, Object obj2) {
                            return ManagerLayoutKt.ManagerModeButton$lambda$24(z, function0, modifier4, z5, function3, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                        }
                    });
                }
            }
            i3 |= 3072;
            z3 = z2;
            if ((i2 & 16) != 0) {
                i3 |= 24576;
            } else if ((i & 24576) == 0) {
                if (composerStartRestartGroup.changedInstance(function3)) {
                    i6 = 16384;
                } else {
                    i6 = 8192;
                }
                i3 |= i6;
            }
            if ((i3 & 9363) == 9362) {
                if (i7 != 0) {
                    modifier3 = (Modifier) Modifier.Companion;
                } else {
                    modifier3 = modifier2;
                }
                if (i4 != 0) {
                    z4 = true;
                } else {
                    z4 = z3;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(1763386281, i3, -1, "com.yefeng.majmax.hookprobe.manager.ManagerModeButton (ManagerLayout.kt:247)");
                }
                if (z) {
                    composerStartRestartGroup.startReplaceGroup(579678863);
                    ManagerButton(function0, modifier3, z4, function3, composerStartRestartGroup, (i3 >> 3) & 8190, 0);
                    composerStartRestartGroup.endReplaceGroup();
                } else {
                    composerStartRestartGroup.startReplaceGroup(579680801);
                    ManagerOutlinedButton(function0, modifier3, z4, false, function3, composerStartRestartGroup, ((i3 >> 3) & 1022) | (i3 & 57344), 8);
                    composerStartRestartGroup.endReplaceGroup();
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                modifier4 = modifier3;
                z5 = z4;
            } else {
                if (i7 != 0) {
                    modifier3 = (Modifier) Modifier.Companion;
                } else {
                    modifier3 = modifier2;
                }
                if (i4 != 0) {
                    z4 = true;
                } else {
                    z4 = z3;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(1763386281, i3, -1, "com.yefeng.majmax.hookprobe.manager.ManagerModeButton (ManagerLayout.kt:247)");
                }
                if (z) {
                    composerStartRestartGroup.startReplaceGroup(579678863);
                    ManagerButton(function0, modifier3, z4, function3, composerStartRestartGroup, (i3 >> 3) & 8190, 0);
                    composerStartRestartGroup.endReplaceGroup();
                } else {
                    composerStartRestartGroup.startReplaceGroup(579680801);
                    ManagerOutlinedButton(function0, modifier3, z4, false, function3, composerStartRestartGroup, ((i3 >> 3) & 1022) | (i3 & 57344), 8);
                    composerStartRestartGroup.endReplaceGroup();
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                modifier4 = modifier3;
                z5 = z4;
            }
            scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
            if (scopeUpdateScopeEndRestartGroup != null) {
                scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda1
                    public final Object invoke(Object obj, Object obj2) {
                        return ManagerLayoutKt.ManagerModeButton$lambda$24(z, function0, modifier4, z5, function3, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                    }
                });
            }
        }
        i3 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
        modifier2 = modifier;
        i4 = i2 & 8;
        if (i4 != 0) {
            if ((i & 3072) == 0) {
                z3 = z2;
                if (composerStartRestartGroup.changed(z3)) {
                    i5 = 2048;
                } else {
                    i5 = 1024;
                }
                i3 |= i5;
            }
            if ((i2 & 16) != 0) {
                i3 |= 24576;
            } else if ((i & 24576) == 0) {
                if (composerStartRestartGroup.changedInstance(function3)) {
                    i6 = 16384;
                } else {
                    i6 = 8192;
                }
                i3 |= i6;
            }
            if ((i3 & 9363) == 9362) {
                if (i7 != 0) {
                    modifier3 = (Modifier) Modifier.Companion;
                } else {
                    modifier3 = modifier2;
                }
                if (i4 != 0) {
                    z4 = true;
                } else {
                    z4 = z3;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(1763386281, i3, -1, "com.yefeng.majmax.hookprobe.manager.ManagerModeButton (ManagerLayout.kt:247)");
                }
                if (z) {
                    composerStartRestartGroup.startReplaceGroup(579678863);
                    ManagerButton(function0, modifier3, z4, function3, composerStartRestartGroup, (i3 >> 3) & 8190, 0);
                    composerStartRestartGroup.endReplaceGroup();
                } else {
                    composerStartRestartGroup.startReplaceGroup(579680801);
                    ManagerOutlinedButton(function0, modifier3, z4, false, function3, composerStartRestartGroup, ((i3 >> 3) & 1022) | (i3 & 57344), 8);
                    composerStartRestartGroup.endReplaceGroup();
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                modifier4 = modifier3;
                z5 = z4;
            } else {
                if (i7 != 0) {
                    modifier3 = (Modifier) Modifier.Companion;
                } else {
                    modifier3 = modifier2;
                }
                if (i4 != 0) {
                    z4 = true;
                } else {
                    z4 = z3;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(1763386281, i3, -1, "com.yefeng.majmax.hookprobe.manager.ManagerModeButton (ManagerLayout.kt:247)");
                }
                if (z) {
                    composerStartRestartGroup.startReplaceGroup(579678863);
                    ManagerButton(function0, modifier3, z4, function3, composerStartRestartGroup, (i3 >> 3) & 8190, 0);
                    composerStartRestartGroup.endReplaceGroup();
                } else {
                    composerStartRestartGroup.startReplaceGroup(579680801);
                    ManagerOutlinedButton(function0, modifier3, z4, false, function3, composerStartRestartGroup, ((i3 >> 3) & 1022) | (i3 & 57344), 8);
                    composerStartRestartGroup.endReplaceGroup();
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                modifier4 = modifier3;
                z5 = z4;
            }
            scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
            if (scopeUpdateScopeEndRestartGroup != null) {
                scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda1
                    public final Object invoke(Object obj, Object obj2) {
                        return ManagerLayoutKt.ManagerModeButton$lambda$24(z, function0, modifier4, z5, function3, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                    }
                });
            }
        }
        i3 |= 3072;
        z3 = z2;
        if ((i2 & 16) != 0) {
            i3 |= 24576;
        } else if ((i & 24576) == 0) {
            if (composerStartRestartGroup.changedInstance(function3)) {
                i6 = 16384;
            } else {
                i6 = 8192;
            }
            i3 |= i6;
        }
        if ((i3 & 9363) == 9362) {
            if (i7 != 0) {
                modifier3 = (Modifier) Modifier.Companion;
            } else {
                modifier3 = modifier2;
            }
            if (i4 != 0) {
                z4 = true;
            } else {
                z4 = z3;
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1763386281, i3, -1, "com.yefeng.majmax.hookprobe.manager.ManagerModeButton (ManagerLayout.kt:247)");
            }
            if (z) {
                composerStartRestartGroup.startReplaceGroup(579678863);
                ManagerButton(function0, modifier3, z4, function3, composerStartRestartGroup, (i3 >> 3) & 8190, 0);
                composerStartRestartGroup.endReplaceGroup();
            } else {
                composerStartRestartGroup.startReplaceGroup(579680801);
                ManagerOutlinedButton(function0, modifier3, z4, false, function3, composerStartRestartGroup, ((i3 >> 3) & 1022) | (i3 & 57344), 8);
                composerStartRestartGroup.endReplaceGroup();
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
            modifier4 = modifier3;
            z5 = z4;
        } else {
            if (i7 != 0) {
                modifier3 = (Modifier) Modifier.Companion;
            } else {
                modifier3 = modifier2;
            }
            if (i4 != 0) {
                z4 = true;
            } else {
                z4 = z3;
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1763386281, i3, -1, "com.yefeng.majmax.hookprobe.manager.ManagerModeButton (ManagerLayout.kt:247)");
            }
            if (z) {
                composerStartRestartGroup.startReplaceGroup(579678863);
                ManagerButton(function0, modifier3, z4, function3, composerStartRestartGroup, (i3 >> 3) & 8190, 0);
                composerStartRestartGroup.endReplaceGroup();
            } else {
                composerStartRestartGroup.startReplaceGroup(579680801);
                ManagerOutlinedButton(function0, modifier3, z4, false, function3, composerStartRestartGroup, ((i3 >> 3) & 1022) | (i3 & 57344), 8);
                composerStartRestartGroup.endReplaceGroup();
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
            modifier4 = modifier3;
            z5 = z4;
        }
        scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$$ExternalSyntheticLambda1
                public final Object invoke(Object obj, Object obj2) {
                    return ManagerLayoutKt.ManagerModeButton$lambda$24(z, function0, modifier4, z5, function3, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float ManagerDisclosure_3IgeMak$lambda$14(State<Float> state) {
        return ((Number) state.getValue()).floatValue();
    }
}
