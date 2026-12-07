using System.Diagnostics;
namespace HandsOn13.Api.Services.Vulnerable;
internal static class CommandService
{
    // Models unsafe shell argument construction; never starts a process.
    internal static ProcessStartInfo CreateDemoCommand(string value) => new("cmd.exe", "/c echo " + value);
}
