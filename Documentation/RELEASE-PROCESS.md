<div align="center">

# Release process / Processo di rilascio

**ARIA OS · PROJECT GENESIS / UNDERGROUND**

[English](#english) · [Italiano](#italiano) · [Documentation](README.md)

</div>

---

## English

### Current workflow
The [build workflow](../.github/workflows/build-iso.yml) compiles `ARIA-OS-Genesis-amd64.iso` using Debian Trixie and live-build, generates `SHA256SUMS`, uploads a seven-day artifact, then boots UEFI in QEMU, tests the Live desktop, Calamares, installed login screen and offline accounts. Only successful `main` builds may publish a Beta prerelease. The release tag follows `v0.2.0-beta.<run number>` and must refer to the tested commit.

Build #39 passed compilation and VM validation but failed release publication when GitHub returned a temporary draft ID. The [PR #6](https://github.com/mancini-ma-tech/ARIA-OS/pull/6) introduced numeric release IDs. [Build #43](https://github.com/mancini-ma-tech/ARIA-OS/actions/runs/51754963329) passed publication. Do not equate a green development build with a successful public release.

### Release checklist
- Record source commit, run, artifact and checksum; never publish an untested replacement ISO.
- Verify exact tag target; create a draft, attach ISO/checksum, confirm size/digest and publish only after validation.
- Verify public download links and cross-check the checksum after publication; note known issues and hardware scope.
- Do not overwrite or move verified tags or delete previous releases as a routine fix. If publication fails, preserve the tested artifact and fix the release path independently.
- ISO assets must fit GitHub's per-asset size limit (the current script rejects 2 GiB and above). Plan an alternative distribution if exceeded.

Users: use [Releases](https://github.com/mancini-ma-tech/ARIA-OS/releases) when the ISO and SHA256SUMS are both present; otherwise see the successful build and boot jobs in [Actions](https://github.com/mancini-ma-tech/ARIA-OS/actions). See [Testing](TESTING.md).

---

## Italiano

### Workflow attuale
Il [workflow di build](../.github/workflows/build-iso.yml) compila `ARIA-OS-Genesis-amd64.iso` con Debian Trixie e live-build, genera `SHA256SUMS`, carica un artefatto per sette giorni, avvia UEFI in QEMU, prova desktop Live, Calamares, schermata di login installata e account offline. Solo le build riuscite su `main` possono pubblicare una prerelease Beta. Il tag segue `v0.2.0-beta.<numero run>` e deve puntare al commit provato.

La build #39 ha superato compilazione e VM ma la pubblicazione è fallita per l'identificatore temporaneo della bozza GitHub. La [PR #6](https://github.com/mancini-ma-tech/ARIA-OS/pull/6) ha introdotto l’ID numerico REST. La [build #43](https://github.com/mancini-ma-tech/ARIA-OS/actions/runs/51754963329) ha completato la pubblicazione. Una build di sviluppo verde non equivale a una release pubblica riuscita.

### Checklist rilascio
- Registra commit, run, artefatto e checksum; non pubblicare una nuova ISO non provata.
- Verifica destinazione del tag, crea la bozza, allega ISO/checksum, controlla dimensione e digest, pubblica soltanto dopo la validazione.
- Controlla download pubblici e checksum dopo la pubblicazione; annota problemi noti e ambito hardware.
- Non sovrascrivere o spostare tag verificati né rimuovere release precedenti come normale correzione. Se fallisce la pubblicazione, conserva l'artefatto provato e correggi separatamente il processo.
- La ISO deve rispettare il limite del singolo allegato GitHub (lo script attuale rifiuta 2 GiB e oltre). Se superato pianifica una distribuzione alternativa.

Per gli utenti: usa [Releases](https://github.com/mancini-ma-tech/ARIA-OS/releases) quando sono presenti ISO e SHA256SUMS; altrimenti consulta i job build e boot riusciti in [Actions](https://github.com/mancini-ma-tech/ARIA-OS/actions). Vedi [test](TESTING.md).

---

[Documentation](README.md) · [Project](../README.md)
