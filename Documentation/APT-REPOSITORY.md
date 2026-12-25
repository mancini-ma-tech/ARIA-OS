<div align="center">

# Signed APT repository / Repository APT firmato

**ARIA OS · PROJECT GENESIS / UNDERGROUND**

[English](#english) · [Italiano](#italiano) · [Documentation](README.md)

</div>

---

## English

**Status:** signed archive tested in CI. See [publication](APT-PUBLISH.md). Currently no production URL or production public key has been confirmed. Continue using the Debian sources in the Beta.

### Target architecture
```mermaid
flowchart LR
  S[Source] --> C[Package CI] --> P[DEB packages]
  P --> M[Packages and Release metadata]
  M --> K[Offline or protected signing]
  K --> R[HTTPS repository]
  R --> A[APT with scoped keyring]
  A --> U[ARIA Update]
```

### Publication gates
1. Build versioned `.deb` files from reviewed source; test installation and upgrade in a clean Debian Trixie container/VM.
2. Generate `Packages` and `Release` metadata; sign Release as `InRelease` (and optionally detached `Release.gpg`). Keep the private key out of Git and artifacts; give the signing job only required access.
3. Publish metadata and packages together, retaining previous packages for rollback. Protect the hosting path, publish the public-key fingerprint via an independent trusted channel and document rotation/revocation.
4. Test APT in an isolated client with a dedicated keyring and `Signed-By`; reject invalid signatures, missing files and downgrade/rollback surprises. Never use `trusted=yes`, `--allow-unauthenticated` or globally trust a new key.
5. Only after these gates, document the actual endpoint and add a user-consented Update Manager integration.

APT verifies repository metadata, which binds package hashes. SHA256SUMS alone is not a trusted signature. This specification does not instruct users to add an unreleased repository. See [Core](ARIA-CORE.md) and [Update](ARIA-UPDATE.md).

---

## Italiano

**Stato:** archivio firmato collaudato in CI. Vedi [pubblicazione](APT-PUBLISH.md). Al momento nessun URL o chiave pubblica di produzione è stato confermato. Nella Beta continua a usare le sorgenti Debian.

### Architettura obiettivo
```mermaid
flowchart LR
  S[Sorgenti] --> C[CI pacchetti] --> P[Pacchetti DEB]
  P --> M[Metadati Packages e Release]
  M --> K[Firma protetta o offline]
  K --> R[Repository HTTPS]
  R --> A[APT con keyring dedicato]
  A --> U[ARIA Update]
```

### Condizioni di pubblicazione
1. Compila `.deb` versionati da codice revisionato; prova installazione e aggiornamento in container/VM Debian Trixie puliti.
2. Genera metadati `Packages` e `Release`; firma Release come `InRelease` (eventualmente anche `Release.gpg`). Tieni la chiave privata fuori da Git e artefatti; assegna al job di firma i soli permessi necessari.
3. Pubblica metadati e pacchetti insieme, conservando versioni precedenti per il rollback. Proteggi l'hosting, pubblica l'impronta della chiave pubblica tramite un canale indipendente fidato e documenta rotazione/revoca.
4. Prova APT su un client isolato, con keyring dedicato e `Signed-By`; rifiuta firme non valide, file mancanti e downgrade imprevisti. Non usare `trusted=yes`, `--allow-unauthenticated` o fiducia globale a una nuova chiave.
5. Solo dopo questi controlli documenta l'endpoint reale e integra il gestore aggiornamenti con consenso dell'utente.

APT verifica i metadati firmati che vincolano gli hash dei pacchetti. SHA256SUMS da solo non è una firma fidata. Questa specifica non invita ad aggiungere un repository non pubblicato. Vedi [Core](ARIA-CORE.md) e [Update](ARIA-UPDATE.md).

---

[Documentation](README.md) · [Project](../README.md)
