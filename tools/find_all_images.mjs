import fs from 'fs';
import { execFileSync } from 'child_process';

const scriptCode = `
// search all nodes in document for image fills
const allNodes = figma.currentPage.findAll(n => n.fills && n.fills.some && n.fills.some(f => f.type === 'IMAGE'));
return allNodes.map(n => ({
  id: n.id,
  name: n.name,
  parentName: n.parent ? n.parent.name : null,
  width: n.width,
  height: n.height,
  imageHash: n.fills.find(f => f.type === 'IMAGE').imageHash
}));
`;

const resRaw = execFileSync('node', ['tools/figma_bridge_call.mjs', 'run_script', JSON.stringify({ code: scriptCode })], { maxBuffer: 50 * 1024 * 1024 });
console.log(resRaw.toString());
