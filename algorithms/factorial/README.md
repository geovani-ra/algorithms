# Factorial

In mathematics, the factorial of a non-negative integer n is the product of all positive integers less than or equal to n. It is denoted by n! and can be defined recursively as n! = n * (n-1)!, with the base case 0! = 1.

# Factorial - C#

```cs
namespace ListAlgo;

public static class Factorial
{
    public static int Calculate(int n)
    {
        if (n < 0)
        {
            throw new ArgumentException("Factorial is not defined for negative numbers");
        }

        if (n == 0 || n == 1)
        {
            return 1;
        }

        return n * Calculate(n - 1);
    }
}

```

# Factorial - Java

```java
package listalgo;

public final class Factorial {
    private Factorial() {}

    public static int calculate(int n) {
        if (n < 0) {
            throw new IllegalArgumentException("Factorial is not defined for negative numbers.");
        }

        if (n == 0 || n == 1) {
            return 1;
        }

        return n * calculate(n - 1);
    }
}

```

# Factorial - JavaScript

```js

export function factorial(n) {
	if (n < 0) {
		throw new Error("Factorial is not defined for negative numbers");
	}

	if (n === 0 || n === 1) {
		return 1;
	}

	return n * factorial(n - 1);
}
```

# Factorial - PHP

```php
<?php

function factorial(int $n): int {
	if ($n < 0) {
		throw new InvalidArgumentException("Factorial is not defined for negative numbers");
	}

	if ($n === 0 || $n === 1) {
		return 1;
	}
	
	return $n * factorial($n - 1);
}
```

# Factorial - Python

```py
def factorial(n: int) -> int:

	if n < 0:
		raise ValueError("Factorial is not defined for negative numbers")

	if n == 0 or n == 1:
		return 1
	
	return n * factorial(n - 1)

```

# Factorial - TypeScript

```ts
export function factorial(n: number): number {
	if (n < 0) {
		throw new Error("Factorial is not defined for negative numbers");
	}

	if (n === 0 || n === 1) {
		return 1;
	}

	return n * factorial(n - 1);
}
```

