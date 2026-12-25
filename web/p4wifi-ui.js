/* P4 Wi-Fi data path — UI + probing for the v147 app.
   All requests use the existing window.webkit.messageHandlers.p4 postMessage
   bridge. The native side (patched P4WiFiBridge / P4WiFiTransport) intercepts
   /wifi/* and automatically serves /b/api/* over Wi-Fi when reachable. */
(function () {
  'use strict';
  if (window.__p4wifiUI) return;
  window.__p4wifiUI = true;
  var W = { host: '192.168.4.1', reachable: false, checking: false, error: '' };
  var probeBusy = false;
  var modal = null;
  var input = null;
  var saveButton = null;

  function bridge() {
    return window.webkit && window.webkit.messageHandlers && window.webkit.messageHandlers.p4;
  }
  function call(path, method, body) {
    var h = bridge();
    if (!h) return Promise.reject(new Error('需在原版 App 中使用'));
    return h.postMessage({ path: path, method: method || 'GET', body: body || '' }).then(function (r) {
      if (r && r.ok === false) throw new Error(r.error || '请求失败');
      return r || {};
    });
  }
  function text(node, value) { if (node) node.textContent = value; }

  function apply(w) {
    if (!w || typeof w !== 'object') return;
    W.host = w.host || W.host;
    W.reachable = !!w.reachable;
    W.checking = !!w.checking;
    W.error = w.error || '';
    paint();
  }
  function statusLine() {
    if (W.checking) return '正在检测 ' + W.host + '…';
    if (W.reachable) return 'Wi-Fi 已连接 · 数据与仪表优先走 Wi-Fi';
    if (W.error) return 'Wi-Fi 不可用：' + W.error + ' · 当前使用原版蓝牙';
    return 'Wi-Fi 未连接 · 当前使用原版蓝牙';
  }
  function paint() {
    var subs = document.querySelectorAll('[data-p4wifi-sub]');
    for (var i = 0; i < subs.length; i++) {
      subs[i].textContent = W.host + (W.reachable ? ' · 可用，优先使用' : (W.checking ? ' · 正在检测…' : ' · 自动回退蓝牙'));
    }
    var vals = document.querySelectorAll('[data-p4wifi-state]');
    for (var j = 0; j < vals.length; j++) {
      vals[j].textContent = W.reachable ? '已连接' : (W.checking ? '检测中' : '未连接');
    }
    if (!modal) return;
    var line = modal.querySelector('[data-p4wifi-status]');
    text(line, statusLine());
    var dot = modal.querySelector('[data-p4wifi-dot]');
    if (dot) dot.className = 'p4wifi-dot' + (W.reachable ? ' on' : (W.error ? ' err' : ''));
    if (input && document.activeElement !== input) input.value = W.host;
  }

  function probe(showChecking) {
    if (probeBusy || !bridge()) return Promise.resolve();
    probeBusy = true;
    if (showChecking) { W.checking = true; paint(); }
    return call('/wifi/probe', 'GET', '').then(function (r) {
      if (r && r.wifi) apply(r.wifi);
    }).catch(function (e) {
      W.checking = false;
      W.error = String(e && e.message || e || '探测失败');
      paint();
    }).then(function () { probeBusy = false; });
  }

  function closeModal() {
    if (!modal) return;
    modal.hidden = true;
  }
  function openModal() {
    ensureModal();
    modal.hidden = false;
    if (input) input.value = W.host;
    paint();
    probe(true);
  }
  function saveHost() {
    if (!input || !saveButton) return;
    var host = input.value.trim();
    if (!host) { W.error = '请输入 P4-CAN 的 Wi-Fi 地址'; paint(); return; }
    saveButton.disabled = true;
    call('/wifi/set-host', 'POST', JSON.stringify({ host: host })).then(function (r) {
      if (r && r.wifi) apply(r.wifi);
      W.checking = true; paint();
      return probe(true);
    }).catch(function (e) {
      W.error = String(e && e.message || e || '设置失败');
      W.checking = false; paint();
    }).then(function () { saveButton.disabled = false; });
  }

  function ensureModal() {
    if (modal) return;
    modal = document.createElement('div');
    modal.className = 'p4wifi-modal';
    modal.setAttribute('data-p4wifi-modal', '');
    modal.hidden = true;
    modal.innerHTML =
      '<div class="p4wifi-scrim" data-p4wifi-close></div>' +
      '<section class="p4wifi-sheet" role="dialog" aria-modal="true" aria-labelledby="p4wifiTitle">' +
        '<div class="p4wifi-handle"></div>' +
        '<div class="p4wifi-head"><h2 id="p4wifiTitle">Wi-Fi 数据通道</h2>' +
          '<button type="button" class="p4wifi-close" data-p4wifi-close>关闭</button></div>' +
        '<div class="p4wifi-state"><span class="p4wifi-dot" data-p4wifi-dot></span>' +
          '<span data-p4wifi-status>正在检测 Wi-Fi…</span></div>' +
        '<label class="p4wifi-label" for="p4wifiHost">P4-CAN 的 Wi-Fi 地址</label>' +
        '<div class="p4wifi-row"><input id="p4wifiHost" type="url" inputmode="url" autocomplete="off" ' +
          'autocapitalize="off" spellcheck="false" placeholder="192.168.4.1">' +
          '<button type="button" class="p4wifi-save" data-p4wifi-save>保存并检测</button></div>' +
        '<div class="p4wifi-actions"><button type="button" data-p4wifi-probe>重新检测</button>' +
          '<button type="button" data-p4wifi-close>关闭</button></div>' +
        '<p class="p4wifi-note">Wi-Fi 与蓝牙可同时连接。两者都可用时，车控和仪表数据请求优先走 Wi-Fi；' +
          'Wi-Fi 不可用时自动回退原版蓝牙。请先在系统设置里加入 P4-CAN 热点或同一局域网。</p>' +
      '</section>';
    document.body.appendChild(modal);
    input = modal.querySelector('#p4wifiHost');
    saveButton = modal.querySelector('[data-p4wifi-save]');
    input.addEventListener('keydown', function (e) {
      if (e.key === 'Enter') { e.preventDefault(); saveHost(); }
    });
  }

  function ensureRows() {
    var anchors = document.querySelectorAll('button[data-a="sheet:wifi"]');
    for (var i = 0; i < anchors.length; i++) {
      var row = anchors[i].closest ? anchors[i].closest('.row') : null;
      if (!row || !row.parentNode) continue;
      if (row.nextElementSibling && row.nextElementSibling.hasAttribute('data-p4wifi-row')) continue;
      var r = document.createElement('div');
      r.className = 'row';
      r.setAttribute('data-p4wifi-row', '');
      r.innerHTML =
        '<button class="cell" type="button" data-p4wifi-open>' +
          '<span class="glyph" style="--tone:var(--blue)">' +
            '<svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" ' +
              'stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">' +
              '<path d="M12 20h.01"></path><path d="M2 8.82a15 15 0 0 1 20 0"></path>' +
              '<path d="M5 12.859a10 10 0 0 1 14 0"></path><path d="M8.5 16.429a5 5 0 0 1 7 0"></path></svg>' +
          '</span>' +
          '<div class="copy">Wi-Fi 数据通道<small data-p4wifi-sub>优先使用 Wi-Fi · 自动回退蓝牙</small></div>' +
          '<span class="go"><span class="value" data-p4wifi-state>未连接</span>' +
            '<svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" ' +
              'stroke-width="1.85" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">' +
              '<path d="m9 18 6-6-6-6"></path></svg></span>' +
        '</button>';
      row.parentNode.insertBefore(r, row.nextSibling);
    }
  }

  document.addEventListener('click', function (e) {
    var t = e.target;
    if (!t || !t.closest) return;
    if (t.closest('[data-p4wifi-open]')) {
      e.preventDefault();
      e.stopPropagation();
      openModal();
      return;
    }
    if (t.closest('[data-p4wifi-close]')) {
      closeModal();
      return;
    }
    if (t.closest('[data-p4wifi-save]')) {
      e.preventDefault();
      saveHost();
      return;
    }
    if (t.closest('[data-p4wifi-probe]')) {
      e.preventDefault();
      probe(true);
      return;
    }
  }, true);
  document.addEventListener('keydown', function (e) {
    if (e.key === 'Escape' && modal && !modal.hidden) closeModal();
  });
  document.addEventListener('visibilitychange', function () {
    if (!document.hidden) probe(false);
  });

  ensureModal();
  ensureRows();
  paint();
  setInterval(ensureRows, 600);
  setInterval(function () { if (!document.hidden) probe(false); }, 4000);
  probe(false);
})();
