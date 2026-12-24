# 💜 ARIA OS — Hybrid Intelligent Operating System
### 🚀 Project Genesis | Creato da Massimiliano Mancini

![Status](https://img.shields.io/badge/status-Live%20Alpha-8957e5?style=for-the-badge)
![Target](https://img.shields.io/badge/target-v0.1.0%20Genesis-8957e5?style=for-the-badge)
![Linux](https://img.shields.io/badge/platform-Linux-222222?style=for-the-badge&logo=linux)
![Architecture](https://img.shields.io/badge/arch-x86--64-555555?style=for-the-badge)

[🇮🇹 Italiano](#-versione-italiana) | [🇬🇧 English](#-english-version)

> **Linux alla base. Intelligenza nell’interfaccia.**

---

## 🇮🇹 Versione italiana

### 👋 Benvenuti in ARIA OS!

ARIA OS nasce con l'obiettivo di creare un sistema operativo desktop ibrido, moderno e intelligente, combinando la solidità di Linux con un ambiente grafico originale e un assistente IA integrato. Il progetto vuole offrire un'esperienza fluida, personalizzabile e rispettosa della privacy. 🚀

> **Genesis 0.1.0 · Live Alpha** — Il desktop Underground ha superato il [test UEFI in QEMU](https://github.com/mancini-ma-tech/ARIA-OS/actions/runs/51551533045). L'installazione su hardware reale è ancora sperimentale.

![Desktop reale della Live Underground in QEMU, prima della localizzazione italiana](Documentation/underground.png)

[Guida alla verifica e limiti della versione](Documentation/Genesis-Alpha.md)

---

## ✨ Cosa vogliamo realizzare?

- 🎨 **Glassmorphism:** finestre traslucide, palette viola e nera, animazioni e dock dinamica.
- 🧠 **Intelligenza artificiale:** assistenza contestuale, modelli locali o remoti facoltativi.
- 🐧 **Base Linux:** riutilizzo di kernel, driver e servizi consolidati.
- 🪟 **Compatibilità Windows:** esecuzione di applicazioni compatibili tramite Wine.
- 💾 **Live USB:** avvio senza installazione, con verifica prevista anche su Ventoy.
- 📱 **Integrazione Android:** collegamento autenticato con lo smartphone in rete locale.
- 🔐 **Privacy e sicurezza:** autorizzazioni esplicite, IA facoltativa e controllo dell'utente.

---

## 📂 I moduli di ARIA OS

- ⚙️ [**ARIA Core**](core/README.it.md) — orchestrazione dei servizi e comunicazione tra componenti.
- 🪟 [**ARIA Glass**](glass/README.it.md) — ambiente desktop proprietario basato su Qt/QML.
- 🤖 [**ARIA Intelligence**](intelligence/README.it.md) — assistente IA integrato.
- ⌨️ [**ARIA Terminal**](terminal/README.it.md) — terminale con suggerimenti intelligenti su richiesta.
- 🌉 [**ARIA Bridge**](bridge/README.it.md) — compatibilità Windows mediante Wine e prefissi isolati.
- 📲 [**ARIA Connect**](connect/README.it.md) — integrazione con dispositivi Android.
- 📦 [**ARIA Store**](store/README.it.md) — ricerca e gestione delle applicazioni.
- 💿 [**ARIA Live**](live/README.it.md) — configurazione e generazione della ISO Live.

---

## 🛠️ Tecnologie proposte

| Componente | Tecnologia |
| --- | --- |
| Distribuzione di base | Debian stable minimal |
| Kernel | Linux |
| Interfaccia | Qt 6 / QML |
| Sistema grafico | Wayland, compositor esistente inizialmente |
| Servizi di sistema | Rust, D-Bus, systemd |
| Intelligenza artificiale | Python |
| Pacchetti | APT / Flatpak |
| Compatibilità Windows | Wine |
| Generazione ISO | Debian live-build |

## 🏗️ Architettura

```mermaid
flowchart TD
  UI[ARIA Glass / Terminal / Store] --> CORE[ARIA Core]
  UI --> AI[ARIA Intelligence]
  CORE --> OS[Debian / systemd / D-Bus]
  AI --> OS
  BR[ARIA Bridge / Wine] --> OS
  CO[ARIA Connect] --> OS
  OS --> K[Linux Kernel]
```

L'architettura è una proposta iniziale. Il primo obiettivo riguarda PC x86-64, con test UEFI e BIOS legacy ove supportati. Non è previsto un kernel proprietario nella prima versione.

---

## 🗺️ Roadmap — Genesis

- [ ] 📋 M0 — Approvare licenza, architettura e ambiente di sviluppo.
- [x] 💿 M1 — Compilare la prima ISO e avviarla in macchina virtuale.
- [ ] 🔌 M2 — Verificare avvio USB diretto e Ventoy su hardware documentato.
- [ ] 🎨 M3 — Realizzare il prototipo di ARIA Glass.
- [ ] 🧠 M4 — Prototipare Core e Intelligence, con consenso per i comandi.
- [ ] 🚀 M5 — Pubblicare l'anteprima Genesis con test, checksum e problemi noti.
- [ ] 🌉 Fasi successive — Sviluppare Bridge, Connect e Store.

Le date saranno definite in base ai risultati dei test. Genesis sarà un'anteprima per sviluppatori.

---

## 📚 Documentazione

- 🏗️ [Architettura](docs/ARCHITECTURE.it.md)
- 🔨 [Piano di compilazione](docs/BUILD.it.md)
- 🎨 [Specifiche grafiche](docs/DESIGN.it.md)
- 🗺️ [Roadmap completa](docs/ROADMAP.it.md)
- 📝 [Changelog](CHANGELOG.it.md)
- 🤝 [Guida ai contributi](CONTRIBUTING.it.md)
- 🛡️ [Sicurezza](SECURITY.it.md)
- 📜 [Codice di condotta](CODE_OF_CONDUCT.it.md)

## ⚙️ Come iniziare

1. Consulta la documentazione tecnica e la roadmap.
2. Clona il repository:

   ```bash
   git clone https://github.com/mancini-ma-tech/ARIA-OS.git
   cd ARIA-OS
   ```

3. Segui il piano di compilazione per conoscere i prossimi passaggi.

> Non sono ancora disponibili istruzioni di installazione o requisiti minimi verificati. La compatibilità con applicazioni Windows dipenderà dal singolo programma. L'IA non dovrà eseguire comandi senza autorizzazione.

---

## 🤝 Come contribuire?

- 💡 Proponi nuove idee tramite le Issues.
- 🐛 Segnala problemi riproducibili, quando saranno disponibili prototipi.
- 💻 Proponi modifiche tramite Pull Request.
- 🌍 Aiuta a migliorare documentazione e traduzioni.
- 🔒 Segnala vulnerabilità secondo la politica di sicurezza, evitando la divulgazione pubblica di dettagli sensibili.

## 📜 Licenza e crediti

La licenza del progetto è ancora da approvare. Apache 2.0 è una proposta, non una licenza già adottata. I componenti di terze parti mantengono le proprie licenze.

- 👨‍💻 **Ideatore:** Massimiliano Mancini — [mancini-ma-tech](https://github.com/mancini-ma-tech)
- 💜 **Progetto:** ARIA OS — Genesis

---

## 🇬🇧 English Version

### 👋 Welcome to ARIA OS!

ARIA OS is a hybrid desktop operating system project combining the solid foundations of Linux with an original graphical environment and an integrated AI assistant. Its goal is a responsive, customizable and privacy-conscious desktop experience. 🚀

> **Genesis 0.1.0 · Live Alpha** — Underground has booted in QEMU with UEFI. Real hardware installation remains experimental. The screenshot above predates Italian localization.

---

## ✨ What are we building?

- 🎨 **Glassmorphism:** translucent windows, purple and black palette, animations and a dynamic dock.
- 🧠 **Artificial intelligence:** contextual assistance with optional local or remote models.
- 🐧 **Linux foundation:** established kernel, drivers and system services.
- 🪟 **Windows compatibility:** compatible applications through Wine.
- 💾 **Live USB:** boot without installation, with planned Ventoy testing.
- 📱 **Android integration:** authenticated smartphone connectivity over the local network.
- 🔐 **Privacy and security:** explicit permissions, optional AI and user control.

---

## 📂 ARIA OS modules

- ⚙️ [**ARIA Core**](core/README.md) — service orchestration and inter-component communication.
- 🪟 [**ARIA Glass**](glass/README.md) — custom Qt/QML desktop environment.
- 🤖 [**ARIA Intelligence**](intelligence/README.md) — integrated AI assistant.
- ⌨️ [**ARIA Terminal**](terminal/README.md) — terminal with on-demand intelligent suggestions.
- 🌉 [**ARIA Bridge**](bridge/README.md) — Windows compatibility through Wine and isolated prefixes.
- 📲 [**ARIA Connect**](connect/README.md) — Android device integration.
- 📦 [**ARIA Store**](store/README.md) — application discovery and package management.
- 💿 [**ARIA Live**](live/README.md) — live ISO configuration and generation.

---

## 🛠️ Proposed technology stack

| Component | Technology |
| --- | --- |
| Base distribution | Debian stable minimal |
| Kernel | Linux |
| Interface | Qt 6 / QML |
| Graphics | Wayland, existing compositor initially |
| System services | Rust, D-Bus, systemd |
| Artificial intelligence | Python |
| Packages | APT / Flatpak |
| Windows compatibility | Wine |
| ISO generation | Debian live-build |

## 🏗️ Architecture

See the [architecture diagram above](#-architettura) and the [English architecture specification](docs/ARCHITECTURE.md). The initial target is x86-64 PCs, with UEFI and legacy BIOS testing where supported. A custom kernel is outside the initial scope.

---

## 🗺️ Roadmap — Genesis

- [ ] 📋 M0 — Approve licensing, architecture and build environment.
- [x] 💿 M1 — Build the first ISO and boot it in a virtual machine.
- [ ] 🔌 M2 — Verify direct USB and Ventoy boot on documented hardware.
- [ ] 🎨 M3 — Prototype ARIA Glass.
- [ ] 🧠 M4 — Prototype Core and Intelligence with explicit command consent.
- [ ] 🚀 M5 — Publish the Genesis preview with tests, checksums and known issues.
- [ ] 🌉 Later milestones — Develop Bridge, Connect and Store.

Dates depend on validation. Genesis is intended as a developer preview.

---

## 📚 Documentation

- 🏗️ [Architecture](docs/ARCHITECTURE.md)
- 🔨 [Build plan](docs/BUILD.md)
- 🎨 [Design specification](docs/DESIGN.md)
- 🗺️ [Full roadmap](docs/ROADMAP.md)
- 📝 [Changelog](CHANGELOG.md)
- 🤝 [Contributing](CONTRIBUTING.md)
- 🛡️ [Security](SECURITY.md)
- 📜 [Code of conduct](CODE_OF_CONDUCT.md)

## ⚙️ Getting started

1. Read the technical documentation and roadmap.
2. Clone the repository:

   ```bash
   git clone https://github.com/mancini-ma-tech/ARIA-OS.git
   cd ARIA-OS
   ```

3. Consult the build plan for the next steps.

> Installation instructions and validated minimum requirements are not available yet. Windows compatibility varies by application. AI must not execute commands without authorization.

---

## 🤝 How to contribute

- 💡 Suggest ideas through Issues.
- 🐛 Report reproducible bugs when prototypes become available.
- 💻 Submit changes through Pull Requests.
- 🌍 Help improve documentation and translations.
- 🔒 Report vulnerabilities according to the security policy without publicly exposing sensitive details.

## 📜 License and credits

Project licensing is pending approval. Apache 2.0 is a proposal, not an adopted license. Third-party components retain their own licenses.

- 👨‍💻 **Creator:** Massimiliano Mancini — [mancini-ma-tech](https://github.com/mancini-ma-tech)
- 💜 **Project:** ARIA OS — Genesis

---

**💜 ARIA OS — Linux at the foundation. Intelligence at the interface.**

⭐ Follow the project and its development on GitHub!
