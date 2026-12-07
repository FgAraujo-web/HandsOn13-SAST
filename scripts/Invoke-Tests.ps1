Push-Location (Join-Path $PSScriptRoot '..')
try { dotnet test HandsOn13.SAST.slnx --verbosity normal; if ($LASTEXITCODE -ne 0) { throw 'Falha nos testes.' } } finally { Pop-Location }
