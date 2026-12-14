using ListAlgo;
using Microsoft.VisualStudio.TestTools.UnitTesting;

namespace ListAlgo.Tests;

[TestClass]
public sealed class BubbleSortTests
{
    public TestContext TestContext { get; set; } = null!;

    [TestMethod]
    public void SortsBubbleSortCases()
    {
        CollectionAssert.AreEqual(new[] { 2, 3, 4, 5, 8 }, BubbleSort.Sort(new[] { 5, 3, 8, 4, 2 }));
        CollectionAssert.AreEqual(Array.Empty<int>(), BubbleSort.Sort(Array.Empty<int>()));
        CollectionAssert.AreEqual(new[] { 7 }, BubbleSort.Sort(new[] { 7 }));
        CollectionAssert.AreEqual(new[] { -1, -1, 0, 3, 3 }, BubbleSort.Sort(new[] { 3, -1, 3, 0, -1 }));

        var values = new[] { 3, 1, 2 };
        BubbleSort.Sort(values);
        CollectionAssert.AreEqual(new[] { 3, 1, 2 }, values);

        TestContext.WriteLine("Bubble sort (C#): passed");
    }
}
