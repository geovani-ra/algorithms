<?php

declare(strict_types=1);

require_once __DIR__ . '/factorial.php';

$cases = [
    [0,1],
	[1,1],
	[2,2],
	[3,6],
	[4,24],
	[5,120],
];

foreach ($cases as [$input, $expected]) {
    $actual = factorial($input);
    if ($actual !== $expected) {
        throw new RuntimeException(sprintf(
            'factorial(%s) returned %s; expected %s',
            json_encode($input, JSON_THROW_ON_ERROR),
            json_encode($actual, JSON_THROW_ON_ERROR),
            json_encode($expected, JSON_THROW_ON_ERROR),
        ));
    }
}

echo "PHP factorial tests passed.\n";