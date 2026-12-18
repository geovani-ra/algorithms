<?php

declare(strict_types=1);

use PHPUnit\Framework\TestCase;

require_once __DIR__ . '/factorial.php';

final class FactorialTest extends TestCase
{
    public function testCalculatesFactorial(): void
    {
        foreach (self::provideFactorialCases() as $case => [$input, $expected]) {
            self::assertSame($expected, factorial($input), $case);
        }

        fwrite(STDOUT, "Factorial (PHP): passed\n");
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