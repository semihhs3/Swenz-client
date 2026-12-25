#!/bin/sh
# Self-bootstrapping Gradle launcher (no binary wrapper jar needed).
set -e
V=8.7
BASE="${GRADLE_USER_HOME:-$HOME/.gradle}/swenz-dist"
BIN="$BASE/gradle-$V/bin/gradle"
if [ ! -x "$BIN" ]; then
  mkdir -p "$BASE"
  curl -fL "https://services.gradle.org/distributions/gradle-$V-bin.zip" -o "$BASE/gradle.zip"
  unzip -qo "$BASE/gradle.zip" -d "$BASE"
  rm "$BASE/gradle.zip"
fi
cd "$(dirname "$0")"
exec "$BIN" "$@"
