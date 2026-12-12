#!/usr/bin/env bash
# Monta a ISO no seu computador (Mac com Docker Desktop, ou Linux com Docker).
#
#   scripts/builder.sh [edição]   monta a ISO (padrão: kde; leva uns 40 minutos na primeira vez)
#   scripts/builder.sh shell      abre um terminal dentro do ambiente de build
#
# A ISO pronta aparece em ~/Projetos/doors-os-debian-isos (mude com DOORS_ISOS=/outra/pasta).
# O sistema em construção fica num volume do Docker, não numa pasta do Mac: as pastas
# compartilhadas do Mac não aceitam os arquivos especiais de um sistema Linux.
set -euo pipefail
REPO=$(cd "$(dirname "$0")/.." && pwd)
ISOS=${DOORS_ISOS:-$HOME/Projetos/doors-os-debian-isos}
IMG=doors-debian-builder
mkdir -p "$ISOS"
docker build --platform linux/amd64 -t "$IMG" "$REPO/builder"
tty=""; [ -t 0 ] && tty="-it"
if [ "${1:-}" = shell ]; then cmd=(bash); else cmd=(bash /doors/repo/scripts/build.sh "${1:-kde}"); fi
exec docker run --rm $tty --privileged --platform linux/amd64 \
  -v "$REPO":/doors/repo:ro -v "$ISOS":/doors/isos -v doors-debian-build:/doors/build \
  "$IMG" "${cmd[@]}"
