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
