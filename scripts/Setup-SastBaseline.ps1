$ErrorActionPreference = 'Stop'
$root = Join-Path $HOME 'source\repos\HandsOn13.SAST'
Set-Location $root
if (!(Test-Path 'HandsOn13.Api/HandsOn13.Api.csproj')) { throw 'API nao encontrada.' }
$folder = 'HandsOn13.Api/Services/Vulnerable'
New-Item -ItemType Directory -Force $folder | Out-Null
$files = [ordered]@{
'SqlInjectionService.cs' = @'
using System.Data.Common;
namespace HandsOn13.Api.Services.Vulnerable;
internal static class SqlInjectionService
{
    internal static DbCommand CreateQuery(DbConnection connection, string name)
    {
        var command = connection.CreateCommand();
        command.CommandText = "SELECT * FROM Demo WHERE Name = '" + name + "'";
        return command;
    }
}
'@
'FileAccessService.cs' = @'
namespace HandsOn13.Api.Services.Vulnerable;
internal static class FileAccessService
{
    internal static string ReadDemoFile(string root, string name) =>
        File.ReadAllText(Path.Combine(root, name));
}
'@
'CredentialsService.cs' = @'
namespace HandsOn13.Api.Services.Vulnerable;
internal static class CredentialsService
{
    // Synthetic fixture, not a real credential.
    internal static string GetDemoPassword() => "DEMO_ONLY_NOT_A_REAL_PASSWORD";
}
'@
'CryptographyService.cs' = @'
using System.Security.Cryptography;
using System.Text;
namespace HandsOn13.Api.Services.Vulnerable;
internal static class CryptographyService
{
    internal static byte[] HashDemoValue(string value) => MD5.HashData(Encoding.UTF8.GetBytes(value));
}
'@
'TokenService.cs' = @'
namespace HandsOn13.Api.Services.Vulnerable;
internal static class TokenService
{
    internal static int CreateDemoToken() => Random.Shared.Next();
}
'@
'ErrorHandlingService.cs' = @'
namespace HandsOn13.Api.Services.Vulnerable;
internal static class ErrorHandlingService
{
    internal static string FormatDemoError(Exception exception) => exception.ToString();
}
'@
'HtmlRenderingService.cs' = @'
namespace HandsOn13.Api.Services.Vulnerable;
internal static class HtmlRenderingService
{
    internal static string RenderDemoHtml(string name) => "<p>" + name + "</p>";
}
'@
'CommandService.cs' = @'
using System.Diagnostics;
namespace HandsOn13.Api.Services.Vulnerable;
internal static class CommandService
{
    // Models unsafe shell argument construction; never starts a process.
    internal static ProcessStartInfo CreateDemoCommand(string value) => new("cmd.exe", "/c echo " + value);
}
'@
}
foreach ($name in $files.Keys) {
    if (Test-Path (Join-Path $folder $name)) { throw "Ficheiro existente: $name" }
}
foreach ($name in $files.Keys) {
    Set-Content -Path (Join-Path $folder $name) -Value $files[$name] -Encoding UTF8
    Write-Host "Criado: $name"
}
dotnet build HandsOn13.SAST.slnx --no-incremental
if ($LASTEXITCODE -ne 0) { throw 'Falha na compilacao.' }
Write-Host 'BASELINE SAST CRIADA' -ForegroundColor Green
