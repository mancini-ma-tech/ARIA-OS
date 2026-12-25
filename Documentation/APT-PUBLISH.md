# Genesis Updates · Pubblicazione APT

La procedura è manuale e riservata a main. Il deploy sostituisce **tutto** il sito GitHub Pages del progetto. Usarlo solo se dedicato ad APT. Se ospita già documentazione, mantenere il workflow fermo e scegliere un sito separato.

1. Verificare che i test ARIA packages siano verdi sul commit da pubblicare. Incrementare la versione per ogni modifica al pacchetto. Il sito contiene solo la versione corrente.
2. Configurare Pages con origine GitHub Actions. Limitare gli ambienti apt-signing e github-pages a main e richiedere revisione dove disponibile.
3. In apt-signing impostare la variabile ARIA_APT_FINGERPRINT con l’impronta primaria OpenPGP v4 di 40 caratteri maiuscoli senza spazi. Inserire direttamente nel secret ARIA_APT_PRIVATE_KEY la chiave ASCII dedicata alla firma automatica, utilizzabile senza prompt. Conservare la chiave primaria offline ed esportare solo la sottochiave segreta di firma. Mai incollare segreti in chat, nei log o nel codice.
4. Avviare Publish ARIA APT su main con REPLACE-PAGES. Verificare sul sito HTTPS il percorso /apt/ con InRelease, Packages.gz e aria-archive-keyring.gpg.
5. Confrontare l’impronta pubblica con un canale indipendente prima di configurare Signed-By su una VM. Usare il percorso piatto ./ e verificare apt-cache policy aria-core e la simulazione di aggiornamento. Conservare le sorgenti Debian.
