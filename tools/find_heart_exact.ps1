Add-Type -AssemblyName System.Drawing
$bmp = [System.Drawing.Bitmap]::FromFile('D:\projects\master\main-user-app\screenshots\phase6\_current.png')
# Search for the heart SVG pixels around x=290..340, y=1000..1200
# The heart outline has stroke color in SVG: let's check pixels in that box
for ($y = 1000; $y -lt 1200; $y += 5) {
  for ($x = 300; $x -lt 330; $x += 5) {
    $c = $bmp.GetPixel($x, $y)
    # Check if there is a distinct heart pixel
    # Heart is white outline or near white on the reddish background
    # Red background has R > 150, G < 100, B < 80.
    # Heart outline is white: R > 230, G > 230, B > 230
    if ($c.R -gt 230 -and $c.G -gt 230 -and $c.B -gt 230) {
      Write-Output "Heart pixel at ($x, $y) R=$($c.R) G=$($c.G) B=$($c.B)"
    }
  }
}
$bmp.Dispose()
