import fs from 'fs';
import { execSync } from 'child_process';

function cropAndSave(src, dst, x, y, w, h) {
  const psScript = `
Add-Type -AssemblyName System.Drawing
$bmp = [System.Drawing.Bitmap]::FromFile("${src.replace(/\\/g, '\\\\')}")
$rect = [System.Drawing.Rectangle]::new(${x}, ${y}, ${w}, ${h})
$crop = $bmp.Clone($rect, $bmp.PixelFormat)
$crop.Save("${dst.replace(/\\/g, '\\\\')}")
$crop.Dispose()
$bmp.Dispose()
`;
  fs.writeFileSync('tools/_crop_temp.ps1', psScript);
  execSync('powershell -ExecutionPolicy Bypass -File tools/_crop_temp.ps1');
}

cropAndSave('screenshots/startup/phase3/device_7_carousel_swiped.png', 'screenshots/startup/phase3/device_7_bottom.png', 0, 1000, 1080, 1400);
console.log('Done');
