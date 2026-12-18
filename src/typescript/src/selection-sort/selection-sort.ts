export function selectionSort(values: readonly number[]): number[] {
    const result = [...values];

    for (let sortPartIndex = 0; sortPartIndex < result.length - 1; sortPartIndex += 1) {
        let minIndex = sortPartIndex;

        for (let unsortPartIndex = sortPartIndex + 1; unsortPartIndex < result.length; unsortPartIndex += 1) {
            if (result[unsortPartIndex] < result[minIndex]) {
                minIndex = unsortPartIndex;
            }
        }

        if (minIndex !== sortPartIndex) {
            [result[sortPartIndex], result[minIndex]] = [result[minIndex], result[sortPartIndex]];
        }
    }

    return result;
}
