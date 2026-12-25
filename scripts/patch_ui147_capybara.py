#!/usr/bin/env python3
"""Add the local 水豚噜噜 (Lulu Town) theme to the official UI147 page.

The UI is a wrapper that inflates one compressed JS bundle. This script patches
that bundle in-place: registers skin #17, keeps driveSim range 9..16 intact,
exposes the theme in the skin picker under "联名主题", and maps skin 17 to its
own CSS data-skin value. CSS (scene + token overrides) is injected by
inject_ui147_wifi.py from web/p4capy.css.
"""
from pathlib import Path
import base64, re, zlib

ROOT = Path(__file__).resolve().parents[1]
path = Path(__file__).resolve().parents[1] / 'web' / 'ui147.html'
html = path.read_text()
m = re.search(r'atob\("([A-Za-z0-9+/=]{100000,})"\)', html)
if not m:
    raise SystemExit('compressed UI script not found')
old_b64 = m.group(1)
inner = zlib.decompress(base64.b64decode(old_b64), -15).decode('utf-8')

if '水豚噜噜' in inner or 'CLUSTER_WATER' in inner:
    raise SystemExit('UI147 already has the capybara patch')

def one(old, new):
    global inner
    if inner.count(old) != 1:
        raise SystemExit(f'expected one match for {old[:50]!r}, got {inner.count(old)}')
    inner = inner.replace(old, new)

one("'霓虹夜跑','水墨江南']\nconst CLUSTER_ORIG=9,CLUSTER_DYN=CLUSTER_SKINS.length-CLUSTER_ORIG\n",
    "'霓虹夜跑','水墨江南','水豚噜噜']\nconst CLUSTER_ORIG=9,CLUSTER_WATER=CLUSTER_SKINS.length-1,CLUSTER_DYN=CLUSTER_WATER-CLUSTER_ORIG\n")

one("if(sk>=CLUSTER_ORIG&&typeof window!=='undefined'&&window.driveSim)return window.driveSim.enter(views[0],sk-CLUSTER_ORIG)\n",
    "if(sk>=CLUSTER_ORIG&&sk<CLUSTER_WATER&&typeof window!=='undefined'&&window.driveSim)return window.driveSim.enter(views[0],sk-CLUSTER_ORIG)\n")

one(" if(idx>=CLUSTER_ORIG){\n  const scene=idx-CLUSTER_ORIG\n",
    " if(idx>=CLUSTER_ORIG&&idx<CLUSTER_WATER){\n  const scene=idx-CLUSTER_ORIG\n")

one('data-skin="${Number(c.skin)%CLUSTER_ORIG}"',
    'data-skin="${Number(c.skin)===CLUSTER_WATER?17:Number(c.skin)%CLUSTER_ORIG}"')

one("'#506f63']\n  const art=['Sun','Waves','Route','Waypoints','Gauge','Scan','Moon','Mountain']",
    "'#506f63','#e9a25d']\n  const art=['Sun','Waves','Route','Waypoints','Gauge','Scan','Moon','Mountain','Heart']")

one("  return grid('动态 2.5D',CLUSTER_ORIG)+grid('经典表盘',0,CLUSTER_ORIG)\n",
    "  return grid('动态 2.5D',CLUSTER_ORIG,CLUSTER_WATER)+grid('经典表盘',0,CLUSTER_ORIG)+grid('联名主题',CLUSTER_WATER,CLUSTER_WATER+1)\n")

b = inner.encode('utf-8')
c = zlib.compressobj(9, zlib.DEFLATED, -15)
new_b64 = base64.b64encode(c.compress(b) + c.flush()).decode('ascii')
html = html[:m.start(1)] + new_b64 + html[m.end(1):]
path.write_text(html)
# sanity: decode the new blob
chk = zlib.decompress(base64.b64decode(new_b64), -15).decode('utf-8')
assert 'CLUSTER_WATER' in chk and '水豚噜噜' in chk
print('patched', path, 'js chars', len(inner), 'html chars', len(html))
