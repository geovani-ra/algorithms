package listalgo;

public final class BubbleSort {
    private BubbleSort() {}

    public static int[] sort(int[] values) {
        int[] result = values.clone();

        for (int end = result.length - 1; end > 0; end--) {
            boolean swapped = false;
            for (int index = 0; index < end; index++) {
                if (result[index] > result[index + 1]) {
                    int value = result[index];
                    result[index] = result[index + 1];
                    result[index + 1] = value;
                    swapped = true;
                }
            }

            if (!swapped) {
                break;
            }
        }

        return result;
    }
}
