[English](./README.md) | [Italiano](./README.it.md)

<div align="center">

# ARIA OS
### Sistema operativo ibrido intelligente

**Linux alla base. Intelligenza nell’interfaccia.**

![Stato](https://img.shields.io/badge/stato-progettazione-8957e5)
![Versione](https://img.shields.io/badge/obiettivo-0.1.0%20Genesis-8957e5)
![Piattaforma](https://img.shields.io/badge/piattaforma-Linux-222222)

</div>

## Manuali ufficiali in PDF · Genesis 0.2.0 Beta

- [Manuale completo · italiano e inglese · 56 pagine](PDF/ARIA-OS-Genesis.pdf)
- [Manuale compatto · italiano · 20 pagine](PDF/ARIA-OS-Compatto.pdf)

## Panoramica
ARIA OS è un progetto di sistema operativo desktop basato su Linux, con shell grafica personalizzata, IA integrata e strumenti di compatibilità. L’obiettivo è un desktop reattivo, coerente e rispettoso della privacy.

> **Stato:** progettazione. Nessuna ISO avviabile, shell personalizzata o servizio IA è stato pubblicato. Le funzionalità seguenti sono obiettivi, non capacità già disponibili.

## Moduli previsti
| Modulo | Scopo |
|---|---|
| ARIA Core | Orchestrazione dei servizi di sistema |
| ARIA Glass | Shell desktop Qt/QML |
| ARIA Intelligence | Assistenza IA locale o remota facoltativa |
| ARIA Terminal | Terminale con suggerimenti di comandi su richiesta |
| ARIA Bridge | Compatibilità Windows tramite Wine |
| ARIA Connect | Integrazione con dispositivi Android |
| ARIA Store | Ricerca applicazioni e gestione pacchetti |
| ARIA Live | Immagine live avviabile basata su Debian |

## Tecnologie proposte
Debian stable, Linux, Qt 6/QML, Wayland, Rust, Python, APT, Flatpak e Wine. Obiettivo iniziale: PC x86-64. La compatibilità Windows varierà secondo l’applicazione.

## Per iniziare
Consulta [architettura](docs/ARCHITECTURE.it.md), [piano di compilazione](docs/BUILD.it.md), [specifiche grafiche](docs/DESIGN.it.md) e [roadmap](docs/ROADMAP.it.md). Non esistono ancora istruzioni di installazione perché non è disponibile alcuna release.

## Contribuire
Consulta [contributi](CONTRIBUTING.it.md), [sicurezza](SECURITY.it.md) e [codice di condotta](CODE_OF_CONDUCT.it.md).

## Licenza
In attesa di approvazione del responsabile. Vedi [nota italiana](LICENSE.it.md). I componenti di terze parti conservano le proprie licenze.
