#!/usr/bin/env bash
# Compress each selected item into a .7z archive next to it.
# Called from Yazi's "open with" (compress7z opener); receives quoted paths.
set -u

for target in "$@"; do
  # Strip trailing slash so "Foo/" doesn't become "Foo..7z"
  name="${target%/}"
  out="${name}.7z"

  if [ -e "$out" ]; then
    echo "!! Skipping '$out' — already exists"
    continue
  fi

  echo ">> Compressing '$target' -> '$out'"
  if ! 7z a -t7z -mx=7 -mmt=on "$out" "$target"; then
    echo "!! Failed to compress '$target', removing partial archive"
    rm -f "$out"
  fi
done

echo
echo "Press Enter to close..."
read -r _
