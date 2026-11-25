#!/bin/bash
set -euo pipefail
cd -- "$(dirname -- "$0")"

target_args=()
case "${1:-native}" in
  native) ;;
  aarch64)
    target_args=(--target aarch64-unknown-linux-gnu)
    if [[ $(rustc -vV | sed -n 's/^host: //p') != aarch64-unknown-linux-gnu ]]; then
      target_args+=(-C linker=aarch64-linux-gnu-gcc)
    fi
    ;;
  *) echo "Usage: $0 [native|aarch64]" >&2; exit 2 ;;
esac

rustc --edition=2021 "${target_args[@]}" fluffinstall-srv.rs \
  -C opt-level=3 \
  -C lto=fat \
  -C codegen-units=1 \
  -C panic=abort \
  -C strip=symbols

