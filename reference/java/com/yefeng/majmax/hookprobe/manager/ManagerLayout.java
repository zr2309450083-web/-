package com.yefeng.majmax.hookprobe.manager;

import androidx.compose.foundation.shape.RoundedCornerShape;
import androidx.compose.foundation.shape.RoundedCornerShapeKt;
import androidx.compose.ui.unit.Dp;
import kotlin.Metadata;

/* JADX INFO: compiled from: ManagerLayout.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u000e\n\u0002\u0018\u0002\n\u0002\b\u0005\bÁ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003R\u0013\u0010\u0004\u001a\u00020\u0005¢\u0006\n\n\u0002\u0010\b\u001a\u0004\b\u0006\u0010\u0007R\u0013\u0010\t\u001a\u00020\u0005¢\u0006\n\n\u0002\u0010\b\u001a\u0004\b\n\u0010\u0007R\u0013\u0010\u000b\u001a\u00020\u0005¢\u0006\n\n\u0002\u0010\b\u001a\u0004\b\f\u0010\u0007R\u0013\u0010\r\u001a\u00020\u0005¢\u0006\n\n\u0002\u0010\b\u001a\u0004\b\u000e\u0010\u0007R\u0013\u0010\u000f\u001a\u00020\u0005¢\u0006\n\n\u0002\u0010\b\u001a\u0004\b\u0010\u0010\u0007R\u0013\u0010\u0011\u001a\u00020\u0005¢\u0006\n\n\u0002\u0010\b\u001a\u0004\b\u0012\u0010\u0007R\u0011\u0010\u0013\u001a\u00020\u0014¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0016R\u0011\u0010\u0017\u001a\u00020\u0014¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0016¨\u0006\u0019"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/ManagerLayout;", "", "<init>", "()V", "pagePadding", "Landroidx/compose/ui/unit/Dp;", "getPagePadding-D9Ej5fM", "()F", "F", "cardPadding", "getCardPadding-D9Ej5fM", "sectionGap", "getSectionGap-D9Ej5fM", "contentGap", "getContentGap-D9Ej5fM", "actionGap", "getActionGap-D9Ej5fM", "maxContentWidth", "getMaxContentWidth-D9Ej5fM", "cardShape", "Landroidx/compose/foundation/shape/RoundedCornerShape;", "getCardShape", "()Landroidx/compose/foundation/shape/RoundedCornerShape;", "buttonShape", "getButtonShape", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class ManagerLayout {
    public static final int $stable = 0;
    private static final RoundedCornerShape buttonShape;
    private static final float cardPadding;
    private static final float pagePadding;
    private static final float sectionGap;
    public static final ManagerLayout INSTANCE = new ManagerLayout();
    private static final float contentGap = Dp.m2987constructorimpl(12);
    private static final float actionGap = Dp.m2987constructorimpl(8);
    private static final float maxContentWidth = Dp.m2987constructorimpl(640);
    private static final RoundedCornerShape cardShape = RoundedCornerShapeKt.RoundedCornerShape-0680j_4(Dp.m2987constructorimpl(24));

    private ManagerLayout() {
    }

    /* JADX INFO: renamed from: getPagePadding-D9Ej5fM, reason: not valid java name */
    public final float m3554getPagePaddingD9Ej5fM() {
        return pagePadding;
    }

    /* JADX INFO: renamed from: getCardPadding-D9Ej5fM, reason: not valid java name */
    public final float m3551getCardPaddingD9Ej5fM() {
        return cardPadding;
    }

    /* JADX INFO: renamed from: getSectionGap-D9Ej5fM, reason: not valid java name */
    public final float m3555getSectionGapD9Ej5fM() {
        return sectionGap;
    }

    /* JADX INFO: renamed from: getContentGap-D9Ej5fM, reason: not valid java name */
    public final float m3552getContentGapD9Ej5fM() {
        return contentGap;
    }

    /* JADX INFO: renamed from: getActionGap-D9Ej5fM, reason: not valid java name */
    public final float m3550getActionGapD9Ej5fM() {
        return actionGap;
    }

    /* JADX INFO: renamed from: getMaxContentWidth-D9Ej5fM, reason: not valid java name */
    public final float m3553getMaxContentWidthD9Ej5fM() {
        return maxContentWidth;
    }

    public final RoundedCornerShape getCardShape() {
        return cardShape;
    }

    public final RoundedCornerShape getButtonShape() {
        return buttonShape;
    }

    static {
        float f = 16;
        pagePadding = Dp.m2987constructorimpl(f);
        cardPadding = Dp.m2987constructorimpl(f);
        sectionGap = Dp.m2987constructorimpl(f);
        buttonShape = RoundedCornerShapeKt.RoundedCornerShape-0680j_4(Dp.m2987constructorimpl(f));
    }
}
