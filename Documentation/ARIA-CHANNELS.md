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
