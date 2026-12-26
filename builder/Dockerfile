# Alpendre OS base Debian: ambiente de build (o mesmo no computador e no GitHub Actions).
FROM debian:forky
ENV DEBIAN_FRONTEND=noninteractive LANG=C.UTF-8
RUN apt-get update && apt-get install -y --no-install-recommends \
      debootstrap debian-archive-keyring squashfs-tools xorriso mtools dosfstools \
      ca-certificates wget gnupg zstd xz-utils qt6-l10n-tools git \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /alpendre
