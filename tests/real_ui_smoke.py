import json, urllib.request, urllib.error
from pathlib import Path
from playwright.sync_api import sync_playwright
ROOT=Path(__file__).resolve().parents[1]
CH='/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'
STATE={
 'connected':True,'apiReady':True,'busy':False,'name':'P4-CAN','address':'蓝牙直连','mtu':247,
 'status':{'fw':'v3.29.3-rmparkbelt-v99','up':'7200s','heap':'184320','can':'1','perm':'0','hs':'0','fog':'0','amb':'1','ambp':'5','ash':'0','ota':'0','ws':'0','wsp':'0'},
 'error':'','ota':{'active':False,'available':True,'sent':0,'total':0,'message':''},
 'connecting':False,'log':['ui147 real-mode test'],'epoch':2
}
wifi={'host':'127.0.0.1:8080','reachable':True,'checking':False,'error':'','lastCheck':0,'lastSuccess':0}

def bridge(path, method, body):
    if path == '/api/state': return {'ok':True,'state':STATE}
    if path == '/wifi/probe' or path == '/wifi/status': return {'ok':True,'wifi':wifi}
    if path == '/wifi/set-host':
        try: wifi['host']=json.loads(body).get('host',wifi['host'])
        except Exception: pass
        return {'ok':True,'wifi':wifi}
    if path.startswith('/b/api/'):
        url='http://127.0.0.1:8080'+path[2:]
        data=body.encode() if isinstance(body,str) and body else None
        req=urllib.request.Request(url,data=data,method=method or 'GET')
        if data: req.add_header('Content-Type','application/json')
        try:
            with urllib.request.urlopen(req,timeout=5) as r:
                raw=r.read()
            try: return json.loads(raw)
            except Exception: return {'ok':True}
        except Exception as e:
            return {'ok':False,'error':str(e)}
    if path.startswith('/native/'): return {'ok':True}
    return {'ok':True}

def main():
    with sync_playwright() as p:
        b=p.chromium.launch(executable_path=CH,headless=True)
        pg=b.new_page(viewport={'width':390,'height':844},device_scale_factor=2)
        errs=[]; pg.on('pageerror',lambda e: errs.append(str(e)))
        pg.expose_function('p4mock', bridge)
        pg.add_init_script("window.webkit={messageHandlers:{p4:{postMessage:async(m)=>{const r=await window.p4mock(m.path||'',m.method||'GET',m.body||''); return r;}}}};")
        pg.goto((ROOT/'web/index.html').resolve().as_uri())
        pg.wait_for_timeout(2500)
        text=pg.locator('body').inner_text()
        print('REAL status?', '已连接' in text, 'text head', text[:200].replace('\n',' | '))
        pg.locator('button[data-a="nav:4"]:not(.link):visible').first.click(); pg.wait_for_timeout(900)
        print('wifi row count',pg.locator('[data-p4wifi-open]:visible').count())
        print('wifi sub',pg.locator('[data-p4wifi-sub]:visible').first.inner_text() if pg.locator('[data-p4wifi-sub]:visible').count() else 'none')
        pg.locator('[data-p4wifi-open]:visible').first.click(); pg.wait_for_timeout(250)
        print('wifi modal status',pg.locator('[data-p4wifi-status]').inner_text())
        print('page errors',len(errs), errs[:2])
        pg.screenshot(path=str(ROOT/'ui147-real.png'))
        b.close()

if __name__=='__main__': main()
