import fs from 'fs';

function load(p) {
  let r = fs.readFileSync(p, 'utf8');
  if (r.charCodeAt(0) === 0xFEFF) r = r.slice(1);
  return JSON.parse(r);
}

const raw = load('tools/_card_texts_raw.json');
const data = raw.result || raw;

for (const [id, card] of Object.entries(data)) {
  console.log('====================================');
  console.log(`CARD ID: ${id} - ${card.meta.name} (${card.meta.w}x${card.meta.h}) at x=${card.meta.x}, y=${card.meta.y}`);
  console.log('------------------------------------');
  const texts = card.nodes.filter(n => n.type === 'TEXT');
  for (const t of texts) {
    console.log(`  TEXT "${t.name}" [${t.id}]: "${t.characters.replace(/\n/g, '\\n')}" (${t.fontSize}px, fill=${JSON.stringify(t.fills?.[0]?.color)}) at (${t.rx}, ${t.ry})`);
  }
  const images = card.nodes.filter(n => (n.fills || []).some(f => f.type === 'IMAGE'));
  for (const img of images) {
    const f = img.fills.find(f => f.type === 'IMAGE');
    console.log(`  IMAGE "${img.name}" [${img.id}]: ${img.w}x${img.h} hash=${f.imageHash} scaleMode=${f.scaleMode}`);
  }
}
