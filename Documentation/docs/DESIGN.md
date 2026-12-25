[English](DESIGN.md) · [Italiano](DESIGN.it.md)

# Design system

## Actual Underground
Genesis uses Plasma's theme and defaults, custom artwork, splash, SDDM branding, floating panel and Konsole profile. ARIA Center uses violet accents and a dark PyQt5 interface. The source of truth is the implemented configuration; see [Brand](../BRAND.md) and [Desktop](../DESKTOP.md).

## Future ARIA Glass
A Qt/QML shell, optional AI panel, search and optional blur are proposals, not included features. Do not promise universal Windows compatibility or custom compositor support. Prefer readable contrast, keyboard focus, adjustable scale, reduced motion and opaque fallbacks. Test on a 4 GiB target and report measurements rather than asserting gains.
