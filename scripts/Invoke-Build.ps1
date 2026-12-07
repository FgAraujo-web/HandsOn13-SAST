Push-Location (Join-Path $PSScriptRoot '..')
try { dotnet build HandsOn13.SAST.slnx; if ($LASTEXITCODE -ne 0) { throw 'Falha na compilacao.' } } finally { Pop-Location }
