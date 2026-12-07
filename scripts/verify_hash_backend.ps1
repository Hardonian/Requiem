$ErrorActionPreference = 'Stop'
$binary = if (Test-Path './build/Release/requiem.exe') { './build/Release/requiem.exe' } elseif (Test-Path './build/requiem.exe') { './build/requiem.exe' } elseif (Test-Path './build/requiem') { './build/requiem' } else { throw 'Requiem binary not found; run the build first' }
$healthText = & $binary health
if ($LASTEXITCODE -ne 0) { throw 'Requiem health failed' }
Write-Output $healthText
$health = $healthText | ConvertFrom-Json
if ($health.hash_primitive -ne 'blake3') { throw 'hash primitive is not blake3' }
if (-not $health.hash_backend -or $health.hash_backend -in @('fallback', 'unavailable')) { throw 'hash backend is not authoritative' }
& $binary validate-replacement
if ($LASTEXITCODE -ne 0) { throw 'Replacement validation failed' }
