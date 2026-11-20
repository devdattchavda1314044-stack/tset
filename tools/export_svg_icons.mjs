import fs from 'fs';
import path from 'path';
import { execFileSync } from 'child_process';

const baseDir = 'assets/startup/top_buys/icons';
fs.mkdirSync(baseDir, { recursive: true });

const scriptCode = `
const items = [];
const targets = [
  { id: '3:13451', name: 'heart_icon' },
  { id: '3:13423', name: 'star_filled' },
  { id: '3:13431', name: 'star_empty' },
  { id: '3:13506', name: 'star_half' },
  { id: '3:13435', name: 'clock_delivery' },
  { id: '3:13440', name: 'stock_indicator' },
  { id: '3:13511', name: 'low_return_rate' },
  { id: '3:13447', name: 'chevron_discovery' },
  { id: '3:13688', name: 'chevron_see_all' },
];

for (const t of targets) {
  const node = await figma.getNodeByIdAsync(t.id);
  if (node) {
    const bytes = await node.exportAsync({ format: 'SVG' });
    items.push({ name: t.name, text: figma.base64Encode(bytes) });
  }
}
return items;
`;

const resRaw = execFileSync('node', ['tools/figma_bridge_call.mjs', 'run_script', JSON.stringify({ code: scriptCode }), '120000'], { maxBuffer: 50 * 1024 * 1024 });
const res = JSON.parse(resRaw.toString());
for (const item of res.result) {
  const filePath = path.join(baseDir, `${item.name}.svg`);
  const str = Buffer.from(item.text, 'base64').toString('utf8');
  fs.writeFileSync(filePath, str, 'utf8');
  console.log(`Saved SVG: ${filePath} (${str.length} chars)`);
}
