# Genesis Updates · Pubblicazione APT

La pubblicazione manuale da main sostituisce il sito Pages con Genesis Control alla radice e il repository firmato in `apt/`. Prima del deploy verificare che `gh-pages` contenga la dashboard compilata e che non ci siano altri contenuti da preservare. Sono inclusi solo index.html, favicon.svg, assets/app.css e assets/app.js. Dopo modifiche alla dashboard ripubblicare il sito completo. Non alternare due workflow Pages indipendenti.

1. Verificare che i test ARIA packages siano verdi sul commit da pubblicare. Incrementare la versione per ogni modifica al pacchetto. Il sito contiene solo la versione corrente.
2. Configurare Pages con origine GitHub Actions. Limitare gli ambienti apt-signing e github-pages a main e richiedere revisione dove disponibile.
3. In apt-signing impostare la variabile ARIA_APT_FINGERPRINT con l’impronta primaria OpenPGP v4 di 40 caratteri maiuscoli senza spazi. Inserire direttamente nel secret ARIA_APT_PRIVATE_KEY la chiave ASCII dedicata alla firma automatica, esportata con --export-secret-subkeys. Salvare la passphrase della sola sottochiave in ARIA_APT_PASSPHRASE come secret di ambiente. Usare una passphrase distinta da quella della chiave primaria. Conservare la chiave primaria offline ed esportare solo la sottochiave segreta di firma. Mai incollare segreti in chat, nei log o nel codice.
4. Avviare Publish ARIA APT su main con PUBLISH-APT. Verificare sul sito HTTPS il percorso /apt/ con InRelease, Packages.gz e aria-archive-keyring.gpg.
5. Confrontare l’impronta pubblica con un canale indipendente prima di configurare Signed-By su una VM. Usare il percorso piatto ./ e verificare apt-cache policy aria-core e la simulazione di aggiornamento. Conservare le sorgenti Debian.
