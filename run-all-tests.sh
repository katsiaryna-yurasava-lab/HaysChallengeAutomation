#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "=== Step 1: Running Playwright tests (hays-challenge-playwright) ==="
cd hays-challenge-playwright
npm ci
npx playwright install --with-deps
npx playwright test
cd "$SCRIPT_DIR"

echo ""
echo "=== Step 2: Running C# Selenium tests (HaysChallengeCSharpSelenium) ==="
cd HaysChallengeCSharpSelenium
dotnet test
cd "$SCRIPT_DIR"

echo ""
echo "=== All tests completed ==="
