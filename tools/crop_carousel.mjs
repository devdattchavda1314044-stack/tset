import { execSync } from 'child_process';

const psScript = `
Add-Type -AssemblyName System.Drawing

function CropAndSave($src, $dst, $x, $y, $w, $h) {
  $bmp = [System.Drawing.Bitmap]::FromFile($src)
  $rect = [System.Drawing.Rectangle]::new($x, $y, $w, $h)
  $crop = $bmp.Clone($rect, $bmp.PixelFormat)
  $crop.Save($dst)
  $crop.Dispose()
  $bmp.Dispose()
}

$dir = "screenshots/startup/phase2"

CropAndSave "$dir/device_7_carousel_scrolled.png" "$dir/device_7_top.png" 0 0 1080 1200
CropAndSave "$dir/device_7_carousel_scrolled.png" "$dir/device_7_bottom.png" 0 1200 1080 1200
`;

const fs = await import('fs');
fs.default.writeFileSync('tools/crop_carousel.ps1', psScript);
execSync('powershell -ExecutionPolicy Bypass -File tools/crop_carousel.ps1');
console.log('Done');
