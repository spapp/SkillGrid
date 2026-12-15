#!/usr/bin/env bash
# Store build for SkillGrid v1: public content, locks on, release flags. Testing builds (plain `flutter build`) unlock everything.
set -euo pipefail
cd "$(dirname "$0")/.."

RELEASE_VERSION="${RELEASE_VERSION:-1}"
FLAGS=(--release --dart-define=UNLOCK_ALL=false --dart-define=RELEASE_VERSION="$RELEASE_VERSION")

python3 tool/prepare_content.py --public
python3 tool/prepare_content.py --check
flutter analyze --no-pub

case "${1:-all}" in
  android) flutter build appbundle "${FLAGS[@]}" ;;
  ios) flutter build ipa "${FLAGS[@]}" ;;
  apk) flutter build apk "${FLAGS[@]}" ;;
  all)
    flutter build appbundle "${FLAGS[@]}"
    flutter build ipa "${FLAGS[@]}"
    ;;
  *) echo "usage: tool/build_store.sh [android|ios|apk|all]" >&2; exit 2 ;;
esac
