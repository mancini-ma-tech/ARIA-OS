<div align="center">

# Installation / Installazione

**ARIA OS · PROJECT GENESIS / UNDERGROUND**

[English](#english) · [Italiano](#italiano) · [Documentation](README.md)

</div>

---

## English

> **Experimental Beta.** Start in a disposable virtual machine. Do not install on a disk with valuable data without a verified external backup. The tested VM reached the installed login screen, not proof of every installed-session feature.

### 1. Prepare
- Use an x86-64 PC with UEFI, or a QEMU/OVMF VM. The CI test uses 2 vCPUs, 4 GiB RAM and an empty 32 GiB virtual disk; these are test parameters, not certified minimums.
- Obtain an ISO and its matching `SHA256SUMS` from [Releases](https://github.com/mancini-ma-tech/ARIA-OS/releases) if available; alternatively use the successful build/boot artifact from [Actions](https://github.com/mancini-ma-tech/ARIA-OS/actions). See [release process](RELEASE-PROCESS.md).
- In the same directory run `sha256sum -c SHA256SUMS`. Stop if it fails. For physical USB, follow [Live](LIVE.md).

### 2. Install in a disposable VM
1. Attach the ISO read-only; use only the empty virtual disk. Disconnect real disks.
2. Select **Live system (amd64)**, then open **Installa ARIA OS** (Calamares).
3. Set language, location and keyboard. Review the selected target, partition plan and account. Use a unique strong password.
4. Review the summary and confirm only after checking the disk. Wait for completion, shut down, detach the ISO and restart.
5. Confirm the login screen, then sign in and check networking, sound and the desktop manually. Use [Hardware](HARDWARE.md) to record results.

### 3. After installation
Review updates in [ARIA Update](ARIA-UPDATE.md); keep Debian security updates enabled. Save an external backup and test recovery before modifying the system. If the installer fails, stop and consult [Troubleshooting](TROUBLESHOOTING.md).

---

## Italiano

> **Beta sperimentale.** Inizia da una macchina virtuale sacrificabile. Non installare su dischi con dati importanti senza un backup esterno verificato. Il test VM ha raggiunto la schermata di login installata, non prova ogni funzione della sessione.

### 1. Preparazione
- Usa un PC x86-64 con UEFI oppure una VM QEMU/OVMF. Il collaudo CI usa 2 vCPU, 4 GiB di RAM e disco virtuale vuoto da 32 GiB: sono parametri di prova, non requisiti minimi certificati.
- Scarica ISO e relativo `SHA256SUMS` dalle [Release](https://github.com/mancini-ma-tech/ARIA-OS/releases), se disponibili, oppure dall'artefatto con build e boot riusciti in [Actions](https://github.com/mancini-ma-tech/ARIA-OS/actions). Vedi [pubblicazione](RELEASE-PROCESS.md).
- Dalla stessa cartella esegui `sha256sum -c SHA256SUMS`. Se fallisce fermati. Per la USB fisica segui [Live](LIVE.md).

### 2. Installazione in VM sacrificabile
1. Collega l'ISO in sola lettura e usa soltanto il disco virtuale vuoto. Scollega i dischi reali.
2. Seleziona **Live system (amd64)** e apri **Installa ARIA OS** (Calamares).
3. Imposta lingua, fuso orario e tastiera. Controlla disco, partizioni e account. Usa una password robusta e unica.
4. Leggi il riepilogo, conferma solo dopo aver verificato il disco, attendi il completamento, spegni, rimuovi l'ISO e riavvia.
5. Verifica la schermata di accesso, poi accedi e prova manualmente rete, audio e desktop. Registra gli esiti in [Hardware](HARDWARE.md).

### 3. Dopo l'installazione
Controlla gli aggiornamenti in [ARIA Update](ARIA-UPDATE.md) e mantieni attive le correzioni di sicurezza Debian. Fai un backup esterno e prova il ripristino prima di modificare il sistema. Se l'installer fallisce, fermati e consulta [Risoluzione problemi](TROUBLESHOOTING.md).

---

[Documentation](README.md) · [Project](../README.md)
