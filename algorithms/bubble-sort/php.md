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
