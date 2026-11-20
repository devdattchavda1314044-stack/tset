import fs from 'fs';
import path from 'path';
import { execFileSync } from 'child_process';

const baseDir = 'assets/startup/top_buys/banners';
fs.mkdirSync(baseDir, { recursive: true });

const targets = [
  { id: '3:13476', name: 'price_drop_ticket_817' },
  { id: '3:13606', name: 'price_drop_ticket_999' },
  { id: '3:13677', name: 'see_all_thumbnail_cluster' },
];

for (const t of targets) {
  try {
    const scriptCode = `
      const n = await figma.getNodeByIdAsync('${t.id}');
      if (!n) return null;
      const b = await n.exportAsync({ format: 'PNG', constraint: { type: 'SCALE', value: 3 } });
      return figma.base64Encode(b);
    `;
    const resRaw = execFileSync('node', ['tools/figma_bridge_call.mjs', 'run_script', JSON.stringify({ code: scriptCode }), '15000'], { maxBuffer: 10 * 1024 * 1024 });
    const res = JSON.parse(resRaw.toString());
    if (res.result) {
      const filePath = path.join(baseDir, `${t.name}.png`);
      const buf = Buffer.from(res.result, 'base64');
      fs.writeFileSync(filePath, buf);
      console.log(`Exported PNG: ${t.name}.png (${buf.length} bytes, ${buf.readUInt32BE(16)}x${buf.readUInt32BE(20)})`);
    }
  } catch (err) {
    console.error(`Failed ${t.name}:`, err.message);
  }
}
