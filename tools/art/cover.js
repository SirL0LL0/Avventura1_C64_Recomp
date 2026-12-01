// Genera la copertina del repository (anteprima social di GitHub, 1280x640).
//   node tools/art/cover.js [docs/cover.png]
// Tela a bassa risoluzione 640x320 con la tavolozza del C64, ingrandita x2:
// un castello nella notte sotto il titolo. Solo grafica e font originali del progetto.
"use strict";
const fs = require("fs");
const path = require("path");
const zlib = require("zlib");
const { Img, PALETTE, R } = require("./engine");
const P = require("./parts");
require(path.join(__dirname, "..", "..", "web", "js", "engine", "font.js"));
const [FONT] = globalThis.AV.font.build();

const out = process.argv[2] || path.join(__dirname, "../../docs/cover.png");
const W = 640, H = 320, SC = 2, B = 16;          // B = bordo C64
const img = new Img(W, H, 6);

// numeri pseudo-casuali ripetibili
let seed = 7;
const rnd = () => ((seed = (seed * 1103515245 + 12345) & 0x7fffffff) / 0x7fffffff);

// ------------------------------------------------------------------ cielo e paesaggio
const HOR = 236;
img.vgrad(B, HOR, [0, 6, 6, 4, 14]);
for (let i = 0; i < 160; i++) {
  const x = B + Math.floor(rnd() * (W - 2 * B)), y = B + Math.floor(rnd() * (HOR - 80));
  img.set(x, y, rnd() < 0.3 ? 1 : 15);
  if (rnd() < 0.08) { img.set(x - 1, y, 12); img.set(x + 1, y, 12); img.set(x, y - 1, 12); img.set(x, y + 1, 12); }
}
P.moon(img, 548, 78, 24);

// creste di montagne (profilo con piu' frequenze)
function ridge(base, amp, freq, ramp, ph) {
  for (let x = B; x < W - B; x++) {
    const h = amp * (0.55 + 0.3 * Math.sin(x * freq + ph) + 0.15 * Math.sin(x * freq * 3.7 + ph * 2));
    const top = Math.floor(base - h);
    for (let y = top; y < H - B; y++) img.tone(x, y, ramp, Math.min(1, (y - top) / 60));
  }
}
ridge(HOR, 70, 0.011, [4, 6, 6], 1.3);
ridge(HOR + 18, 46, 0.017, [6, 0, 0], 4.1);

// ------------------------------------------------------------------ castello
const BASE = 278;
// pietra squadrata: luce dalla luna (a destra), corsi di 6 px e giunti sfalsati
function stone(x0, y0, x1, y1, light = 0.5) {
  for (let y = y0; y <= y1; y++) for (let x = x0; x <= x1; x++) {
    const row = Math.floor((y - y0) / 6), joint = (x - x0 + (row & 1) * 6) % 12 === 0;
    if ((y - y0) % 6 === 5 || joint) { img.set(x, y, 11); continue; }
    const t = light * 0.35 + 0.55 * (x - x0) / Math.max(1, x1 - x0) - 0.15 * (y - y0) / Math.max(1, y1 - y0);
    img.tone(x, y, [11, 12, 15], t);
  }
}
function merlons(x0, x1, y, w = 6, h = 7) {
  for (let x = x0; x + w - 1 <= x1; x += w * 2) stone(x, y - h, x + w - 1, y - 1, 0.6);
}
function roof(cx, y, half, hgt) {          // tetto conico rosso
  for (let k = 0; k <= hgt; k++) {
    const hw = Math.round(half * k / hgt);
    for (let x = cx - hw; x <= cx + hw; x++) img.tone(x, y - hgt + k, [0, 2, 10], 0.25 + 0.6 * (x - cx + hw) / Math.max(1, 2 * hw));
  }
}
function flag(x, y) {
  img.rect(x, y - 22, x, y, 12);
  img.poly([[x + 1, y - 22], [x + 15, y - 18], [x + 1, y - 14]], 7);
}
function windowLit(x, y, w = 4, h = 7) {
  img.rect(x - 1, y - 1, x + w, y + h, 0);
  img.rect(x, y + 1, x + w - 1, y + h - 1, 8); img.rect(x, y, x + w - 1, y + 2, 7);
  img.set(x, y, 0); img.set(x + w - 1, y, 0);
}
function tower(x0, x1, top, opt = {}) {
  stone(x0, top, x1, BASE, opt.light ?? 0.5);
  if (opt.roof) { roof((x0 + x1) >> 1, top, ((x1 - x0) >> 1) + 4, opt.roof); if (opt.flag) flag((x0 + x1) >> 1, top - opt.roof); }
  else merlons(x0, x1, top);
  for (const [wx, wy] of opt.win || []) windowLit(wx, wy);
}

// mura
stone(206, 214, 434, BASE, 0.5); merlons(206, 434, 214);
// torri esterne
tower(176, 214, 158, { roof: 30, flag: true, win: [[193, 182], [193, 222]] });
tower(426, 464, 158, { roof: 30, flag: true, win: [[443, 182], [443, 222]] });
// mastio e torre maestra
tower(268, 372, 168, { win: [[284, 186], [354, 186], [300, 214], [338, 214]] });
tower(298, 342, 128, { roof: 32, win: [[318, 140], [318, 158]] });
// torrette sul mastio
tower(258, 276, 150, { roof: 16 });
tower(364, 382, 150, { roof: 16 });
// portone ad arco con grata
for (let y = 236; y <= BASE; y++) for (let x = 302; x <= 338; x++) {
  const dx = (x - 320) / 18, dy = (y - 254) / 18;
  if (y < 254 && dx * dx + dy * dy > 1) continue;
  img.set(x, y, (x - 302) % 6 === 2 || (y - 236) % 6 === 2 ? 9 : 0);
}
// finestre accese sulle mura
for (const x of [226, 248, 392, 414]) windowLit(x, 236);

// ------------------------------------------------------------------ collina e sentiero
for (let x = B; x < W - B; x++) {
  const top = Math.floor(BASE - 2 + 8 * Math.pow(Math.abs(x - 320) / 304, 1.6) * 3);
  for (let y = Math.min(top, BASE + 1); y < H - B; y++) img.tone(x, y, [0, 11, 5], 0.45 - (y - top) / 80);
}
for (let y = BASE + 1; y < H - B; y++) {
  const hw = 12 + (y - BASE) * 1.4;
  for (let x = Math.floor(320 - hw); x <= 320 + hw; x++) img.tone(x, y, [9, 8], 0.35 - (y - BASE) / 120);
}

// ------------------------------------------------------------------ testi
const code = (ch) => (ch >= "A" && ch <= "Z" ? ch.charCodeAt(0) - 64 : ch.charCodeAt(0) & 0x3f);
function text(s, x, y, k, c, shadow = -1) {
  if (shadow >= 0) text(s, x + k, y + k, k, shadow);
  for (let i = 0; i < s.length; i++) {
    const g = FONT[code(s[i])];
    for (let r = 0; r < 8; r++) for (let b = 0; b < 8; b++)
      if (g[r] & (0x80 >> b)) img.rect(x + (i * 8 + b) * k, y + r * k, x + (i * 8 + b) * k + k - 1, y + r * k + k - 1, c);
  }
}
const center = (s, k) => Math.floor((W - s.length * 8 * k) / 2);
const title = "AVVENTURA 1", sub = "(FANTASY)  RECOMP", foot = "ESPANSIONE - WINDOWS - LINUX";
text(title, center(title, 4), 26, 4, 7, 0);
text(sub, center(sub, 2), 68, 2, 1, 0);
text(foot, center(foot, 1), 292, 1, 13, 0);

// bordo C64 (per ultimo, copre cio' che esce)
img.rect(0, 0, W - 1, B - 1, 14); img.rect(0, H - B, W - 1, H - 1, 14);
img.rect(0, 0, B - 1, H - 1, 14); img.rect(W - B, 0, W - 1, H - 1, 14);

// ------------------------------------------------------------------ PNG RGB
const OW = W * SC, OH = H * SC;
const raw = Buffer.alloc((OW * 3 + 1) * OH);
for (let y = 0; y < OH; y++) {
  raw[y * (OW * 3 + 1)] = 0;
  for (let x = 0; x < OW; x++) {
    const c = PALETTE[img.p[Math.floor(y / SC) * W + Math.floor(x / SC)]];
    const o = y * (OW * 3 + 1) + 1 + x * 3;
    raw[o] = c >> 16; raw[o + 1] = (c >> 8) & 255; raw[o + 2] = c & 255;
  }
}
const crcT = []; for (let n = 0; n < 256; n++) { let c = n; for (let k = 0; k < 8; k++) c = c & 1 ? 0xedb88320 ^ (c >>> 1) : c >>> 1; crcT[n] = c >>> 0; }
const crc = (b) => { let c = 0xffffffff; for (const x of b) c = crcT[(c ^ x) & 255] ^ (c >>> 8); return (c ^ 0xffffffff) >>> 0; };
const chunk = (t, d) => { const l = Buffer.alloc(4); l.writeUInt32BE(d.length); const td = Buffer.concat([Buffer.from(t), d]); const c = Buffer.alloc(4); c.writeUInt32BE(crc(td)); return Buffer.concat([l, td, c]); };
const ihdr = Buffer.alloc(13); ihdr.writeUInt32BE(OW, 0); ihdr.writeUInt32BE(OH, 4); ihdr[8] = 8; ihdr[9] = 2;
fs.writeFileSync(out, Buffer.concat([Buffer.from([137, 80, 78, 71, 13, 10, 26, 10]), chunk("IHDR", ihdr), chunk("IDAT", zlib.deflateSync(raw, { level: 9 })), chunk("IEND", Buffer.alloc(0))]));
console.log(`copertina ${OW}x${OH} -> ${out}`);
