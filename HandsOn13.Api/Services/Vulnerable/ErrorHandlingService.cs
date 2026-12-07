namespace HandsOn13.Api.Services.Vulnerable;
internal static class ErrorHandlingService
{
    internal static string FormatDemoError(Exception exception) => exception.ToString();
}
