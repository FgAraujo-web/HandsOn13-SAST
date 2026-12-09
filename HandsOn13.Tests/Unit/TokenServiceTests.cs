using HandsOn13.Api.Services.Vulnerable;
using Xunit;

namespace HandsOn13.Tests.Unit;

public class TokenServiceTests
{
    [Fact]
    public void CreateDemoTokenReturnsNonNegativeValue()
    {
        var token = TokenService.CreateDemoToken();

        Assert.True(token >= 0);
    }

    [Fact]
    public void CreateDemoTokenReturnsValueBelowMaximum()
    {
        var token = TokenService.CreateDemoToken();

        Assert.True(token < int.MaxValue);
    }

    [Fact]
    public void CreateDemoTokenReturnsValidValuesAcrossMultipleCalls()
    {
        for (var i = 0; i < 100; i++)
        {
            var token = TokenService.CreateDemoToken();

            Assert.InRange(token, 0, int.MaxValue - 1);
        }
    }
}
