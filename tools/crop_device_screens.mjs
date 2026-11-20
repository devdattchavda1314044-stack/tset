import fs from 'fs';
import { execSync } from 'child_process';

// Let's use PowerShell with System.Drawing to crop device screenshots to 1080x1350 or specific regions
const psScript = `
Add-Type -AssemblyName System.Drawing
$bmp = [System.Drawing.Bitmap]::FromFile("screenshots/startup/phase2/device_3_top_buys_visible.png")

# Crop top half (1080x1200)
$rectTop = [System.Drawing.Rectangle]::new(0, 0, $bmp.Width, 1200)
$cropTop = $bmp.Clone($rectTop, $bmp.PixelFormat)
$cropTop.Save("screenshots/startup/phase2/device_3_top_half.png")
$cropTop.Dispose()

# Crop bottom half (1080x1200)
$rectBottom = [System.Drawing.Rectangle]::new(0, 1200, $bmp.Width, 1200)
$cropBottom = $bmp.Clone($rectBottom, $bmp.PixelFormat)
$cropBottom.Save("screenshots/startup/phase2/device_3_bottom_half.png")
$cropBottom.Dispose()

$bmp.Dispose()
Write-Host "Cropped device_3 into top_half and bottom_half"
`;

fs.writeFileSync('tools/crop_device_3.ps1', psScript);
execSync('powershell -ExecutionPolicy Bypass -File tools/crop_device_3.ps1');
console.log('Done cropping device_3');
