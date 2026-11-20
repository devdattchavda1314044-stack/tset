import { execFileSync } from 'child_process';
import fs from 'fs';

const scriptCode = `
const node = await figma.getNodeByIdAsync('3:13408');
function summarize(n) {
  const info = {
    id: n.id,
    name: n.name,
    type: n.type,
    x: n.x,
    y: n.y,
    width: n.width,
    height: n.height,
    visible: n.visible,
    opacity: n.opacity,
  };
  if (n.fills && Array.isArray(n.fills)) {
    info.fills = n.fills.map(f => ({ type: f.type, color: f.color, opacity: f.opacity, visible: f.visible }));
  }
  if (n.strokes && Array.isArray(n.strokes)) {
    info.strokes = n.strokes.map(s => ({ type: s.type, color: s.color }));
    info.strokeWeight = n.strokeWeight;
  }
  if (n.cornerRadius !== undefined) info.cornerRadius = n.cornerRadius;
  if (n.characters !== undefined) {
    info.text = n.characters;
    info.fontSize = n.fontSize;
    info.fontName = n.fontName;
    info.lineHeight = n.lineHeight;
    info.textAlignHorizontal = n.textAlignHorizontal;
  }
  if (n.layoutMode !== undefined) {
    info.layoutMode = n.layoutMode;
    info.itemSpacing = n.itemSpacing;
    info.paddingTop = n.paddingTop;
    info.paddingBottom = n.paddingBottom;
    info.paddingLeft = n.paddingLeft;
    info.paddingRight = n.paddingRight;
  }
  if (n.children) {
    info.childCount = n.children.length;
    info.children = n.children.map(c => summarize(c));
  }
  return info;
}
return summarize(node);
`;

const resRaw = execFileSync('node', ['tools/figma_bridge_call.mjs', 'run_script', JSON.stringify({ code: scriptCode })], { maxBuffer: 50 * 1024 * 1024 });
const res = JSON.parse(resRaw.toString());
fs.writeFileSync('tools/top_buys_tree_full.json', JSON.stringify(res, null, 2));
console.log('Saved top_buys_tree_full.json successfully!');
