[English](SECURITY.md) · [Italiano](SECURITY.it.md)

# Politica di sicurezza

## Versioni supportate
Genesis Alpha/Beta sono sperimentali; non è dichiarato uno SLA di sicurezza né una versione stabile di produzione. Mantieni attivi gli aggiornamenti di sicurezza Debian. Non affidarti a immagini di sviluppo per attività sensibili.

## Segnalazione privata
Usa le segnalazioni private GitHub, se attive, o contatta il maintainer in privato. Indica revisione, impatto e riproduzione sicura; non pubblicare exploit, segreti o dati personali. Non sono ancora definiti un contatto dedicato e uno SLA di risposta.

## Controlli e lavoro aperto
- Verifica firme APT e autorizzazione esplicita per attività privilegiate; keyring circoscritto per il futuro repo ARIA. Non aggirare autenticazione.
- Controlli CI di rilascio: commit provato, checksum e asset verificati. SHA256 verifica integrità, non è una firma indipendente; infrastruttura di pubblicazione firmata da stabilire.
- Proteggi token e chiavi di firma, riduci permessi, revisiona dipendenze e workflow. Secure Boot, accesso completo alla sessione installata e sicurezza hardware richiedono altre prove.
- Per la futura IA facoltativa, richieste remote e comandi shell richiedono consenso esplicito.

Vedi [repository APT](APT-REPOSITORY.md), [rilasci](RELEASE-PROCESS.md), [test](TESTING.md).
