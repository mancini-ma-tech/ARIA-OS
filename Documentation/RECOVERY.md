<div align="center">

# Backup and recovery / Backup e ripristino

**ARIA OS · PROJECT GENESIS / UNDERGROUND**

[English](#english) · [Italiano](#italiano) · [Documentation](README.md)

</div>

---

## English

### Before changes
Keep personal files on a separate, verified external backup. Save important configuration and the installed package list (`dpkg-query -W > packages.txt`). A snapshot is not a replacement for an independent backup. Verify you can read the backup and record the recovery environment.

Timeshift was reported on the physical test device and is listed in `genesis/updates`; it is not guaranteed in the main Beta ISO. If installed, create a snapshot using its documented interface, select a suitable separate storage location, and test restore in a disposable VM. Restore of a real snapshot remains unvalidated by the project.

### If the system no longer boots
1. Boot a verified Live USB without launching the installer.
2. Identify the affected disk and back up readable files, preferably without modifying its filesystem. Do not format or initiate automated partition repairs.
3. Record errors using [Troubleshooting](TROUBLESHOOTING.md). Use a previously verified snapshot/backup or seek help if the disk is encrypted or damaged.
4. Reinstall only as a last resort after checking the backup and intended target.

For developers, recover a failed code change by reverting a focused commit or restoring a tested tag on a separate branch, never by rewriting the known-good Beta.

---

## Italiano

### Prima delle modifiche
Conserva i file personali su un backup esterno indipendente e verificato. Salva configurazioni importanti ed elenco pacchetti (`dpkg-query -W > packages.txt`). Uno snapshot non sostituisce un backup separato. Controlla che il backup sia leggibile e annota l'ambiente di ripristino.

Timeshift è stato dichiarato sul dispositivo fisico e compare in `genesis/updates`; non è garantito nell'ISO Beta di main. Se installato crea uno snapshot tramite la sua interfaccia documentata, scegli uno spazio separato adatto e prova il ripristino in una VM sacrificabile. Il ripristino di uno snapshot reale non è ancora convalidato dal progetto.

### Se il sistema non si avvia
1. Avvia una Live USB verificata senza lanciare l'installer.
2. Identifica il disco interessato e salva i file leggibili, preferibilmente senza modificare il filesystem. Non formattare né avviare riparazioni automatiche delle partizioni.
3. Registra gli errori con [Risoluzione problemi](TROUBLESHOOTING.md). Usa backup/snapshot già verificati o chiedi aiuto se il disco è cifrato o danneggiato.
4. Reinstalla solo come ultima risorsa, dopo aver controllato backup e disco di destinazione.

Per lo sviluppo, annulla un commit mirato oppure recupera un tag verificato su un ramo separato, senza riscrivere la Beta funzionante.

---

[Documentation](README.md) · [Project](../README.md)
