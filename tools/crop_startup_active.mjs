import fs from 'fs';
import { execSync } from 'child_process';

const psScript = `
Add-Type -AssemblyName System.Drawing
$bmp = [System.Drawing.Bitmap]::FromFile("screenshots/startup/phase2/device_startup_tab_active.png")

# Crop top half
$rectTop = [System.Drawing.Rectangle]::new(0, 0, $bmp.Width, 1200)
$cropTop = $bmp.Clone($rectTop, $bmp.PixelFormat)
$cropTop.Save("screenshots/startup/phase2/device_startup_top_half.png")
$cropTop.Dispose()

# Crop bottom half
$rectBottom = [System.Drawing.Rectangle]::new(0, 1200, $bmp.Width, 1200)
$cropBottom = $bmp.Clone($rectBottom, $bmp.PixelFormat)
$cropBottom.Save("screenshots/startup/phase2/device_startup_bottom_half.png")
$cropBottom.Dispose()

$bmp.Dispose()
Write-Host "Cropped device_startup_tab_active"
`;

fs.writeFileSync('tools/crop_startup_active.ps1', psScript);
execSync('powershell -ExecutionPolicy Bypass -File tools/crop_startup_active.ps1');
