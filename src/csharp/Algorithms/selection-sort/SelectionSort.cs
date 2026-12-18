namespace ListAlgo;

public static class SelectionSort
{
    public static int[] Sort(IReadOnlyList<int> values)
    {
        var result = values.ToArray();

        for (var sortPartIndex = 0; sortPartIndex < result.Length - 1; sortPartIndex++)
        {
            var minIndex = sortPartIndex;

            for (var unsortPartIndex = sortPartIndex + 1; unsortPartIndex < result.Length; unsortPartIndex++)
            {
                if (result[unsortPartIndex] < result[minIndex])
                {
                    minIndex = unsortPartIndex;
                }
            }

            if (minIndex != sortPartIndex)
            {
                (result[sortPartIndex], result[minIndex]) = (result[minIndex], result[sortPartIndex]);
            }
        }

        return result;
    }
}
