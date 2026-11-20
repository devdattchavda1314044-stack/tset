import fs from 'fs';
import { execFileSync } from 'child_process';

const scriptCode = `
const p1 = await figma.getNodeByIdAsync('3:13461');
const p2 = await figma.getNodeByIdAsync('3:13540');
const p3 = await figma.getNodeByIdAsync('3:13591');
const p4 = await figma.getNodeByIdAsync('3:13667');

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
      imageTransform: f.imageTransform,
    }))
  };
}

return {
  p1: inspectPhoto(p1),
  p2: inspectPhoto(p2),
  p3: inspectPhoto(p3),
  p4: inspectPhoto(p4),
};
`;

const resRaw = execFileSync('node', ['tools/figma_bridge_call.mjs', 'run_script', JSON.stringify({ code: scriptCode })], { maxBuffer: 50 * 1024 * 1024 });
console.log(resRaw.toString());
