import fs from 'fs';
import path from 'path';
import { execFileSync } from 'child_process';

const iconsDir = 'assets/startup/deck_up_your_home/icons';
fs.mkdirSync(iconsDir, { recursive: true });

const scriptCode = `
const n = await figma.getNodeByIdAsync('3:13965');
const b = await n.exportAsync({ format: 'SVG' });
return figma.base64Encode(b);
`;

const resRaw = execFileSync('node', ['tools/figma_bridge_call.mjs', 'run_script', JSON.stringify({ code: scriptCode }), '15000']);
const res = JSON.parse(resRaw.toString());
const svgStr = Buffer.from(res.result, 'base64').toString('utf8');
const outPath = path.join(iconsDir, 'badge_percent.svg');
fs.writeFileSync(outPath, svgStr, 'utf8');
console.log(`Saved ${outPath} (${svgStr.length} chars)`);
