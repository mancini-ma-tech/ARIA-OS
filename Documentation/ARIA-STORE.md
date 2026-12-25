<div align="center">

# ARIA Store / ARIA Store

**ARIA OS · PROJECT GENESIS / UNDERGROUND**

[English](#english) · [Italiano](#italiano) · [Documentation](README.md)

</div>

---

## English

**Available in Beta.** Open ARIA Store or `aria-center --page store`. It is a curated interface to configured Debian APT repositories, not a separate app marketplace.

Catalog: Chromium, VLC, Audacity, GIMP, Inkscape, LibreOffice, Kate and FileZilla. Availability and versions depend on configured sources and indexes.

1. Select an app and use **Stato e versione** to inspect APT policy.
2. Use **Simula** to preview required packages and storage impact.
3. Choose **Installa** only when ready; review the confirmation and the Konsole APT output, then authorize sudo when requested.

No background automatic installations are implied. The catalog is allowlisted; generated commands use argument lists rather than interpolated shell strings. Live installations are temporary and can consume memory. Flatpak integration and a native ARIA package catalog are future features.

See [ARIA Update](ARIA-UPDATE.md) for stale indexes and [APT repository](APT-REPOSITORY.md) for the future native distribution.

---

## Italiano

**Disponibile nella Beta.** Apri ARIA Store oppure `aria-center --page store`. È un'interfaccia selezionata ai repository Debian APT configurati, non un marketplace separato.

Catalogo: Chromium, VLC, Audacity, GIMP, Inkscape, LibreOffice, Kate e FileZilla. Disponibilità e versioni dipendono da sorgenti e indici.

1. Seleziona un'app e premi **Stato e versione** per esaminare la policy APT.
2. Premi **Simula** per vedere pacchetti richiesti e impatto sullo spazio.
3. Scegli **Installa** solo quando sei pronto; leggi conferma e riepilogo APT in Konsole, autorizza sudo se richiesto.

Non sono previste installazioni automatiche in background. Il catalogo è circoscritto; i comandi usano liste di argomenti, non stringhe shell interpolate. Le installazioni Live sono temporanee e possono consumare memoria. Integrazione Flatpak e catalogo nativo ARIA sono futuri.

Vedi [ARIA Update](ARIA-UPDATE.md) per gli indici e [repository APT](APT-REPOSITORY.md) per la futura distribuzione nativa.

---

[Documentation](README.md) · [Project](../README.md)
