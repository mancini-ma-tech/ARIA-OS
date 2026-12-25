<div align="center">

# ARIA Update / Aggiornamenti ARIA

**ARIA OS · PROJECT GENESIS / UNDERGROUND**

[English](#english) · [Italiano](#italiano) · [Documentation](README.md)

</div>

---

## English

**Available in Beta for Debian packages.** Open ARIA Update or `aria-center --page update`.

| Action | Equivalent |
|---|---|
| Refresh package indices | `sudo apt-get update` |
| Preview upgrades | `apt-get -s upgrade` |
| Install all eligible upgrades after review | `sudo apt-get upgrade` |
| Check ARIA releases | Open GitHub Releases |

Refresh first, simulate, review package changes and ensure enough space, then authorize the upgrade. Keep a backup and do not interrupt dpkg. Live updates are temporary. If a package is held back, do not force removal or a distribution upgrade without understanding the change.

**Boundaries:** Debian package upgrades are not automatic ARIA OS version upgrades. The native signed feed and unified Update Manager are targets of Genesis Updates. No remote endpoint or production signing key is published in these docs. See [APT repository](APT-REPOSITORY.md) and [Recovery](RECOVERY.md).

---

## Italiano

**Disponibile nella Beta per i pacchetti Debian.** Apri ARIA Update o `aria-center --page update`.

| Azione | Equivalente |
|---|---|
| Aggiorna indici | `sudo apt-get update` |
| Simula aggiornamenti | `apt-get -s upgrade` |
| Installa aggiornamenti dopo verifica | `sudo apt-get upgrade` |
| Controlla release ARIA | Apre GitHub Releases |

Aggiorna gli indici, simula, leggi le modifiche, verifica lo spazio e poi autorizza. Mantieni un backup e non interrompere dpkg. Gli aggiornamenti Live sono temporanei. Se un pacchetto rimane bloccato non forzare rimozioni o upgrade di distribuzione senza capire la modifica.

**Limiti:** aggiornare i pacchetti Debian non aggiorna automaticamente la versione di ARIA OS. Feed nativo firmato e gestore unificato sono obiettivi Genesis Updates. Qui non vengono pubblicati endpoint remoti o chiavi di firma di produzione. Vedi [repository APT](APT-REPOSITORY.md) e [ripristino](RECOVERY.md).

---

[Documentation](README.md) · [Project](../README.md)
