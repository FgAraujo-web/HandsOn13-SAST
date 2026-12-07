namespace HandsOn13.Api.Services.Vulnerable;
internal static class TokenService
{
    internal static int CreateDemoToken() => Random.Shared.Next();
}
