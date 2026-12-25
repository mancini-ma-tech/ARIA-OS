# Provare Genesis 0.1.0 Alpha

[← ARIA OS](../README.md) · [English](../README.en.md)

## 1. Scegli la build corretta

Le immagini e i risultati del README si riferiscono al commit [dde50de](https://github.com/mancini-ma-tech/ARIA-OS/tree/dde50de4b1f8e9f5d4943eb9924b1ebdaa28e695) del ramo `genesis/alpha`. Il contenuto di `main` può essere diverso.

Accedi a GitHub e apri la [build del 24 dicembre 2026](https://github.com/mancini-ma-tech/ARIA-OS/actions/runs/51572989819). Nella sezione **Artifacts** scegli **ARIA-OS-Genesis-amd64**. Il pacchetto *Genesis-Live-UEFI-diagnostics* contiene invece le schermate e i log.

Il download della build è temporaneo, con scadenza prevista il 31 dicembre 2026. Se non è più disponibile, controlla le [release](https://github.com/mancini-ma-tech/ARIA-OS/releases) e i risultati della build che scegli.

## 2. Verifica il file

Estrai lo ZIP. Apri un terminale nella cartella che contiene la ISO e `SHA256SUMS`, poi esegui

```bash
sha256sum -c SHA256SUMS
```

Procedi solo se il risultato per `ARIA-OS-Genesis-amd64.iso` è **OK**. In caso di errore, scarica di nuovo il pacchetto.

## 3. Avvia la Live

La configurazione provata in QEMU usa UEFI x86-64, 2 CPU virtuali, 4 GiB di RAM e un disco virtuale vuoto da 32 GiB. Sono i parametri del test, non requisiti minimi.

Collega la ISO in sola lettura e scegli **Live system (amd64)**. In Konsole puoi eseguire

| Comando | Cosa mostra |
| --- | --- |
| `aria-info` | Versione di Genesis, kernel, sessione e memoria |
| `aria-check` | Lingua, tastiera, rete, audio, Bluetooth e stato dei pacchetti |

## 4. Distingui le due prove

**Su USB fisica** · Salva prima i dati. Scrivi la ISO su una chiavetta dedicata usando lo scrittore di immagini. Controlla modello e capacità prima di confermare perché la scrittura cancella la chiavetta. Avvia solo la Live. Evita l’installazione sul PC principale.

**In una VM isolata** · Per ripetere la prova di Calamares collega solo un disco virtuale sacrificabile. Dopo il completamento rimuovi il supporto virtuale e riavvia. Verifica il nuovo account e l’assenza dell’utente Live `aria`. Il [test automatico](https://github.com/mancini-ma-tech/ARIA-OS/actions/runs/51572989819/job/159401618337) ha verificato la schermata di login e gli account sul disco. L’accesso interattivo al desktop installato resta da provare.

## 5. Documenta il risultato

Annota modello, firmware, modalità di avvio e funzionamento di Wi-Fi, Bluetooth, audio, touchpad e sospensione. [Segnala eventuali problemi](https://github.com/mancini-ma-tech/ARIA-OS/issues/new/choose) rimuovendo dati personali, credenziali e identificativi dai log.

> Nota storica: disponibilità degli artefatti e delle release può cambiare. Per istruzioni bilingui aggiornate consulta [Installazione](INSTALLATION.md), [Live](LIVE.md) e [processo di rilascio](RELEASE-PROCESS.md).
