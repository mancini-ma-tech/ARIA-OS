<div align="center">

# Testing and validation / Test e validazione

**ARIA OS · PROJECT GENESIS / UNDERGROUND**

[English](#english) · [Italiano](#italiano) · [Documentation](README.md)

</div>

---

## English

### Automated checks
| Gate | What it establishes |
|---|---|
| `bash scripts/preflight.sh` | Required files and selected shell syntax |
| `python3 scripts/test_installer_vm.py` | Guard rejects unexpected disk identifiers/sizes |
| Build and SHA256SUMS | Image generated with matching checksum |
| QEMU / OVMF | UEFI Live, Plasma/Wayland, visual Underground desktop |
| Live probe | ARIA Center self-test, zram, Chromium local page |
| Calamares | Installation to disposable 32 GiB VM disk |
| Offline verification | Installed genesis account, no temporary aria account, expected tools |
| Installed restart | Login screen after removing ISO; session login remains a separate test |

See [build workflow](../.github/workflows/build-iso.yml) and [build #39](https://github.com/mancini-ma-tech/ARIA-OS/actions/runs/51746789945). The VM has networking disabled; real Wi-Fi, Bluetooth, audio, Secure Boot and resume require manual evidence. An application self-test is not full end-to-end coverage.

### Acceptance before a release
Verify every required job and exact artifact; retain diagnostic screenshots/logs without secrets. For hardware, use [Hardware](HARDWARE.md). For updates use an isolated install, simulate APT and verify update/rollback. Mark untested items explicitly. Stop on failure; never disable a failing gate merely to obtain a green build.

---

## Italiano

### Controlli automatici
| Controllo | Cosa dimostra |
|---|---|
| `bash scripts/preflight.sh` | File necessari e sintassi shell selezionata |
| `python3 scripts/test_installer_vm.py` | Protezione contro disco/dimensione diversi dal previsto |
| Build e SHA256SUMS | Immagine generata e checksum corrispondente |
| QEMU / OVMF | Live UEFI, Plasma/Wayland, desktop Underground visibile |
| Probe Live | Autotest ARIA Center, zram, pagina Chromium locale |
| Calamares | Installazione su disco VM sacrificabile da 32 GiB |
| Verifica offline | Account genesis, assenza utente Live aria, strumenti previsti |
| Riavvio installato | Schermata di login senza ISO; accesso alla sessione è una prova separata |

Vedi [workflow](../.github/workflows/build-iso.yml) e [build #39](https://github.com/mancini-ma-tech/ARIA-OS/actions/runs/51746789945). La VM non ha rete: Wi-Fi reale, Bluetooth, audio, Secure Boot e ripresa richiedono prove manuali. Un autotest non copre ogni funzione.

### Accettazione prima di un rilascio
Verifica tutti i job richiesti e l'artefatto esatto; conserva log e schermate privi di segreti. Per hardware usa [Hardware](HARDWARE.md). Per aggiornamenti usa un'installazione isolata, simula APT e prova update/rollback. Indica esplicitamente ciò che non è provato. Fermati in caso di errore; non disabilitare un controllo soltanto per ottenere una build verde.

---

[Documentation](README.md) · [Project](../README.md)
