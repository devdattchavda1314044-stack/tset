import fs from 'fs';
import { execSync } from 'child_process';

const psScript = `
Add-Type -AssemblyName System.Drawing
$bmp = [System.Drawing.Bitmap]::FromFile("screenshots/startup/phase2/device_3_bottom_half.png")

# Let's crop just the bottom navigation bar (y = 800 to 1200 of bottom half = 2000 to 2400 of full screen)
$rectNav = [System.Drawing.Rectangle]::new(0, 800, $bmp.Width, 400)
$cropNav = $bmp.Clone($rectNav, $bmp.PixelFormat)
$cropNav.Save("screenshots/startup/phase2/device_nav_bar.png")
$cropNav.Dispose()
$bmp.Dispose()
Write-Host "Cropped nav bar"
`;

fs.writeFileSync('tools/crop_nav.ps1', psScript);
execSync('powershell -ExecutionPolicy Bypass -File tools/crop_nav.ps1');
