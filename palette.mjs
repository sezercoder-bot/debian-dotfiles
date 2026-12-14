import {readFileSync} from 'node:fs'
import {pathToFileURL} from 'node:url'

export function audit(text) {
  const colors = new Map()
  for (const line of text.split(/\r?\n/)) {
    const pair = /^\s*(\w+)\s+(#[a-f\d]{6})\s*$/i.exec(line)
    if (pair) colors.set(pair[1], pair[2])
  }
  function luminance(key) {
    if (!colors.has(key)) throw Error('Missing color ' + key)
    return colors.get(key).slice(1).match(/../g).reduce((sum, hex, i) => {
      const c = parseInt(hex,16)/255
      const linear = c <= .04045 ? c/12.92 : ((c+.055)/1.055)**2.4
      return sum + linear * [.2126,.7152,.0722][i]
    }, 0)
  }
  const rows = ['', 'selection_', 'active_tab_', 'inactive_tab_'].map(prefix => {
    const a = luminance(prefix+'foreground'), b = luminance(prefix+'background')
    const ratio = (Math.max(a,b)+.05)/(Math.min(a,b)+.05)
    return {name:prefix || 'terminal', ratio, fg:colors.get(prefix+'foreground'),
      bg:colors.get(prefix+'background')}
  })
  const preview = rows.map(r => '<section style="color:'+r.fg+';background:'+r.bg+'">'+
    r.name+' · Aa Ğİ 123 · '+r.ratio.toFixed(2)+' ∶ 1</section>').join('')
  const swatches = Array.from({length:16}, (_,i) => {
    const key = 'color'+i
    luminance(key)
    return '<span style="border-top:3rem solid '+colors.get(key)+'">'+colors.get(key)+'</span>'
  }).join('')
  return {rows, html:'<!doctype html><html lang="en"><meta charset="utf-8"><title>Kitty palette</title>'+
    '<style>body{background:#101215;color:#eee;font:16px monospace;margin:6%}section{padding:1em}'+
    'span{display:inline-block;margin:.5em;padding:.6em 0}</style><h1>Titanium · Kitty</h1>'+
    preview+'<h2>ANSI 0–15</h2>'+swatches+'</html>'}
}
if (process.argv[1] && import.meta.url === pathToFileURL(process.argv[1]).href) {
  try {
    const result = audit(readFileSync(process.argv[2] ?? 'kitty/titanium.conf','utf8'))
    console.log(result.html)
    if (result.rows.some(r => r.ratio < 4.5)) process.exitCode = 3
  } catch (e) { console.error(e.message); process.exitCode = 1 }
}
