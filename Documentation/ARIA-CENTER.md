<div align="center">

# ARIA Center / Centro di controllo ARIA

**ARIA OS · PROJECT GENESIS / UNDERGROUND**

[English](#english) · [Italiano](#italiano) · [Documentation](README.md)

</div>

---

## English

**Available in Genesis 0.2.0 Beta.** Launch ARIA Center from the Plasma menu, or run `aria-center --page control`.

| View | Function |
|---|---|
| Overview | Estimated RAM usage, swap, KDE settings, diagnostics and browser |
| Store | Curated Debian APT applications |
| Updates | Refresh, simulate and install Debian package updates |
| Hardware | Manual test report and Markdown export |

The UI is Python/PyQt5, with a five-second memory refresh. Used RAM is estimated from total minus available memory; zram is compressed swap, not free extra physical RAM. It does not report a universal performance gain.

Privileged APT tasks are opened in Konsole and require confirmation and sudo authorization. The Live session is ephemeral. For development, the CI invokes `aria-center --self-test` offscreen; this checks views, catalog, command generation and report generation, not all interactive device or network functions.

Source: [aria-center](../live/config/includes.chroot/usr/local/bin/aria-center). See [Store](ARIA-STORE.md), [Update](ARIA-UPDATE.md), [Hardware](HARDWARE.md).

---

## Italiano

**Disponibile in Genesis 0.2.0 Beta.** Apri ARIA Center dal menu Plasma o esegui `aria-center --page control`.

| Vista | Funzione |
|---|---|
| Panoramica | RAM stimata, swap, impostazioni KDE, diagnostica e browser |
| Store | Catalogo selezionato di applicazioni APT Debian |
| Aggiornamenti | Aggiornamento indici, simulazione e installazione pacchetti Debian |
| Hardware | Rapporto di prove manuali ed esportazione Markdown |

L'interfaccia è Python/PyQt5 e aggiorna la memoria ogni cinque secondi. La RAM usata è stimata sottraendo quella disponibile dal totale; zram è swap compresso, non RAM fisica aggiuntiva. Nessun incremento universale di prestazioni è garantito.

Le attività APT privilegiate vengono aperte in Konsole, richiedono conferma e autorizzazione sudo. La Live è temporanea. In CI `aria-center --self-test` viene eseguito offscreen: verifica viste, catalogo, comandi e rapporti, non ogni funzione interattiva di rete o hardware.

Sorgente: [aria-center](../live/config/includes.chroot/usr/local/bin/aria-center). Vedi [Store](ARIA-STORE.md), [Update](ARIA-UPDATE.md), [Hardware](HARDWARE.md).

---

[Documentation](README.md) · [Project](../README.md)
