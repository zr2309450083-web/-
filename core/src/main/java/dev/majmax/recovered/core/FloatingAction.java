/*
 * APK-decompiled behavior reconstruction of
 * com.yefeng.majmax.hookprobe.manager.FloatingAction (AiFloatingStyle.kt), not original source.
 * License: GPL-3.0; see docs/CORE.md for the APK declaration and provenance.
 * No copyright holder is inferred by this reconstruction.
 */
package dev.majmax.recovered.core;

/** Inputs to {@link FloatingShapeMachine}, in the APK's enum order. */
public enum FloatingAction {
    /** A caller-supplied idle event; the machine does not run a timer. */
    IDLE,
    /** Drag gesture. */
    DRAG,
    /** Tap gesture. */
    TAP,
    /** Long press; preserves shape and resets the tap-armed flag. */
    LONG_PRESS,
    /** Return to the capsule state. */
    COLLAPSE
}
