import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {audit} from './palette.mjs'
const cfg = readFileSync('kitty/titanium.conf','utf8')
const {html, rows} = audit(cfg)
assert.equal(rows.length,4)
assert.equal(html.match(/<span/g).length,16)
assert.equal(audit(cfg+'\nforeground #FFFFFF\nbackground #000000').rows[0].ratio,21)
assert.equal(audit(cfg+'\nforeground #101215').rows[0].ratio,1)
assert.throws(() => audit('foreground #FFFFFF'))
