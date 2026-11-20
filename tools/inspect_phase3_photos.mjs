import fs from 'fs';
import { execFileSync } from 'child_process';

const scriptCode = `
const n1 = await figma.getNodeByIdAsync('3:13739');
const n2 = await figma.getNodeByIdAsync('3:13807');
const n3 = await figma.getNodeByIdAsync('3:13872');
const n4 = await figma.getNodeByIdAsync('3:13938');

return [n1, n2, n3, n4].map(n => ({
  id: n.id,
  name: n.name,
  width: n.width,
  height: n.height,
  clipsContent: n.clipsContent,
  children: n.children.map(c => ({ id: c.id, name: c.name, type: c.type, isMask: c.isMask }))
}));
`;

const resRaw = execFileSync('node', ['tools/figma_bridge_call.mjs', 'run_script', JSON.stringify({ code: scriptCode }), '15000']);
console.log(resRaw.toString());
