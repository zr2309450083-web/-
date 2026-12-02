package com.yefeng.majmax.hookprobe.manager;

import androidx.compose.foundation.layout.RowScope;
import androidx.compose.material.icons.Icons;
import androidx.compose.material.icons.filled.ExpandMoreKt;
import androidx.compose.material3.IconKt;
import androidx.compose.material3.TextKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.State;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.graphics.GraphicsLayerModifierKt;
import androidx.compose.ui.graphics.GraphicsLayerScope;
import androidx.compose.ui.graphics.vector.ImageVector;
import androidx.compose.ui.text.TextStyle;
import androidx.compose.ui.text.font.FontFamily;
import androidx.compose.ui.text.font.FontStyle;
import androidx.compose.ui.text.font.FontWeight;
import androidx.compose.ui.text.style.TextAlign;
import androidx.compose.ui.text.style.TextDecoration;
import androidx.profileinstaller.ProfileVerifier;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ManagerLayout.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
final class ManagerLayoutKt$ManagerDisclosure$1$2 implements Function3<RowScope, Composer, Integer, Unit> {
    final /* synthetic */ State<Float> $angle$delegate;
    final /* synthetic */ long $labelColor;
    final /* synthetic */ String $title;

    ManagerLayoutKt$ManagerDisclosure$1$2(String str, long j, State<Float> state) {
        this.$title = str;
        this.$labelColor = j;
        this.$angle$delegate = state;
    }

    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
        invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
        return Unit.INSTANCE;
    }

    public final void invoke(RowScope rowScope, Composer composer, int i) {
        int i2;
        Intrinsics.checkNotNullParameter(rowScope, "$this$TextButton");
        if ((i & 6) == 0) {
            i2 = i | (composer.changed(rowScope) ? 4 : 2);
        } else {
            i2 = i;
        }
        if ((i2 & 19) == 18 && composer.getSkipping()) {
            composer.skipToGroupEnd();
            return;
        }
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventStart(1485051735, i2, -1, "com.yefeng.majmax.hookprobe.manager.ManagerDisclosure.<anonymous>.<anonymous> (ManagerLayout.kt:194)");
        }
        TextKt.Text--4IGK_g(this.$title, RowScope.weight$default(rowScope, Modifier.Companion, 1.0f, false, 2, (Object) null), this.$labelColor, 0L, (FontStyle) null, FontWeight.INSTANCE.getMedium(), (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer, ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE, 0, 131032);
        ImageVector expandMore = ExpandMoreKt.getExpandMore(Icons.INSTANCE.getDefault());
        Modifier modifier = Modifier.Companion;
        composer.startReplaceGroup(-1654069688);
        boolean zChanged = composer.changed(this.$angle$delegate);
        final State<Float> state = this.$angle$delegate;
        Object objRememberedValue = composer.rememberedValue();
        if (zChanged || objRememberedValue == Composer.Companion.getEmpty()) {
            objRememberedValue = new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.ManagerLayoutKt$ManagerDisclosure$1$2$$ExternalSyntheticLambda0
                public final Object invoke(Object obj) {
                    return ManagerLayoutKt$ManagerDisclosure$1$2.invoke$lambda$1$lambda$0(state, (GraphicsLayerScope) obj);
                }
            };
            composer.updateRememberedValue(objRememberedValue);
        }
        composer.endReplaceGroup();
        IconKt.Icon-ww6aTOc(expandMore, (String) null, GraphicsLayerModifierKt.graphicsLayer(modifier, (Function1) objRememberedValue), this.$labelColor, composer, 48, 0);
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventEnd();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$1$lambda$0(State state, GraphicsLayerScope graphicsLayerScope) {
        Intrinsics.checkNotNullParameter(graphicsLayerScope, "$this$graphicsLayer");
        graphicsLayerScope.setRotationZ(ManagerLayoutKt.ManagerDisclosure_3IgeMak$lambda$14(state));
        return Unit.INSTANCE;
    }
}
