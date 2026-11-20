Add-Type -AssemblyName System.Drawing

$rawPath = 'tools/_root_export_raw.json'
$json = [System.IO.File]::ReadAllText($rawPath)
if ($json[0] -eq [char]0xFEFF) { $json = $json.Substring(1) }
$d = ConvertFrom-Json $json
$res = $d.result
if (-not $res) { $res = $d }

$bytes = [Convert]::FromBase64String($res.b64)
$ms = New-Object System.IO.MemoryStream(,$bytes)
$fullImg = [System.Drawing.Bitmap]::FromStream($ms)

# Root frame @ 2x: width = 1132, height = 4000
# Section 3:1975 (Shop by brands): y=1120 -> @2x y=2240, h=504 -> ends at y=2744
# Section 3:1997 (Date bites): y=1372 -> @2x y=2744, h=1256 -> ends at y=4000
# Crop boundary around y=2500 to y=3100 (height 600px): covers bottom of brands + top of date bites
$cropRect = New-Object System.Drawing.Rectangle(0, 2500, 1132, 600)
$boundaryBmp = $fullImg.Clone($cropRect, $fullImg.PixelFormat)
$boundaryBmp.Save('screenshots/phase6/figma_boundary_brands_to_date_bites.png', [System.Drawing.Imaging.ImageFormat]::Png)
$boundaryBmp.Dispose()

$fullImg.Dispose()
$ms.Dispose()

Write-Output "Saved boundary screenshot: screenshots/phase6/figma_boundary_brands_to_date_bites.png"
