// Just enough of a DOM to render the UI modules under node --test.
// Selectors: tag, .class, #id and [attr] / [attr="value"], combined, with descendant spaces.

class Node {
  constructor() { this.parentNode = null; }
  remove() {
    if (!this.parentNode) return;
    const list = this.parentNode.childNodes;
    list.splice(list.indexOf(this), 1);
    this.parentNode = null;
  }
  get isConnected() {
    let n = this;
    while (n.parentNode) n = n.parentNode;
    return n === globalThis.document?.body;
  }
}

class Text extends Node {
  constructor(text) { super(); this.data = String(text); }
  get textContent() { return this.data; }
  set textContent(v) { this.data = String(v); }
}

const noopContext = () => new Proxy({}, {
  get: (t, k) => (k in t ? t[k] : k === 'createImageData' ? (w, h) => ({ data: new Uint8ClampedArray(w * h * 4) }) : () => {}),
  set: (t, k, v) => { t[k] = v; return true; },
});

class Element extends Node {
  constructor(tag) {
    super();
    this.tagName = tag.toUpperCase();
    this.childNodes = [];
    this.attributes = new Map();
    this.listeners = new Map();
    this.style = {};
    const el = this;
    const attr = (k) => `data-${String(k).replace(/[A-Z]/g, (c) => `-${c.toLowerCase()}`)}`;
    this.dataset = new Proxy({}, {
      get: (_, k) => el.getAttribute(attr(k)) ?? undefined,
      set: (_, k, v) => { el.setAttribute(attr(k), v); return true; },
    });
  }
  get children() { return this.childNodes.filter((c) => c instanceof Element); }
  get className() { return this.attributes.get('class') ?? ''; }
  set className(v) { this.attributes.set('class', String(v)); }
  get classList() {
    const el = this;
    const list = () => el.className.split(/\s+/).filter(Boolean);
    return {
      contains: (c) => list().includes(c),
      add: (...cs) => { el.className = [...new Set([...list(), ...cs])].join(' '); },
      remove: (...cs) => { el.className = list().filter((c) => !cs.includes(c)).join(' '); },
      toggle: (c, on = !list().includes(c)) => { if (on) el.classList.add(c); else el.classList.remove(c); return on; },
    };
  }
  get id() { return this.getAttribute('id') ?? ''; }
  setAttribute(k, v) { this.attributes.set(k, String(v)); }
  getAttribute(k) { return this.attributes.has(k) ? this.attributes.get(k) : null; }
  hasAttribute(k) { return this.attributes.has(k); }
  removeAttribute(k) { this.attributes.delete(k); }
  get value() { return this._value ?? this.getAttribute('value') ?? ''; }
  set value(v) { this._value = String(v); }
  get hidden() { return this.hasAttribute('hidden'); }
  set hidden(v) { if (v) this.setAttribute('hidden', ''); else this.removeAttribute('hidden'); }
  get disabled() { return this.hasAttribute('disabled'); }
  get textContent() { return this.childNodes.map((c) => c.textContent).join(''); }
  set textContent(v) { this.replaceChildren(String(v)); }
  append(...items) {
    for (const item of items) {
      const node = item instanceof Node ? item : new Text(item);
      node.remove();
      node.parentNode = this;
      this.childNodes.push(node);
    }
  }
  prepend(...items) {
    const rest = this.childNodes.splice(0);
    for (const n of rest) n.parentNode = null;
    this.append(...items, ...rest);
  }
  replaceChildren(...items) {
    for (const n of this.childNodes) n.parentNode = null;
    this.childNodes = [];
    this.append(...items);
  }
  addEventListener(type, fn) {
    if (!this.listeners.has(type)) this.listeners.set(type, new Set());
    this.listeners.get(type).add(fn);
  }
  removeEventListener(type, fn) { this.listeners.get(type)?.delete(fn); }
  dispatchEvent(event) {
    event.target ??= this;
    event.stopPropagation ??= () => { event.stopped = true; };
    event.preventDefault ??= () => { event.defaultPrevented = true; };
    for (let n = this; n && !event.stopped; n = n.parentNode) {
      for (const fn of n.listeners?.get(event.type) ?? []) fn(event);
    }
    return true;
  }
  // Like a browser, a click on a disabled control does nothing.
  click() { if (!this.disabled) this.dispatchEvent({ type: 'click' }); }
  focus() { globalThis.document.activeElement = this; }
  contains(other) {
    for (let n = other; n; n = n.parentNode) if (n === this) return true;
    return false;
  }
  getContext() { this._ctx ??= noopContext(); return this._ctx; }
  scrollIntoView() {}
  closest(sel) {
    for (let n = this; n instanceof Element; n = n.parentNode) if (matches(n, sel)) return n;
    return null;
  }
  querySelectorAll(sel) {
    const out = [];
    const walk = (el) => {
      for (const c of el.children) {
        if (sel.split(',').some((s) => matchesChain(c, s.trim().split(/\s+/)))) out.push(c);
        walk(c);
      }
    };
    walk(this);
    return out;
  }
  querySelector(sel) { return this.querySelectorAll(sel)[0] ?? null; }
}

function matches(el, simple) {
  const parts = simple.match(/^[a-z0-9]+|\.[\w-]+|#[\w-]+|\[[^\]]+\]/gi) ?? [];
  return parts.every((p) => {
    if (p[0] === '.') return el.classList.contains(p.slice(1));
    if (p[0] === '#') return el.id === p.slice(1);
    if (p[0] === '[') {
      const [, k, v] = p.match(/^\[([\w-]+)(?:=["']?([^"'\]]*)["']?)?\]$/);
      return v === undefined ? el.hasAttribute(k) : el.getAttribute(k) === v;
    }
    return el.tagName === p.toUpperCase();
  });
}

function matchesChain(el, chain) {
  if (!matches(el, chain[chain.length - 1])) return false;
  if (chain.length === 1) return true;
  for (let n = el.parentNode; n instanceof Element; n = n.parentNode) {
    if (matchesChain(n, chain.slice(0, -1))) return true;
  }
  return false;
}

// Puts a fresh document and the browser globals the UI touches on globalThis.
export function installDom({ reducedMotion = false, narrow = false } = {}) {
  const body = new Element('body');
  const doc = {
    body,
    activeElement: null,
    hidden: false,
    createElement: (tag) => new Element(tag),
    createTextNode: (text) => new Text(text),
    addEventListener() {},
    removeEventListener() {},
    querySelector: (sel) => body.querySelector(sel),
    querySelectorAll: (sel) => body.querySelectorAll(sel),
  };
  const matchMedia = (q) => ({
    matches: (q.includes('reduce') && reducedMotion) || (q.includes('max-width') && narrow),
  });
  Object.assign(globalThis, {
    document: doc,
    matchMedia,
    window: { matchMedia, addEventListener() {}, removeEventListener() {} },
    requestAnimationFrame: () => 0,
    cancelAnimationFrame() {},
    fetch: async () => ({ ok: false, status: 404, statusText: 'Not Found' }),
  });
  const root = new Element('main');
  body.append(root);
  return { document: doc, root };
}
