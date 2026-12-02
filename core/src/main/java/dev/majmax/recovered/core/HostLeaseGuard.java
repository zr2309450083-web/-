/*
 * APK-decompiled behavior reconstruction of
 * com.yefeng.majmax.hookprobe.manager.HostLeaseGuard, not original source.
 * License: GPL-3.0; see docs/CORE.md for the APK declaration and provenance.
 * No copyright holder is inferred by this reconstruction.
 */
package dev.majmax.recovered.core;

/**
 * Invalidates work associated with an owner when that owner is replaced or cleared.
 * A lease is the pair of an owner <em>reference</em> and its returned generation;
 * {@link Object#equals(Object)} is deliberately never called.
 *
 * <p>This class retains the original unsynchronized behavior. Confine an instance
 * to one thread, or provide external synchronization for all access. Generations
 * use ordinary Java {@code long} arithmetic and wrap on overflow; they are not
 * globally unique identifiers.</p>
 */
public final class HostLeaseGuard {
    private long generation;
    private Object owner;

    /** Creates an empty guard at generation zero. */
    public HostLeaseGuard() {
    }

    /**
     * Replaces the owner and advances the generation, even for the same reference.
     *
     * @param newOwner owner reference, or {@code null} to leave no matching owner
     * @return the generation after the replacement, including overflow wraparound
     */
    public long replace(Object newOwner) {
        owner = newOwner;
        generation = generation + 1;
        return generation;
    }

    /**
     * Tests whether a non-null current owner is exactly the supplied reference
     * and the generation is current. Two null owners never constitute a match.
     *
     * @param candidateOwner owner reference held by the caller
     * @param candidateGeneration generation held by the caller
     * @return whether both identity and generation match
     */
    public boolean matches(Object candidateOwner, long candidateGeneration) {
        Object currentOwner = owner;
        return currentOwner != null
                && currentOwner == candidateOwner
                && generation == candidateGeneration;
    }

    /**
     * Removes the owner and advances the generation, including when already empty.
     */
    public void clear() {
        owner = null;
        generation++;
    }
}
