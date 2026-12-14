using ListAlgo;
using Microsoft.VisualStudio.TestTools.UnitTesting;

namespace ListAlgo.Tests;

[TestClass]
public sealed class FactorialTests
{
    public TestContext TestContext { get; set; } = null!;

    [TestMethod]
    public void FactorialCases()
    {
        Assert.AreEqual(1, Factorial.Calculate(0));
        Assert.AreEqual(1, Factorial.Calculate(1));
        Assert.AreEqual(2, Factorial.Calculate(2));
        Assert.AreEqual(6, Factorial.Calculate(3));
        Assert.AreEqual(24, Factorial.Calculate(4));
        Assert.AreEqual(120, Factorial.Calculate(5));

        TestContext.WriteLine("Factorial (C#): passed");
    }
}
