<?php

declare(strict_types=1);

use PHPUnit\Framework\Attributes\DataProvider;
use PHPUnit\Framework\TestCase;

require_once __DIR__ . '/factorial.php';

final class FactorialTest extends TestCase
{
    #[DataProvider('provideFactorialCases')]
    public function testCalculatesFactorial(int $input, int $expected): void
    {
        self::assertSame($expected, factorial($input));
    }

    public static function provideFactorialCases(): iterable
    {
        yield 'zero' => [0, 1];
        yield 'one' => [1, 1];
        yield 'two' => [2, 2];
        yield 'three' => [3, 6];
        yield 'four' => [4, 24];
        yield 'five' => [5, 120];
    }
}