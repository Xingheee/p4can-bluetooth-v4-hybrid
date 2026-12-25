from pathlib import Path
from playwright.sync_api import sync_playwright
ROOT=Path(__file__).resolve().parents[1]
CH='/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'

def main():
    with sync_playwright() as p:
        b=p.chromium.launch(executable_path=CH,headless=True)
        pg=b.new_page(viewport={'width':390,'height':844},device_scale_factor=2)
        errs=[]; pg.on('pageerror',lambda e: errs.append(str(e)))
        pg.add_init_script("localStorage.setItem('p4can-cluster-skin','0')")
        pg.goto((ROOT/'web/index.html').resolve().as_uri()); pg.wait_for_timeout(1000)

        # 1) Capybara theme: appears in the skin picker, applies as data-skin=17.
        pg.locator('.dashEntry:visible').first.click(); pg.wait_for_timeout(500)
        pg.locator('[data-a="cskin"]:visible').first.click(); pg.wait_for_timeout(250)
        assert pg.get_by_text('联名主题',exact=True).count() == 1
        assert pg.get_by_text('水豚噜噜',exact=True).count() == 1
        pg.locator('[data-pick="17"]').click(); pg.wait_for_timeout(450)
        assert pg.locator('.cluster:visible').first.get_attribute('data-skin') == '17'
        pg.screenshot(path=str(ROOT/'docs/ui147-cluster-capybara.png'))
        pg.locator('[data-a="exit"]:visible').first.click(); pg.wait_for_timeout(300)

        # 2) The Wi-Fi row must survive same-page re-renders without missing a frame.
        pg.locator('button[data-a="nav:4"]:not(.link):visible').first.click(); pg.wait_for_timeout(700)
        assert pg.locator('[data-p4wifi-open]:visible').count() == 1
        assert pg.locator('[data-p4fw-open]:visible').count() == 1
        pg.evaluate("""window.__miss=0;window.__frames=0;window.__run=true;
          (function f(){if(!window.__run)return;window.__frames++;
            if(!document.querySelector('[data-p4wifi-row]')||!document.querySelector('[data-p4fw-row]'))window.__miss++;
            requestAnimationFrame(f)})();""")
        pg.locator('[data-a="master"]:visible').first.click()
        pg.wait_for_timeout(800)
        assert pg.evaluate('window.__frames') > 10
        assert pg.evaluate('window.__miss') == 0, 'WiFi row blinked during a device-page re-render'
        pg.keyboard.press('Escape'); pg.wait_for_timeout(250)

        # 3) Advanced tools overlay: an in-app iframe backed by the firmware dashboard.
        pg.route('http://192.168.4.1/**', lambda r: r.fulfill(status=200,
            content_type='text/html; charset=utf-8',
            body='<html><body><h1>固件高级工具测试</h1></body></html>'.encode()))
        pg.locator('[data-p4fw-open]:visible').first.click(); pg.wait_for_timeout(1000)
        assert pg.locator('.p4fw-overlay:visible').count() == 1
        assert '固件高级工具测试' in pg.frame_locator('[data-p4fw-frame]').locator('body').inner_text()
        pg.locator('[data-p4fw-close]:visible').first.click(); pg.wait_for_timeout(150)
        assert pg.locator('.p4fw-overlay:visible').count() == 0
        assert not errs, errs[:2]
        print('V409_THEME_TOOLS_SMOKE_OK')
        b.close()

if __name__=='__main__': main()
