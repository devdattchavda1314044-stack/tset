param(
  [string]$Label,
  [int]$TapX = -1,
  [int]$TapY = -1,
  [string]$TapSeq = ""
)

$adb = "C:\Android\platform-tools\adb.exe"
$dir = "D:\projects\master\main-user-app\test_verification_screenshots"
Add-Type -AssemblyName System.Drawing

function Save-Shot([string]$name) {
  & $adb -s RZCW21BCNTN shell screencap -p /sdcard/vcap.png | Out-Null
  & $adb -s RZCW21BCNTN pull /sdcard/vcap.png "$dir\$name.png" | Out-Null
  $src = [System.Drawing.Image]::FromFile("$dir\$name.png")
  $bmp = New-Object System.Drawing.Bitmap(360, 800)
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.DrawImage($src, 0, 0, 360, 800)
  $bmp.Save("$dir\${name}_small.png", [System.Drawing.Imaging.ImageFormat]::Png)
  $g.Dispose(); $bmp.Dispose(); $src.Dispose()
  return (Get-Item "$dir\$name.png").Length
}

if ($TapX -ge 0) {
  & $adb -s RZCW21BCNTN shell input tap $TapX $TapY | Out-Null
}
if ($TapSeq) {
  foreach ($coord in $TapSeq.Split(';')) {
    $p = $coord.Split(',')
    & $adb -s RZCW21BCNTN shell input tap $p[0] $p[1] | Out-Null
    Start-Sleep -Milliseconds 120
  }
}

Start-Sleep -Milliseconds 180
$skeletonSize = Save-Shot "${Label}_skeleton"
Start-Sleep -Milliseconds 1100
$contentSize = Save-Shot "${Label}_content"
Write-Output "$Label : skeletonPngBytes=$skeletonSize contentPngBytes=$contentSize"
