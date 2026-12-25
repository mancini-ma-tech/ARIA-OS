[English](BUILD.md) · [Italiano](BUILD.it.md)

# Guida alla compilazione

## Prerequisiti
Usa una VM Debian x86-64 isolata o runner CI sacrificabile con spazio sufficiente. La build scarica molti pacchetti e usa privilegi elevati; non eseguire il workflow privilegiato su un host di produzione. La VM da 4 GiB della CI è il **test di avvio**, non il requisito minimo di compilazione.

Clona la repo, esamina ramo e hook, poi su Debian Trixie sacrificabile installa le dipendenze:

```bash
sudo apt-get update
sudo apt-get install -y git sudo live-build debootstrap xorriso squashfs-tools ca-certificates
bash scripts/preflight.sh
```

La CI rende eseguibili `live/auto/config` e gli hook prima di `bash scripts/build.sh` in un container Debian Trixie privilegiato. Replica i passaggi solo in un ambiente isolato; vedi [workflow](../../.github/workflows/build-iso.yml). Esegui `bash scripts/build.sh` dalla radice dopo aver preparato i permessi. Lo script usa `lb config` e `lb build`, spostando la ISO in `dist/ARIA-OS-Genesis-amd64.iso`.

```bash
cd dist
sha256sum ARIA-OS-Genesis-amd64.iso > SHA256SUMS
sha256sum -c SHA256SUMS
```

Compilazione non significa validazione: segui [test](../TESTING.md). Le build locali possono differire perché repository e immagini runner cambiano. Non dichiarare riproducibilità bit per bit senza input fissati e confronto. Vedi [rilasci](../RELEASE-PROCESS.md).
