<div align="center">

# Live environment / Ambiente Live

**ARIA OS · PROJECT GENESIS / UNDERGROUND**

[English](#english) · [Italiano](#italiano) · [Documentation](README.md)

</div>

---

## English

### Create a bootable USB
1. Back up the USB and verify the ISO using its SHA256SUMS. Use an existing Ventoy USB by copying the ISO to it, or a trusted graphical ISO writer on a dedicated USB. **Writing an image or installing Ventoy may erase the chosen drive.** Confirm the removable device by model and capacity; never select the internal disk.
2. Restart and select the removable UEFI boot device using the firmware boot menu. Secure Boot and Ventoy compatibility are not fully validated; do not lower security settings on a managed PC without authorization.
3. Choose **Live system (amd64)**. The default Live user is `aria`, with Italian locale, keyboard and Europe/Rome time zone. The desktop uses Plasma/Wayland.

### Working in Live
Use ARIA Center and Hardware Test for inspection. Live changes normally disappear at shutdown; persistence is not provided or validated by this guide. Save reports externally. Do not open the installer on a physical machine just to try the desktop. On 4 GiB RAM, close other applications before running heavy programs. See [Hardware](HARDWARE.md) and [Installation](INSTALLATION.md).

### Boot failure
Try the verified ISO in QEMU first; record the exact firmware/boot mode, USB method and visible error. Do not modify the internal disk.

---

## Italiano

### Creare una USB avviabile
1. Salva i dati della chiavetta e verifica l'ISO con SHA256SUMS. Se Ventoy è già installato, copia l'ISO sulla chiavetta; in alternativa usa un programma grafico affidabile per scrivere l'immagine su una USB dedicata. **Scrivere l'immagine o installare Ventoy può cancellare il dispositivo scelto.** Verifica modello e capacità; non scegliere il disco interno.
2. Riavvia e seleziona il dispositivo USB UEFI dal menu di avvio del firmware. Secure Boot e Ventoy non sono completamente convalidati; non abbassare le protezioni di un PC gestito senza autorizzazione.
3. Seleziona **Live system (amd64)**. L'utente Live predefinito è `aria`, con lingua e tastiera italiane, fuso Europe/Rome e desktop Plasma/Wayland.

### Uso della Live
Apri ARIA Center e Hardware Test. Le modifiche Live normalmente si perdono allo spegnimento; questa guida non offre né certifica la persistenza. Salva i rapporti su un supporto esterno. Non aprire l'installer su un PC fisico solo per provare il desktop. Con 4 GiB di RAM chiudi le app pesanti non necessarie. Vedi [Hardware](HARDWARE.md) e [Installazione](INSTALLATION.md).

### Mancato avvio
Prova prima l'ISO verificata in QEMU; annota firmware, metodo USB e messaggio visibile. Non modificare il disco interno.

---

[Documentation](README.md) · [Project](../README.md)
