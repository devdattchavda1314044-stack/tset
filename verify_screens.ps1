param(
  [string]$ScreenName,
  [string]$OutputFile
)

Add-Type -AssemblyName System.Drawing

Write-Host "Verifying $ScreenName..."
& adb -s RZCW21BCNTN shell "input keyevent 224; wm dismiss-keyguard" | Out-Null
& adb -s RZCW21BCNTN forward tcp:8888 tcp:8888 | Out-Null

try {
  $resp = Invoke-RestMethod -TimeoutSec 4 -Uri "http://127.0.0.1:8888/$ScreenName"
} catch {
  Write-Host "Re-activating app..."
  & adb -s RZCW21BCNTN shell am start -n com.example.main_user_app/.MainActivity | Out-Null
  Start-Sleep -Milliseconds 1200
  & adb -s RZCW21BCNTN forward tcp:8888 tcp:8888 | Out-Null
  $resp = Invoke-RestMethod -TimeoutSec 4 -Uri "http://127.0.0.1:8888/$ScreenName"
}

Start-Sleep -Milliseconds 700
& adb -s RZCW21BCNTN shell screencap -p /sdcard/temp_skel.png

Start-Sleep -Milliseconds 3200
& adb -s RZCW21BCNTN shell screencap -p /sdcard/temp_act.png

try {
  $backResp = Invoke-RestMethod -TimeoutSec 3 -Uri "http://127.0.0.1:8888/back"
} catch {
  & adb -s RZCW21BCNTN shell input keyevent 4
}
Start-Sleep -Milliseconds 500

$skelPath = "screenshots/${OutputFile}_skeleton.png"
$actPath = "screenshots/${OutputFile}_actual.png"
$compPath = "screenshots/comparison/${OutputFile}.png"

& adb -s RZCW21BCNTN pull /sdcard/temp_skel.png $skelPath | Out-Null
& adb -s RZCW21BCNTN pull /sdcard/temp_act.png $actPath | Out-Null

$s1 = [System.Drawing.Image]::FromFile($skelPath)
$s2 = [System.Drawing.Image]::FromFile($actPath)
[int]$w = 360; [int]$h = 800; [int]$totalW = $w * 2;
$combined = New-Object System.Drawing.Bitmap($totalW, $h)
$g = [System.Drawing.Graphics]::FromImage($combined)
$g.DrawImage($s1, 0, 0, $w, $h)
$g.DrawImage($s2, $w, 0, $w, $h)
$combined.Save($compPath, [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose(); $combined.Dispose(); $s1.Dispose(); $s2.Dispose()

Write-Host "Completed: $OutputFile -> $compPath"
