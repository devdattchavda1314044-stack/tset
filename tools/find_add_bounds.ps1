Add-Type -AssemblyName System.Drawing
$bmp = [System.Drawing.Bitmap]::FromFile('D:\projects\master\main-user-app\screenshots\phase6\_current.png')
# Card 1 is on the left third: x between 150 and 350
# Let's inspect rows from y=1200 to 1800
$minX = 9999; $maxX = 0; $minY = 9999; $maxY = 0; $count = 0
for ($y = 1200; $y -lt 1800; $y++) {
  for ($x = 180; $x -lt 360; $x++) {
    $c = $bmp.GetPixel($x, $y)
    # Check for green: in Color(0xFF28821E) R=40, G=130, B=30
    if ($c.G -gt 110 -and $c.R -lt 70 -and $c.B -lt 70) {
      if ($x -lt $minX) { $minX = $x }
      if ($x -gt $maxX) { $maxX = $x }
      if ($y -lt $minY) { $minY = $y }
      if ($y -gt $maxY) { $maxY = $y }
      $count++
    }
  }
}
Write-Output "Found $count green pixels: X=[$minX, $maxX], Y=[$minY, $maxY]"
$bmp.Dispose()
