import fs from 'fs';
import path from 'path';
import { execFileSync } from 'child_process';

const baseDir = 'assets/startup/top_buys/icons';
fs.mkdirSync(baseDir, { recursive: true });

const targets = [
  { id: '3:13451', name: 'heart_icon' },
  { id: '3:13423', name: 'star_filled' },
  { id: '3:13431', name: 'star_empty' },
  { id: '3:13435', name: 'clock_delivery' },
  { id: '3:13440', name: 'stock_indicator' },
  { id: '3:13511', name: 'low_return_rate' },
  { id: '3:13447', name: 'chevron_discovery' },
  { id: '3:13688', name: 'chevron_see_all' },
];

for (const t of targets) {
  try {
    const scriptCode = `
      const n = await figma.getNodeByIdAsync('${t.id}');
      if (!n) return null;
      const b = await n.exportAsync({ format: 'SVG' });
      return figma.base64Encode(b);
    `;
    const resRaw = execFileSync('node', ['tools/figma_bridge_call.mjs', 'run_script', JSON.stringify({ code: scriptCode }), '15000'], { maxBuffer: 10 * 1024 * 1024 });
    const res = JSON.parse(resRaw.toString());
    if (res.result) {
      const filePath = path.join(baseDir, `${t.name}.svg`);
      const str = Buffer.from(res.result, 'base64').toString('utf8');
      fs.writeFileSync(filePath, str, 'utf8');
      console.log(`Exported SVG: ${t.name}.svg (${str.length} chars)`);
    } else {
      console.log(`Node ${t.id} returned null`);
    }
  } catch (err) {
    console.error(`Failed ${t.name} (${t.id}):`, err.message);
  }
}
