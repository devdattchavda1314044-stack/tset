Add-Type -AssemblyName System.Drawing
$bmp = [System.Drawing.Bitmap]::FromFile('D:\projects\master\main-user-app\screenshots\phase6\_current.png')
# At x=100 (inside Card 1 image), check colors along y=950..1600
for ($y = 950; $y -lt 1600; $y += 20) {
  $c = $bmp.GetPixel(100, $y)
  Write-Output "y=$y R=$($c.R) G=$($c.G) B=$($c.B)"
}
$bmp.Dispose()
