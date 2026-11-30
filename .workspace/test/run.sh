#!/usr/bin/env bash
set -euo pipefail

dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$dir/../.."
for test in "$dir"/*.lua "$dir"/smoke/*.lua; do
    case "$(basename "$test")" in harness.lua | kora_core_test.lua) continue ;; esac
    echo "== $test"
    "${LUA:-lua}" "$test"
done
