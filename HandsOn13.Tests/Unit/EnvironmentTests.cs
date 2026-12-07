using Xunit;
namespace HandsOn13.Tests.Unit;
public class EnvironmentTests
{
    [Fact]
    public void TestEnvironmentIsReady() => Assert.True(Environment.Version.Major >= 10);
}

