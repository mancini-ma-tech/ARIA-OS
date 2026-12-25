<div align="center">

# Troubleshooting / Risoluzione problemi

**ARIA OS · PROJECT GENESIS / UNDERGROUND**

[English](#english) · [Italiano](#italiano) · [Documentation](README.md)

</div>

---

## English

| Symptom | First safe check |
|---|---|
| Checksum mismatch | Download ISO and sums again from the same verified run; do not boot |
| USB does not boot | Confirm UEFI, removable-device selection and test ISO in VM |
| Black screen | Record GPU, firmware, visible messages; use verified Live; test in VM first |
| No audio | Inspect `/proc/asound/cards` and `aria-hardware`; ALSA UCM resolved one reported model |
| APT failure | Check connection, free storage and exact error; do not disable signature checks |
| Low memory | `free -h`, `swapon --show`; close unnecessary apps; zram is not unlimited |
| Installer error | Stop; preserve logs from disposable test; do not retry formatting real disks |
| Release job failed | Check build/boot separately and release log; retain checksum-verified artifact |

### Gather evidence
```bash
aria-info
aria-hardware
systemctl --failed
free -h
swapon --show
```

Record the version/commit, ISO checksum, boot mode, machine model, exact error, reproduction and expected behavior. Redact passwords, keys, serial numbers, usernames and network identifiers before posting to [Issues](https://github.com/mancini-ma-tech/ARIA-OS/issues). For vulnerabilities use private reporting; see [Security](SECURITY.md). Do not run random commands as root; [Recovery](RECOVERY.md) comes before destructive repairs.

---

## Italiano

| Sintomo | Primo controllo sicuro |
|---|---|
| Checksum diverso | Riscarica ISO e checksum dallo stesso run verificato; non avviare |
| USB non avviabile | Verifica UEFI, selezione del supporto e prova ISO in VM |
| Schermo nero | Annota GPU, firmware e messaggi; usa Live verificata e prova prima in VM |
| Audio assente | Controlla `/proc/asound/cards` e `aria-hardware`; ALSA UCM ha risolto su un modello dichiarato |
| Errore APT | Controlla rete, spazio e messaggio; non disabilitare le firme |
| Memoria ridotta | `free -h`, `swapon --show`; chiudi app inutili; zram non è illimitata |
| Errore installer | Fermati e salva log della prova sacrificabile; non ripetere formattazioni su dischi reali |
| Pubblicazione fallita | Controlla separatamente build/boot e log release; conserva artefatto verificato |

### Raccogliere evidenze
```bash
aria-info
aria-hardware
systemctl --failed
free -h
swapon --show
```

Annota versione/commit, checksum ISO, modalità di avvio, modello, errore esatto, riproduzione e comportamento atteso. Oscura password, chiavi, seriali, nomi utente e identificativi di rete prima di aprire una [issue](https://github.com/mancini-ma-tech/ARIA-OS/issues). Per vulnerabilità usa segnalazione privata; vedi [Sicurezza](SECURITY.it.md). Non eseguire comandi casuali da root; prima di riparazioni distruttive leggi [Ripristino](RECOVERY.md).

---

[Documentation](README.md) · [Project](../README.md)
