import fs from 'fs';
import path from 'path';
import { execFileSync } from 'child_process';

const baseDir = 'assets/startup/top_buys';
const productsDir = path.join(baseDir, 'products');
const iconsDir = path.join(baseDir, 'icons');
const bannersDir = path.join(baseDir, 'banners');

fs.mkdirSync(productsDir, { recursive: true });
fs.mkdirSync(iconsDir, { recursive: true });
fs.mkdirSync(bannersDir, { recursive: true });

const scriptCode = `
const items = [];

// Helper to export PNG at scale 3
async function exportPng(id, name, scale = 3) {
  const node = await figma.getNodeByIdAsync(id);
  if (!node) return;
  const bytes = await node.exportAsync({ format: 'PNG', constraint: { type: 'SCALE', value: scale } });
  items.push({ name, ext: 'png', bytesB64: figma.base64Encode(bytes) });
}

// Helper to export SVG
async function exportSvg(id, name) {
  const node = await figma.getNodeByIdAsync(id);
  if (!node) return;
  const bytes = await node.exportAsync({ format: 'SVG' });
  items.push({ name, ext: 'svg', text: figma.base64Encode(bytes) });
}

// 1. Product Photos (scale 3 for crisp Samsung Galaxy A73 1080p display)
await exportPng('3:13460', 'products/card_1_photo', 3);
await exportPng('3:13539', 'products/card_2_photo', 3);
await exportPng('3:13590', 'products/card_3_photo', 3);
await exportPng('3:13666', 'products/card_4_photo', 3);

// Also export the full product media cards as reference / fallback
await exportPng('3:13448', 'products/card_1_media_full', 3);
await exportPng('3:13529', 'products/card_2_media_full', 3);
await exportPng('3:13578', 'products/card_3_media_full', 3);

// 2. Icons as SVG
await exportSvg('3:13451', 'icons/heart_icon');
await exportSvg('3:13423', 'icons/star_filled');
await exportSvg('3:13431', 'icons/star_empty');
await exportSvg('3:13435', 'icons/clock_delivery');
await exportSvg('3:13440', 'icons/stock_indicator');
await exportSvg('3:13511', 'icons/low_return_rate');
await exportSvg('3:13447', 'icons/chevron_discovery');
await exportSvg('3:13688', 'icons/chevron_see_all');

// 3. Price drop ticket (Card 2 / 4)
await exportPng('3:13476', 'banners/price_drop_ticket_817', 3);
await exportPng('3:13606', 'banners/price_drop_ticket_999', 3);

// 4. See all thumbnail cluster
await exportPng('3:13677', 'banners/see_all_thumbnail_cluster', 3);

// 5. Individual see all thumbnails
await exportPng('3:13684', 'banners/see_all_thumb_1', 3);
await exportPng('3:13681', 'banners/see_all_thumb_2', 3);
await exportPng('3:13678', 'banners/see_all_thumb_3', 3);

return items;
`;

const resRaw = execFileSync('node', ['tools/figma_bridge_call.mjs', 'run_script', JSON.stringify({ code: scriptCode })], { maxBuffer: 50 * 1024 * 1024 });
const res = JSON.parse(resRaw.toString());
const list = res.result;

for (const item of list) {
  const filePath = path.join(baseDir, `${item.name}.${item.ext}`);
  if (item.ext === 'png') {
    const buf = Buffer.from(item.bytesB64, 'base64');
    fs.writeFileSync(filePath, buf);
    console.log(`Saved PNG: ${filePath} (${buf.length} bytes, ${buf.readUInt32BE(16)}x${buf.readUInt32BE(20)})`);
  } else if (item.ext === 'svg') {
    const str = Buffer.from(item.text, 'base64').toString('utf8');
    fs.writeFileSync(filePath, str, 'utf8');
    console.log(`Saved SVG: ${filePath} (${str.length} chars)`);
  }
}
