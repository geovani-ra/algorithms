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
