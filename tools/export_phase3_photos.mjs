import fs from 'fs';
import path from 'path';
import { execFileSync } from 'child_process';

const baseDir = 'assets/startup/deck_up_your_home/images';
fs.mkdirSync(baseDir, { recursive: true });

const scriptCode = `
const targets = [
  { id: '3:13740', name: 'card_1_photo' },
  { id: '3:13808', name: 'card_2_photo' },
  { id: '3:13873', name: 'card_3_photo' },
  { id: '3:13939', name: 'card_4_photo' },
];

const results = [];
for (const t of targets) {
  const node = await figma.getNodeByIdAsync(t.id);
  const clone = node.clone();
  figma.currentPage.appendChild(clone);
  clone.x = 6000;
  clone.y = 6000;
  let bytesB64 = '';
  try {
    const bytes = await clone.exportAsync({ format: 'PNG', constraint: { type: 'SCALE', value: 2 } });
    bytesB64 = figma.base64Encode(bytes);
  } finally {
    clone.remove();
  }
  results.push({ name: t.name, bytesB64 });
}
return results;
`;

const resRaw = execFileSync('node', ['tools/figma_bridge_call.mjs', 'run_script', JSON.stringify({ code: scriptCode }), '30000'], { maxBuffer: 50 * 1024 * 1024 });
const res = JSON.parse(resRaw.toString());
for (const item of res.result) {
  const buf = Buffer.from(item.bytesB64, 'base64');
  const filePath = path.join(baseDir, `${item.name}.png`);
  fs.writeFileSync(filePath, buf);
  console.log(`Saved ${filePath} (${buf.readUInt32BE(16)}x${buf.readUInt32BE(20)}, ${buf.length} bytes)`);
}
