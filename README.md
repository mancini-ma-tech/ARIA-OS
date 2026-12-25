<div align="center">

<img width="100%" alt="ARIA OS — Project Genesis" src="https://capsule-render.vercel.app/api?type=waving&color=0:100b19,50:42246b,100:8b5cf6&height=220&section=header&text=ARIA%20OS&fontSize=76&fontColor=ffffff&animation=fadeIn&desc=PROJECT%20GENESIS%20%2F%20UNDERGROUND&descSize=17&descAlignY=76"/>

### UN SISTEMA OPERATIVO. UNA NUOVA IDENTITÀ.

[![Download](https://img.shields.io/badge/DOWNLOAD-RELEASES-8B5CF6?style=for-the-badge&logo=github&logoColor=white)](https://github.com/mancini-ma-tech/ARIA-OS/releases)
[![Builds](https://img.shields.io/badge/GENESIS-BUILDS-302040?style=for-the-badge&logo=githubactions&logoColor=white)](https://github.com/mancini-ma-tech/ARIA-OS/actions)
[![Issues](https://img.shields.io/badge/FEEDBACK-ISSUES-302040?style=for-the-badge)](https://github.com/mancini-ma-tech/ARIA-OS/issues)

![Debian](https://img.shields.io/badge/Debian-13_Trixie-8B5CF6?style=flat-square&logo=debian&logoColor=white)
![Plasma](https://img.shields.io/badge/Desktop-KDE_Plasma-8B5CF6?style=flat-square&logo=kde&logoColor=white)
![Wayland](https://img.shields.io/badge/Session-Wayland-302040?style=flat-square)
![AMD64](https://img.shields.io/badge/Architecture-AMD64-302040?style=flat-square)
![Status](https://img.shields.io/badge/Development-Experimental-8B5CF6?style=flat-square)

[Visione](#01--identity) · [Ecosistema](#02--ecosystem) · [Collaudo](#03--validation) · [Roadmap](#05--roadmap) · [Installazione](#06--get-started) · [English](README.en.md) · [Documentazione](Documentation/README.it.md)

<br>

<img src="Documentation/underground.png" width="100%" alt="ARIA OS Underground desktop"/>

*Dark by design. Built on Linux.*

</div>

---

## 01 / Identity

**ARIA OS — Project Genesis** è una distribuzione GNU/Linux basata su Debian 13 Trixie, ideata e sviluppata da [Massimiliano Mancini](https://github.com/mancini-ma-tech).

Underground è la sua identità: nero profondo, accenti ultravioletti, desktop KDE Plasma e strumenti integrati. Genesis è il percorso verso un ecosistema software indipendente, aggiornabile e riconoscibile.

## 02 / Ecosystem

<table>
<tr>
<td width="50%" valign="top">

### ◈ GENESIS DESKTOP
KDE Plasma · Wayland · tema Underground · pannello flottante.

### ◈ ARIA CENTER
Accesso centralizzato agli strumenti di sistema, introdotto nella Beta.

### ◈ ARIA STORE
Catalogo delle applicazioni basato su APT, nella Beta.

</td>
<td width="50%" valign="top">

### ◈ ARIA CORE
Primo pacchetto nativo, con aggiornamento locale firmato collaudato.

### ◈ ARIA UPDATE
Gestione pacchetti nella Beta; distribuzione proprietaria in sviluppo.

### ◈ ARIA HARDWARE
Diagnostica hardware introdotta nella Beta.

</td>
</tr>
</table>

**Base tecnologica:** Debian · Linux · Calamares · NetworkManager · PipeWire · Chromium (Beta) · Zram (Beta).

## 03 / Validation

<div align="center">

| CALAMARES | INSTALLATION | LOGIN |
| :---: | :---: | :---: |
| ![Installer](Documentation/installer.png) | ![Complete](Documentation/complete.png) | ![Login](Documentation/login.png) |

[Alpha — test QEMU](https://github.com/mancini-ma-tech/ARIA-OS/actions/runs/51572989819) · [Beta — test QEMU](https://github.com/mancini-ma-tech/ARIA-OS/actions/runs/51604846801)

</div>

La Beta ha superato i test di compilazione ISO, avvio UEFI, desktop Live, installazione Calamares, riavvio fino alla schermata di login dal disco virtuale e verifica offline dell'account installato. L’accesso interattivo alla sessione installata è una prova separata.

### Hardware Lab / 24.12.2026

Primo collaudo fisico dichiarato dal progetto: HP Chromebook Blooglet rev4, Intel Gemini Lake, 4 GB RAM, eMMC.

<div align="center">

| **5,994 s** | **0** | **0.2.1** |
| :---: | :---: | :---: |
| Kernel + userspace | Unità systemd fallite | ARIA Core aggiornato |

</div>

| Verifica | Esito |
| --- | --- |
| Installazione fisica Beta | Completata |
| Audio interno | Funzionante dopo aggiunta dei profili ALSA UCM |
| Zram LZ4 | Attiva |
| Timeshift | Primo snapshot creato |
| APT firmato locale | Aggiornamento Core 0.2.0 → 0.2.1 riuscito |

Le misure riguardano un singolo dispositivo. Il tempo di avvio esclude firmware, bootloader e completamento della sessione desktop. Il ripristino dello snapshot e la compatibilità generale non sono ancora convalidati.

## 04 / Native updates

```mermaid
flowchart LR
    A[Source code] --> B[GitHub Actions]
    B --> C[DEB packages]
    C --> D[Signed APT repository]
    D --> E[ARIA Update]
    E --> F[ARIA OS]
    classDef underground fill:#302040,stroke:#8b5cf6,color:#ffffff;
    class A,B,C,D,E,F underground;
```

*Architettura obiettivo del sistema di distribuzione.*

- [x] Prototipo ARIA Core e repository APT locale firmato
- [x] Aggiornamento locale senza reinstallazione
- [x] Sorgenti e workflow di compilazione nel ramo di sviluppo
- [ ] Collaudo CI e pubblicazione del repository firmato
- [ ] Integrazione con ARIA Update e aggiornamenti di sistema

[Segui Genesis Updates →](https://github.com/mancini-ma-tech/ARIA-OS/tree/genesis/updates)

## 05 / Roadmap

| Versione | Progetto | Stato |
| :--- | :--- | :--- |
| **0.1.0** | Genesis Alpha | 🟢 Convalidata in VM |
| **0.2.0** | Genesis Beta | 🟢 Convalidata in VM e primo test fisico |
| **0.3.0** | Genesis Updates | 🟣 In sviluppo |
| **0.4.0** | Ecosystem | ⚪ Pianificata |
| **0.9.0** | Release Candidate | ⚪ Pianificata |
| **1.0.0** | Genesis Stable | ⚪ Obiettivo futuro |

**Visione futura:** Glass · Intelligence · Terminal · Connect · Bridge.

## 06 / Documentation & Get started

[**Centro documentazione bilingue**](Documentation/README.it.md) — [Installazione](Documentation/INSTALLATION.md) · [Live](Documentation/LIVE.md) · [Hardware](Documentation/HARDWARE.md) · [ARIA Update](Documentation/ARIA-UPDATE.md) · [Rilasci](Documentation/RELEASE-PROCESS.md) · [Risoluzione problemi](Documentation/TROUBLESHOOTING.md).

La pubblicazione delle ISO è ancora in collaudo; il feed APT remoto non è ancora operativo.

1. Scarica ISO e checksum dalle [Release ufficiali](https://github.com/mancini-ma-tech/ARIA-OS/releases), se disponibili, oppure dall’artefatto di un run con build e boot riusciti in [Actions](https://github.com/mancini-ma-tech/ARIA-OS/actions).
2. Verifica il checksum SHA256.
3. Prepara una chiavetta USB avviabile.
4. Prova la modalità Live prima di installare.

> [!WARNING]
> ARIA OS è sperimentale. Esegui un backup esterno prima dell'installazione. Le funzionalità Beta e Updates possono trovarsi in branch separati e non essere ancora presenti nelle ISO pubblicate o nel ramo main.

[Guida Alpha](Documentation/Genesis-Alpha.md) · [Codice Beta](https://github.com/mancini-ma-tech/ARIA-OS/tree/genesis/beta) · [Segnala un problema](https://github.com/mancini-ma-tech/ARIA-OS/issues/new/choose)

---

<div align="center">

### WELCOME TO THE UNDERGROUND.

**Designed & developed by [Massimiliano Mancini](https://github.com/mancini-ma-tech)**

© 2026 · [Licenza](LICENSE) dei materiali originali ARIA OS. I componenti di terze parti mantengono le rispettive licenze.

<img width="100%" alt="" src="https://capsule-render.vercel.app/api?type=waving&color=0:100b19,100:8b5cf6&height=100&section=footer"/>

</div>
