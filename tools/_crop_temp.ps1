
Add-Type -AssemblyName System.Drawing
$bmp = [System.Drawing.Bitmap]::FromFile("screenshots/startup/phase3/device_11_card4.png")
$rect = [System.Drawing.Rectangle]::new(0, 1000, 1080, 1400)
$crop = $bmp.Clone($rect, $bmp.PixelFormat)
$crop.Save("screenshots/startup/phase3/device_11_crop.png")
$crop.Dispose()
$bmp.Dispose()
