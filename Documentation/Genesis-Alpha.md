# ARIA OS 0.1.0 Genesis • Live Alpha

Il desktop è KDE Plasma con il tema Underground. ARIA Glass, Core, Intelligence, Terminal, Store e Connect restano progetti futuri. L'immagine nel README proviene dalla prima Live Underground, prima della localizzazione italiana.

## Prova in sicurezza

1. Apri la build relativa al commit desiderato. Scarica ARIA-OS-Genesis-amd64 ed estrai lo ZIP.
2. Nella cartella estratta esegui `sha256sum -c SHA256SUMS`. Se la verifica fallisce interrompi la prova.
3. Prova prima una VM UEFI con 2 CPU, 4 GiB di RAM e disco virtuale nuovo da 32 GiB. Collega l'ISO in sola lettura. Non collegare dischi fisici.
4. Avvia la Live. In Konsole esegui `aria-check`. Verifica tastiera, audio, Bluetooth, rete e memoria. L'assenza di radio in QEMU è prevista.
5. Per verificare Calamares usa solo la VM isolata. Dopo l'installazione rimuovi il supporto virtuale, riavvia e verifica il nuovo utente, l'assenza dell'account temporaneo aria e di autologin indesiderato. Controlla gli aggiornamenti con `sudo apt update` e `apt list --upgradable` dalla VM collegata a Internet.

## Limiti

La prova automatica non certifica firmware, Secure Boot, Wi-Fi, Bluetooth, suono, touchpad o sospensione del Chromebook. Per la prova USB reale salva prima i dati, usa un supporto dedicato e scegli solo Live. Non avviare l'installazione sul computer principale. Registra modello, modalità di avvio e risultati separatamente.

## Evidence

GitHub Actions conserva screenshot e log seriale in Genesis-Live-UEFI-diagnostics. Un risultato positivo per la Live non certifica l'installazione. La build precedente è disponibile [qui](https://github.com/mancini-ma-tech/ARIA-OS/actions/runs/51551533045).
