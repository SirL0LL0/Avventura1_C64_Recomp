// Genera la copertina del repository (anteprima social di GitHub, 1280x640).
//   node tools/art/cover.js [docs/cover.png]
// Tela a bassa risoluzione 640x320 con la tavolozza del C64, ingrandita x2.
// Usa solo grafica e font originali del progetto.
"use strict";
const fs = require("fs");
const path = require("path");
const zlib = require("zlib");
const { Img, PALETTE } = require("./engine");
const PICS = require("./pictures");
require(path.join(__dirname, "..", "..", "web", "js", "engine", "font.js"));
const [FONT] = globalThis.AV.font.build();

const out = process.argv[2] || path.join(__dirname, "../../docs/cover.png");
const W = 640, H = 320, SC = 2;
const img = new Img(W, H, 6);

// bordo e schermo come sul C64
img.rect(0, 0, W - 1, H - 1, 14);
img.rect(16, 16, W - 17, H - 17, 6);

// codice schermo del set maiuscolo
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
text(title, center(title, 4), 30, 4, 7, 0);
text(sub, center(sub, 2), 72, 2, 1);

// quattro illustrazioni dell'Espansione
const names = ["guerriero", "drago", "maga", "tempio"];
const gap = 20, pw = 128, x0 = Math.floor((W - names.length * pw - (names.length - 1) * gap) / 2), y0 = 102;
names.forEach((n, k) => {
  const p = PICS.find((q) => q.name === n);
  const pic = p.draw();
  const x = x0 + k * (pw + gap);
  img.rect(x - 3, y0 - 3, x + pw + 2, y0 + pw + 2, 0);
  img.rect(x - 2, y0 - 2, x + pw + 1, y0 + pw + 1, 14);
  for (let y = 0; y < pic.h; y++) for (let xx = 0; xx < pic.w; xx++) {
    const c = pic.get(xx, y);
    img.set(x + xx, y0 + y, c < 0 ? p.bg || 0 : c);
  }
});
text(foot, center(foot, 2), 254, 2, 13);
text("READY.", 32, 282, 1, 14);

// PNG RGB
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
