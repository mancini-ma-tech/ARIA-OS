[English](./ARCHITECTURE.md) | [Italiano](./ARCHITECTURE.it.md)

# Architettura

```mermaid
flowchart TD
  UI[ARIA Glass / Terminal / Store] --> CORE[ARIA Core]
  UI --> AI[ARIA Intelligence]
  CORE --> OS[Debian userspace / systemd / D-Bus]
  AI --> OS
  BR[ARIA Bridge / Wine] --> OS
  CO[ARIA Connect] --> OS
  OS --> K[Kernel Linux]
```

## Confini proposti
- Core: servizi della sessione utente in Rust, IPC tipizzato tramite D-Bus; operazioni privilegiate delegate ai servizi esistenti con autorizzazione.
- Glass: shell Qt 6/QML, inizialmente ospitata da un compositor Wayland esistente; un compositor proprio sarà valutato in seguito.
- Intelligence: servizio Python, backend del modello facoltativo, consenso esplicito per richieste di rete; nessuna esecuzione shell predefinita.
- Terminal: motore di terminale esistente inizialmente; suggerimenti soggetti a revisione e conferma.
- Bridge: Wine con prefissi isolati; nessuna promessa di compatibilità universale Windows.
- Connect: associazione autenticata in rete locale, inizialmente Android; nessun root richiesto per le funzioni base previste.
- Store: frontend per i sistemi di pacchetti supportati, preservando firme e autorizzazioni.
- Live: configurazione Debian live-build, input riproducibili e checksum delle release.

## Ambito iniziale
x86-64, test UEFI e BIOS legacy ove supportati. Riutilizzare driver del kernel e servizi esistenti. Nessun kernel personalizzato, installer, OS mobile o compatibilità universale nel primo traguardo.

Tutte le interfacce sono proposte. Definire contratti IPC versionati prima dell’implementazione.
