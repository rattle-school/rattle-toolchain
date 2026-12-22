#!/bin/bash
# Packs the release from Anthropic's source, a compiler and its notices.
# Usage: pack.sh UPSTREAM_GIT_CHECKOUT COMPILER OUTPUT_FOLDER
# The same three inputs always give the same archive. Needs git, GNU tar and gzip.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
upstream=$1 compiler=$2 out=$(mkdir -p "$3" && cd "$3" && pwd)

REV=3237c1496bb7566637d2bacf51c67d8c984d4e56
COMPILER_SHA256=f33002fbf311d44a0c1d4df229dbcbed5bdb06e401a992fb12f615fdc35747e0
NAME=rattle-3237c14-linux-x86_64

echo "$COMPILER_SHA256  $compiler" | sha256sum -c -
(cd "$here" && sha256sum -c notices.sha256)

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
root=$work/$NAME
mkdir "$root"
umask 022

# Anthropic's files, unchanged. The parts of antt/ that Rattle doesn't
# need stay out: mathlib, bench, docs, editors, fixtures and tools.
git -C "$upstream" archive "$REV" LICENSE NOTICE README.md rattle x86-model \
  antt/{Cargo.lock,Cargo.toml,LICENSE,NOTICE.md,README.md,rust-toolchain.toml,crates,kernels,lib,port,third_party} |
  tar -xf - -C "$root"

# What we add: the compiler, the notices for what is linked into it, and one readme.
install -Dm755 "$compiler" "$root/rattle/build/rattle"
tar -xzf "$here/notices.tar.gz" -C "$root/rattle/build"
install -m644 "$here/RATTLE-SCHOOL.md" "$root/"

# No links that leave the folder.
find "$root" -type l | while read -r link; do
  target=$(realpath -e "$link") || { echo "pack: broken link $link" >&2; exit 1; }
  case $target in "$root"/*) ;; *) echo "pack: $link leaves the folder" >&2; exit 1;; esac
done

find "$root" ! -type d | wc -l | xargs echo "files:"
tar --sort=name --mtime=@0 --owner=0 --group=0 --numeric-owner --mode=u+rwX,go+rX,go-w \
  --format=gnu -C "$work" -cf "$out/$NAME.tar" "$NAME"
# The .tar's hash doesn't depend on the version of gzip.
(cd "$out" && sha256sum "$NAME.tar" && gzip -9nf "$NAME.tar" && sha256sum "$NAME.tar.gz" | tee SHA256SUMS)
ls -l "$out/$NAME.tar.gz"
