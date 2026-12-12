[English](./DESIGN.md) | [Italiano](./DESIGN.it.md)

# ARIA Glass — proposta grafica
Direzione visiva: glassmorphism scuro, accenti viola, animazioni contenute e desktop coerente.

| Token | Valore proposto |
|---|---|
| Sfondo | #101018 |
| Superficie | #222235 |
| Accento | #A78BFA |
| Testo principale | #F5F3FF |

## Desktop
Barra di stato superiore, dock inferiore, launcher con ricerca e pannello IA laterale facoltativo. Usare sfocatura reale del compositor solo se supportata, con alternative opache. Offrire navigazione da tastiera, focus visibile, movimento ridotto e scala regolabile. Verificare il contrasto su sfondi variabili.

## Prestazioni
Misurare memoria, tempo di avvio e reattività in VM e su hardware fisico prima di pubblicare requisiti minimi. Rendere sfocatura e animazioni facoltative. L’IA non deve essere necessaria per l’uso base del desktop.
