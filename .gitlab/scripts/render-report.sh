#!/usr/bin/env bash

# Render a simple "report" for the given environment.
# In a real system this might generate HTML, PDFs, or metrics summaries.

set -o errexit
set -o nounset
set -o pipefail

usage() {
  cat <<'EOF'
Usage: render-report.sh -e ENV

Renders a report for the given environment.
Options:
  -e ENV   Target environment (e.g. dev, prod)
  -o PATH  Output directory (default: ./out)
  -h       Show this help
EOF
  exit 1
}

get_opts() {
  local opt OPTIND OPTARG

  env=""
  out_dir="./out"

  [ "$#" -eq 0 ] && usage

  while getopts ":he:o:" opt; do
    case "$opt" in
      h) usage ;;
      e) env="$OPTARG" ;;
      o) out_dir="$OPTARG" ;;
     \?) usage ;;
    esac
  done

  shift "$((OPTIND-1))"

  if [[ -z "${env:-}" ]]; then
    echo "ERROR: -e ENV is required" >&2
    usage
  fi
}

render_report() (
  set -x
  mkdir -p "$out_dir"
  local report_file="$out_dir"/report-"$env".txt
  {
    printf 'Report for environment: %s\n' "$env"
    printf 'Generated at: %s\n' "$(date -u +"%Y-%m-%dT%H:%M:%SZ")"
    echo
    echo "Summary:"
    echo "  - Placeholder metric A: 42"
    echo "  - Placeholder metric B: 3.14"
  } > "$report_file"
  echo "Report written to: $report_file"
)

main() {
  get_opts "$@"
  render_report
}

if [[ "$0" == "${BASH_SOURCE[0]}" ]]; then
  main "$@"
fi
