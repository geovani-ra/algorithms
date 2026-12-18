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
