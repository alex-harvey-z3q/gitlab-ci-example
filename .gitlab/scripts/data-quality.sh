#!/usr/bin/env bash

# Run a simple "data quality" task for the given environment.
# In a real system this might call a linter, validator, or external tool.

set -o errexit
set -o nounset
set -o pipefail

usage() {
  cat <<'EOF'
Usage: data-quality.sh -e ENV

Runs data-quality checks for the given environment.
Options:
  -e ENV   Target environment (e.g. dev, prod)
  -h       Show this help
EOF
  exit 1
}

get_opts() {
  local opt OPTIND OPTARG

  env=""
  while getopts ":he:" opt; do
    case "$opt" in
      h) usage ;;
      e) env="$OPTARG" ;;
     \?) usage ;;
    esac
  done

  shift "$((OPTIND-1))"

  if [[ -z "${env:-}" ]]; then
    echo "ERROR: -e ENV is required" >&2
    usage
  fi
}

run_checks() (
  set -x
  printf 'Environment: %s\n' "$env"
  # Placeholder for real checks
  echo "Data quality check 1: OK"
  echo "Data quality check 2: OK"
)

main() {
  get_opts "$@"
  run_checks
}

if [[ "$0" == "${BASH_SOURCE[0]}" ]]; then
  main "$@"
fi
