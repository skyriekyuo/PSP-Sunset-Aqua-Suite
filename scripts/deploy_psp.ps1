$d=(Get-PSDrive -PSProvider FileSystem|?{Test-Path "$($_.Root)PSP"}|select -First 1).Name+":"
if($d -eq ":"){throw "PSP Memory Stick not detected!"}
md "$d\ISO","$d\PSP\GAME","$d\PSP\THEME","$d\PSP\SAVEDATA","$d\PSP\PHOTO","$d\PSP\MUSIC","$d\seplugins" -Force|Out-Null
cp "$PSScriptRoot\..\seplugins\*" "$d\seplugins\" -Force
py "$PSScriptRoot\build_psp_assets.py" "$d\"
Write-Host "PSP Memory Stick ($d) Ready!" -ForegroundColor Green
