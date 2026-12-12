[English](./BUILD.md) | [Italiano](./BUILD.it.md)

# Piano di compilazione

**Stato:** configurazione non implementata né testata. I comandi preparano un ambiente Debian proposto, non una ISO ARIA OS.

## Host
Usare una VM Debian stable x86-64 (consigliata su Windows) o un host Debian compatibile. Risorse suggerite: 4 thread CPU, 8 GB RAM e 40 GB liberi, da adattare all’hardware disponibile. Creare uno snapshot prima degli esperimenti.

```bash
sudo apt update
sudo apt install git live-build xorriso qemu-system-x86
```

## Pipeline futura
1. Fissare versione Debian e input dei pacchetti.
2. Aggiungere la configurazione live-build in `live/` e revisionare gli hook.
3. Compilare in un ambiente Linux isolato con privilegi appropriati.
4. Avviare la ISO in QEMU e testare la sessione grafica.
5. Generare checksum SHA-256 e pubblicare i risultati dei test.
6. Copiare la ISO su una chiavetta Ventoy esistente e testare l’avvio fisico.

Non ripartizionare né formattare il disco host. Installare Ventoy può cancellare la chiavetta selezionata: eseguire prima un backup. Secure Boot e compatibilità hardware richiedono test. Non dichiarare supporto Ventoy prima della verifica.
