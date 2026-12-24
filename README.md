<div align="center">

# ARIA OS

**PROJECT GENESIS　/　0.2.0 BETA　/　UNDERGROUND**

![Debian 13](https://img.shields.io/badge/Debian_13-Trixie-302440?style=flat-square)
![Desktop](https://img.shields.io/badge/KDE_Plasma-Wayland-7746C2?style=flat-square)
![Architecture](https://img.shields.io/badge/UEFI-x86__64-302440?style=flat-square)

[Download](https://github.com/mancini-ma-tech/ARIA-OS/releases)　·　[Prova la Beta](Documentation/Beta.md)　·　[Verifica in QEMU](https://github.com/mancini-ma-tech/ARIA-OS/actions/runs/51572989819/job/159401618337)　·　[English](README.en.md)

</div>

![ARIA OS in italiano con il tema Underground, il pannello flottante e il collegamento Installa ARIA OS](Documentation/underground.png)

**ARIA OS** è una distribuzione Live basata su Debian 13, creata da [Massimiliano Mancini](https://github.com/mancini-ma-tech). L’edizione **Underground** porta il viola del logo ARIA nel desktop KDE Plasma, nelle finestre, nel terminale e nell’installer.

> [!IMPORTANT]
> La versione Alpha ha completato l’installazione in macchina virtuale. Per provarla su un PC fisico, scegli **Live system (amd64)** e lascia intatto il disco interno.

## Dal primo avvio al login

| 01 · Calamares | 02 · Installazione completata | 03 · Avvio dal disco |
| :---: | :---: | :---: |
| [![Benvenuto in Calamares](Documentation/installer.png)](Documentation/installer.png) | [![Calamares conferma il completamento](Documentation/complete.png)](Documentation/complete.png) | [![Login di Genesis dopo il riavvio senza ISO](Documentation/login.png)](Documentation/login.png) |

Il **24 dicembre 2026** la [build Alpha](https://github.com/mancini-ma-tech/ARIA-OS/actions/runs/51572989819) ha avviato la Live via UEFI, installato il sistema su un disco virtuale da 32 GiB e raggiunto il login senza la chiavetta virtuale. Il controllo finale ha trovato il nuovo account e confermato la rimozione dell’utente temporaneo.

## Da dove iniziare

| Obiettivo | Risorsa |
| --- | --- |
| Scaricare la ISO e verificarne l’integrità | [Guida a Genesis Alpha](Documentation/Genesis-Alpha.md) |
| Esaminare i sorgenti della versione provata | [Commit dde50de](https://github.com/mancini-ma-tech/ARIA-OS/tree/dde50de4b1f8e9f5d4943eb9924b1ebdaa28e695) |
| Seguire lo sviluppo | [Pull request #2](https://github.com/mancini-ma-tech/ARIA-OS/pull/2) · [GitHub Actions](https://github.com/mancini-ma-tech/ARIA-OS/actions) |
| Segnalare un problema | [Apri una segnalazione](https://github.com/mancini-ma-tech/ARIA-OS/issues/new/choose) |

## Genesis 0.2.0 Beta

Chromium, ARIA Center, Store, Update, test hardware, zram e una grafica di avvio Underground aggiornata. Le build convalidate sul ramo main pubblicano automaticamente la ISO e il checksum nelle [Release](https://github.com/mancini-ma-tech/ARIA-OS/releases). [Guida e collaudo hardware](Documentation/Beta.md).

## Prossimi passi

- [x] Avviare il desktop Underground e verificare Calamares in QEMU.
- [ ] Provare USB diretta e Ventoy su hardware reale, documentando modello e firmware.
- [ ] Verificare Wi-Fi, Bluetooth, audio, touchpad e sospensione.
- [ ] Raccogliere rapporti hardware e misure di memoria prima della versione stabile.

**Progetti futuri** · Glass per l’interfaccia, Core e Intelligence per i servizi e l’assistente, Terminal per i comandi, Store per le applicazioni, Connect e Bridge per l’integrazione con altri dispositivi e software.

---

© 2026 Massimiliano Mancini · [Licenza proprietaria](LICENSE) per i materiali originali ARIA OS. I componenti di terze parti mantengono le rispettive licenze.
