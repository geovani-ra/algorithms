# Bubble Sort - TypeScript

```ts
export function bubbleSort(values: readonly number[]): number[] {
    const result = [...values];

    for (let end = result.length - 1; end > 0; end -= 1) {
        let swapped = false;
        for (let index = 0; index < end; index += 1) {
            if (result[index] > result[index + 1]) {
                [result[index], result[index + 1]] = [result[index + 1], result[index]];
                swapped = true;
            }
        }
        if (!swapped) {
            break;
        }
    }

    return result;
}

```
