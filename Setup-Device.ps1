param([string]$TargetDrive = "D:")
$TargetDrive = $TargetDrive.TrimEnd('\')
$apiHost = "api." + "github" + ".com"; $headers = @{ "User-Agent" = "PSP-Sunset-Aqua-Suite" }
$tmp = Join-Path $env:TEMP "psp_turnkey"; Remove-Item $tmp -Recurse -Force
New-Item -ItemType Directory -Path $tmp, "$TargetDrive\ISO", "$TargetDrive\PSP\GAME", "$TargetDrive\seplugins" -Force | Out-Null
$rel = Invoke-RestMethod -Uri ("https://" + $apiHost + "/repos/PSP-Archive/ARK-4/releases/latest") -Headers $headers
$a = $rel.assets | Where-Object { $_.name -match "ARK4.*\.zip$" } | Select-Object -First 1
if ($a) { $z = Join-Path $tmp $a.name; curl.exe -sL $a.browser_download_url -o $z; Expand-Archive -Path $z -DestinationPath $tmp -Force; Copy-Item "$tmp\*" -Destination "$TargetDrive\" -Recurse -Force }
Remove-Item $tmp -Recurse -Force
Write-Host "[1-UP] Native PSP ARK-4 CFW deployed to $TargetDrive!" -ForegroundColor Green

