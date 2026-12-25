[English](ARCHITECTURE.md) · [Italiano](ARCHITECTURE.it.md)

# Architettura

## Genesis Beta reale
```mermaid
flowchart TD
  U[Utente / Plasma Wayland] --> C[ARIA Center PyQt5]
  C --> A[APT tramite Konsole e sudo]
  C --> H[Diagnostica in sola lettura]
  U --> I[Installer Calamares]
  A --> D[Debian 13 userspace e systemd]
  H --> D
  I --> D
  D --> K[Kernel Linux]
```
La ISO Live è prodotta da `live-build` in `live/`, con liste pacchetti, hook, valori KDE e branding; Calamares installa sulla destinazione selezionata. ARIA Center è un'app PyQt5, non un demone privilegiato. APT usa repository Debian configurati e autorizzazione.

## Moduli in sviluppo e proposti
| Modulo | Realtà |
|---|---|
| ARIA Live, Store, Center, Hardware, Update | Ambito Beta implementato |
| ARIA Core | Primo pacchetto in genesis/updates; orchestrazione/IPC futuri non implementati |
| Glass | KDE Underground oggi; shell Qt/QML futura |
| Intelligence | Assistenza locale/remota facoltativa pianificata, nessun runtime incluso |
| Terminal | Konsole oggi; suggerimenti intelligenti pianificati |
| Bridge, Connect | Compatibilità e integrazione Android pianificate |

IPC e confini dei privilegi futuri vanno progettati e versionati prima dell'implementazione. IA remota e comandi shell richiedono approvazione esplicita. Vedi [Core](../ARIA-CORE.md), [Desktop](../DESKTOP.md), [repository APT](../APT-REPOSITORY.md).
