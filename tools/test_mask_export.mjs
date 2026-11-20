import fs from 'fs';
import { execFileSync } from 'child_process';

const scriptCode = `
const node = await figma.getNodeByIdAsync('3:13459');
const bytes = await node.exportAsync({ format: 'PNG', constraint: { type: 'SCALE', value: 2 } });
return {
  bytesB64: figma.base64Encode(bytes)
};
`;

const resRaw = execFileSync('node', ['tools/figma_bridge_call.mjs', 'run_script', JSON.stringify({ code: scriptCode })], { maxBuffer: 50 * 1024 * 1024 });
const res = JSON.parse(resRaw.toString());
const buf = Buffer.from(res.result.bytesB64, 'base64');
fs.writeFileSync('screenshots/startup/phase2/mask_test.png', buf);
console.log('Saved mask_test.png, size:', buf.length);
