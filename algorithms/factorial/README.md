# Factorial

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

# Factorial - Python

```py
def factorial(n: int) -> int:

	if n < 0:
		raise ValueError("Factorial is not defined for negative numbers")

	if n == 0 or n == 1:
		return 1
	
	return n * factorial(n - 1)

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

