Add-Type -AssemblyName System.Drawing
$bmp = [System.Drawing.Bitmap]::FromFile('D:\projects\master\main-user-app\screenshots\phase6\_current.png')
# Heart is outline on photo around x=250..340, y=1180..1300
$minX = 9999; $maxX = 0; $minY = 9999; $maxY = 0; $count = 0
for ($y = 1180; $y -lt 1320; $y++) {
  for ($x = 250; $x -lt 340; $x++) {
    $c = $bmp.GetPixel($x, $y)
    # The heart is white or grey stroke
    if ($c.R -gt 220 -and $c.G -gt 220 -and $c.B -gt 220) {
      if ($x -lt $minX) { $minX = $x }
      if ($x -gt $maxX) { $maxX = $x }
      if ($y -lt $minY) { $minY = $y }
      if ($y -gt $maxY) { $maxY = $y }
      $count++
    }
  }
}
Write-Output "White pixels in heart area: $count pixels: X=[$minX, $maxX], Y=[$minY, $maxY]"
$bmp.Dispose()
