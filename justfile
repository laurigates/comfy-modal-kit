# List available recipes
default:
    @just --list

# Everything CI runs
check: typecheck build lint knip coverage

# Bundled ESM and declarations into dist/
build:
    bun run build

# Typecheck without emitting
typecheck:
    bun run typecheck

# Run the tests
test *args:
    bun run test {{args}}

# Run the tests with coverage; fails below the thresholds in vitest.config.js
coverage:
    bun run test:coverage

# Check lint, formatting and shell scripts; changes nothing
lint:
    bun run lint
    shellcheck scripts/comfy-compat/*.sh

# Fix lint findings and format
format:
    bunx --no-install biome check --write

# Find unused exports and dependencies
knip:
    bun run knip

# Remove build and coverage output
clean:
    rm -rf dist coverage
