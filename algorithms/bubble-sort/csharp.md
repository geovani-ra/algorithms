# Bubble Sort - C#

```cs
namespace ListAlgo;

public static class BubbleSort
{
    public static int[] Sort(IReadOnlyList<int> values)
    {
        var result = values.ToArray();

        for (var end = result.Length - 1; end > 0; end--)
        {
            var swapped = false;
            for (var index = 0; index < end; index++)
            {
                if (result[index] <= result[index + 1])
                {
                    continue;
                }

                (result[index], result[index + 1]) = (result[index + 1], result[index]);
                swapped = true;
            }

            if (!swapped)
            {
                break;
            }
        }

        return result;
    }
}

```
