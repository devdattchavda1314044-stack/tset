Add-Type -AssemblyName System.Drawing
$bmp = [System.Drawing.Bitmap]::FromFile('D:\projects\master\main-user-app\screenshots\phase6\device_after_back.png')
for ($y = 1200; $y -lt 1800; $y += 5) {
  for ($x = 220; $x -lt 340; $x += 5) {
    $c = $bmp.GetPixel($x, $y)
    if ($c.G -gt 130 -and $c.R -lt 50 -and $c.B -lt 50) {
      Write-Output "Found green at ($x, $y) R=$($c.R) G=$($c.G) B=$($c.B)"
      break
    }
  }
}
$bmp.Dispose()
