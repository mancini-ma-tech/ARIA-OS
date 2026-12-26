import {build} from 'esbuild';
import {mkdir,rm,writeFile,copyFile} from 'node:fs/promises';
await rm('dist',{recursive:true,force:true});await mkdir('dist/assets',{recursive:true});
await build({entryPoints:['src/main.tsx'],bundle:true,minify:true,format:'esm',target:['es2022'],jsx:'automatic',outfile:'dist/assets/app.js',define:{'process.env.NODE_ENV':'"production"'},legalComments:'eof'});
await copyFile('src/favicon.svg','dist/favicon.svg');
await writeFile('dist/.nojekyll','');
await writeFile('dist/index.html',`<!doctype html><html lang="it"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><meta name="theme-color" content="#111116"><meta name="description" content="Genesis Control: sviluppo, roadmap, build, release, documentazione e test di ARIA OS."><title>Genesis Control · ARIA OS</title><link rel="icon" href="./favicon.svg"><link rel="stylesheet" href="./assets/app.css"></head><body><div id="root"></div><noscript>Attiva JavaScript per utilizzare Genesis Control.</noscript><script type="module" src="./assets/app.js"></script></body></html>`);
console.log('Build Pages pronta in dist/.');
