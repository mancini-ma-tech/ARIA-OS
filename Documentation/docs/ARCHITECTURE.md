[English](ARCHITECTURE.md) · [Italiano](ARCHITECTURE.it.md)

# Architecture

## Actual Genesis Beta
```mermaid
flowchart TD
  U[User / Plasma Wayland] --> C[ARIA Center PyQt5]
  C --> A[APT via Konsole and sudo]
  C --> H[Read-only hardware tools]
  U --> I[Calamares installer]
  A --> D[Debian 13 userspace and systemd]
  H --> D
  I --> D
  D --> K[Linux kernel]
```
The Live ISO is produced by `live-build` from `live/`, with package lists, hooks, KDE defaults and branding; Calamares installs to the selected target. ARIA Center is a PyQt5 application, not a privileged daemon. APT uses configured Debian repositories and authorization.

## Development and proposed modules
| Module | Reality |
|---|---|
| ARIA Live, Store, Center, Hardware, Update | Implemented Beta scope |
| ARIA Core | First native package in genesis/updates; future orchestration/IPC not implemented |
| Glass | KDE Underground now; custom Qt/QML shell future |
| Intelligence | Optional local/remote assistance planned, no bundled runtime |
| Terminal | Konsole now; intelligent command suggestions planned |
| Bridge, Connect | Compatibility and Android integration planned |

Future IPC and privilege boundaries must be designed and versioned before implementation. Remote AI and shell execution require explicit approval. See [Core](../ARIA-CORE.md), [Desktop](../DESKTOP.md), [APT repository](../APT-REPOSITORY.md).
