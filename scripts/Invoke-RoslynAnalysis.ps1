param([ValidateSet('before','after')][string]$Phase = 'before')
Push-Location (Join-Path $PSScriptRoot '..')
try {
    $output = Join-Path $PWD "docs/analysis/roslyn/$Phase"
    New-Item -ItemType Directory -Path $output -Force | Out-Null
    $sarif = Join-Path $output 'roslyn-results.sarif'
    dotnet build HandsOn13.Api/HandsOn13.Api.csproj --no-incremental "-p:ErrorLog=$sarif" 2>&1 | Tee-Object -FilePath (Join-Path $output 'roslyn-build.log')
    if ($LASTEXITCODE -ne 0) { throw 'Falha na analise.' }
} finally { Pop-Location }
