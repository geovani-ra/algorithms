# Bubble sort

The bubble sort algorithm is a simple sorting algorithm that repeatedly steps through the list, compares adjacent elements, and swaps them if they are in the wrong order. The pass through the list is repeated until the list is sorted.

# Bubble Sort - C#

```cs
namespace ListAlgo;

public static class BubbleSort
{
    public static int[] Sort(IReadOnlyList<int> values)
    {
        var result = values.ToArray();

        for (var end = result.Length - 1; end > 0; end--)
        {
            var swapped = false;
            for (var index = 0; index < end; index++)
            {
                if (result[index] <= result[index + 1])
                {
                    continue;
                }

                (result[index], result[index + 1]) = (result[index + 1], result[index]);
                swapped = true;
            }

            if (!swapped)
            {
                break;
            }
        }

        return result;
    }
}

```

# Bubble Sort - Java

```java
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

```

# Bubble Sort - JavaScript

```js
export function bubbleSort(values) {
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

# Bubble Sort - PHP

```php
<?php

declare(strict_types=1);

/**
 * @param list<int> $input
 * @return list<int>
 */
function bubbleSort(array $input): array
{
    $input = array_values($input);
    $length = count($input);

    for ($end = $length - 1; $end > 0; $end--) {
        $swapped = false;
        for ($index = 0; $index < $end; $index++) {
            if ($input[$index] > $input[$index + 1]) {
                [$input[$index], $input[$index + 1]] = [$input[$index + 1], $input[$index]];
                $swapped = true;
            }
        }

        if (!$swapped) {
            break;
        }
    }

    return $input;
}
```

# Bubble Sort - Python

```py
def bubble_sort(values: list[int]) -> list[int]:
    result = values.copy()

    for end in range(len(result) - 1, 0, -1):
        swapped = False
        for index in range(end):
            if result[index] > result[index + 1]:
                result[index], result[index + 1] = result[index + 1], result[index]
                swapped = True
        if not swapped:
            break

    return result

```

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

