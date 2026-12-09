using System.Diagnostics;

namespace HandsOn13.Api.Services.Vulnerable;

internal static class CommandService
{
    // Models safe process configuration; never starts a process.
    internal static ProcessStartInfo CreateDemoCommand(string value)
    {
        var executable = Path.Combine(
            Environment.SystemDirectory,
            "whoami.exe");

        var startInfo = new ProcessStartInfo
        {
            FileName = executable,
            UseShellExecute = false,
            RedirectStandardOutput = true,
            RedirectStandardError = true
        };

        if (string.Equals(value, "/user", StringComparison.Ordinal))
        {
            startInfo.ArgumentList.Add("/user");
        }

        return startInfo;
    }
}
