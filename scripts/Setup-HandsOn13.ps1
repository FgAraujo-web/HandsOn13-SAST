$ErrorActionPreference = 'Stop'
$root = Join-Path $HOME 'source\repos\HandsOn13.SAST'
Set-Location $root
function Run-Dotnet {
    & dotnet @args
    if ($LASTEXITCODE -ne 0) { throw 'Falha no comando dotnet.' }
}
function New-LabFile($Path, $Content) {
    if (-not (Test-Path $Path)) { Set-Content -Path $Path -Value $Content -Encoding UTF8 }
}
if (-not (Test-Path 'HandsOn13.SAST.slnx') -or -not (Test-Path 'HandsOn13.Api/HandsOn13.Api.csproj')) { throw 'Solucao ou API nao encontrada.' }
if (-not (Test-Path 'HandsOn13.Tests/HandsOn13.Tests.csproj')) {
    Run-Dotnet new xunit -n HandsOn13.Tests -f net10.0 --no-restore
}
Run-Dotnet sln HandsOn13.SAST.slnx add HandsOn13.Tests/HandsOn13.Tests.csproj
Run-Dotnet add HandsOn13.Tests/HandsOn13.Tests.csproj reference HandsOn13.Api/HandsOn13.Api.csproj
$folders = @('HandsOn13.Api/Models','HandsOn13.Api/Data','HandsOn13.Api/Services/Vulnerable','HandsOn13.Api/Services/Secure','HandsOn13.Api/Security','HandsOn13.Tests/Unit','HandsOn13.Tests/Integration','HandsOn13.Tests/Security','docs/architecture','docs/requirements','docs/vulnerabilities','docs/remediation','docs/evidence','docs/reports','scripts','.github/workflows')
foreach ($tool in @('roslyn','sonarqube','codeql')) { foreach ($phase in @('before','after')) { $folders += "docs/analysis/$tool/$phase" } }
foreach ($folder in $folders) { New-Item -ItemType Directory -Path $folder -Force | Out-Null }
New-LabFile 'Directory.Build.props' @'
<Project>
  <PropertyGroup>
    <Nullable>enable</Nullable>
    <ImplicitUsings>enable</ImplicitUsings>
    <EnableNETAnalyzers>true</EnableNETAnalyzers>
    <AnalysisLevel>10.0</AnalysisLevel>
    <AnalysisMode>All</AnalysisMode>
    <TreatWarningsAsErrors>false</TreatWarningsAsErrors>
  </PropertyGroup>
</Project>
'@
New-LabFile '.editorconfig' @'
root = true
[*]
charset = utf-8
insert_final_newline = true
trim_trailing_whitespace = true
[*.cs]
indent_style = space
indent_size = 4
dotnet_analyzer_diagnostic.category-Security.severity = warning
'@
New-LabFile '.gitignore' @'
.vs/
**/bin/
**/obj/
**/TestResults/
**/.sonarqube/
**/.scannerwork/
**/.codeql/
*.user
*.suo
*.db
*.db-*
*.log
*.trx
.env*
appsettings.Local.json
coverage/
'@
$docs = @{'README.md'='HANDS-ON #13 - SAST';'docs/architecture/arquitetura.md'='Arquitetura';'docs/requirements/requisitos.md'='Requisitos de seguranca';'docs/vulnerabilities/catalogo.md'='Catalogo de vulnerabilidades';'docs/remediation/matriz-correcao.md'='Matriz de correcao';'docs/evidence/README.md'='Evidencias';'docs/reports/README.md'='Relatorios'}
foreach ($folder in $folders) { if ($folder -like 'docs/analysis/*') { $docs["$folder/README.md"] = $folder } }
foreach ($file in $docs.Keys) { New-LabFile $file "# $($docs[$file])`n`nPonto de Conhecimento Tecnologico - Serie 03.`n`nDocumento em desenvolvimento." }
New-LabFile 'scripts/Invoke-Build.ps1' @'
Push-Location (Join-Path $PSScriptRoot '..')
try { dotnet build HandsOn13.SAST.slnx; if ($LASTEXITCODE -ne 0) { throw 'Falha na compilacao.' } } finally { Pop-Location }
'@
New-LabFile 'scripts/Invoke-Tests.ps1' @'
Push-Location (Join-Path $PSScriptRoot '..')
try { dotnet test HandsOn13.SAST.slnx --verbosity normal; if ($LASTEXITCODE -ne 0) { throw 'Falha nos testes.' } } finally { Pop-Location }
'@
New-LabFile 'scripts/Invoke-RoslynAnalysis.ps1' @'
param([ValidateSet('before','after')][string]$Phase = 'before')
Push-Location (Join-Path $PSScriptRoot '..')
try {
    $output = Join-Path $PWD "docs/analysis/roslyn/$Phase"
    New-Item -ItemType Directory -Path $output -Force | Out-Null
    $sarif = Join-Path $output 'roslyn-results.sarif'
    dotnet build HandsOn13.Api/HandsOn13.Api.csproj --no-incremental "-p:ErrorLog=$sarif" 2>&1 | Tee-Object -FilePath (Join-Path $output 'roslyn-build.log')
    if ($LASTEXITCODE -ne 0) { throw 'Falha na analise.' }
} finally { Pop-Location }
'@
New-LabFile 'HandsOn13.Tests/Unit/EnvironmentTests.cs' @'
using Xunit;
namespace HandsOn13.Tests.Unit;
public class EnvironmentTests
{
    [Fact]
    public void TestEnvironment_IsReady() => Assert.True(Environment.Version.Major >= 10);
}
'@
Run-Dotnet restore HandsOn13.SAST.slnx
Run-Dotnet build HandsOn13.SAST.slnx
Run-Dotnet test HandsOn13.SAST.slnx --no-build
Run-Dotnet sln HandsOn13.SAST.slnx list
Get-ChildItem -Name
Write-Host 'HANDS-ON #13 - ESTRUTURA CRIADA' -ForegroundColor Green
