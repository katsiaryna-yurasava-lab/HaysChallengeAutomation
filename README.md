# Hays Challenge

This repository contains two test suites:

- **hays-challenge-playwright** – Playwright (Node.js) tests
- **HaysChallengeCSharpSelenium** – C# Selenium (NUnit) tests

## Running all tests with the bash script

The `run-all-tests.sh` script runs both test suites in order:

1. Playwright tests (install dependencies, install browsers, then run tests)
2. C# Selenium tests (`dotnet test`)

### Prerequisites

- **Node.js** (LTS) and **npm** – for Playwright tests
- **.NET SDK** – for C# Selenium tests
- A **Bash** environment to execute the script

### How to run

From the repository root (`HaysChallenge`), run:

```bash
bash run-all-tests.sh
```

Or make the script executable and run it directly:

```bash
chmod +x run-all-tests.sh
./run-all-tests.sh
```

### On Windows

Use one of these:

- **Git Bash** (if Git for Windows is installed): open Git Bash, `cd` to the repo root, then run `bash run-all-tests.sh`
- **WSL (Windows Subsystem for Linux)**: open a WSL terminal, navigate to the repo (e.g. under `/mnt/d/2026/HaysChallenge`), then run `bash run-all-tests.sh`

### Behaviour

- The script stops on the first failing step (`set -e`).
- It uses the directory where the script lives as the working root, so you can run it from any directory by calling it with a path, e.g. `bash /path/to/HaysChallenge/run-all-tests.sh`.

## Running tests individually

- **Playwright:** `cd hays-challenge-playwright` then `npm ci`, `npx playwright install --with-deps`, and `npx playwright test`
- **C# Selenium:** `cd HaysChallengeCSharpSelenium` then `dotnet test`

See each project’s own README for more details.
