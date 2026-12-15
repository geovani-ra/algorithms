package listalgo;

public final class Factorial {
    private Factorial() {}

    public static int calculate(int n) {
        if (n < 0) {
            throw new IllegalArgumentException("Factorial is not defined for negative numbers.");
        }

        if (n == 0 || n == 1) {
            return 1;
        }

        return n * calculate(n - 1);
    }
}
