/*
 * APK-decompiled behavior reconstruction of
 * com.yefeng.majmax.hookprobe.manager.FloatingShape (AiFloatingStyle.kt), not original source.
 * License: GPL-3.0; see docs/CORE.md for the APK declaration and provenance.
 * No copyright holder is inferred by this reconstruction.
 */
package dev.majmax.recovered.core;

/** Shape states used by {@link FloatingShapeMachine}, in the APK's enum order. */
public enum FloatingShape {
    /** Compact bubble. */
    BUBBLE,
    /** Capsule; the machine's default initial state. */
    CAPSULE,
    /** Expanded panel. */
    PANEL,
    /** Parked state. No screen position or edge geometry is implied here. */
    PARKED
}
