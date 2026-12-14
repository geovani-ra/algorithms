<?php

declare(strict_types=1);

require_once __DIR__ . '/bubble-sort.php';

$cases = [
    [[], []],
    [[7], [7]],
    [[1, 2, 3], [1, 2, 3]],
    [[5, 3, 8, 4, 2], [2, 3, 4, 5, 8]],
    [[3, -1, 3, 0, -1], [-1, -1, 0, 3, 3]],
];

foreach ($cases as [$input, $expected]) {
    $actual = bubbleSort($input);
    if ($actual !== $expected) {
        throw new RuntimeException(sprintf(
            'bubbleSort(%s) returned %s; expected %s',
            json_encode($input, JSON_THROW_ON_ERROR),
            json_encode($actual, JSON_THROW_ON_ERROR),
            json_encode($expected, JSON_THROW_ON_ERROR),
        ));
    }
}

echo "PHP bubble sort tests passed.\n";