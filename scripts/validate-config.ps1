[CmdletBinding()] param([Parameter(Mandatory=$true)][string]$Config)
$ErrorActionPreference='Stop'
try { $d = Get-Content -Raw -LiteralPath $Config | ConvertFrom-Json } catch { throw "invalid JSON: $($_.Exception.Message)" }
$required = 'distribution','version','architecture','bootMode','output','storage','identity','localization','packages'
foreach ($k in $required) { if ($null -eq $d.$k) { throw "missing field: $k" } }
if ($d.distribution -notin @('debian','ubuntu')) { throw 'distribution must be debian or ubuntu' }
if (($d.distribution -eq 'debian' -and "$($d.version)" -notin @('12','13')) -or ($d.distribution -eq 'ubuntu' -and "$($d.version)" -ne '24.04')) { throw 'unsupported distribution/version' }
if ($d.architecture -notin @('amd64','arm64') -or $d.bootMode -notin @('bios','uefi','both')) { throw 'invalid architecture or bootMode' }
if ([int]$d.storage.sizeGiB -lt 2) { throw 'storage.sizeGiB must be >= 2' }
if ($d.identity.hostname -notmatch '^[A-Za-z0-9][A-Za-z0-9.-]{0,62}$' -or $d.identity.username -notmatch '^[a-z_][a-z0-9_-]{0,31}$') { throw 'invalid identity hostname/username' }
if ($d.localization.timezone -isnot [string] -or $d.localization.locale -isnot [string]) { throw 'localization requires timezone and locale' }
foreach ($p in @($d.packages)) { if ($p -notmatch '^[A-Za-z0-9.+-]+$') { throw "invalid package: $p" } }
Write-Output "valid: $Config"
