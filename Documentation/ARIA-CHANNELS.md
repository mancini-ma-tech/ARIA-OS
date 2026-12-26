# ARIA Channels · Genesis Evolution

## Italiano

Generazione locale sperimentale. Crea una directory di staging vuota e passa il canale come quarto argomento. Esegui lo script una volta per ogni pacchetto approvato. La scelta del canale è manuale e non verifica la maturità della versione.

## English

Experimental local builds. Create an empty staging directory and pass the channel as argument four. Run once per approved package. Channel selection is manual and does not check release maturity.

```bash
# Requires ARIA_APT_PASSPHRASE and an existing signing key
mkdir staging
bash scripts/build-apt.sh core.deb staging "$FINGERPRINT" beta
# Test with a disposable key
bash tests/apt-channels.sh
```

| Canale / Channel | Directory | Codename |
| --- | --- | --- |
| Stable | staging/stable | aria-stable |
| Beta | staging/beta | aria-beta |
| Nightly | staging/nightly | aria-nightly |

Ogni directory deve essere nuova. Con tre argomenti resta il formato precedente. Nessuna pubblicazione o modifica alle sorgenti APT del PC.

Each channel directory must be new. Three arguments preserve the original archive format. This does not publish archives or change client APT sources.

## ARIA Center

In **Aggiornamenti → ARIA Channels**, scegli Stable, Beta o Nightly e premi **Salva preferenza**. Il profilo memorizza la scelta. Nessuna sorgente APT viene modificata e il canale non viene attivato automaticamente.

Under **Aggiornamenti → ARIA Channels**, choose Stable, Beta or Nightly and click **Salva preferenza**. Your profile remembers the choice. This does not change APT sources or automatically activate the channel.

### Beta · APT

Dopo la pubblicazione su GitHub Pages, salva Beta e scegli **Attiva Beta**. Serve il portachiavi ARIA già verificato in `/usr/share/keyrings/aria-archive-keyring.gpg`. Il comando controlla l’indice firmato e la presenza di aria-core prima di aggiungere `/etc/apt/sources.list.d/aria-channel.list`. Aggiorna quindi l’elenco. **Disattiva sorgente Beta** rimuove solo il file gestito. Nessun downgrade automatico. Stable e Nightly restano preferenze.

After Pages deployment, save Beta and choose **Attiva Beta**. A previously verified ARIA keyring at the path above is required. The helper checks the signed index and aria-core before adding the system source. Refresh package lists afterwards. **Disattiva sorgente Beta** removes only the managed source. No automatic downgrade. Stable and Nightly remain preferences.
