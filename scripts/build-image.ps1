[CmdletBinding()] param([Parameter(Mandatory=$true)][string]$Config,[switch]$DryRun)
$ErrorActionPreference='Stop'; $root=Split-Path $PSScriptRoot -Parent
& (Join-Path $PSScriptRoot 'validate-config.ps1') -Config $Config | Out-Null
$d=Get-Content -Raw $Config|ConvertFrom-Json; $ts=(Get-Date).ToUniversalTime().ToString('yyyyMMddTHHmmssZ'); New-Item -ItemType Directory -Force $d.output|Out-Null
$modes = if ($d.bootMode -eq 'both') { @('bios','uefi') } else { @($d.bootMode) }
foreach($mode in $modes){$stem="$($d.distribution)-$($d.version)-$($d.architecture)-$mode-$ts"; $w=Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid()); New-Item -ItemType Directory $w|Out-Null
  @"
instance-id: forge-$($d.identity.hostname)
local-hostname: $($d.identity.hostname)
"@ | Set-Content (Join-Path $w 'meta-data')
  $pk=($d.packages|ForEach-Object{"  - $_"}) -join "`n"; $keys=($d.identity.sshAuthorizedKeys|ForEach-Object{"      - $_"}) -join "`n"
  $u="#cloud-config`nlocale: $($d.localization.locale)`ntimezone: $($d.localization.timezone)`npackage_update: true`npackages:`n$pk`nusers:`n  - name: $($d.identity.username)`n    sudo: ALL=(ALL) NOPASSWD:ALL`n    groups: [sudo]`n    shell: /bin/bash`n    ssh_authorized_keys:`n$keys`nssh_pwauth: false`nruncmd:`n  - [ systemctl, enable, --now, ssh ]`n"; Set-Content (Join-Path $w 'user-data') $u
  $out=Join-Path $d.output "$stem.iso"; if($DryRun){Write-Output "DRY-RUN $out"; continue}; $x=(Get-Command xorriso -ErrorAction SilentlyContinue); if(!$x){$x=Get-Command genisoimage -ErrorAction SilentlyContinue}; if(!$x){throw 'missing xorriso or genisoimage'}; & $x.Source -as mkisofs -volid CIDATA -joliet -rock -output $out (Join-Path $w 'user-data') (Join-Path $w 'meta-data'); Write-Output $out }
