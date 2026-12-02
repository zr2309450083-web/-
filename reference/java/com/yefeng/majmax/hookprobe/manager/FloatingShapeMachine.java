package com.yefeng.majmax.hookprobe.manager;

import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: AiFloatingStyle.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0010\t\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0006\b\u0001\u0018\u0000 \u001d2\u00020\u0001:\u0001\u001dB\u0011\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u000e\u0010\u0016\u001a\u00020\u00032\u0006\u0010\u0017\u001a\u00020\u0018J\u0010\u0010\u0019\u001a\u00020\u00032\u0006\u0010\u001a\u001a\u00020\u0003H\u0002J\u0010\u0010\u001b\u001a\u00020\u00032\u0006\u0010\u001a\u001a\u00020\u0003H\u0002J\u0010\u0010\u001c\u001a\u00020\u00032\u0006\u0010\u001a\u001a\u00020\u0003H\u0002R\u001e\u0010\u0007\u001a\u00020\u00032\u0006\u0010\u0006\u001a\u00020\u0003@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u001e\u0010\u000b\u001a\u00020\n2\u0006\u0010\u0006\u001a\u00020\n@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0013\u0010\u000e\u001a\u0004\u0018\u00010\u000f8F¢\u0006\u0006\u001a\u0004\b\u0010\u0010\u0011R\u0011\u0010\u0012\u001a\u00020\n8F¢\u0006\u0006\u001a\u0004\b\u0013\u0010\rR\u0011\u0010\u0014\u001a\u00020\n8F¢\u0006\u0006\u001a\u0004\b\u0015\u0010\r¨\u0006\u001e"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/FloatingShapeMachine;", "", "initial", "Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;", "<init>", "(Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;)V", "value", "shape", "getShape", "()Lcom/yefeng/majmax/hookprobe/manager/FloatingShape;", "", "tapArmed", "getTapArmed", "()Z", "idleDelay", "", "getIdleDelay", "()Ljava/lang/Long;", "tucksIntoEdge", "getTucksIntoEdge", "wantsIdleTimer", "getWantsIdleTimer", "apply", "action", "Lcom/yefeng/majmax/hookprobe/manager/FloatingAction;", "onTap", "current", "onDrag", "onIdle", "Companion", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class FloatingShapeMachine {
    public static final long IDLE_STEP_MS = 3000;
    private FloatingShape shape;
    private boolean tapArmed;
    public static final int $stable = 8;

    /* JADX INFO: compiled from: AiFloatingStyle.kt */
    @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;
        public static final /* synthetic */ int[] $EnumSwitchMapping$1;

        static {
            int[] iArr = new int[FloatingShape.values().length];
            try {
                iArr[FloatingShape.CAPSULE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[FloatingShape.BUBBLE.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[FloatingShape.PANEL.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[FloatingShape.PARKED.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            $EnumSwitchMapping$0 = iArr;
            int[] iArr2 = new int[FloatingAction.values().length];
            try {
                iArr2[FloatingAction.TAP.ordinal()] = 1;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                iArr2[FloatingAction.DRAG.ordinal()] = 2;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                iArr2[FloatingAction.COLLAPSE.ordinal()] = 3;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                iArr2[FloatingAction.LONG_PRESS.ordinal()] = 4;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                iArr2[FloatingAction.IDLE.ordinal()] = 5;
            } catch (NoSuchFieldError unused9) {
            }
            $EnumSwitchMapping$1 = iArr2;
        }
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public FloatingShapeMachine() {
        FloatingShape floatingShape = null;
        this(floatingShape, 1, floatingShape);
    }

    public final boolean getTucksIntoEdge() {
        return false;
    }

    public FloatingShapeMachine(FloatingShape floatingShape) {
        Intrinsics.checkNotNullParameter(floatingShape, "initial");
        this.shape = floatingShape;
    }

    public /* synthetic */ FloatingShapeMachine(FloatingShape floatingShape, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this((i & 1) != 0 ? FloatingShape.CAPSULE : floatingShape);
    }

    public final FloatingShape getShape() {
        return this.shape;
    }

    public final boolean getTapArmed() {
        return this.tapArmed;
    }

    public final Long getIdleDelay() {
        int i = WhenMappings.$EnumSwitchMapping$0[this.shape.ordinal()];
        if (i == 1 || i == 2) {
            return Long.valueOf(IDLE_STEP_MS);
        }
        if (i == 3 || i == 4) {
            return null;
        }
        throw new NoWhenBranchMatchedException();
    }

    public final boolean getWantsIdleTimer() {
        return getIdleDelay() != null;
    }

    public final FloatingShape apply(FloatingAction action) {
        FloatingShape floatingShapeOnTap;
        Intrinsics.checkNotNullParameter(action, "action");
        FloatingShape floatingShape = this.shape;
        int i = WhenMappings.$EnumSwitchMapping$1[action.ordinal()];
        if (i == 1) {
            floatingShapeOnTap = onTap(floatingShape);
        } else if (i == 2) {
            floatingShapeOnTap = onDrag(floatingShape);
        } else if (i == 3) {
            floatingShapeOnTap = FloatingShape.CAPSULE;
        } else if (i == 4) {
            floatingShapeOnTap = floatingShape;
        } else {
            if (i != 5) {
                throw new NoWhenBranchMatchedException();
            }
            floatingShapeOnTap = onIdle(floatingShape);
        }
        this.tapArmed = action == FloatingAction.TAP && floatingShape == FloatingShape.PARKED && floatingShapeOnTap == FloatingShape.CAPSULE;
        this.shape = floatingShapeOnTap;
        return floatingShapeOnTap;
    }

    private final FloatingShape onTap(FloatingShape current) {
        int i = WhenMappings.$EnumSwitchMapping$0[current.ordinal()];
        if (i == 1 || i == 2) {
            return FloatingShape.PANEL;
        }
        if (i == 3) {
            return FloatingShape.PANEL;
        }
        if (i == 4) {
            return this.tapArmed ? FloatingShape.PANEL : FloatingShape.CAPSULE;
        }
        throw new NoWhenBranchMatchedException();
    }

    private final FloatingShape onDrag(FloatingShape current) {
        return current == FloatingShape.PARKED ? FloatingShape.BUBBLE : current;
    }

    private final FloatingShape onIdle(FloatingShape current) {
        int i = WhenMappings.$EnumSwitchMapping$0[current.ordinal()];
        if (i == 1) {
            return FloatingShape.BUBBLE;
        }
        if (i == 2) {
            return FloatingShape.PARKED;
        }
        if (i == 3 || i == 4) {
            return current;
        }
        throw new NoWhenBranchMatchedException();
    }
}
