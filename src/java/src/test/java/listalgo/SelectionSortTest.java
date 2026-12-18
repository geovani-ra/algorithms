package listalgo;

import static org.junit.jupiter.api.Assertions.assertArrayEquals;

import org.junit.jupiter.api.Test;

class SelectionSortTest {
    @Test
    void sortsSelectionSortCasesWithoutChangingInput() {
        int[] values = {5, 3, 8, 4, 2};
        assertArrayEquals(new int[] {}, SelectionSort.sort(new int[] {}));
        assertArrayEquals(new int[] {7}, SelectionSort.sort(new int[] {7}));
        assertArrayEquals(new int[] {2, 3, 4, 5, 8}, SelectionSort.sort(values));
        assertArrayEquals(new int[] {5, 3, 8, 4, 2}, values);
        assertArrayEquals(new int[] {-1, -1, 0, 3, 3}, SelectionSort.sort(new int[] {3, -1, 3, 0, -1}));
    }
}
