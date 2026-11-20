import fs from 'fs';
import { execFileSync } from 'child_process';

const scriptCode = `
const t1 = await figma.getNodeByIdAsync('3:13686');
const t2 = await figma.getNodeByIdAsync('3:13683');
const t3 = await figma.getNodeByIdAsync('3:13680');

function inspectPhoto(n) {
  return {
    id: n.id,
    name: n.name,
    x: n.x,
    y: n.y,
    width: n.width,
    height: n.height,
    fills: n.fills.map(f => ({
      type: f.type,
      scaleMode: f.scaleMode,
      imageHash: f.imageHash,
    }))
  };
}

return {
  t1: inspectPhoto(t1),
  t2: inspectPhoto(t2),
  t3: inspectPhoto(t3),
};
`;

const resRaw = execFileSync('node', ['tools/figma_bridge_call.mjs', 'run_script', JSON.stringify({ code: scriptCode })], { maxBuffer: 50 * 1024 * 1024 });
console.log(resRaw.toString());
