package listalgo;

public final class SelectionSort {
    private SelectionSort() {}

    public static int[] sort(int[] values) {
        int[] result = values.clone();

        for (int sortPartIndex = 0; sortPartIndex < result.length - 1; sortPartIndex++) {
            int minIndex = sortPartIndex;

            for (int unsortPartIndex = sortPartIndex + 1; unsortPartIndex < result.length; unsortPartIndex++) {
                if (result[unsortPartIndex] < result[minIndex]) {
                    minIndex = unsortPartIndex;
                }
            }

            if (minIndex != sortPartIndex) {
                int value = result[sortPartIndex];
                result[sortPartIndex] = result[minIndex];
                result[minIndex] = value;
            }
        }

        return result;
    }
}
