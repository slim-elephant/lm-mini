/// The JavaScript Task mode's browser runs inside a page: one script to
/// read the page as text a model can act on, and one per action.
library;

import 'dart:convert';

/// Reads the page from where it is scrolled to, down to [maxChars]
/// characters. Text comes out in reading order; everything that can be
/// clicked or filled is on its own line as `[n] kind "label"`, and `n` is
/// kept in `window.__lmm` so a later action can find the element again.
///
/// Resolves to JSON: `{title, url, text, y, h, vh, more}`.
String agentBrowserSnapshotScript({int maxChars = 6000}) => '''
(function(){
  var MAX = $maxChars;
  var out = [], len = 0, more = false, els = [null];
  var SKIP = {SCRIPT:1,STYLE:1,NOSCRIPT:1,TEMPLATE:1,IFRAME:1,CANVAS:1,VIDEO:1,AUDIO:1,HEAD:1,META:1,LINK:1,OBJECT:1,EMBED:1,svg:1,SVG:1};
  var BLOCK = {DIV:1,P:1,LI:1,UL:1,OL:1,TR:1,TABLE:1,SECTION:1,ARTICLE:1,HEADER:1,FOOTER:1,NAV:1,MAIN:1,ASIDE:1,H1:1,H2:1,H3:1,H4:1,H5:1,H6:1,BR:1,FORM:1,DL:1,DT:1,DD:1,BLOCKQUOTE:1,PRE:1,FIELDSET:1,DETAILS:1,HR:1,LABEL:1};
  function clean(s){ return (s || '').replace(/\\s+/g, ' ').trim(); }
  function cut(s, n){ s = clean(s); return s.length > n ? s.slice(0, n - 1) + '\\u2026' : s; }
  function kind(el){
    var t = el.tagName;
    if (t === 'A') return el.hasAttribute('href') ? 'link' : null;
    if (t === 'BUTTON' || t === 'SUMMARY') return 'button';
    if (t === 'INPUT') {
      var ty = (el.type || 'text').toLowerCase();
      if (ty === 'hidden') return null;
      if (ty === 'submit' || ty === 'button' || ty === 'reset' || ty === 'image') return 'button';
      if (ty === 'checkbox' || ty === 'radio') return ty;
      return 'input';
    }
    if (t === 'TEXTAREA') return 'input';
    if (t === 'SELECT') return 'select';
    var role = el.getAttribute('role');
    if (role === 'textbox' || role === 'searchbox' || role === 'combobox') return 'input';
    if (role === 'link') return 'link';
    if (role === 'button' || role === 'tab' || role === 'menuitem' || role === 'option' || role === 'switch') return 'button';
    if (role === 'checkbox' || role === 'radio') return role;
    if (el.isContentEditable && el.parentElement && !el.parentElement.isContentEditable) return 'input';
    if (el.hasAttribute('onclick')) return 'button';
    return null;
  }
  function label(el, k){
    var s = el.getAttribute('aria-label') || '';
    if (!s && (k === 'input' || k === 'select' || k === 'checkbox' || k === 'radio')) {
      if (el.labels && el.labels.length) s = el.labels[0].innerText;
      if (!s) s = el.getAttribute('placeholder') || el.getAttribute('title') || el.getAttribute('name') || '';
    }
    if (!s && k !== 'input' && k !== 'select') s = el.innerText || el.value || '';
    if (!s) s = el.getAttribute('title') || el.getAttribute('alt') || '';
    if (!s && el.querySelector) { var img = el.querySelector('img[alt]'); if (img) s = img.alt; }
    return cut(s, 80);
  }
  function emit(s){
    if (more) return;
    if (len + s.length > MAX) { more = true; return; }
    out.push(s); len += s.length;
  }
  function walk(node){
    if (more) return;
    if (node.nodeType === 3) { var t = clean(node.nodeValue); if (t) emit(t + ' '); return; }
    if (node.nodeType !== 1) return;
    var tag = node.tagName;
    if (SKIP[tag]) return;
    if (node.getAttribute('aria-hidden') === 'true') return;
    var st = getComputedStyle(node);
    if (st.display === 'none' || st.visibility === 'hidden') return;
    var r = node.getBoundingClientRect();
    // Scrolled past already.
    if (r.height > 0 && r.bottom < -40) return;
    var k = kind(node);
    if (k) {
      if (r.width < 2 || r.height < 2 || st.opacity === '0') return;
      var l = label(node, k);
      if (!l && (k === 'link' || k === 'button')) return;
      els.push(node);
      var s = '[' + (els.length - 1) + '] ' + k;
      if (l) s += ' "' + l + '"';
      if (k === 'input') {
        var v = node.value !== undefined ? node.value : node.innerText;
        if (v) s += ' value="' + cut(v, 60) + '"';
      } else if (k === 'checkbox' || k === 'radio') {
        if (node.checked || node.getAttribute('aria-checked') === 'true') s += ' (checked)';
      } else if (k === 'select') {
        var o = node.options[node.selectedIndex];
        s += ' value="' + cut(o ? o.text : '', 40) + '" options: ' +
          Array.prototype.slice.call(node.options, 0, 12).map(function(x){ return cut(x.text, 30); }).join(' | ');
      }
      emit('\\n' + s + '\\n');
      return;
    }
    var block = BLOCK[tag];
    if (block) emit('\\n');
    if (tag === 'H1' || tag === 'H2' || tag === 'H3') emit('# ');
    var kids = node.shadowRoot ? node.shadowRoot.childNodes : node.childNodes;
    for (var i = 0; i < kids.length && !more; i++) walk(kids[i]);
    if (block) emit('\\n');
  }
  if (document.body) walk(document.body);
  window.__lmm = els;
  var doc = document.documentElement;
  return JSON.stringify({
    title: document.title || '',
    url: location.href,
    text: out.join('').replace(/[ \\t]+\\n/g, '\\n').replace(/\\n[ \\t]+/g, '\\n').replace(/\\n{2,}/g, '\\n').trim(),
    y: Math.round(window.scrollY || 0),
    h: Math.round(Math.max(doc.scrollHeight, document.body ? document.body.scrollHeight : 0)),
    vh: Math.round(window.innerHeight),
    more: more
  });
})()''';

/// Counts changes to the page, so the app can tell when it has stopped
/// moving after a load or a click. Resolves to JSON `{m, r}`: the number of
/// changes so far and `document.readyState`.
const String kAgentBrowserSettleScript = '''
(function(){
  if (!window.__lmmObs) {
    window.__lmmMut = 0;
    try {
      window.__lmmObs = new MutationObserver(function(m){ window.__lmmMut += m.length; });
      window.__lmmObs.observe(document.documentElement, {childList: true, subtree: true, characterData: true});
    } catch (e) {}
  }
  return JSON.stringify({m: window.__lmmMut || 0, r: document.readyState});
})()''';

/// Brings element [id] into view. Resolves to JSON with where it is on
/// screen (`x, y, w, h`) and its `label`, or `{error}`.
String agentBrowserLocateScript(int id) => '''
(function(){
  var el = (window.__lmm || [])[$id];
  if (!el || !el.isConnected) return JSON.stringify({error: 'gone'});
  try { el.scrollIntoView({block: 'center', inline: 'nearest'}); } catch (e) {}
  var r = el.getBoundingClientRect();
  var s = el.getAttribute('aria-label') || el.innerText || el.value || el.getAttribute('placeholder') || el.getAttribute('title') || '';
  s = s.replace(/\\s+/g, ' ').trim();
  if (s.length > 40) s = s.slice(0, 39) + '\\u2026';
  return JSON.stringify({x: r.left, y: r.top, w: r.width, h: r.height, label: s, tag: el.tagName});
})()''';

/// Clicks element [id]. A link that would open a new window opens here.
String agentBrowserClickScript(int id) => '''
(function(){
  var el = (window.__lmm || [])[$id];
  if (!el || !el.isConnected) return JSON.stringify({error: 'gone'});
  var a = el.closest ? el.closest('a[target]') : null;
  if (a) a.target = '_self';
  var r = el.getBoundingClientRect();
  var o = {bubbles: true, cancelable: true, view: window, clientX: r.left + r.width / 2, clientY: r.top + r.height / 2, button: 0};
  try { el.dispatchEvent(new PointerEvent('pointerdown', o)); } catch (e) {}
  el.dispatchEvent(new MouseEvent('mousedown', o));
  try { el.focus({preventScroll: true}); } catch (e) {}
  try { el.dispatchEvent(new PointerEvent('pointerup', o)); } catch (e) {}
  el.dispatchEvent(new MouseEvent('mouseup', o));
  el.click();
  return JSON.stringify({ok: true});
})()''';

/// Puts [text] into element [id]: a text field, an editable area, or a
/// drop-down (the option whose text matches). With [submit] it then presses
/// Enter.
String agentBrowserTypeScript(int id, String text, {bool submit = false}) => '''
(function(){
  var el = (window.__lmm || [])[$id];
  var text = ${jsonEncode(text)};
  if (!el || !el.isConnected) return JSON.stringify({error: 'gone'});
  var tag = el.tagName;
  try { el.focus({preventScroll: true}); } catch (e) {}
  if (tag === 'SELECT') {
    var want = text.toLowerCase(), hit = null;
    for (var i = 0; i < el.options.length; i++) {
      var o = el.options[i];
      if (o.text.trim().toLowerCase() === want || o.value.toLowerCase() === want) { hit = o; break; }
      if (!hit && o.text.toLowerCase().indexOf(want) >= 0) hit = o;
    }
    if (!hit) return JSON.stringify({error: 'option'});
    el.value = hit.value;
    el.dispatchEvent(new Event('input', {bubbles: true}));
    el.dispatchEvent(new Event('change', {bubbles: true}));
    return JSON.stringify({ok: true});
  }
  if (tag === 'INPUT' || tag === 'TEXTAREA') {
    var proto = tag === 'TEXTAREA' ? HTMLTextAreaElement.prototype : HTMLInputElement.prototype;
    var setter = Object.getOwnPropertyDescriptor(proto, 'value').set;
    setter.call(el, text);
    try { el.dispatchEvent(new InputEvent('input', {bubbles: true, data: text, inputType: 'insertText'})); }
    catch (e) { el.dispatchEvent(new Event('input', {bubbles: true})); }
    el.dispatchEvent(new Event('change', {bubbles: true}));
  } else if (el.isContentEditable || el.getAttribute('role') === 'textbox') {
    try { document.execCommand('selectAll', false, null); document.execCommand('insertText', false, text); }
    catch (e) { el.innerText = text; el.dispatchEvent(new Event('input', {bubbles: true})); }
  } else {
    var inner = el.querySelector ? el.querySelector('input,textarea') : null;
    if (!inner) return JSON.stringify({error: 'field'});
    var s2 = Object.getOwnPropertyDescriptor(inner.tagName === 'TEXTAREA' ? HTMLTextAreaElement.prototype : HTMLInputElement.prototype, 'value').set;
    try { inner.focus({preventScroll: true}); } catch (e) {}
    s2.call(inner, text);
    inner.dispatchEvent(new Event('input', {bubbles: true}));
    inner.dispatchEvent(new Event('change', {bubbles: true}));
    el = inner;
  }
  if (${submit ? 'true' : 'false'}) {
    var k = {bubbles: true, cancelable: true, key: 'Enter', code: 'Enter', keyCode: 13, which: 13};
    var down = new KeyboardEvent('keydown', k);
    el.dispatchEvent(down);
    el.dispatchEvent(new KeyboardEvent('keypress', k));
    el.dispatchEvent(new KeyboardEvent('keyup', k));
    if (!down.defaultPrevented && el.form) {
      if (el.form.requestSubmit) el.form.requestSubmit(); else el.form.submit();
    }
  }
  return JSON.stringify({ok: true});
})()''';

/// Scrolls the page: `down`, `up`, `top` or `bottom`. A page that scrolls
/// inside a panel has that panel scrolled. Resolves to JSON `{moved}`.
String agentBrowserScrollScript(String direction) => '''
(function(){
  var dir = ${jsonEncode(direction)};
  var step = Math.round(window.innerHeight * 0.85);
  var before = window.scrollY;
  if (dir === 'top') window.scrollTo(0, 0);
  else if (dir === 'bottom') window.scrollTo(0, document.documentElement.scrollHeight);
  else window.scrollBy(0, dir === 'up' ? -step : step);
  if (Math.abs(window.scrollY - before) > 2) return JSON.stringify({moved: true});
  var best = null, area = 0, all = document.querySelectorAll('*');
  for (var i = 0; i < all.length && i < 4000; i++) {
    var el = all[i];
    if (el.scrollHeight <= el.clientHeight + 60) continue;
    var oy = getComputedStyle(el).overflowY;
    if (oy !== 'auto' && oy !== 'scroll') continue;
    var a = el.clientWidth * el.clientHeight;
    if (a > area) { area = a; best = el; }
  }
  if (!best) return JSON.stringify({moved: false});
  var b = best.scrollTop;
  if (dir === 'top') best.scrollTop = 0;
  else if (dir === 'bottom') best.scrollTop = best.scrollHeight;
  else best.scrollTop += dir === 'up' ? -step : step;
  return JSON.stringify({moved: Math.abs(best.scrollTop - b) > 2});
})()''';
