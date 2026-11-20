import fs from 'fs';
import path from 'path';
import { execFileSync } from 'child_process';

const scriptCode = `
const targets = [
  { id: '3:13460', name: 'photo_raw_card_1' },
  { id: '3:13459', name: 'photo_masked_card_1' },
  { id: '3:13539', name: 'photo_raw_card_2' },
  { id: '3:13590', name: 'photo_raw_card_3' },
  { id: '3:13666', name: 'photo_raw_card_4' },
];

const results = [];
for (const t of targets) {
  const node = await figma.getNodeByIdAsync(t.id);
  const bytes = await node.exportAsync({ format: 'PNG', constraint: { type: 'SCALE', value: 2 } });
  results.push({ name: t.name, bytesB64: figma.base64Encode(bytes) });
}
return results;
`;

const resRaw = execFileSync('node', ['tools/figma_bridge_call.mjs', 'run_script', JSON.stringify({ code: scriptCode })], { maxBuffer: 50 * 1024 * 1024 });
const res = JSON.parse(resRaw.toString());
const list = res.result;

const outDir = 'screenshots/startup/phase2';
for (const item of list) {
  const buf = Buffer.from(item.bytesB64, 'base64');
  const outPath = path.join(outDir, `${item.name}.png`);
  fs.writeFileSync(outPath, buf);
  console.log(`Saved ${outPath} (${buf.readUInt32BE(16)}x${buf.readUInt32BE(20)}, ${buf.length} bytes)`);
}
