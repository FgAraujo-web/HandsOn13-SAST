using HandsOn13.Api.Services.Vulnerable;

namespace HandsOn13.Tests.Unit;

public class CryptographyServiceTests
{
    [Fact]
    public void HashDemoValueReturnsSha256Hash()
    {
        var result = CryptographyService.HashDemoValue("abc");

        Assert.Equal(
            "BA7816BF8F01CFEA414140DE5DAE2223B00361A396177A9CB410FF61F20015AD",
            Convert.ToHexString(result));
    }

    [Fact]
    public void HashDemoValueReturns32Bytes()
    {
        var result = CryptographyService.HashDemoValue("SecureCode");

        Assert.Equal(32, result.Length);
    }

    [Fact]
    public void HashDemoValueWithSameInputReturnsSameHash()
    {
        var first = CryptographyService.HashDemoValue("SecureCode");
        var second = CryptographyService.HashDemoValue("SecureCode");

        Assert.Equal(first, second);
    }

    [Fact]
    public void HashDemoValueWithDifferentInputsReturnsDifferentHashes()
    {
        var first = CryptographyService.HashDemoValue("Value1");
        var second = CryptographyService.HashDemoValue("Value2");

        Assert.NotEqual(
            Convert.ToHexString(first),
            Convert.ToHexString(second));
    }
}
