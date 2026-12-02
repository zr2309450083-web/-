package com.yefeng.majmax.hookprobe.manager;

import kotlin.Metadata;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.math.MathKt;

/* JADX INFO: compiled from: HandCoordinateMapper.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0006\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0002\bÁ\u0002\u0018\u00002\u00020\u0001:\u0001\u000fB\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007J,\u0010\b\u001a\u0010\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\n\u0018\u00010\t2\u0006\u0010\u000b\u001a\u00020\n2\u0006\u0010\f\u001a\u00020\n2\u0006\u0010\u0006\u001a\u00020\u0007J,\u0010\r\u001a\u0010\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e\u0018\u00010\t2\u0006\u0010\u000b\u001a\u00020\n2\u0006\u0010\f\u001a\u00020\n2\u0006\u0010\u0006\u001a\u00020\u0007¨\u0006\u0010"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper;", "", "<init>", "()V", "isUsable", "", "m", "Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;", "toLocal", "Lkotlin/Pair;", "", "nx", "ny", "toLocalPx", "", "Mapping", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class HandCoordinateMapper {
    public static final int $stable = 0;
    public static final HandCoordinateMapper INSTANCE = new HandCoordinateMapper();

    private HandCoordinateMapper() {
    }

    /* JADX INFO: compiled from: HandCoordinateMapper.kt */
    @Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u001c\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\b\u0087\b\u0018\u00002\u00020\u0001BG\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\b\u001a\u00020\u0003\u0012\u0006\u0010\t\u001a\u00020\u0003\u0012\u0006\u0010\n\u001a\u00020\u0003¢\u0006\u0004\b\u000b\u0010\fJ\t\u0010\u0016\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0017\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0018\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0019\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001a\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001b\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001c\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001d\u001a\u00020\u0003HÆ\u0003JY\u0010\u001e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u00032\b\b\u0002\u0010\u0007\u001a\u00020\u00032\b\b\u0002\u0010\b\u001a\u00020\u00032\b\b\u0002\u0010\t\u001a\u00020\u00032\b\b\u0002\u0010\n\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u001f\u001a\u00020 2\b\u0010!\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\"\u001a\u00020\u0003HÖ\u0001J\t\u0010#\u001a\u00020$HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u000eR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u000eR\u0011\u0010\u0007\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u000eR\u0011\u0010\b\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u000eR\u0011\u0010\t\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u000eR\u0011\u0010\n\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u000e¨\u0006%"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;", "", "sourceW", "", "sourceH", "viewportLeft", "viewportTop", "viewportW", "viewportH", "frameOriginX", "frameOriginY", "<init>", "(IIIIIIII)V", "getSourceW", "()I", "getSourceH", "getViewportLeft", "getViewportTop", "getViewportW", "getViewportH", "getFrameOriginX", "getFrameOriginY", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "copy", "equals", "", "other", "hashCode", "toString", "", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final /* data */ class Mapping {
        public static final int $stable = 0;
        private final int frameOriginX;
        private final int frameOriginY;
        private final int sourceH;
        private final int sourceW;
        private final int viewportH;
        private final int viewportLeft;
        private final int viewportTop;
        private final int viewportW;

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final int getSourceW() {
            return this.sourceW;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final int getSourceH() {
            return this.sourceH;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final int getViewportLeft() {
            return this.viewportLeft;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final int getViewportTop() {
            return this.viewportTop;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final int getViewportW() {
            return this.viewportW;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final int getViewportH() {
            return this.viewportH;
        }

        /* JADX INFO: renamed from: component7, reason: from getter */
        public final int getFrameOriginX() {
            return this.frameOriginX;
        }

        /* JADX INFO: renamed from: component8, reason: from getter */
        public final int getFrameOriginY() {
            return this.frameOriginY;
        }

        public final Mapping copy(int sourceW, int sourceH, int viewportLeft, int viewportTop, int viewportW, int viewportH, int frameOriginX, int frameOriginY) {
            return new Mapping(sourceW, sourceH, viewportLeft, viewportTop, viewportW, viewportH, frameOriginX, frameOriginY);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Mapping)) {
                return false;
            }
            Mapping mapping = (Mapping) other;
            return this.sourceW == mapping.sourceW && this.sourceH == mapping.sourceH && this.viewportLeft == mapping.viewportLeft && this.viewportTop == mapping.viewportTop && this.viewportW == mapping.viewportW && this.viewportH == mapping.viewportH && this.frameOriginX == mapping.frameOriginX && this.frameOriginY == mapping.frameOriginY;
        }

        public int hashCode() {
            return (((((((((((((Integer.hashCode(this.sourceW) * 31) + Integer.hashCode(this.sourceH)) * 31) + Integer.hashCode(this.viewportLeft)) * 31) + Integer.hashCode(this.viewportTop)) * 31) + Integer.hashCode(this.viewportW)) * 31) + Integer.hashCode(this.viewportH)) * 31) + Integer.hashCode(this.frameOriginX)) * 31) + Integer.hashCode(this.frameOriginY);
        }

        public String toString() {
            return "Mapping(sourceW=" + this.sourceW + ", sourceH=" + this.sourceH + ", viewportLeft=" + this.viewportLeft + ", viewportTop=" + this.viewportTop + ", viewportW=" + this.viewportW + ", viewportH=" + this.viewportH + ", frameOriginX=" + this.frameOriginX + ", frameOriginY=" + this.frameOriginY + ")";
        }

        public Mapping(int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
            this.sourceW = i;
            this.sourceH = i2;
            this.viewportLeft = i3;
            this.viewportTop = i4;
            this.viewportW = i5;
            this.viewportH = i6;
            this.frameOriginX = i7;
            this.frameOriginY = i8;
        }

        public final int getSourceW() {
            return this.sourceW;
        }

        public final int getSourceH() {
            return this.sourceH;
        }

        public final int getViewportLeft() {
            return this.viewportLeft;
        }

        public final int getViewportTop() {
            return this.viewportTop;
        }

        public final int getViewportW() {
            return this.viewportW;
        }

        public final int getViewportH() {
            return this.viewportH;
        }

        public final int getFrameOriginX() {
            return this.frameOriginX;
        }

        public final int getFrameOriginY() {
            return this.frameOriginY;
        }
    }

    public final boolean isUsable(Mapping m) {
        Intrinsics.checkNotNullParameter(m, "m");
        return m.getSourceW() > 0 && m.getSourceH() > 0 && m.getViewportW() > 0 && m.getViewportH() > 0;
    }

    public final Pair<Double, Double> toLocal(double nx, double ny, Mapping m) {
        Intrinsics.checkNotNullParameter(m, "m");
        if (!isUsable(m)) {
            return null;
        }
        double viewportW = ((double) m.getViewportW()) / ((double) m.getSourceW());
        double viewportH = ((double) m.getViewportH()) / ((double) m.getSourceH());
        return TuplesKt.to(Double.valueOf((((nx * ((double) m.getSourceW())) * viewportW) + ((double) m.getViewportLeft())) - ((double) m.getFrameOriginX())), Double.valueOf((((ny * ((double) m.getSourceH())) * viewportH) + ((double) m.getViewportTop())) - ((double) m.getFrameOriginY())));
    }

    public final Pair<Integer, Integer> toLocalPx(double nx, double ny, Mapping m) {
        Intrinsics.checkNotNullParameter(m, "m");
        Pair<Double, Double> local = toLocal(nx, ny, m);
        if (local == null) {
            return null;
        }
        return TuplesKt.to(Integer.valueOf(MathKt.roundToInt(local.getFirst().doubleValue())), Integer.valueOf(MathKt.roundToInt(local.getSecond().doubleValue())));
    }
}
