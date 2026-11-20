import fs from 'fs';
import path from 'path';

let raw = fs.readFileSync('tools/_products_export_raw.json', 'utf8');
if (raw.charCodeAt(0) === 0xFEFF) raw = raw.slice(1);
const data = JSON.parse(raw);
const list = data.result || data;

const targetDir = 'assets/shop/product_list/date_bites';
fs.mkdirSync(targetDir, { recursive: true });

for (const item of list) {
  const buf = Buffer.from(item.bytesB64, 'base64');
  const filePath = path.join(targetDir, `${item.name}.png`);
  fs.writeFileSync(filePath, buf);
  const w = buf.readUInt32BE(16);
  const h = buf.readUInt32BE(20);
  console.log(`Saved ${filePath} (${w}x${h}, ${buf.length} bytes)`);
}
