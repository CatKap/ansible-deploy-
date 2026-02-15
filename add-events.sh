#!/usr/bin/env bash

# =========================
# CONFIG
# =========================
HOST="https://api-oks.rewrd.ru/meets/events/new"
EVENTS_COUNT=3
#TOKEN="a"
TOKEN="eyJhbGciOiJSUzI1NiIsImtpZCI6IlRMYzVqU3dnMTBVIiwidHlwIjoiSldUIn0.eyJ1c2VyX2lkIjoxLCJlbWFpbCI6ImpvaG4uZG9lQGV4YW1wbGUuY29tIiwiaXNzIjoicHN5Y2hvLWF1dGgiLCJzdWIiOiIxIiwiZXhwIjoxNzcwMzQ1NzgyLCJpYXQiOjE3NzAzMjA1ODJ9.eHSHR6-3Vehrk6_hG3xxjDuHRJ1CyDcqF0SkVPoOwW1KVYR_y97OmRxl-qGiYJaBivExcY5or5dszCQ3tGtT9TOSTBVfTN5GQVKQuJ4bFOtyqC90pBuVXmdCd027OxwpBh7mO1-EGB_XUJFBLzW5HXnA4RYmgMh1_RI1MI55XYb0HfF-5X3nZ5JmbeM3xA-S2oHbn9FteJtMxFXa2Y5BBBENijmB9WyMsCdz0TZYZPp3ujCFwihTfFjkp-MJjXswPlNSNrbvuJ2Ej7N6uZuwObuv9Ip4XbhMxXlKaQV9buCCqqdpS9XLLRgD7JDvjZrEWHHwAcTXj65RLP__kM-c3g"

# =========================
# SCRIPT
# =========================
for ((i=1; i<=EVENTS_COUNT; i++)); do
  TIME=$(date -u +"%Y-%m-%dT%H:%M:%SZ")

  echo "Creating test event #$i"
  echo "$HOST"
  curl -s -X POST "$HOST" \
    -H "Content-Type: application/json" \
    -H "Authorization: Bearer $TOKEN"\
    -d "{
      \"name\": \"Meeting of psychopaths #$i\",
      \"desc\": \"Everyone will be pressured!\",
      \"ctg\": \"BestCath\",
      \"time\": \"$TIME\"
    }"

  echo
done

