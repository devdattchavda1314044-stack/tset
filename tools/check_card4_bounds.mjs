import fs from 'fs';
import { execFileSync } from 'child_process';

const scriptCode = `
const parent = await figma.getNodeByIdAsync('3:13410');
const card4 = await figma.getNodeByIdAsync('3:13601');
return {
  parent: {
    id: parent.id,
    name: parent.name,
    width: parent.width,
    height: parent.height,
    clipsContent: parent.clipsContent,
    layoutMode: parent.layoutMode,
  },
  card4: {
    id: card4.id,
    name: card4.name,
    x: card4.x,
    y: card4.y,
    width: card4.width,
    height: card4.height,
    clipsContent: card4.clipsContent,
  }
};
`;

const resRaw = execFileSync('node', ['tools/figma_bridge_call.mjs', 'run_script', JSON.stringify({ code: scriptCode })], { maxBuffer: 50 * 1024 * 1024 });
console.log(resRaw.toString());
