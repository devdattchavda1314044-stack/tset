import fs from 'fs';
import { execFileSync } from 'child_process';

const scriptCode = `
const ticket = await figma.getNodeByIdAsync('3:13476');
return ticket.children.map(c => ({ id: c.id, name: c.name, type: c.type, x: c.x, y: c.y, width: c.width, height: c.height }));
`;

const resRaw = execFileSync('node', ['tools/figma_bridge_call.mjs', 'run_script', JSON.stringify({ code: scriptCode }), '15000']);
console.log(resRaw.toString());
