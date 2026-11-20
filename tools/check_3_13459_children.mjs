import fs from 'fs';
import { execFileSync } from 'child_process';

const scriptCode = `
const node = await figma.getNodeByIdAsync('3:13459');
return node.children.map(c => ({ id: c.id, name: c.name, type: c.type, isMask: c.isMask, visible: c.visible }));
`;

const resRaw = execFileSync('node', ['tools/figma_bridge_call.mjs', 'run_script', JSON.stringify({ code: scriptCode })], { maxBuffer: 50 * 1024 * 1024 });
console.log(resRaw.toString());
