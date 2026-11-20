import fs from 'fs';
import { execFileSync } from 'child_process';

const scriptCode = `
// Let's inspect what happens if we hide 3:13462 and export 3:13460 vs export 3:13459
const p = await figma.getNodeByIdAsync('3:13459');
const m = await figma.getNodeByIdAsync('3:13462');
return {
  m_visible: m.visible,
  m_opacity: m.opacity,
  m_fills: m.fills,
  m_children: m.children.map(c => ({ id: c.id, name: c.name, x: c.x, y: c.y, width: c.width, height: c.height, visible: c.visible }))
};
`;

const resRaw = execFileSync('node', ['tools/figma_bridge_call.mjs', 'run_script', JSON.stringify({ code: scriptCode })], { maxBuffer: 50 * 1024 * 1024 });
console.log(resRaw.toString());
