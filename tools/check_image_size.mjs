import fs from 'fs';
import { execFileSync } from 'child_process';

const scriptCode = `
const img = figma.getImageByHash('cfbe5e8192aae76601eb4a27ca54382c7910e728');
const size = await img.getSizeAsync();
return size;
`;

const resRaw = execFileSync('node', ['tools/figma_bridge_call.mjs', 'run_script', JSON.stringify({ code: scriptCode })], { maxBuffer: 50 * 1024 * 1024 });
console.log(resRaw.toString());
