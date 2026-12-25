<div align="center">

# ARIA Core / ARIA Core

**ARIA OS · PROJECT GENESIS / UNDERGROUND**

[English](#english) · [Italiano](#italiano) · [Documentation](README.md)

</div>

---

## English

**Development branch: `genesis/updates`.** The first native package is `aria-core` version `0.2.1-1`, architecture `all`. It contains a Bash system-information command, not the planned Rust service or AI runtime. It reports Core version, kernel, architecture, hostname and uptime.

```bash
aria-core
dpkg-query -W aria-core
```

Run these only where the package is installed. The package source and workflow are in [genesis/updates](https://github.com/mancini-ma-tech/ARIA-OS/tree/genesis/updates/packages/aria-core). The package CI builds a `.deb`, installs it in a Debian Trixie container, checks the version string and creates SHA256SUMS. A local package build was verified during the audit; the project reports a local signed APT update 0.2.0 → 0.2.1 on one device.

**Not yet delivered:** remote signed feed, automatic ARIA OS upgrades, long-running service orchestration or IPC. See [APT repository](APT-REPOSITORY.md). Never install packages from unverified sources.

---

## Italiano

**Ramo di sviluppo: `genesis/updates`.** Il primo pacchetto nativo è `aria-core` versione `0.2.1-1`, architettura `all`. Contiene un comando Bash di informazioni di sistema, non il servizio Rust o il runtime IA pianificati. Mostra versione Core, kernel, architettura, hostname e tempo di attività.

```bash
aria-core
dpkg-query -W aria-core
```

Eseguili soltanto dove il pacchetto è installato. Sorgente e workflow sono in [genesis/updates](https://github.com/mancini-ma-tech/ARIA-OS/tree/genesis/updates/packages/aria-core). La CI del pacchetto compila il `.deb`, lo installa in un container Debian Trixie, controlla la versione e genera SHA256SUMS. L'audit ha verificato la compilazione locale; il progetto dichiara un aggiornamento APT firmato locale 0.2.0 → 0.2.1 su un dispositivo.

**Non ancora distribuiti:** feed remoto firmato, aggiornamenti automatici ARIA OS, orchestrazione di servizi persistenti o IPC. Vedi [repository APT](APT-REPOSITORY.md). Non installare pacchetti da fonti non verificate.

---

[Documentation](README.md) · [Project](../README.md)
