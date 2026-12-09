using System.Security.Cryptography;

namespace HandsOn13.Api.Services.Vulnerable;

internal static class TokenService
{
    internal static int CreateDemoToken()
        => RandomNumberGenerator.GetInt32(int.MaxValue);
}
