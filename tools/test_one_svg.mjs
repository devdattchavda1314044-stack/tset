import { execFileSync } from 'child_process';

const scriptCode = `
const n = await figma.getNodeByIdAsync('3:13451');
const b = await n.exportAsync({ format: 'SVG' });
return figma.base64Encode(b);
`;

const resRaw = execFileSync('node', ['tools/figma_bridge_call.mjs', 'run_script', JSON.stringify({ code: scriptCode }), '10000']);
console.log(resRaw.toString().slice(0, 200));
