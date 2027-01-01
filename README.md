# rsnapshot - Hardened Debian 13 (trixie-slim) Container Image

[![Daily CI](https://github.com/dgcosenza/rsnapshot-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/rsnapshot-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/rsnapshot-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/rsnapshot-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/rsnapshot-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/rsnapshot-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/rsnapshot-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/rsnapshot-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/rsnapshot-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/rsnapshot-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/rsnapshot-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/rsnapshot-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/17233/badge)](https://www.bestpractices.dev/projects/17233)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Frsnapshot%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/rsnapshot-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Frsnapshot%2Fsupply-chain.json)](https://github.com/dgcosenza/rsnapshot-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Frsnapshot%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/rsnapshot-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/rsnapshot-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/rsnapshot-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/rsnapshot-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/rsnapshot-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/rsnapshot-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/rsnapshot-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/rsnapshot-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/rsnapshot-docker?label=version&logo=github)](https://github.com/dgcosenza/rsnapshot-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/rsnapshot-docker?label=released&logo=github)](https://github.com/dgcosenza/rsnapshot-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/rsnapshot-docker?logo=github)](https://github.com/dgcosenza/rsnapshot-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/rsnapshot?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/rsnapshot)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/rsnapshot/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/rsnapshot)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/rsnapshot-docker/pkgs/container/rsnapshot)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/rsnapshot-docker/blob/main/LICENSE)
[![Upstream License](https://img.shields.io/badge/upstream-GPL--2.0--or--later-green?logo=opensourceinitiative&logoColor=white)](https://github.com/rsnapshot/rsnapshot/blob/master/COPYING)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/rsnapshot-docker?logo=github)](https://github.com/dgcosenza/rsnapshot-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

> **What it is for (Cloud, Docs & Files):** Automated incremental filesystem backup utility built on rsync and hard links to store space-efficient hourly, daily, weekly, and monthly snapshots.

A hardened, rootless, read-only-rootfs **rsnapshot** incremental filesystem snapshot backup container built on **Debian 13 (`trixie-slim`)**. Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/rsnapshot`](https://hub.docker.com/r/dgcosenza/rsnapshot)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/rsnapshot`](https://github.com/dgcosenza/rsnapshot-docker/pkgs/container/rsnapshot) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/rsnapshot`](https://gitlab.com/dgcosenza/containers/container_registry/13089875) (identical signed digest)
- **Source Repository:** [`dgcosenza/rsnapshot-docker`](https://github.com/dgcosenza/rsnapshot-docker)

## Overview

`dgcosenza/rsnapshot` packages `rsnapshot` (`1.5.1`), `rsync`, and `openssh-client` on Debian 13 (`trixie-slim`). It runs as non-root **UID/GID `1000:1000`** under `tini` PID 1 with `read_only: true` and `cap_drop: [ALL]`, supports custom `/config/rsnapshot.conf` or automatic tab-separated configuration generation for `/source` -> `/snapshots`, and verifies both `rsnapshot configtest` and snapshot heartbeat status in its `HEALTHCHECK`.

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| rsnapshot | `1.5.1` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Uncompressed size (per arch) | `amd64: 47.6 MB, arm64: 164.9 MB` |
| Last verified build (UTC) | `2027-01-01` |
| Published multi-arch digest | `dgcosenza/rsnapshot@sha256:be59770d96c8f9d536d9863512b5abd140dfe1c8d630b2dc5ef51d76f13a2cee` |
| GHCR mirror | `ghcr.io/dgcosenza/rsnapshot@sha256:be59770d96c8f9d536d9863512b5abd140dfe1c8d630b2dc5ef51d76f13a2cee` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/rsnapshot@sha256:be59770d96c8f9d536d9863512b5abd140dfe1c8d630b2dc5ef51d76f13a2cee` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (26 upstream-unfixed) |
<!-- versions:end -->

## Supported Tags

Identical signed multi-arch digests are published to **Docker Hub** (`dgcosenza/rsnapshot`), **GHCR** (`ghcr.io/dgcosenza/rsnapshot`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/rsnapshot`).

| Tag | Policy | Description |
| --- | --- | --- |
| `latest` | Moving | Latest verified multi-arch build passing all CVE, Dive, and smoke gates. |
| `<version>` (e.g. `1.5.1`) | Moving | Latest verified build for that upstream release. |
| `<version>-<YYYYMMDD>` | **Immutable** | Date-stamped daily security rebuild. |
| `sha-<short>` | **Immutable** | Git commit tag from this repository. |

Pin production deployments by immutable digest: `dgcosenza/rsnapshot@sha256:<digest>` or `ghcr.io/dgcosenza/rsnapshot@sha256:<digest>`.

**Retention policy:** Floating/series tags (`latest`, version series) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays - see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).
## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Native x86_64 build, smoke test, Dive >= 95%, Trivy + Grype 0 fixable CVEs, Cosign OIDC, SLSA L3. |
| `linux/arm64` | **Published & natively tested** | Native ARM64 build, smoke test, Dive >= 95%, Trivy + Grype 0 fixable CVEs, Cosign OIDC, SLSA L3. |

## Quick Start

> **Volume ownership note:** `docker-compose.example.yml` defaults to a named Docker volume so non-root runtime permissions (`1000:1000`) are initialized automatically; if switching to a host bind mount, pre-create the directory owned by `1000:1000` before `docker compose up -d`.

```bash
docker run -d --name rsnapshot --restart unless-stopped \
  --read-only --tmpfs /tmp:uid=1000,gid=1000 \
  --cap-drop ALL --security-opt no-new-privileges:true \
  -v rsnapshot_source:/source:ro \
  -v rsnapshot_snapshots:/snapshots \
  -e RSNAPSHOT_INTERVAL=3600 \
  dgcosenza/rsnapshot:latest
```

## Compose Example

See [`docker-compose.example.yml`](https://github.com/dgcosenza/rsnapshot-docker/blob/main/docker-compose.example.yml):

```yaml
services:
  rsnapshot:
    image: dgcosenza/rsnapshot:latest
    container_name: rsnapshot
    restart: unless-stopped
    read_only: true
    cap_drop:
      - ALL
    security_opt:
      - no-new-privileges:true
    tmpfs:
      - /tmp:uid=1000,gid=1000
    environment:
      TZ: "Etc/UTC"
      RSNAPSHOT_INTERVAL: "3600"
      RSNAPSHOT_LEVEL: "alpha"
      RETAIN_ALPHA: "6"
      RETAIN_BETA: "7"
      RETAIN_GAMMA: "4"
    volumes:
      - rsnapshot_config:/config
      - rsnapshot_source:/source:ro
      - rsnapshot_snapshots:/snapshots

volumes:
  rsnapshot_config:
  rsnapshot_source:
  rsnapshot_snapshots:
```

## Configuration

| Variable | Default | Description |
| --- | --- | --- |
| `RSNAPSHOT_INTERVAL` | `3600` | Interval in seconds between scheduled snapshot runs (`>= 10`). |
| `RSNAPSHOT_LEVEL` | `alpha` | Retain level executed on each scheduled run (`alpha`, `beta`, `gamma`). |
| `RETAIN_ALPHA` | `6` | Number of `alpha` snapshots retained when auto-generating `rsnapshot.conf`. |
| `RETAIN_BETA` | `7` | Number of `beta` snapshots retained. |
| `RETAIN_GAMMA` | `4` | Number of `gamma` snapshots retained. |
| `TZ` | `Etc/UTC` | Container timezone. |

**Ports:** None (local volume or outbound SSH/rsync only). **Volumes:** `/config` (optional custom `rsnapshot.conf`), `/source` (read-only backup source), `/snapshots` (snapshot destination). **User:** `rsnapshot` (`UID/GID 1000:1000`). **PID 1:** `tini`.

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
  CMD ["/usr/local/bin/rsnapshot-healthcheck"]
```

Verifies the scheduler PID is alive, `rsnapshot configtest` succeeds against the active config, and `/tmp/rsnapshot.state` reports `status=OK`.

## Custom `rsnapshot.conf` & One-Shot CLI Mode

1. Place a tab-delimited `rsnapshot.conf` at `/config/rsnapshot.conf` to override the auto-generated `/source` -> `/snapshots` policy.
2. Run one-shot commands directly: `docker run --rm dgcosenza/rsnapshot:latest configtest`.

## Supply-Chain Verification

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/rsnapshot-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/rsnapshot:latest

# Identical signed digests are also verifiable on Docker Hub (dgcosenza/rsnapshot:latest) and GitLab (registry.gitlab.com/dgcosenza/containers/rsnapshot:latest)

gh attestation verify oci://ghcr.io/dgcosenza/rsnapshot:latest --owner dgcosenza
```

## Security

- **0 fixable vulnerabilities of any severity:** Hard-gated in CI by **Trivy** (`UNKNOWN`–`CRITICAL`, `--ignore-unfixed`, exit 1) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) on both `amd64` and `arm64`.
- **Hardened runtime:** Runs under `tini` PID 1 with least-privilege capabilities and `no-new-privileges:true`.
- Report issues via [`SECURITY.md`](https://github.com/dgcosenza/rsnapshot-docker/blob/main/SECURITY.md).

## Build Locally

```bash
docker buildx build --platform linux/amd64 --load -t dgcosenza/rsnapshot:local .
./tests/smoke.sh dgcosenza/rsnapshot:local
```

## Update Policy

[`.github/workflows/daily.yml`](https://github.com/dgcosenza/rsnapshot-docker/blob/main/.github/workflows/daily.yml) runs daily at **05:17 UTC** with `--no-cache`: refreshes the `debian:13.8-slim` digest and OS security patches, runs smoke + Dive + Trivy + Grype gates on `amd64` and `arm64`, publishes identical Cosign-signed SLSA L3 digests to Docker Hub, GHCR, and GitLab Container Registry, creates a signed GitHub Release, syncs docs & Docker Hub overview, and manages a single `ci-failure` issue.

## Design Decisions

- **Rootless & read-only rootfs:** Runs as UID `1000:1000` without cron daemons or root privileges.
- **Tab-safe config generation & `configtest` gate:** Validates syntax before starting and on every healthcheck.

## License

Packaging, scripts, workflows, and documentation (`packaging: MIT`, `upstream: GPL-2.0-or-later`) are licensed under the [MIT License](https://github.com/dgcosenza/rsnapshot-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**. Third-party upstream notices: [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/rsnapshot-docker/blob/main/THIRD-PARTY-NOTICES.md).

## Credits

Maintained by **Daniel G. Cosenza from FNX Labs**. Upstream project: [rsnapshot/rsnapshot](https://github.com/rsnapshot/rsnapshot).
