# ARIA OS — Genesis Control

Dashboard in italiano per lo sviluppo di [ARIA OS — Project Genesis](https://github.com/mancini-ma-tech/ARIA-OS), in stile Underground.

## GitHub Pages

Il branch `gh-pages` contiene la dashboard e i suoi sorgenti, indipendenti dai branch del sistema operativo. La pubblicazione usa **Deploy from a branch → gh-pages → / (root)** nelle impostazioni Pages.

L'applicazione è interamente statica. I dati pubblici di GitHub vengono letti direttamente dal browser tramite le API ufficiali: repository, branch, build, pull request, merge, release, documentazione e issue. Ogni fonte riporta l'ora di lettura e un eventuale errore. Gli elenchi hanno una dimensione limitata, segnalata nell'interfaccia. Nessun token è incluso o richiesto. Revisioni e merge si completano su GitHub.

Attività e checklist vengono salvate in IndexedDB **nel browser di ogni visitatore**, senza condivisione automatica tra dispositivi. Esporta il **Backup JSON** per conservarle o importarle altrove. Cancellare i dati del sito rimuove il workspace locale. Le attività iniziali sono suggerimenti contestuali, tutti da verificare. Nessun dato del Site privato viene importato automaticamente.

Il sito è pubblico. Le note locali non vengono pubblicate nella repository né trasmesse da Genesis Control. Le richieste ai servizi GitHub e Google Fonts seguono le loro politiche. Le API GitHub pubbliche applicano limiti di frequenza: usa l'aggiornamento manuale quando serve.

## Funzioni

- Panoramica del progetto, roadmap a colonne e priorità.
- Build e Actions filtrabili per stato e branch, collegamenti a log e artifact.
- Pull request aperte, chiuse e unite; branch sorgente e destinazione.
- Release con note e asset, indice dei file Markdown e PDF su main.
- Issue aperte, con conversione in correzione locale da pianificare.
- Checklist di test e correzioni, note, scadenze e registrazione degli esiti.
- Ricerca, riepilogo testuale, backup JSON e importazione con conferma.
- Salvataggi transazionali e controllo dei conflitti tra schede.

## Sviluppo

Node.js 22 o successivo:

```sh
npm install
npm run build
npm test
```

La build riproducibile con versioni dirette fissate produce `dist/`. Per aggiornare questo branch, copia `dist/index.html`, `dist/favicon.svg`, `dist/.nojekyll` e `dist/assets/` nella radice mantenendo i sorgenti. Poi crea un commit su `gh-pages`. Non è necessario modificare `main` o `genesis/beta`.

React, Lucide e gli altri componenti distribuiti mantengono le rispettive licenze nei commenti del bundle.
