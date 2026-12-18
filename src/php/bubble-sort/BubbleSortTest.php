<?php

declare(strict_types=1);

use PHPUnit\Framework\TestCase;

require_once __DIR__ . '/bubble-sort.php';

final class BubbleSortTest extends TestCase
{
    public function testSortsValues(): void
    {
        foreach (self::provideSortingCases() as $case => [$input, $expected]) {
            self::assertSame($expected, bubbleSort($input), $case);
        }

        fwrite(STDOUT, "Bubble sort (PHP): passed\n");
    }

    public static function provideSortingCases(): iterable
    {
        yield 'empty list' => [[], []];
        yield 'single value' => [[7], [7]];
        yield 'unsorted values' => [[5, 3, 8, 4, 2], [2, 3, 4, 5, 8]];
        yield 'negative and duplicate values' => [[3, -1, 3, 0, -1], [-1, -1, 0, 3, 3]];
    }
}