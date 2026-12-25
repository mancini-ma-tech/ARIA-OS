<div align="center">

# Underground desktop / Desktop Underground

**ARIA OS · PROJECT GENESIS / UNDERGROUND**

[English](#english) · [Italiano](#italiano) · [Documentation](README.md)

</div>

---

## English

Genesis Beta uses KDE Plasma on Wayland, a violet/black Underground theme, floating panel, application launcher, custom splash, SDDM branding, wallpaper and Konsole profile. It does not ship a proprietary standalone ARIA Glass compositor.

![Underground desktop in the project validation](underground.png)

- Open the app menu using Alt+F1, launch ARIA Center, Dolphin or Chromium.
- Customize wallpaper, scale, colors and accessibility through KDE System Settings. Changes made in the Live system are generally temporary.
- Plasma defaults are in [look-and-feel](../live/config/includes.chroot/usr/share/plasma/look-and-feel/org.aria.underground/metadata.json); user defaults are in `live/config/includes.chroot/etc/skel/`. New accounts inherit these defaults, existing accounts may not.
- On limited-memory hardware avoid unnecessary background applications. Main currently configures zram up to 2 GiB (half of RAM, capped) and disables Baloo indexing for new profiles. Measure actual impact; don't assume a benchmark.

ARIA Glass is a future interface direction. Preserve readable contrast, keyboard focus, user scaling, reduced motion and a non-blur fallback. See [Brand](BRAND.md).

---

## Italiano

Genesis Beta usa KDE Plasma su Wayland, tema nero/viola Underground, pannello flottante, menu applicazioni, splash, branding SDDM, sfondo e profilo Konsole personalizzati. Non include un compositor autonomo proprietario ARIA Glass.

![Desktop Underground nella validazione del progetto](underground.png)

- Apri il menu con Alt+F1, poi ARIA Center, Dolphin o Chromium.
- Personalizza sfondo, scala, colori e accessibilità nelle Impostazioni KDE. Le modifiche in Live sono generalmente temporanee.
- I valori Plasma sono in [look-and-feel](../live/config/includes.chroot/usr/share/plasma/look-and-feel/org.aria.underground/metadata.json); quelli utente in `live/config/includes.chroot/etc/skel/`. I nuovi account li ereditano, quelli esistenti potrebbero non farlo.
- Con poca memoria evita app in background non necessarie. Main configura zram fino a 2 GiB (metà RAM, con limite) e disabilita Baloo per i nuovi profili. Misura l'impatto effettivo senza presumere benchmark.

ARIA Glass è una direzione futura. Preserva contrasto leggibile, focus tastiera, scala, movimento ridotto e alternativa senza sfocatura. Vedi [Brand](BRAND.md).

---

[Documentation](README.md) · [Project](../README.md)
