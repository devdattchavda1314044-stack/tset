import { execFileSync } from 'child_process';
import fs from 'fs';

const raw = execFileSync('node', ['tools/figma_bridge_call.mjs', 'describe', JSON.stringify({ nodeId: '3:13408', depth: 10 })]);
const res = JSON.parse(raw.toString());

fs.writeFileSync('tools/top_buys_describe_raw.json', JSON.stringify(res, null, 2));
console.log('Total nodes reported by describe:', res.nodes);
