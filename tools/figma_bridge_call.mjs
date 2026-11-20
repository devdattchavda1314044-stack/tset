import { randomUUID } from 'crypto';

import { readFileSync } from 'fs';

const method = process.argv[2];
let params = {};
if (process.argv[3]) {
  if (process.argv[3].startsWith('@')) {
    params = JSON.parse(readFileSync(process.argv[3].slice(1), 'utf8'));
  } else {
    params = JSON.parse(process.argv[3]);
  }
}
const timeoutMs = Number(process.argv[4] || 60000);

if (!method) {
  console.error('Usage: node figma_bridge_call.mjs <method> [paramsJson] [timeoutMs]');
  process.exit(2);
}

const pending = new Map();
const partials = new Map();
const CHUNK = 1_000_000;

function encode(msg) {
  const text = JSON.stringify(msg);
  if (text.length <= CHUNK) return [text];
  const cid = randomUUID();
  const n = Math.ceil(text.length / CHUNK);
  const frames = [];
  for (let i = 0; i < n; i++) {
    frames.push(JSON.stringify({
      t: 'chunk', cid, i, n,
      d: text.slice(i * CHUNK, (i + 1) * CHUNK),
    }));
  }
  return frames;
}

function decode(raw) {
  const msg = JSON.parse(raw);
  if (msg.t !== 'chunk') return msg;
  let p = partials.get(msg.cid);
  if (!p) partials.set(msg.cid, (p = { parts: new Array(msg.n), got: 0 }));
  if (p.parts[msg.i] === undefined) {
    p.parts[msg.i] = msg.d;
    p.got++;
  }
  if (p.got < msg.n) return null;
  partials.delete(msg.cid);
  return JSON.parse(p.parts.join(''));
}

const ws = new WebSocket('ws://127.0.0.1:3055');

function send(obj) {
  for (const frame of encode(obj)) ws.send(frame);
}

function request(m, p = {}, t = 60000) {
  return new Promise((resolve, reject) => {
    const id = randomUUID();
    const timer = setTimeout(() => {
      pending.delete(id);
      reject(new Error(`${m} timeout`));
    }, t + 5000);
    pending.set(id, { resolve, reject, timer });
    send({ t: 'req', id, method: m, params: p, sel: {}, timeoutMs: t });
  });
}

ws.addEventListener('open', () => {
  send({ t: 'hello', role: 'agent', channel: 'default' });
});

ws.addEventListener('message', async (ev) => {
  const msg = decode(String(ev.data));
  if (!msg) return;
  if (msg.t === 'welcome') {
    try {
      const result = await request(method, params, timeoutMs);
      process.stdout.write(JSON.stringify(result, null, 2));
      process.exit(0);
    } catch (e) {
      console.error(e.stack || e.message || e);
      process.exit(1);
    }
  } else if (msg.t === 'res') {
    const p = pending.get(msg.id);
    if (!p) return;
    pending.delete(msg.id);
    clearTimeout(p.timer);
    if (msg.ok) p.resolve(msg.result);
    else p.reject(Object.assign(new Error(msg.error || 'plugin error'), { code: msg.code }));
  }
});

ws.addEventListener('error', (e) => {
  console.error(e.message || e);
  process.exit(1);
});
