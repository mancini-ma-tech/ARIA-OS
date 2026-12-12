[English](./ARCHITECTURE.md) | [Italiano](./ARCHITECTURE.it.md)

# Architecture

```mermaid
flowchart TD
  UI[ARIA Glass / Terminal / Store] --> CORE[ARIA Core]
  UI --> AI[ARIA Intelligence]
  CORE --> OS[Debian userspace / systemd / D-Bus]
  AI --> OS
  BR[ARIA Bridge / Wine] --> OS
  CO[ARIA Connect] --> OS
  OS --> K[Linux kernel]
```

## Proposed boundaries
- Core: Rust user-session services, typed IPC via D-Bus; privileged operations delegated to existing system services with authorization.
- Glass: Qt 6/QML shell, initially hosted by an existing Wayland compositor; a custom compositor is a later decision.
- Intelligence: Python service, optional model backend, explicit consent for network requests; no shell execution by default.
- Terminal: existing terminal engine initially; suggestions require review and confirmation.
- Bridge: Wine integration with isolated prefixes; no promise of universal Windows compatibility.
- Connect: authenticated local-network pairing, initially Android; no root requirement for planned basic features.
- Store: frontend to supported package systems; preserve package signatures and authorization.
- Live: Debian live-build configuration, reproducible inputs and release checksums.

## Initial scope
x86-64, UEFI and legacy BIOS testing where supported. Reuse existing kernel drivers and system services. No custom kernel, installer, mobile OS or universal application compatibility in the initial milestone.

All interfaces are proposals. Define versioned IPC contracts before implementation.
