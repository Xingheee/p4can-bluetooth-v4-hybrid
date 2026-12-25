#!/usr/bin/env python3
"""Add the Wi-Fi data-path UI to the official UI update 147 page.
The official page is otherwise unmodified.
"""
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
src = Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / 'web' / 'ui147.html'
dst = Path(sys.argv[2]) if len(sys.argv) > 2 else ROOT / 'web' / 'index.html'
html = src.read_text()
# Allow the optional in-app advanced firmware dashboard iframe.  The rest of
# the official CSP stays byte-identical.
html = html.replace("connect-src 'none'; base-uri 'none'", "connect-src 'none'; frame-src http: https:; base-uri 'none'", 1)
if 'data-p4wifi-row' in html:
    raise SystemExit('source already patched?')
css = (ROOT / 'web' / 'p4wifi-ui.css').read_text()
capy = (ROOT / 'web' / 'p4capy.css').read_text()
js = (ROOT / 'web' / 'p4wifi-ui.js').read_text()
assert html.count('</head>') == 1 and html.count('</body>') == 1
html = html.replace('</head>', '<style id="p4wifi-style">\n' + css + '\n</style>\n<style id="p4capy-style">\n' + capy + '\n</style>\n</head>', 1)
html = html.replace('</body>', '<script id="p4wifi-script">\n' + js + '\n</script>\n</body>', 1)
dst.write_text(html)
print('patched', src, '->', dst, 'bytes', len(html))
