# Changelog

All notable changes to this image are documented in this file.
Maintainer: **Daniel G. Cosenza from FNX Labs**.

<!-- changelog:auto -->

## [1.5.1] — 2026-11-29

### Automated Daily Build
- Verified components: rsnapshot `1.5.1`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: no new upstream release since previous build; refreshed base OS and dependencies.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (19 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR): `dgcosenza/rsnapshot@sha256:2c631d7f2394c8432555d66d5b3c7193581489998ca66b34bb6a129970ca97c8` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

---

## [1.5.1] — 2026-11-28

### Automated Daily Build
- Verified components: rsnapshot `1.5.1`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: no new upstream release since previous build; refreshed base OS and dependencies.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (19 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR): `dgcosenza/rsnapshot@sha256:db001cabfa75ef9b9fb513f8df568671219355f57acd7bcd9c651e2595c4cbec` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

---

## [1.5.1] — 2026-11-28

### Added
- Initial hardened multi-arch (`linux/amd64`, `linux/arm64`) Debian 13 (`trixie-slim`) rsnapshot `1.5.1` image with rootless execution, read-only rootfs compatibility, `rsnapshot configtest` healthcheck, Cosign OIDC signing, SPDX/CycloneDX SBOMs, and SLSA Build L3 provenance.
