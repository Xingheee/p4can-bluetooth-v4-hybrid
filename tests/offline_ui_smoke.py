from pathlib import Path
from playwright.sync_api import sync_playwright
ROOT=Path(__file__).resolve().parents[1]
CH='/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'

def main():
    with sync_playwright() as p:
        b=p.chromium.launch(executable_path=CH,headless=True)
        pg=b.new_page(viewport={'width':390,'height':844},device_scale_factor=2)
        errs=[]; pg.on('pageerror',lambda e: errs.append(str(e)))
        pg.goto((ROOT/'web/index.html').resolve().as_uri()); pg.wait_for_timeout(1100)
        # The official new design: five tabs, no firmware web iframe.
        assert pg.locator('button[data-a="nav:0"]:not(.link):visible').count()>=1
        assert pg.locator('iframe').count()==0
        pg.screenshot(path=str(ROOT/'docs/ui147-home.png'))
        pg.locator('button[data-a="nav:1"]:not(.link):visible').first.click(); pg.wait_for_timeout(350)
        assert '车辆控制' in pg.locator('body').inner_text()
        pg.screenshot(path=str(ROOT/'docs/ui147-control.png'))
        pg.locator('button[data-a="nav:2"]:not(.link):visible').first.click(); pg.wait_for_timeout(350)
        pg.screenshot(path=str(ROOT/'docs/ui147-status.png'))
        pg.locator('button[data-a="nav:4"]:not(.link):visible').first.click(); pg.wait_for_timeout(900)
        row=pg.locator('[data-p4wifi-open]:visible').first
        assert row.count()==1, 'WiFi row missing'
        pg.screenshot(path=str(ROOT/'docs/ui147-device.png'))
        row.click(); pg.wait_for_timeout(250)
        assert pg.locator('.p4wifi-modal:visible').count()==1
        assert 'Wi-Fi 数据通道' in pg.locator('.p4wifi-modal').inner_text()
        pg.screenshot(path=str(ROOT/'docs/ui147-wifi-sheet.png'))
        pg.keyboard.press('Escape'); pg.wait_for_timeout(100)
        assert pg.locator('.p4wifi-modal:visible').count()==0
        assert not errs, errs[:2]
        print('UI147_OFFLINE_SMOKE_OK')
        b.close()

if __name__=='__main__': main()
