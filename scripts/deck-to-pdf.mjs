// build/의 덱을 슬라이드와 같은 모양의 PDF로 뽑는다. 한 장이 한 쪽(1920×1080)이다.
// 쓰는 법: node scripts/deck-to-pdf.mjs _deck_request/build   →  _deck_request/build/deck.pdf
// 필요: playwright와 Chromium(npx playwright install chromium)
import { createRequire } from 'node:module'
import { existsSync } from 'node:fs'
import { resolve, join } from 'node:path'
import { pathToFileURL } from 'node:url'
import { homedir } from 'node:os'

const build = resolve(process.argv[2] || '_deck_request/build')
const out = resolve(process.argv[3] || join(build, 'deck.pdf'))
if (!existsSync(join(build, 'index.html'))) { console.error(`index.html이 없습니다: ${build}`); process.exit(1) }

// playwright는 현재 폴더, 이 레포, 홈 폴더 순으로 찾는다
let chromium
for (const from of [process.cwd(), resolve(import.meta.dirname, '..'), homedir()]) {
  try { ({ chromium } = createRequire(join(from, 'x.js'))('playwright')); break } catch {}
}
if (!chromium) { console.error('playwright가 없습니다. npm i -D playwright && npx playwright install chromium'); process.exit(1) }

const browser = await chromium.launch()
const page = await browser.newPage({ viewport: { width: 1920, height: 1080 } })
const errors = []
page.on('pageerror', (e) => errors.push(e.message))
await page.goto(pathToFileURL(join(build, 'index.html')).href + '?print=1')
await page.waitForSelector('body[data-ready="1"]')
await page.evaluate(() => document.fonts.ready)
const count = await page.locator('.page').count()
await page.pdf({ path: out, width: '1920px', height: '1080px', printBackground: true, preferCSSPageSize: true })
await browser.close()

if (errors.length) { console.error('페이지 오류:\n' + errors.join('\n')); process.exit(1) }
console.log(`${count}장 → ${out}`)
