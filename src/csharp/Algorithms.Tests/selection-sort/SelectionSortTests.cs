using ListAlgo;
using Microsoft.VisualStudio.TestTools.UnitTesting;

namespace ListAlgo.Tests;

[TestClass]
public sealed class SelectionSortTests
{
    public TestContext TestContext { get; set; } = null!;

    [TestMethod]
    public void SortsSelectionSortCases()
    {
        CollectionAssert.AreEqual(Array.Empty<int>(), SelectionSort.Sort(Array.Empty<int>()));
        CollectionAssert.AreEqual(new[] { 7 }, SelectionSort.Sort(new[] { 7 }));
        var values = new[] { 5, 3, 8, 4, 2 };
        CollectionAssert.AreEqual(new[] { 2, 3, 4, 5, 8 }, SelectionSort.Sort(values));
        CollectionAssert.AreEqual(new[] { 5, 3, 8, 4, 2 }, values);
        CollectionAssert.AreEqual(new[] { -1, -1, 0, 3, 3 }, SelectionSort.Sort(new[] { 3, -1, 3, 0, -1 }));

        TestContext.WriteLine("Selection sort (C#): passed");
    }
}
