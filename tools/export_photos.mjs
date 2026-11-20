import fs from 'fs';
import path from 'path';
import { execFileSync } from 'child_process';

const baseDir = 'assets/startup/top_buys/products';
fs.mkdirSync(baseDir, { recursive: true });

const scriptCode = `
const items = [];
const targets = [
  { id: '3:13460', name: 'card_1_photo' },
  { id: '3:13539', name: 'card_2_photo' },
  { id: '3:13590', name: 'card_3_photo' },
  { id: '3:13666', name: 'card_4_photo' },
];

for (const t of targets) {
  const node = await figma.getNodeByIdAsync(t.id);
  if (node) {
    const bytes = await node.exportAsync({ format: 'PNG', constraint: { type: 'SCALE', value: 2 } });
    items.push({ name: t.name, bytesB64: figma.base64Encode(bytes) });
  }
}
return items;
`;

const resRaw = execFileSync('node', ['tools/figma_bridge_call.mjs', 'run_script', JSON.stringify({ code: scriptCode }), '120000'], { maxBuffer: 50 * 1024 * 1024 });
const res = JSON.parse(resRaw.toString());
for (const item of res.result) {
  const filePath = path.join(baseDir, `${item.name}.png`);
  const buf = Buffer.from(item.bytesB64, 'base64');
  fs.writeFileSync(filePath, buf);
  console.log(`Saved ${filePath} (${buf.readUInt32BE(16)}x${buf.readUInt32BE(20)})`);
}
