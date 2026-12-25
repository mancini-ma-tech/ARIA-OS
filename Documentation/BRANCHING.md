<div align="center">

# Branch strategy / Strategia dei branch

**ARIA OS · PROJECT GENESIS / UNDERGROUND**

[English](#english) · [Italiano](#italiano) · [Documentation](README.md)

</div>

---

## English

### Roles
| Branch | Role |
|---|---|
| `main` | Integration and validated publication |
| `genesis/beta` | Known-good Beta development checkpoint; keep intact |
| `genesis/updates` | Native package and update experiments; has diverged from main |
| `genesis/release-fix-*` | Focused publication fixes |
| `genesis/documentation` | Documentation-only changes |
| Older Genesis branches | Historical work; preserve until explicitly reviewed |

### Change workflow
1. Compare branch heads and create a focused branch from the intended base. Avoid unrelated diffs. Never force-push main or the known-good Beta.
2. Commit logically, include tests and update docs. Push and inspect Actions. The existing CI triggers on `genesis/**`, including documentation branches; publication remains main-only.
3. Open a PR targeting main for integration; document scope, success criteria, results and remaining risks. Review before merging. A green developer build alone cannot test a main-only release path.
4. Verify the main build after merge. If needed, use a focused revert rather than rewriting history. Do not remove historical branches or tags without maintainer approval.

For `genesis/updates`, reconcile the diverged history deliberately; do not merge the entire branch merely to import a README or hardware fix.

---

## Italiano

### Ruoli
| Branch | Ruolo |
|---|---|
| `main` | Integrazione e pubblicazione convalidata |
| `genesis/beta` | Punto di riferimento Beta funzionante, da preservare |
| `genesis/updates` | Pacchetti nativi e sperimentazione update; divergente da main |
| `genesis/release-fix-*` | Correzioni mirate alla pubblicazione |
| `genesis/documentation` | Modifiche solo documentali |
| Rami Genesis precedenti | Storico, da conservare fino a revisione esplicita |

### Flusso di modifica
1. Confronta le teste dei branch e crea un ramo mirato dalla base prevista. Evita modifiche estranee. Niente force-push su main o Beta funzionante.
2. Crea commit coerenti, includi test e doc. Fai push e controlla Actions. La CI attuale parte per `genesis/**`, anche per la documentazione; la pubblicazione rimane solo su main.
3. Apri una PR verso main; documenta ambito, criteri, risultati e rischi residui. Revisiona prima del merge. Una build di sviluppo verde non prova la pubblicazione solo-main.
4. Verifica la build main dopo il merge. Se necessario usa un revert mirato, senza riscrivere la cronologia. Non rimuovere branch storici o tag senza approvazione del maintainer.

Per `genesis/updates` riconcilia la divergenza consapevolmente; non unire tutto il ramo soltanto per importare un README o una correzione hardware.

---

[Documentation](README.md) · [Project](../README.md)
