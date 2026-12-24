<div align="center">

# ◈ ARIA OS

### PROJECT GENESIS / UNDERGROUND EDITION

**Un sistema operativo. Una nuova identità.**

![Version](https://img.shields.io/badge/GENESIS-0.2.0_BETA-8B5CF6?style=for-the-badge)
![Debian](https://img.shields.io/badge/DEBIAN-13_TRIXIE-21182F?style=for-the-badge)
![Platform](https://img.shields.io/badge/PLATFORM-AMD64-21182F?style=for-the-badge)
![Desktop](https://img.shields.io/badge/DESKTOP-PLASMA_WAYLAND-8B5CF6?style=for-the-badge)

[**DOWNLOAD**](https://github.com/mancini-ma-tech/ARIA-OS/releases) · [DOCUMENTAZIONE](Documentation/Beta.md) · [BUILD](https://github.com/mancini-ma-tech/ARIA-OS/actions) · [ENGLISH](README.en.md)

![Desktop Underground](Documentation/underground.png)

</div>

## 01 / Identity

ARIA OS è una distribuzione GNU/Linux basata su Debian 13 Trixie, sviluppata da [Massimiliano Mancini](https://github.com/mancini-ma-tech).

Project Genesis nasce per unire un desktop riconoscibile, strumenti di sistema integrati e un ecosistema software in evoluzione. Underground è la sua identità visiva: superfici scure, accenti ultravioletti e un ambiente KDE Plasma moderno.

## 02 / The system

| Componente | Funzione |
| :--- | :--- |
| **Genesis Desktop** | KDE Plasma, Wayland, tema Underground e pannello flottante |
| **ARIA Center** | Accesso agli strumenti di sistema |
| **ARIA Store** | Catalogo applicazioni basato su APT |
| **ARIA Update** | Gestione degli aggiornamenti dei pacchetti |
| **ARIA Hardware** | Diagnostica e informazioni hardware |
| **Chromium** | Browser integrato |
| **Calamares** | Installazione grafica su disco |
| **Zram** | Memoria compressa per dispositivi con RAM limitata |

## 03 / Validation

| Calamares | Installazione | Login |
| :---: | :---: | :---: |
| ![Installer](Documentation/installer.png) | ![Complete](Documentation/complete.png) | ![Login](Documentation/login.png) |

La [build Beta convalidata](https://github.com/mancini-ma-tech/ARIA-OS/actions/runs/51604846801) ha superato i test di compilazione ISO, avvio UEFI, desktop Live, installazione Calamares, riavvio dal disco virtuale e verifica dell'account installato.

### Hardware lab — 24 dicembre 2026

Primo collaudo dichiarato dal progetto su Chromebook HP Blooglet rev4, Intel Gemini Lake, 4 GB di RAM e memoria eMMC.

| Test | Risultato |
| :--- | :--- |
| Installazione su hardware fisico | Completata |
| Audio interno | Funzionante dopo installazione dei profili ALSA UCM |
| Zram LZ4 | Attiva |
| Avvio kernel + userspace | 5,994 s |
| Unità systemd fallite | 0 |
| Snapshot Timeshift | Creato e verificato nell'elenco |
| ARIA Core 0.2.0 → 0.2.1 | Aggiornamento APT locale firmato riuscito |

Le misure sono riferite a una singola macchina e non costituiscono garanzia di prestazioni o compatibilità generale. Il tempo di avvio esclude firmware, bootloader e completamento della sessione desktop. Il ripristino dello snapshot non è ancora stato collaudato.

## 04 / Native updates

Il ramo [genesis/updates](https://github.com/mancini-ma-tech/ARIA-OS/tree/genesis/updates) prepara la prossima generazione del sistema di distribuzione software.

- [x] Prototipo locale del pacchetto ARIA Core
- [x] Repository APT locale con firma GPG
- [x] Primo aggiornamento locale senza reinstallazione
- [x] Sorgenti ARIA Core e workflow di compilazione aggiunti a GitHub
- [ ] Collaudo CI dei pacchetti
- [ ] Repository pubblico firmato
- [ ] Integrazione con ARIA Update Manager
- [ ] Distribuzione e collaudo degli aggiornamenti di sistema

Le chiavi private di firma non fanno parte del codice sorgente.

## 05 / Roadmap

| Versione | Nome | Stato |
| :--- | :--- | :--- |
| 0.1.0 | Genesis Alpha | Convalidata in VM |
| 0.2.0 | Genesis Beta | Convalidata in VM; primo test fisico |
| 0.3.0 | Genesis Updates | In sviluppo |
| 0.4.0 | Ecosystem | Pianificata |
| 0.9.0 | Release Candidate | Pianificata |
| 1.0.0 | Genesis Stable | Obiettivo futuro |

**Glass · Core · Intelligence · Terminal · Store · Connect · Bridge**

## 06 / Get started

1. Scarica una ISO dalle [Release](https://github.com/mancini-ma-tech/ARIA-OS/releases).
2. Verifica il checksum SHA256.
3. Prepara una chiavetta USB avviabile.
4. Avvia la modalità Live e verifica il tuo hardware prima di installare.

> [!WARNING]
> ARIA OS è ancora sperimentale. Effettua un backup esterno prima di installare o aggiornare il sistema. Le funzionalità presenti nel ramo di sviluppo potrebbero non essere incluse nelle ISO pubblicate.

[Guida Beta](Documentation/Beta.md) · [Guida Alpha](Documentation/Genesis-Alpha.md) · [Segnala un problema](https://github.com/mancini-ma-tech/ARIA-OS/issues/new/choose)

---

<div align="center">

**WELCOME TO THE UNDERGROUND.**

Designed and developed by **Massimiliano Mancini**.

© 2026 · [Licenza](LICENSE) dei materiali originali ARIA OS. I componenti di terze parti mantengono le rispettive licenze.

</div>
