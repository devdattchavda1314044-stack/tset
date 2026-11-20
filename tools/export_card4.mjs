import fs from 'fs';
import path from 'path';
import { execFileSync } from 'child_process';

const scriptCode = `
const node = await figma.getNodeByIdAsync('3:13601');
const bytes = await node.exportAsync({ format: 'PNG', constraint: { type: 'SCALE', value: 1 } });
return {
  name: 'card_4_full',
  bytesB64: figma.base64Encode(bytes),
};
`;

const resRaw = execFileSync('node', ['tools/figma_bridge_call.mjs', 'run_script', JSON.stringify({ code: scriptCode })], { maxBuffer: 50 * 1024 * 1024 });
const res = JSON.parse(resRaw.toString());
const item = res.result;
const buf = Buffer.from(item.bytesB64, 'base64');
const outPath = 'screenshots/startup/phase2/figma_card_4_full.png';
fs.writeFileSync(outPath, buf);
console.log(`Saved ${outPath} (${buf.readUInt32BE(16)}x${buf.readUInt32BE(20)}, ${buf.length} bytes)`);
