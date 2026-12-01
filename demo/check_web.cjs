const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const vm = require('node:vm');
const {JSDOM} = require('../node/node_modules/jsdom');

const file = path.join(__dirname, 'index.html');
const dom = new JSDOM(fs.readFileSync(file, 'utf8'), {runScripts: 'outside-only'});
const {window} = dom;
assert.equal(window.document.title, 'Prueba local de Codex');
const script = window.document.querySelector('script').textContent;
new vm.Script(script).runInContext(dom.getInternalVMContext());
window.document.querySelector('button').click();
assert.equal(window.document.querySelector('output').textContent, 'Interacción verificada');
window.close();
console.log('Título e interacción verificados mediante el DOM simulado');
