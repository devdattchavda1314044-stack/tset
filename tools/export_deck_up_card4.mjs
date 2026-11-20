import fs from 'fs';
import { execFileSync } from 'child_process';

const scriptCode = `
const card4 = await figma.getNodeByIdAsync('3:13883');
const clone = card4.clone();
figma.currentPage.appendChild(clone);
clone.x = 5000;
clone.y = 5000;
let bytesB64 = '';
try {
  const bytes = await clone.exportAsync({ format: 'PNG', constraint: { type: 'SCALE', value: 1 } });
  bytesB64 = figma.base64Encode(bytes);
} finally {
  clone.remove();
}
return {
  name: 'deck_up_card_4_unclipped',
  bytesB64: bytesB64,
};
`;

const resRaw = execFileSync('node', ['tools/figma_bridge_call.mjs', 'run_script', JSON.stringify({ code: scriptCode })], { maxBuffer: 50 * 1024 * 1024 });
const res = JSON.parse(resRaw.toString());
const item = res.result;
const buf = Buffer.from(item.bytesB64, 'base64');
const outPath = 'screenshots/startup/phase3/figma_card_4_unclipped.png';
fs.writeFileSync(outPath, buf);
console.log(`Saved ${outPath} (${buf.readUInt32BE(16)}x${buf.readUInt32BE(20)}, ${buf.length} bytes)`);
