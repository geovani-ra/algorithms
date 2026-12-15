package listalgo;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;

import org.junit.jupiter.api.Test;

class FactorialTest {
    @Test
    void calculatesFactorialCases() {
        assertEquals(1, Factorial.calculate(0));
        assertEquals(1, Factorial.calculate(1));
        assertEquals(2, Factorial.calculate(2));
        assertEquals(6, Factorial.calculate(3));
        assertEquals(24, Factorial.calculate(4));
        assertEquals(120, Factorial.calculate(5));
    }

    @Test
    void rejectsNegativeNumbers() {
        assertThrows(IllegalArgumentException.class, () -> Factorial.calculate(-1));
    }
}
