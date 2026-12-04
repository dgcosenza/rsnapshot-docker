# syntax=docker/dockerfile:1.7

ARG DEBIAN_BASE=debian:13.8-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0
ARG RSNAPSHOT_VERSION=1.5.1

FROM ${DEBIAN_BASE} AS runtime-root

ARG RSNAPSHOT_VERSION
ARG BUILD_DATE=unknown
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/rsnapshot-docker"
ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
    && apt-get -y upgrade \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        openssh-client \
        rsnapshot \
        rsync \
        tini \
        tzdata \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* \
    && groupadd --gid 1000 rsnapshot \
    && useradd --uid 1000 --gid 1000 --home-dir /config --shell /usr/sbin/nologin --create-home rsnapshot \
    && mkdir -p /config /source /snapshots /tmp \
    && chown -R 1000:1000 /config /source /snapshots

COPY --chmod=0755 scripts/entrypoint.sh /usr/local/bin/rsnapshot-entrypoint
COPY --chmod=0755 scripts/healthcheck.sh /usr/local/bin/rsnapshot-healthcheck

# ---- Final stage: flattened rootfs (zero base-upgrade waste in Dive) ----
FROM scratch AS runtime

ARG RSNAPSHOT_VERSION
ARG BUILD_DATE=unknown
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/rsnapshot-docker"

# hadolint ignore=DL3067
COPY --from=runtime-root / /

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

ENV TZ=Etc/UTC \
    RSNAPSHOT_INTERVAL=3600 \
    RSNAPSHOT_LEVEL=alpha \
    RETAIN_ALPHA=6 \
    RETAIN_BETA=7 \
    RETAIN_GAMMA=4

VOLUME ["/config", "/source", "/snapshots"]

USER 1000:1000

HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
    CMD ["/usr/local/bin/rsnapshot-healthcheck"]

ENTRYPOINT ["/usr/bin/tini", "--", "/usr/local/bin/rsnapshot-entrypoint"]

LABEL org.opencontainers.image.title="rsnapshot Backup Scheduler (Debian 13)" \
      org.opencontainers.image.description="Hardened, rootless multi-arch rsnapshot filesystem snapshot backup container on Debian 13 (trixie-slim) with 0 fixable CVEs, maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/rsnapshot" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${RSNAPSHOT_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${BUILD_DATE}" \
      org.opencontainers.image.licenses="GPL-2.0-or-later AND MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      io.github.dgcosenza.rsnapshot.upstream_version="${RSNAPSHOT_VERSION}"
