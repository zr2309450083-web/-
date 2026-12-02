/*
 * APK-decompiled behavior reconstruction of
 * com.yefeng.majmax.hookprobe.manager.HandCoordinateMapper, not original source.
 * License: GPL-3.0; see docs/CORE.md for the APK declaration and provenance.
 * No copyright holder is inferred by this reconstruction.
 */
package dev.majmax.recovered.core;

import java.util.Objects;

/**
 * Maps normalized source coordinates into a viewport relative to a frame origin.
 * This Java API uses static methods and named records in place of the APK's
 * Kotlin singleton and {@code Pair}; it is not a binary-compatible replacement.
 *
 * <p>Coordinates are not clamped to {@code [0, 1]}, the viewport, or the frame.
 * Floating-point operation order and Kotlin pixel-rounding behavior are retained,
 * including overflow, infinities, and NaN handling.</p>
 */
public final class HandCoordinateMapper {
    private HandCoordinateMapper() {
    }

    /**
     * Immutable mapping parameters in the original constructor order.
     * Construction does not validate dimensions; use {@link #isUsable(Mapping)}.
     *
     * @param sourceWidth source width; must be positive for a usable mapping
     * @param sourceHeight source height; must be positive for a usable mapping
     * @param viewportLeft horizontal viewport offset
     * @param viewportTop vertical viewport offset
     * @param viewportWidth viewport width; must be positive for a usable mapping
     * @param viewportHeight viewport height; must be positive for a usable mapping
     * @param frameOriginX horizontal origin subtracted after viewport placement
     * @param frameOriginY vertical origin subtracted after viewport placement
     */
    public record Mapping(
            int sourceWidth,
            int sourceHeight,
            int viewportLeft,
            int viewportTop,
            int viewportWidth,
            int viewportHeight,
            int frameOriginX,
            int frameOriginY) {
    }

    /**
     * A local floating-point result; values may be outside the viewport or non-finite.
     *
     * @param x horizontal local coordinate
     * @param y vertical local coordinate
     */
    public record LocalPoint(double x, double y) {
    }

    /**
     * A local pixel result using Kotlin {@code roundToInt(Double)} semantics.
     *
     * @param x horizontal local pixel coordinate
     * @param y vertical local pixel coordinate
     */
    public record LocalPixel(int x, int y) {
    }

    /**
     * Tests exactly the four source and viewport dimensions for strict positivity.
     * Offsets and frame origins have no bearing on usability.
     *
     * @param mapping mapping to inspect
     * @return whether both source and viewport dimensions are strictly positive
     * @throws NullPointerException if {@code mapping} is null
     */
    public static boolean isUsable(Mapping mapping) {
        Objects.requireNonNull(mapping, "mapping");
        return mapping.sourceWidth() > 0
                && mapping.sourceHeight() > 0
                && mapping.viewportWidth() > 0
                && mapping.viewportHeight() > 0;
    }

    /**
     * Maps coordinates without clamping or rounding.
     *
     * <p>For each axis the operation order is
     * {@code ((normalized * sourceSize) * (viewportSize / (double) sourceSize)
     * + viewportOffset) - frameOrigin}. The apparently cancellable source-size
     * operations are intentional: simplifying them changes overflow and rounding.</p>
     *
     * @param normalizedX normalized horizontal source coordinate, unrestricted
     * @param normalizedY normalized vertical source coordinate, unrestricted
     * @param mapping mapping to apply
     * @return local coordinates, or {@code null} if dimensions are unusable
     * @throws NullPointerException if {@code mapping} is null
     */
    public static LocalPoint toLocal(double normalizedX, double normalizedY, Mapping mapping) {
        Objects.requireNonNull(mapping, "mapping");
        if (!isUsable(mapping)) {
            return null;
        }
        double scaleX = (double) mapping.viewportWidth() / (double) mapping.sourceWidth();
        double scaleY = (double) mapping.viewportHeight() / (double) mapping.sourceHeight();
        double x = ((normalizedX * (double) mapping.sourceWidth()) * scaleX
                + (double) mapping.viewportLeft()) - (double) mapping.frameOriginX();
        double y = ((normalizedY * (double) mapping.sourceHeight()) * scaleY
                + (double) mapping.viewportTop()) - (double) mapping.frameOriginY();
        return new LocalPoint(x, y);
    }

    /**
     * Maps coordinates and rounds each local result to an {@code int} pixel.
     * Ties round toward positive infinity ({@code -1.5 -> -1}); finite overflow
     * and infinities saturate to the corresponding integer limit. NaN throws
     * rather than silently becoming zero. The horizontal value is rounded first.
     *
     * @param normalizedX normalized horizontal source coordinate, unrestricted
     * @param normalizedY normalized vertical source coordinate, unrestricted
     * @param mapping mapping to apply
     * @return local pixels, or {@code null} if dimensions are unusable
     * @throws NullPointerException if {@code mapping} is null
     * @throws IllegalArgumentException if a mapped coordinate is NaN
     */
    public static LocalPixel toLocalPx(double normalizedX, double normalizedY, Mapping mapping) {
        LocalPoint local = toLocal(normalizedX, normalizedY, mapping);
        if (local == null) {
            return null;
        }
        return new LocalPixel(kotlinRoundToInt(local.x()), kotlinRoundToInt(local.y()));
    }

    // Matches the APK's kotlin.math.MathKt__MathJVMKt.roundToInt(D), not an
    // unchecked (int) Math.round(value), which would wrap after the long result.
    private static int kotlinRoundToInt(double value) {
        if (Double.isNaN(value)) {
            throw new IllegalArgumentException("Cannot round NaN value.");
        }
        if (value > Integer.MAX_VALUE) {
            return Integer.MAX_VALUE;
        }
        if (value < Integer.MIN_VALUE) {
            return Integer.MIN_VALUE;
        }
        return (int) Math.round(value);
    }
}
