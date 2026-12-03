// Reduces a compiled ink story to its structure: everything except the words the
// player reads. Two translations of one story must reduce to the same shape.

const PATH_KEYS = ['->', '*', 'CNT?', '^->', '->t->'];

// "act1.0.hub.c-3" and "act1.4.hub.c-3" are the same place once text lines are dropped.
function stablePath(path) {
  return String(path).split('.').map((part) => (/^\d+$/.test(part) ? '#' : part)).join('.');
}

// Index just past the "/ev" that closes the "ev" at `start`.
function endOfRegion(list, start) {
  let depth = 0;
  for (let i = start; i < list.length; i++) {
    if (list[i] === 'ev') depth += 1;
    else if (list[i] === '/ev' && --depth === 0) return i + 1;
  }
  return list.length;
}

// Index of the "/str" that closes the "str" at `start`.
function endOfString(list, start) {
  let depth = 0;
  for (let i = start; i < list.length; i++) {
    if (list[i] === 'str') depth += 1;
    else if (list[i] === '/str' && --depth === 0) return i;
  }
  return list.length - 1;
}

// Indices of the strings that are choice labels: the leading string of an "ev" region
// that sits right before a choice point. Strings in conditions stay as written.
function choiceTextIndices(list) {
  const masked = new Set();
  for (let i = 0; i < list.length; i++) {
    if (list[i] !== 'ev') continue;
    let next = endOfRegion(list, i);
    while (list[next] === 'ev') next = endOfRegion(list, next);
    const isChoice = list[next] !== null && typeof list[next] === 'object' && !Array.isArray(list[next]) && '*' in list[next];
    if (!isChoice || list[i + 1] !== 'str') continue;
    const close = endOfString(list, i + 1);
    let depth = 0;
    for (let k = i + 1; k <= close; k++) {
      if (list[k] === 'ev') depth += 1;
      else if (list[k] === '/ev') depth -= 1;
      else if (depth === 0 && typeof list[k] === 'string' && list[k].startsWith('^')) masked.add(k);
    }
  }
  return masked;
}

function shapeValue(value) {
  if (Array.isArray(value)) return shapeContainer(value);
  if (value !== null && typeof value === 'object') return shapeObject(value);
  return value;
}

function shapeObject(obj) {
  const out = {};
  for (const [key, value] of Object.entries(obj)) {
    out[key] = PATH_KEYS.includes(key) && typeof value === 'string' ? stablePath(value) : shapeValue(value);
  }
  return out;
}

function shapeContainer(list) {
  const masked = choiceTextIndices(list);
  const out = [];
  let evDepth = 0;
  let inTag = false;
  list.forEach((item, i) => {
    if (item === 'ev') evDepth += 1;
    if (item === '/ev') evDepth -= 1;
    if (item === '#') inTag = true;
    if (item === '/#') inTag = false;
    if (typeof item === 'string' && item.startsWith('^')) {
      if (masked.has(i)) out.push('^text');
      else if (inTag || evDepth > 0) out.push(item);
      return;
    }
    if (item === '\n') return;
    out.push(shapeValue(item));
  });
  return out;
}

export function shapeOf(json) {
  return shapeValue(typeof json === 'string' ? JSON.parse(json.replace(/^﻿/, '')) : json);
}

// Dotted paths of every named container (knots, stitches, labels, choices, gathers).
export function namedContainers(shape) {
  const found = [];
  const visit = (node, path) => {
    if (Array.isArray(node)) {
      const named = node[node.length - 1];
      node.slice(0, -1).forEach((child) => visit(child, path));
      if (named && typeof named === 'object') {
        for (const [key, value] of Object.entries(named)) {
          if (key.startsWith('#')) continue;
          const here = [...path, key];
          found.push(here.join('.'));
          visit(value, here);
        }
      }
    } else if (node && typeof node === 'object') {
      for (const value of Object.values(node)) visit(value, path);
    }
  };
  visit(shape.root, []);
  return found.sort();
}

// Tag text in reading order for each named container, "" for the unnamed top level.
export function tagsByContainer(shape) {
  const result = {};
  const visit = (node, path) => {
    if (!Array.isArray(node)) {
      if (node && typeof node === 'object') for (const value of Object.values(node)) visit(value, path);
      return;
    }
    const key = path.join('.');
    let inTag = false;
    for (const item of node) {
      if (item === '#') inTag = true;
      else if (item === '/#') inTag = false;
      else if (inTag && typeof item === 'string') (result[key] ??= []).push(item);
    }
    const named = node[node.length - 1];
    node.slice(0, -1).forEach((child) => visit(child, path));
    if (named && typeof named === 'object') {
      for (const [name, value] of Object.entries(named)) if (!name.startsWith('#')) visit(value, [...path, name]);
    }
  };
  visit(shape.root, []);
  return result;
}

// Every EXTERNAL call and declaration site, in order.
export function externals(shape) {
  const found = [];
  const visit = (node) => {
    if (Array.isArray(node)) node.forEach(visit);
    else if (node && typeof node === 'object') {
      if ('x()' in node) found.push(`${node['x()']}/${node.exArgs}`);
      Object.values(node).forEach(visit);
    }
  };
  visit(shape.root);
  return found;
}

// The first place two shapes differ, as a readable line, or null when they match.
export function firstDifference(a, b, path = 'root') {
  if (Object.is(a, b)) return null;
  const arrays = Array.isArray(a) && Array.isArray(b);
  const objects = !arrays && a && b && typeof a === 'object' && typeof b === 'object' && !Array.isArray(a) && !Array.isArray(b);
  if (arrays) {
    for (let i = 0; i < Math.max(a.length, b.length); i++) {
      const d = firstDifference(a[i], b[i], `${path}[${i}]`);
      if (d) return d;
    }
    return null;
  }
  if (objects) {
    for (const key of new Set([...Object.keys(a), ...Object.keys(b)])) {
      if (!(key in a)) return `${path}.${key} is only in the translation`;
      if (!(key in b)) return `${path}.${key} is missing from the translation`;
      const d = firstDifference(a[key], b[key], `${path}.${key}`);
      if (d) return d;
    }
    return null;
  }
  return `${path}: English has ${JSON.stringify(a)}, Turkish has ${JSON.stringify(b)}`;
}
