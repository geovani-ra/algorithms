# Selection sort

Selection sort repeatedly finds the smallest remaining element and moves it to the next position in the sorted prefix.

# Selection Sort - C#

```cs
namespace ListAlgo;

public static class SelectionSort
{
    public static int[] Sort(IReadOnlyList<int> values)
    {
        var result = values.ToArray();

        for (var sortPartIndex = 0; sortPartIndex < result.Length - 1; sortPartIndex++)
        {
            var minIndex = sortPartIndex;

            for (var unsortPartIndex = sortPartIndex + 1; unsortPartIndex < result.Length; unsortPartIndex++)
            {
                if (result[unsortPartIndex] < result[minIndex])
                {
                    minIndex = unsortPartIndex;
                }
            }

            if (minIndex != sortPartIndex)
            {
                (result[sortPartIndex], result[minIndex]) = (result[minIndex], result[sortPartIndex]);
            }
        }

        return result;
    }
}

```

# Selection Sort - Java

```java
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

```

# Selection Sort - JavaScript

```js
export function selectionSort(values) {
	let result = [...values];

	for (let sortPartIndex = 0; sortPartIndex < result.length - 1; sortPartIndex++) {

		let minIndex = sortPartIndex;

		for (let unsortPartIndex = sortPartIndex + 1; unsortPartIndex < result.length; unsortPartIndex++) {

			if (result[unsortPartIndex] < result[minIndex]) {
				minIndex = unsortPartIndex;
			}
		}

		if (minIndex !== sortPartIndex) {
			let temp = result[sortPartIndex];

			result[sortPartIndex] = result[minIndex];
			result[minIndex] = temp;
		}
	}

	return result;
}
```

# Selection Sort - PHP

```php
<?php

declare(strict_types=1);

/**
 * @param list<int> $input
 * @return list<int>
 */
function selectionSort(array $input): array
{
    $input = array_values($input);
    $length = count($input);

    for ($sortPartIndex = 0; $sortPartIndex < $length - 1; $sortPartIndex++) {
        $minIndex = $sortPartIndex;

        for ($unsortPartIndex = $sortPartIndex + 1; $unsortPartIndex < $length; $unsortPartIndex++) {
            if ($input[$unsortPartIndex] < $input[$minIndex]) {
                $minIndex = $unsortPartIndex;
            }
        }

        if ($minIndex !== $sortPartIndex) {
            [$input[$sortPartIndex], $input[$minIndex]] = [$input[$minIndex], $input[$sortPartIndex]];
        }
    }

    return $input;
}

```

# Selection Sort - Python

```py
def selection_sort(values: list[int]) -> list[int]:
    result = values.copy()

    for sort_part_index in range(len(result) - 1):
        min_index = sort_part_index

        for unsort_part_index in range(sort_part_index + 1, len(result)):
            if result[unsort_part_index] < result[min_index]:
                min_index = unsort_part_index

        if min_index != sort_part_index:
            result[sort_part_index], result[min_index] = result[min_index], result[sort_part_index]

    return result

```

# Selection Sort - TypeScript

```ts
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

```

