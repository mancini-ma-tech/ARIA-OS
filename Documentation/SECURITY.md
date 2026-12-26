[English](SECURITY.md) · [Italiano](SECURITY.it.md)

# Security policy

## Supported versions
Genesis Alpha/Beta are experimental; no security support SLA or stable production release is declared. Keep Debian security updates enabled. Do not rely on development images for sensitive workloads.

## Report privately
Use GitHub private vulnerability reporting if enabled or contact the maintainer privately. Include affected revision, impact and safe reproduction; do not post exploit details, secrets or personal data publicly. A dedicated contact and response SLA are not yet established.

## Controls and open work
- APT signature verification and explicit authorization for privileged tasks; scoped keyring for future ARIA repository. Never bypass authentication.
- CI release gate: tested commit, checksums and verified assets. SHA256 is integrity checking, not an independent signature; signed publication infrastructure remains to be established.
- Protect release tokens/signing keys, minimize permissions and review dependencies and workflows. Secure Boot, installed-session coverage and hardware security still need broader validation.
- Optional future AI must require explicit consent for remote requests and shell execution.

See [APT repository](APT-REPOSITORY.md), [releases](RELEASE-PROCESS.md), [testing](TESTING.md).
