<div align="center">

# Hardware compatibility / Compatibilità hardware

**ARIA OS · PROJECT GENESIS / UNDERGROUND**

[English](#english) · [Italiano](#italiano) · [Documentation](README.md)

</div>

---

## English

### Verified scope
| Item | Evidence |
|---|---|
| x86-64 / UEFI | CI boot and graphical Live session in QEMU/OVMF |
| VM resources | 2 vCPUs, 4 GiB RAM, 32 GiB disposable disk |
| Physical Chromebook | Project reports one HP Blooglet rev4, Intel Gemini Lake, 4 GB RAM; audio required ALSA UCM profiles |
| Secure Boot, dual boot, Ventoy | Not fully validated |

The physical measurements in the [project README](../README.md) are reported results for one device, not universal benchmarks. The hardware fix package list is in [genesis/updates](https://github.com/mancini-ma-tech/ARIA-OS/tree/genesis/updates), not yet in main.

### Record a test
Open **ARIA Hardware Test**, enter model, firmware and boot method, then verify Wi-Fi with an actual connection, Bluetooth pairing, speaker and microphone, touchpad, sleep/resume, Chromium local page and HTTPS. Repeat after wake. Mark each as working, problem, unavailable or not tested. Export Markdown and remove identifiers or network names before sharing.

Read-only diagnostics: `aria-hardware`, `aria-check`, `free -h`, `swapon --show`, `systemctl --failed`, `systemd-analyze`. Detection alone does not establish functionality. No certified minimum requirements are claimed.

---

## Italiano

### Ambito verificato
| Voce | Evidenza |
|---|---|
| x86-64 / UEFI | Avvio CI e sessione Live grafica in QEMU/OVMF |
| Risorse VM | 2 vCPU, 4 GiB RAM, disco sacrificabile 32 GiB |
| Chromebook fisico | Il progetto riporta un HP Blooglet rev4, Intel Gemini Lake, 4 GB RAM; audio con profili ALSA UCM |
| Secure Boot, dual boot, Ventoy | Non completamente convalidati |

Le misure fisiche nel [README](../README.md) riguardano un singolo dispositivo e sono risultati dichiarati, non benchmark universali. La lista pacchetti per correzioni hardware è in [genesis/updates](https://github.com/mancini-ma-tech/ARIA-OS/tree/genesis/updates), non ancora in main.

### Registrare una prova
Apri **ARIA Hardware Test**, inserisci modello, firmware e metodo di avvio. Prova Wi-Fi con connessione effettiva, associazione Bluetooth, altoparlanti e microfono, touchpad, sospensione/ripresa, pagina locale e HTTPS in Chromium. Ripeti dopo il risveglio. Segna funziona, problema, non disponibile o non provato. Esporta Markdown e rimuovi identificativi e nomi di rete prima di condividerlo.

Diagnostica in sola lettura: `aria-hardware`, `aria-check`, `free -h`, `swapon --show`, `systemctl --failed`, `systemd-analyze`. Il solo rilevamento non dimostra il funzionamento. Non sono dichiarati requisiti minimi certificati.

---

[Documentation](README.md) · [Project](../README.md)
