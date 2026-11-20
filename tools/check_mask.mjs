import fs from 'fs';
import { execFileSync } from 'child_process';

const scriptCode = `
const mask = await figma.getNodeByIdAsync('3:13462');
return {
  id: mask.id,
  name: mask.name,
  isMask: mask.isMask,
  booleanOperation: mask.booleanOperation,
};
`;

const resRaw = execFileSync('node', ['tools/figma_bridge_call.mjs', 'run_script', JSON.stringify({ code: scriptCode })], { maxBuffer: 50 * 1024 * 1024 });
console.log(resRaw.toString());
