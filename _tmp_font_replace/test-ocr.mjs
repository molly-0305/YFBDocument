import { createWorker } from 'tesseract.js';
import { GlobalFonts, createCanvas, loadImage } from '@napi-rs/canvas';

const fontPath = 'C:/Windows/Fonts/simsun.ttc';
const ok = GlobalFonts.registerFromPath(fontPath, 'SimSun');
console.log('SimSun register:', ok);
console.log('Has SimSun:', GlobalFonts.has('SimSun'));
console.log('Families sample:', GlobalFonts.families.slice(0, 8).map(f => f.family));

const imgPath = 'C:/Users/Molly/Desktop/字体更改/电话通讯录管理系统-封面.png';
console.log('Loading worker chi_sim+eng...');
const worker = await createWorker('chi_sim+eng', 1, {
  logger: m => {
    if (m.status === 'recognizing text' || m.progress === 1) {
      console.log(m.status, Math.round((m.progress || 0) * 100) + '%');
    }
  }
});
const ret = await worker.recognize(imgPath);
console.log('--- TEXT ---');
console.log(ret.data.text);
console.log('--- WORDS (conf>=40) ---');
for (const w of ret.data.words || []) {
  if (w.confidence < 40) continue;
  const b = w.bbox;
  console.log(`${w.confidence.toFixed(0)} [${b.x0},${b.y0} ${b.x1-b.x0}x${b.y1-b.y0}] ${JSON.stringify(w.text)}`);
}
await worker.terminate();
