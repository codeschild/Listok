#!/bin/bash
# Собирает файлы из кусков до 50 МБ и сверяет каждый по SHA-256.
set -euo pipefail
cd "$(dirname "$0")"
mkdir files
while read -r _ name; do cat "parts/$name".* > "files/$name"; done < SHA256SUMS
(cd files && sha256sum -c ../SHA256SUMS)
cp SHA256SUMS LICENSE.txt files/
