import fs from 'fs';
import path from 'path';
import { execFileSync } from 'child_process';

const outDir = 'screenshots/startup/phase3';
fs.mkdirSync(outDir, { recursive: true });

const nodeId = '3:13689';
const fileName = 'figma_deck_up_3_13689.png';

const raw = execFileSync('node', ['tools/figma_bridge_call.mjs', 'screenshot', JSON.stringify({ nodeId })], { maxBuffer: 50 * 1024 * 1024 });
const res = JSON.parse(raw.toString());
const buf = Buffer.from(res.bytesB64, 'base64');
const outPath = path.join(outDir, fileName);
fs.writeFileSync(outPath, buf);
console.log(`Saved screenshot of ${nodeId} to ${outPath} (${buf.readUInt32BE(16)}x${buf.readUInt32BE(20)}, ${buf.length} bytes)`);
