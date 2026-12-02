/*
 * Executable tests for the APK-decompiled behavior reconstruction of selected
 * com.yefeng.majmax.hookprobe.manager components; these tests are newly written.
 * License: GPL-3.0; see docs/CORE.md for the APK declaration and provenance.
 * No copyright holder is inferred by this reconstruction.
 */
package dev.majmax.recovered.core;

import java.lang.reflect.Field;
import java.util.Objects;
import java.util.Random;

import dev.majmax.recovered.core.HandCoordinateMapper.LocalPixel;
import dev.majmax.recovered.core.HandCoordinateMapper.LocalPoint;
import dev.majmax.recovered.core.HandCoordinateMapper.Mapping;

/** Standard-library-only behavior checks; runs without the JVM's -ea option. */
public final class CoreBehaviorTest {
    private static int checks;
    private static final Mapping IDENTITY = new Mapping(1, 1, 0, 0, 1, 1, 0, 0);

    private CoreBehaviorTest() {
    }

    /**
     * Runs all boundary and state-space checks, throwing on the first failure.
     *
     * @param args unused
     * @throws Exception if reflective overflow-boundary setup fails
     */
    public static void main(String[] args) throws Exception {
        hostLeaseIdentityAndInvalidation();
        hostLeaseOverflowAndSequence();
        mappingUsabilityAndNulls();
        mappingGeometryAndFloatingPointOrder();
        mappingRoundingBoundaries();
        mappingMonotonicityAndTranslation();
        floatingTransitionTable();
        floatingReachableSequences();
        System.out.println("CoreBehaviorTest: " + checks + " checks passed");
    }

    private static void hostLeaseIdentityAndInvalidation() {
        HostLeaseGuard guard = new HostLeaseGuard();
        Object first = new String("equal value");
        Object equalButDifferent = new String("equal value");
        check(first != equalButDifferent && first.equals(equalButDifferent), "identity test setup");
        check(!guard.matches(null, 0), "empty guard never matches null");
        check(!guard.matches(first, 0), "empty guard never matches an owner");
        long firstGeneration = guard.replace(first);
        equal(1L, firstGeneration, "first generation");
        check(guard.matches(first, firstGeneration), "current reference matches");
        check(!guard.matches(equalButDifferent, firstGeneration), "equal value is not identity");
        check(!guard.matches(first, firstGeneration + 1), "generation must match");
        check(!guard.matches(null, firstGeneration), "null never matches an active lease");

        long replacement = guard.replace(first);
        equal(2L, replacement, "same-reference replacement still advances");
        check(!guard.matches(first, firstGeneration), "old generation invalidated");
        check(guard.matches(first, replacement), "same reference gets a new lease");
        long empty = guard.replace(null);
        equal(3L, empty, "null replacement advances generation");
        check(!guard.matches(null, empty), "null replacement remains unmatched");
        guard.clear();
        guard.clear();
        equal(6L, guard.replace(equalButDifferent), "each clear advances, including empty clears");

        Object rejectsEquals = new Object() {
            @Override
            public boolean equals(Object other) {
                throw new AssertionError("HostLeaseGuard must not invoke equals");
            }

            @Override
            public int hashCode() {
                throw new AssertionError("HostLeaseGuard must not invoke hashCode");
            }
        };
        long identityGeneration = guard.replace(rejectsEquals);
        check(guard.matches(rejectsEquals, identityGeneration), "no equals callback for same object");
        check(!guard.matches(new Object(), identityGeneration), "no equals callback for other object");
        guard.clear();
        check(!guard.matches(rejectsEquals, identityGeneration), "clear invalidates live owner");
    }

    private static void hostLeaseOverflowAndSequence() throws Exception {
        HostLeaseGuard guard = new HostLeaseGuard();
        Object owner = new Object();
        guard.replace(owner);
        // A private-field setup reaches a 2^63 boundary without adding a production API.
        Field generation = HostLeaseGuard.class.getDeclaredField("generation");
        generation.setAccessible(true);
        generation.setLong(guard, Long.MAX_VALUE);
        equal(Long.MIN_VALUE, guard.replace(owner), "replace wraps signed long");
        check(guard.matches(owner, Long.MIN_VALUE), "wrapped generation is usable");
        check(!guard.matches(owner, Long.MAX_VALUE), "pre-wrap generation invalidated");
        generation.setLong(guard, Long.MAX_VALUE);
        guard.clear();
        check(!guard.matches(owner, Long.MIN_VALUE), "clear wraps and removes owner");
        equal(Long.MIN_VALUE + 1, guard.replace(owner), "clear also increments across boundary");

        Object[] owners = {null, new Object(), new Object(), new String("same"), new String("same")};
        Random random = new Random(0x1EA5E);
        long expectedGeneration = Long.MIN_VALUE + 1;
        Object expectedOwner = owner;
        for (int i = 0; i < 2_000; i++) {
            long oldGeneration = expectedGeneration;
            Object oldOwner = expectedOwner;
            expectedGeneration++;
            if (random.nextInt(4) == 0) {
                guard.clear();
                expectedOwner = null;
            } else {
                expectedOwner = owners[random.nextInt(owners.length)];
                equal(expectedGeneration, guard.replace(expectedOwner), "generation sequence " + i);
            }
            for (Object candidate : owners) {
                check(guard.matches(candidate, expectedGeneration)
                                == (expectedOwner != null && candidate == expectedOwner),
                        "identity/generation sequence " + i);
            }
            check(!guard.matches(oldOwner, oldGeneration), "stale lease sequence " + i);
        }
    }

    private static void mappingUsabilityAndNulls() {
        int[] dimensions = {Integer.MIN_VALUE, -1, 0, 1, Integer.MAX_VALUE};
        for (int dimensionIndex = 0; dimensionIndex < 4; dimensionIndex++) {
            for (int candidate : dimensions) {
                int[] size = {1, 1, 1, 1};
                size[dimensionIndex] = candidate;
                Mapping mapping = new Mapping(size[0], size[1], Integer.MIN_VALUE, Integer.MAX_VALUE,
                        size[2], size[3], Integer.MAX_VALUE, Integer.MIN_VALUE);
                boolean usable = candidate > 0;
                check(HandCoordinateMapper.isUsable(mapping) == usable, "dimension positivity");
                check((HandCoordinateMapper.toLocal(0, 0, mapping) != null) == usable,
                        "local invalid-dimension result");
                check((HandCoordinateMapper.toLocalPx(0, 0, mapping) != null) == usable,
                        "pixel invalid-dimension result");
            }
        }
        Mapping invalid = new Mapping(0, 1, 0, 0, 1, 1, 0, 0);
        equal(null, HandCoordinateMapper.toLocal(Double.NaN, Double.POSITIVE_INFINITY, invalid),
                "unusable mapping returns null before coordinate computation");
        equal(null, HandCoordinateMapper.toLocalPx(Double.NaN, Double.NaN, invalid),
                "unusable mapping returns null before NaN rounding");
        expect(NullPointerException.class, () -> HandCoordinateMapper.isUsable(null), "null mapping usable");
        expect(NullPointerException.class, () -> HandCoordinateMapper.toLocal(0, 0, null), "null mapping local");
        expect(NullPointerException.class, () -> HandCoordinateMapper.toLocalPx(0, 0, null), "null mapping pixel");
    }

    private static void mappingGeometryAndFloatingPointOrder() {
        Mapping mapping = new Mapping(1920, 1080, 100, 200, 960, 540, 10, 20);
        point(90, 180, HandCoordinateMapper.toLocal(0, 0, mapping), "viewport start");
        point(570, 450, HandCoordinateMapper.toLocal(0.5, 0.5, mapping), "viewport midpoint");
        point(1050, 720, HandCoordinateMapper.toLocal(1, 1, mapping), "viewport end");
        point(-870, 1260, HandCoordinateMapper.toLocal(-1, 2, mapping), "coordinates are not clamped");

        Mapping extremeOffsets = new Mapping(1, 1, Integer.MAX_VALUE, Integer.MIN_VALUE,
                1, 1, Integer.MIN_VALUE, Integer.MAX_VALUE);
        point(4_294_967_295.0, -4_294_967_295.0,
                HandCoordinateMapper.toLocal(0, 0, extremeOffsets), "offset subtraction is double");
        equal(new LocalPixel(Integer.MAX_VALUE, Integer.MIN_VALUE),
                HandCoordinateMapper.toLocalPx(0, 0, extremeOffsets), "offset pixel saturation");

        Mapping overflow = new Mapping(Integer.MAX_VALUE, 2, 0, 0, 1, 1, 0, 0);
        point(Double.POSITIVE_INFINITY, Double.NEGATIVE_INFINITY,
                HandCoordinateMapper.toLocal(Double.MAX_VALUE, -Double.MAX_VALUE, overflow),
                "multiply source size before scale; do not algebraically cancel");
        point(Double.MIN_VALUE, -Double.MIN_VALUE,
                HandCoordinateMapper.toLocal(Double.MIN_VALUE, -Double.MIN_VALUE,
                        new Mapping(2, 2, 0, 0, 1, 1, 0, 0)),
                "subnormal coordinates retain source multiplication order");
        LocalPoint nan = HandCoordinateMapper.toLocal(Double.NaN, 0.25, IDENTITY);
        check(Double.isNaN(nan.x()), "NaN remains NaN in floating result");
        sameDouble(0.25, nan.y(), "NaN on x does not contaminate y");
        point(Double.POSITIVE_INFINITY, Double.NEGATIVE_INFINITY,
                HandCoordinateMapper.toLocal(Double.POSITIVE_INFINITY, Double.NEGATIVE_INFINITY, IDENTITY),
                "infinities remain unbounded before pixel conversion");
    }

    private static void mappingRoundingBoundaries() {
        double[] values = {-2.5, -1.5, -0.5, -0.0, 0, 0.5, 1.5, 2.5,
                Math.nextDown(0.5), Math.nextUp(0.5), Math.nextDown(-0.5), Math.nextUp(-0.5),
                Integer.MAX_VALUE - 0.5, Math.nextDown(Integer.MAX_VALUE - 0.5),
                Integer.MIN_VALUE + 0.5, Integer.MIN_VALUE - 0.5,
                Integer.MAX_VALUE, Integer.MIN_VALUE,
                Math.nextUp((double) Integer.MAX_VALUE), Math.nextDown((double) Integer.MIN_VALUE),
                Double.MAX_VALUE, -Double.MAX_VALUE, Double.POSITIVE_INFINITY, Double.NEGATIVE_INFINITY};
        int[] expected = {-2, -1, 0, 0, 0, 1, 2, 3,
                0, 1, -1, 0,
                Integer.MAX_VALUE, Integer.MAX_VALUE - 1,
                Integer.MIN_VALUE + 1, Integer.MIN_VALUE,
                Integer.MAX_VALUE, Integer.MIN_VALUE,
                Integer.MAX_VALUE, Integer.MIN_VALUE,
                Integer.MAX_VALUE, Integer.MIN_VALUE, Integer.MAX_VALUE, Integer.MIN_VALUE};
        equal(values.length, expected.length, "rounding table setup");
        for (int i = 0; i < values.length; i++) {
            equal(new LocalPixel(expected[i], expected[i]),
                    HandCoordinateMapper.toLocalPx(values[i], values[i], IDENTITY),
                    "Kotlin rounding boundary " + values[i]);
        }
        IllegalArgumentException xNaN = expect(IllegalArgumentException.class,
                () -> HandCoordinateMapper.toLocalPx(Double.NaN, 0, IDENTITY), "x NaN rejects pixel conversion");
        equal("Cannot round NaN value.", xNaN.getMessage(), "Kotlin NaN exception message");
        expect(IllegalArgumentException.class,
                () -> HandCoordinateMapper.toLocalPx(0, Double.NaN, IDENTITY), "y NaN rejects pixel conversion");
        expect(IllegalArgumentException.class,
                () -> HandCoordinateMapper.toLocalPx(Double.NaN, Double.NaN, IDENTITY), "both NaN reject");
    }

    private static void mappingMonotonicityAndTranslation() {
        Random random = new Random(0xC00AD);
        for (int i = 0; i < 1_000; i++) {
            // Powers of two keep this affine property exact rather than tolerance-dependent.
            int sourceWidth = 1 << random.nextInt(20);
            int sourceHeight = 1 << random.nextInt(20);
            int viewportWidth = 1 << random.nextInt(20);
            int viewportHeight = 1 << random.nextInt(20);
            int left = random.nextInt(2001) - 1000;
            int top = random.nextInt(2001) - 1000;
            int originX = random.nextInt(2001) - 1000;
            int originY = random.nextInt(2001) - 1000;
            int delta = random.nextInt(201) - 100;
            Mapping mapping = new Mapping(sourceWidth, sourceHeight, left, top,
                    viewportWidth, viewportHeight, originX, originY);
            Mapping shifted = new Mapping(sourceWidth, sourceHeight, left + delta, top - delta,
                    viewportWidth, viewportHeight, originX, originY);
            double x = (random.nextInt(129) - 64) / 16.0;
            double y = (random.nextInt(129) - 64) / 16.0;
            LocalPoint local = HandCoordinateMapper.toLocal(x, y, mapping);
            LocalPoint moved = HandCoordinateMapper.toLocal(x, y, shifted);
            sameDouble(local.x() + delta, moved.x(), "viewport translation x " + i);
            sameDouble(local.y() - delta, moved.y(), "viewport translation y " + i);
            LocalPoint next = HandCoordinateMapper.toLocal(x + 0.0625, y + 0.0625, mapping);
            check(next.x() > local.x() && next.y() > local.y(), "positive dimensions monotone " + i);
            LocalPixel pixels = HandCoordinateMapper.toLocalPx(x, y, mapping);
            check(Math.abs(pixels.x() - local.x()) <= 0.5, "pixel error x " + i);
            check(Math.abs(pixels.y() - local.y()) <= 0.5, "pixel error y " + i);
        }
    }

    private static void floatingTransitionTable() {
        equal(FloatingShape.CAPSULE, new FloatingShapeMachine().getShape(), "default shape");
        equal(3_000L, FloatingShapeMachine.IDLE_STEP_MS, "idle step constant");
        expect(NullPointerException.class, () -> new FloatingShapeMachine(null), "null initial state");
        // Rows: BUBBLE, CAPSULE, PANEL, PARKED. Columns: IDLE, DRAG, TAP, LONG_PRESS, COLLAPSE.
        FloatingShape[][] expected = {
                {FloatingShape.PARKED, FloatingShape.BUBBLE, FloatingShape.PANEL, FloatingShape.BUBBLE, FloatingShape.CAPSULE},
                {FloatingShape.BUBBLE, FloatingShape.CAPSULE, FloatingShape.PANEL, FloatingShape.CAPSULE, FloatingShape.CAPSULE},
                {FloatingShape.PANEL, FloatingShape.PANEL, FloatingShape.PANEL, FloatingShape.PANEL, FloatingShape.CAPSULE},
                {FloatingShape.PARKED, FloatingShape.BUBBLE, FloatingShape.CAPSULE, FloatingShape.PARKED, FloatingShape.CAPSULE}
        };
        for (FloatingShape initial : FloatingShape.values()) {
            for (FloatingAction action : FloatingAction.values()) {
                FloatingShapeMachine machine = new FloatingShapeMachine(initial);
                check(!machine.getTapArmed(), "initial tap is unarmed");
                checkFloatingProperties(machine, "initial " + initial);
                FloatingShape result = expected[initial.ordinal()][action.ordinal()];
                equal(result, machine.apply(action), "transition " + initial + " / " + action);
                equal(result, machine.getShape(), "stored transition " + initial + " / " + action);
                check(machine.getTapArmed() == (initial == FloatingShape.PARKED && action == FloatingAction.TAP),
                        "tap armed iff parked-to-capsule tap");
                checkFloatingProperties(machine, "after " + initial + " / " + action);
            }
        }
        FloatingShapeMachine armed = new FloatingShapeMachine(FloatingShape.PARKED);
        armed.apply(FloatingAction.TAP);
        check(armed.getTapArmed(), "parked tap arms");
        expect(NullPointerException.class, () -> armed.apply(null), "null action rejected");
        equal(FloatingShape.CAPSULE, armed.getShape(), "null action preserves shape");
        check(armed.getTapArmed(), "null action preserves armed flag");
        equal(FloatingShape.PANEL, armed.apply(FloatingAction.TAP), "second tap opens panel");
        check(!armed.getTapArmed(), "second tap clears flag");
        armed.apply(FloatingAction.COLLAPSE);
        armed.apply(FloatingAction.IDLE);
        equal(FloatingShape.PARKED, armed.apply(FloatingAction.IDLE), "two idle steps park capsule");
        equal(FloatingShape.BUBBLE, armed.apply(FloatingAction.DRAG), "drag unparks to bubble");
    }

    private static void floatingReachableSequences() {
        for (FloatingShape initial : FloatingShape.values()) {
            exploreFloating(initial, new FloatingAction[5], 0);
        }
    }

    private static void exploreFloating(FloatingShape initial, FloatingAction[] sequence, int length) {
        FloatingShapeMachine machine = new FloatingShapeMachine(initial);
        FloatingShape state = initial;
        boolean expectedArmed = false;
        for (int i = 0; i < length; i++) {
            FloatingAction action = sequence[i];
            FloatingShape previous = state;
            // An independent rule formulation for every reachable prefix, including armed states.
            if (action == FloatingAction.COLLAPSE) {
                state = FloatingShape.CAPSULE;
            } else if (action == FloatingAction.TAP) {
                state = previous == FloatingShape.PARKED && !expectedArmed
                        ? FloatingShape.CAPSULE : FloatingShape.PANEL;
            } else if (action == FloatingAction.DRAG && previous == FloatingShape.PARKED) {
                state = FloatingShape.BUBBLE;
            } else if (action == FloatingAction.IDLE && previous == FloatingShape.CAPSULE) {
                state = FloatingShape.BUBBLE;
            } else if (action == FloatingAction.IDLE && previous == FloatingShape.BUBBLE) {
                state = FloatingShape.PARKED;
            }
            expectedArmed = action == FloatingAction.TAP
                    && previous == FloatingShape.PARKED && state == FloatingShape.CAPSULE;
            equal(state, machine.apply(action), "reachable sequence result");
            check(machine.getTapArmed() == expectedArmed, "reachable sequence tap flag");
            checkFloatingProperties(machine, "reachable sequence properties");
            check(!machine.getTapArmed() || machine.getShape() == FloatingShape.CAPSULE,
                    "armed implies capsule in publicly reachable states");
        }
        if (length < sequence.length) {
            for (FloatingAction action : FloatingAction.values()) {
                sequence[length] = action;
                exploreFloating(initial, sequence, length + 1);
            }
        }
    }

    private static void checkFloatingProperties(FloatingShapeMachine machine, String label) {
        boolean timerExpected = machine.getShape() == FloatingShape.CAPSULE
                || machine.getShape() == FloatingShape.BUBBLE;
        check(machine.getWantsIdleTimer() == timerExpected, label + " timer eligibility");
        equal(timerExpected ? Long.valueOf(3_000) : null, machine.getIdleDelay(), label + " delay");
        check(!machine.getTucksIntoEdge(), label + " edge tuck is always false");
    }

    private static void point(double x, double y, LocalPoint actual, String label) {
        check(actual != null, label + " non-null");
        sameDouble(x, actual.x(), label + " x");
        sameDouble(y, actual.y(), label + " y");
    }

    private static void sameDouble(double expected, double actual, String label) {
        check(Double.doubleToLongBits(expected) == Double.doubleToLongBits(actual),
                label + ": expected " + expected + ", got " + actual);
    }

    private static void equal(Object expected, Object actual, String label) {
        check(Objects.equals(expected, actual), label + ": expected " + expected + ", got " + actual);
    }

    private static void check(boolean condition, String message) {
        checks++;
        if (!condition) {
            throw new AssertionError(message);
        }
    }

    private static <T extends Throwable> T expect(Class<T> type, ThrowingRunnable action, String label) {
        checks++;
        try {
            action.run();
        } catch (Throwable failure) {
            if (type.isInstance(failure)) {
                return type.cast(failure);
            }
            throw new AssertionError(label + ": expected " + type.getName() + ", got " + failure, failure);
        }
        throw new AssertionError(label + ": expected " + type.getName());
    }

    @FunctionalInterface
    private interface ThrowingRunnable {
        void run() throws Exception;
    }
}
