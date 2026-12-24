# ARIA OS 0.2.0 Beta

## Download e verifica

Apri [Releases](https://github.com/mancini-ma-tech/ARIA-OS/releases) e scegli una prerelease Beta. Scarica la ISO e SHA256SUMS nella stessa cartella. Verifica prima di flashare.

```bash
sha256sum -c SHA256SUMS
```

Le prerelease vengono pubblicate da main solo dopo verifica SHA256, avvio UEFI in QEMU con 4 GiB di RAM, test del desktop e dei programmi, installazione Calamares su un disco virtuale vuoto, login senza ISO e verifica degli account. Ogni tag Beta contiene il numero della build e punta al commit provato. Le build in rami di sviluppo conservano artefatti temporanei.

## Applicazioni

- **ARIA Center** mostra memoria e swap e apre le impostazioni e la diagnostica.
- **ARIA Store** consente di consultare, simulare e installare un catalogo di applicazioni da APT.
- **ARIA Update** aggiorna gli indici e simula o avvia gli aggiornamenti Debian. Le nuove versioni ARIA vengono distribuite come ISO attraverso Releases, senza un aggiornamento automatico della distribuzione.
- **ARIA Hardware Test** registra esiti manuali ed esporta Markdown.
- **Chromium** apre il browser incluso. Google Chrome è disponibile dal suo sito ufficiale.

Le operazioni APT richiedono rete, spazio e conferma. In Live le modifiche sono temporanee. Il sistema usa la compressione zram fino a 2 GiB e disabilita l'indicizzazione di Baloo nei nuovi profili. La RAM risparmiata e le prestazioni dipendono dal carico; non sono garantiti miglioramenti su tutti gli hardware.

## Verifica su hardware reale

1. Salva i dati, usa una chiavetta dedicata con USB diretta o Ventoy e seleziona la Live, lasciando intatto il disco interno.
2. Apri **ARIA Hardware Test** dal menu e compila modello, firmware e metodo di avvio.
3. Prova il Wi-Fi con connessione, Bluetooth con un dispositivo associato, audio in entrata e uscita, touchpad e sospensione/ripresa. Ripeti dopo il risveglio.
4. Verifica Chromium con la pagina locale e un sito HTTPS. Apri ARIA Center e annota RAM e swap a riposo e con le app aperte.
5. Esporta il rapporto Markdown su un supporto esterno, rimuovi eventuali dati personali e allegalo a una segnalazione.

Le prove fisiche, Secure Boot, l'uso prolungato e il funzionamento di tutti i dispositivi restano da verificare. Non installare su un disco contenente dati importanti prima di aver fatto un backup.

| Modello e firmware | ISO e metodo | Prova | Risultato osservato | Problema |
| --- | --- | --- | --- | --- |
| Da compilare | | | | |
