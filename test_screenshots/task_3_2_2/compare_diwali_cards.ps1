Add-Type -AssemblyName System.Drawing

$dir = "D:\projects\master\main-user-app\test_screenshots\task_3_2_2"
$devicePath = Join-Path $dir "samsung_a73_portrait.png"
$figmaPath = Join-Path $dir "figma_reference_2_2.png"

$deviceBmp = [System.Drawing.Bitmap]::FromFile($devicePath)
$figmaBmp = [System.Drawing.Bitmap]::FromFile($figmaPath)

Write-Output "Device size: $($deviceBmp.Width)x$($deviceBmp.Height)"
Write-Output "Figma size: $($figmaBmp.Width)x$($figmaBmp.Height)"

# 1. Sweep Y offset around 605 to find exact alignment of the advertisement band / frame 2:2
$bestY = 605
$minDiff = [double]::MaxValue

for ($testY = 600; $testY -le 612; $testY++) {
    $diffSum = 0
    $samples = 0
    for ($x = 100; $x -lt 980; $x += 20) {
        for ($y = 20; $y -lt 150; $y += 10) {
            $cDev = $deviceBmp.GetPixel($x, $testY + $y)
            $cFig = $figmaBmp.GetPixel($x, $y)
            $d = [Math]::Abs($cDev.R - $cFig.R) + [Math]::Abs($cDev.G - $cFig.G) + [Math]::Abs($cDev.B - $cFig.B)
            $diffSum += $d
            $samples++
        }
    }
    $avg = $diffSum / $samples
    if ($avg -lt $minDiff) {
        $minDiff = $avg
        $bestY = $testY
    }
}

Write-Output "Best Y offset for Frame 2:2 on device: $bestY (sample avg diff = $minDiff)"

# 2. Crop full Frame 2:2 from device
$frameCrop = new-object System.Drawing.Bitmap(1080, 945)
$g = [System.Drawing.Graphics]::FromImage($frameCrop)
$rectDest = new-object System.Drawing.Rectangle(0, 0, 1080, 945)
$rectSrc = new-object System.Drawing.Rectangle(0, $bestY, 1080, 945)
$g.DrawImage($deviceBmp, $rectDest, $rectSrc, [System.Drawing.GraphicsUnit]::Pixel)
$g.Dispose()
$frameCrop.Save((Join-Path $dir "samsung_a73_frame_2_2_crop.png"), [System.Drawing.Imaging.ImageFormat]::Png)

# 3. Crop cards section (y: 184..945, height: 761)
$cardsH = 761
$cardsYOffset = 184 # 68 * 2.7 = 183.6 ~ 184

$devCards = new-object System.Drawing.Bitmap(1080, $cardsH)
$gDev = [System.Drawing.Graphics]::FromImage($devCards)
$gDev.DrawImage($frameCrop, (new-object System.Drawing.Rectangle(0,0,1080,$cardsH)), (new-object System.Drawing.Rectangle(0,$cardsYOffset,1080,$cardsH)), [System.Drawing.GraphicsUnit]::Pixel)
$gDev.Dispose()
$devCards.Save((Join-Path $dir "samsung_a73_cards_crop.png"), [System.Drawing.Imaging.ImageFormat]::Png)

$figmaCards = new-object System.Drawing.Bitmap(1080, $cardsH)
$gFig = [System.Drawing.Graphics]::FromImage($figmaCards)
$gFig.DrawImage($figmaBmp, (new-object System.Drawing.Rectangle(0,0,1080,$cardsH)), (new-object System.Drawing.Rectangle(0,$cardsYOffset,1080,$cardsH)), [System.Drawing.GraphicsUnit]::Pixel)
$gFig.Dispose()
$figmaCards.Save((Join-Path $dir "figma_cards_crop.png"), [System.Drawing.Imaging.ImageFormat]::Png)

# 4. Compute pixel difference and heatmap
$heatmap = new-object System.Drawing.Bitmap(1080, $cardsH)
$totalPixels = 1080 * $cardsH
$diffSum = 0
$countGt24 = 0
$countGt64 = 0

for ($y = 0; $y -lt $cardsH; $y++) {
    for ($x = 0; $x -lt 1080; $x++) {
        $c1 = $devCards.GetPixel($x, $y)
        $c2 = $figmaCards.GetPixel($x, $y)
        $dr = [Math]::Abs($c1.R - $c2.R)
        $dg = [Math]::Abs($c1.G - $c2.G)
        $db = [Math]::Abs($c1.B - $c2.B)
        $maxDiff = [Math]::Max($dr, [Math]::Max($dg, $db))
        $diffSum += ($dr + $dg + $db) / 3.0

        if ($maxDiff -gt 24) { $countGt24++ }
        if ($maxDiff -gt 64) { $countGt64++ }

        # Heatmap color: black if equal, red/yellow if differing
        if ($maxDiff -le 10) {
            $heatmap.SetPixel($x, $y, [System.Drawing.Color]::FromArgb(0, 0, 0))
        } elseif ($maxDiff -le 30) {
            $heatmap.SetPixel($x, $y, [System.Drawing.Color]::FromArgb(0, 0, 180))
        } elseif ($maxDiff -le 64) {
            $heatmap.SetPixel($x, $y, [System.Drawing.Color]::FromArgb(255, 165, 0))
        } else {
            $heatmap.SetPixel($x, $y, [System.Drawing.Color]::FromArgb(255, 0, 0))
        }
    }
}

$heatmap.Save((Join-Path $dir "cards_diff_heatmap.png"), [System.Drawing.Imaging.ImageFormat]::Png)

# 5. Side-by-side image: Figma cards (top) + Device cards (bottom)
$sbs = new-object System.Drawing.Bitmap(1080, ($cardsH * 2))
$gSbs = [System.Drawing.Graphics]::FromImage($sbs)
$gSbs.DrawImage($figmaCards, 0, 0)
$gSbs.DrawImage($devCards, 0, $cardsH)
$gSbs.Dispose()
$sbs.Save((Join-Path $dir "side_by_side_cards.png"), [System.Drawing.Imaging.ImageFormat]::Png)

# 6. Report metrics
$meanDiff = $diffSum / $totalPixels
$pctGt24 = ($countGt24 / $totalPixels) * 100
$pctGt64 = ($countGt64 / $totalPixels) * 100

Write-Output "--- PIXEL COMPARISON RESULTS (CARDS SECTION 1080x$cardsH) ---"
Write-Output "Mean absolute channel difference: $([Math]::Round($meanDiff, 2)) / 255"
Write-Output "Pixels differing > 24/255: $([Math]::Round($pctGt24, 2)) %"
Write-Output "Pixels differing > 64/255: $([Math]::Round($pctGt64, 2)) %"

# Cleanup
$deviceBmp.Dispose()
$figmaBmp.Dispose()
$frameCrop.Dispose()
$devCards.Dispose()
$figmaCards.Dispose()
$heatmap.Dispose()
$sbs.Dispose()
