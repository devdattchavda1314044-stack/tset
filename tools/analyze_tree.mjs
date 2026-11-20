import fs from 'fs';

const data = JSON.parse(fs.readFileSync('tools/top_buys_tree_full.json', 'utf8'));
const tree = data.result || data;

function countDescendants(n) {
  let count = 1;
  if (n.children) {
    for (const c of n.children) {
      count += countDescendants(c);
    }
  }
  return count;
}

console.log(`Root: ${tree.name} (${tree.id}) [${tree.width}x${tree.height}] at (${tree.x}, ${tree.y})`);
console.log(`Total descendants under root: ${countDescendants(tree)}`);

console.log('\n| Content Block | Node ID | X | Y | Width | Height | Child Count |');
console.log('|---|---|---|---|---|---|---|');

for (const c of tree.children) {
  console.log(`| ${c.name} | ${c.id} | ${c.x} | ${c.y} | ${c.width} | ${c.height} | ${c.childCount || 0} |`);
}

// Now inside "Top buys products" (3:13410)
const productsFrame = tree.children.find(c => c.id === '3:13410');
if (productsFrame) {
  console.log('\nInside "Top buys products" (3:13410):');
  console.log('| Product Card | Node ID | X | Y | Width | Height | Child Count |');
  console.log('|---|---|---|---|---|---|---|');
  for (const p of productsFrame.children) {
    console.log(`| ${p.name} | ${p.id} | ${p.x} | ${p.y} | ${p.width} | ${p.height} | ${p.childCount || 0} |`);
  }
}

// Now inside "See all products" (3:13676)
const seeAllFrame = tree.children.find(c => c.id === '3:13676');
if (seeAllFrame) {
  console.log('\nInside "See all products" (3:13676):');
  console.log('| Element | Node ID | X | Y | Width | Height | Child Count |');
  console.log('|---|---|---|---|---|---|---|');
  for (const el of seeAllFrame.children) {
    console.log(`| ${el.name} | ${el.id} | ${el.x} | ${el.y} | ${el.width} | ${el.height} | ${el.childCount || 0} |`);
  }
}
