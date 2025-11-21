#!/usr/bin/env bash

# Sync "assets" for the given environment.
# In a real system this might sync files to S3, a CDN, or another storage backend.

set -o errexit
set -o nounset
set -o pipefail

usage() {
  cat <<'EOF'
Usage: sync-assets.sh -e ENV

Syncs assets for the given environment.
Options:
  -e ENV      Target environment (e.g. dev, prod)
  -s SRC_DIR  Source directory (default: ./assets)
  -d DST_DIR  Destination directory (default: ./synced-assets/ENV)
  -h          Show this help
EOF
  exit 1
}

get_opts() {
  local opt OPTIND OPTARG

  env=""
  src_dir="./assets"
  dst_dir=""

  [ "$#" -eq 0 ] && usage

  while getopts ":he:s:d:" opt ; do
    case "$opt" in
      h) usage ;;
      e) env="$OPTARG" ;;
      s) src_dir="$OPTARG" ;;
      d) dst_dir="$OPTARG" ;;
     \?) usage ;;
    esac
  done

  shift "$((OPTIND-1))"

  if [[ -z "${env:-}" ]] ; then
    echo "ERROR: -e ENV is required" >&2
    usage
  fi

  if [[ -z "${dst_dir:-}" ]] ; then
    dst_dir=./synced-assets/"$env"
  fi
}

sync_assets() (
  set -x
  mkdir -p "$dst_dir"
  # In a real system you might use: rsync -av --delete "$src_dir"/ "$dst_dir"/
  # Here we just simulate the sync operation.
  echo "Simulating asset sync from '$src_dir' to '$dst_dir' for env '$env'"
)

main() {
  get_opts "$@"
  sync_assets
}

if [[ "$0" == "${BASH_SOURCE[0]}" ]] ; then
  main "$@"
fi
