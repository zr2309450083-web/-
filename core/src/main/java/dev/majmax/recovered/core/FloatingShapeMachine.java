/*
 * APK-decompiled behavior reconstruction of
 * com.yefeng.majmax.hookprobe.manager.FloatingShapeMachine (AiFloatingStyle.kt), not original source.
 * License: GPL-3.0; see docs/CORE.md for the APK declaration and provenance.
 * No copyright holder is inferred by this reconstruction.
 */
package dev.majmax.recovered.core;

import java.util.Objects;

/**
 * A synchronous state machine for the APK's floating-shape transitions.
 * It neither creates Android views nor schedules idle events. The caller owns
 * gesture recognition and timing. Like the original, instances are unsynchronized.
 *
 * <p>{@code tapArmed} describes only the most recent action. It becomes true
 * exactly when a tap changes {@code PARKED} to {@code CAPSULE}, and is recomputed
 * on every successful action; it is not a persistent double-tap latch.</p>
 */
public final class FloatingShapeMachine {
    /** Requested delay for each idle step, in milliseconds. */
    public static final long IDLE_STEP_MS = 3_000L;

    private FloatingShape shape;
    private boolean tapArmed;

    /** Creates the default capsule state, with no tap armed. */
    public FloatingShapeMachine() {
        this(FloatingShape.CAPSULE);
    }

    /**
     * Creates the supplied state, with no tap armed.
     *
     * @param initial initial shape
     * @throws NullPointerException if {@code initial} is null
     */
    public FloatingShapeMachine(FloatingShape initial) {
        shape = Objects.requireNonNull(initial, "initial");
    }

    /** @return current shape */
    public FloatingShape getShape() {
        return shape;
    }

    /** @return whether the most recent action was a parked-to-capsule tap */
    public boolean getTapArmed() {
        return tapArmed;
    }

    /**
     * Reports the requested idle-step delay without scheduling it.
     *
     * @return {@link #IDLE_STEP_MS} for capsule/bubble; {@code null} for panel/parked
     */
    public Long getIdleDelay() {
        return switch (shape) {
            case CAPSULE, BUBBLE -> IDLE_STEP_MS;
            case PANEL, PARKED -> null;
        };
    }

    /** @return whether the current state requests an idle timer */
    public boolean getWantsIdleTimer() {
        return getIdleDelay() != null;
    }

    /**
     * Retains the APK's constant value; parked state does not change this result.
     *
     * @return always {@code false}
     */
    public boolean getTucksIntoEdge() {
        return false;
    }

    /**
     * Applies one action and updates both shape and tap-armed state.
     *
     * @param action action to process
     * @return the new shape
     * @throws NullPointerException if {@code action} is null; state remains unchanged
     */
    public FloatingShape apply(FloatingAction action) {
        Objects.requireNonNull(action, "action");
        FloatingShape previous = shape;
        FloatingShape next = switch (action) {
            case TAP -> onTap(previous);
            case DRAG -> previous == FloatingShape.PARKED ? FloatingShape.BUBBLE : previous;
            case COLLAPSE -> FloatingShape.CAPSULE;
            case LONG_PRESS -> previous;
            case IDLE -> onIdle(previous);
        };
        tapArmed = action == FloatingAction.TAP
                && previous == FloatingShape.PARKED
                && next == FloatingShape.CAPSULE;
        shape = next;
        return next;
    }

    private FloatingShape onTap(FloatingShape current) {
        return switch (current) {
            case CAPSULE, BUBBLE, PANEL -> FloatingShape.PANEL;
            case PARKED -> tapArmed ? FloatingShape.PANEL : FloatingShape.CAPSULE;
        };
    }

    private static FloatingShape onIdle(FloatingShape current) {
        return switch (current) {
            case CAPSULE -> FloatingShape.BUBBLE;
            case BUBBLE -> FloatingShape.PARKED;
            case PANEL, PARKED -> current;
        };
    }
}
