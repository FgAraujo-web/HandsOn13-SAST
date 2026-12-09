using System.Security.Cryptography;
using System.Text;

namespace HandsOn13.Api.Services.Vulnerable;

internal static class CryptographyService
{
    internal static byte[] HashDemoValue(string value)
        => SHA256.HashData(Encoding.UTF8.GetBytes(value));
}
