import fs from 'fs';
import path from 'path';
import { execFileSync } from 'child_process';

const outDir = 'screenshots/startup/phase2';
fs.mkdirSync(outDir, { recursive: true });

const targets = [
  { id: '3:13411', name: 'figma_card_1' },
  { id: '3:13471', name: 'figma_card_2' },
  { id: '3:13549', name: 'figma_card_3' },
  { id: '3:13601', name: 'figma_card_4' },
  { id: '3:13676', name: 'figma_see_all_button' },
  { id: '3:13448', name: 'figma_card_1_media' },
  { id: '3:13529', name: 'figma_card_2_media' },
  { id: '3:13578', name: 'figma_card_3_media' },
  { id: '3:13656', name: 'figma_card_4_media' },
];

for (const t of targets) {
  const raw = execFileSync('node', ['tools/figma_bridge_call.mjs', 'screenshot', JSON.stringify({ nodeId: t.id })], { maxBuffer: 50 * 1024 * 1024 });
  const res = JSON.parse(raw.toString());
  const buf = Buffer.from(res.bytesB64, 'base64');
  const outPath = path.join(outDir, `${t.name}.png`);
  fs.writeFileSync(outPath, buf);
  console.log(`Saved ${outPath} (${buf.readUInt32BE(16)}x${buf.readUInt32BE(20)}, ${buf.length} bytes)`);
}
