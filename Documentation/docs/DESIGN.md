[English](./DESIGN.md) | [Italiano](./DESIGN.it.md)

# ARIA Glass — design proposal

Visual direction: dark glassmorphism, violet accents, restrained motion and a coherent desktop layout.

| Token | Proposed value |
|---|---|
| Background | #101018 |
| Surface | #222235 |
| Accent | #A78BFA |
| Primary text | #F5F3FF |

## Desktop
A top status bar, bottom application dock, searchable launcher and optional AI side panel. Use real compositor blur only when supported, with opaque fallbacks. Provide keyboard navigation, visible focus, reduced motion and adjustable scaling. Validate contrast over variable backgrounds.

## Performance
Measure memory, startup time and responsiveness in a VM and on physical hardware before publishing minimum requirements. Make blur and animation optional. AI must not be required for basic desktop operation.
