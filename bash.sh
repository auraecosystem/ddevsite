#!/bin/bash
set -euo pipefail

scan_status=0
brew vulns --json > homebrew-vulns.json 2> homebrew-vulns.stderr || scan_status=$?
printf '%s\n' "${scan_status}" > homebrew-vulns.status
exit "${scan_status}"
brew vulns --json --severity=high --fix-available