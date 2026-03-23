#!/bin/bash
# verify-sources.sh — Check if a markdown file contains SVP-compliant source citations
# Usage: bash verify-sources.sh <file.md>
#
# Checks:
# 1. Sources table exists
# 2. URLs are present
# 3. Dates are present
# 4. Confidence ratings exist
# 5. UNVERIFIED flags for any unsourced claims

FILE="$1"

if [ -z "$FILE" ]; then
    echo "Usage: verify-sources.sh <file.md>"
    exit 1
fi

if [ ! -f "$FILE" ]; then
    echo "ERROR: File not found: $FILE"
    exit 1
fi

ISSUES=0

# Check for Sources section
if ! grep -qi "## Sources" "$FILE"; then
    echo "❌ MISSING: No '## Sources' section found"
    ISSUES=$((ISSUES + 1))
else
    echo "✅ Sources section found"
fi

# Check for URLs in sources
URL_COUNT=$(grep -cE 'https?://' "$FILE")
if [ "$URL_COUNT" -eq 0 ]; then
    echo "❌ MISSING: No URLs found in document"
    ISSUES=$((ISSUES + 1))
else
    echo "✅ Found $URL_COUNT URLs"
fi

# Check for date patterns (YYYY-MM-DD)
DATE_COUNT=$(grep -cE '[0-9]{4}-[0-9]{2}-[0-9]{2}' "$FILE")
if [ "$DATE_COUNT" -eq 0 ]; then
    echo "❌ MISSING: No dates (YYYY-MM-DD format) found"
    ISSUES=$((ISSUES + 1))
else
    echo "✅ Found $DATE_COUNT date references"
fi

# Check for confidence ratings
CONF_COUNT=$(grep -ciE 'HIGH|MEDIUM|MED|LOW' "$FILE")
if [ "$CONF_COUNT" -eq 0 ]; then
    echo "⚠️  WARNING: No confidence ratings (HIGH/MEDIUM/LOW) found"
    ISSUES=$((ISSUES + 1))
else
    echo "✅ Found $CONF_COUNT confidence ratings"
fi

# Check for UNVERIFIED flags
UNVERIFIED=$(grep -ci 'UNVERIFIED' "$FILE")
if [ "$UNVERIFIED" -gt 0 ]; then
    echo "ℹ️  Note: $UNVERIFIED UNVERIFIED items flagged (this is good practice)"
fi

# Check for Data Freshness header
if grep -qi "Data Freshness" "$FILE"; then
    echo "✅ Data Freshness header found"
else
    echo "⚠️  WARNING: No 'Data Freshness' header found"
fi

echo ""
if [ "$ISSUES" -eq 0 ]; then
    echo "✅ SVP COMPLIANT — All checks passed"
    exit 0
else
    echo "⚠️  SVP ISSUES: $ISSUES checks failed"
    exit 1
fi
