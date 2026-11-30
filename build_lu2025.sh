#!/usr/bin/env bash
# Build Lu et al. (Electronics 2025, commit e41c6185) on Linux with zero algorithm changes.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
JOBS="${1:-4}"

env -u CFLAGS -u CXXFLAGS -u CPPFLAGS -u LDFLAGS -u CC -u CXX CCACHE_DISABLE=1 \
  make -C "$SCRIPT_DIR/zinterface/abcorig" -j"$JOBS" \
    CC=/usr/bin/gcc CXX=/usr/bin/g++ \
    ABC_USE_NAMESPACE=pabc \
    ABC_USE_NO_READLINE=1 \
    ABC_MAKE_NO_DEPS=1 \
    OPTFLAGS="-O2" \
    INCLUDES="-Isrc -I../../include -I../../kitty/include -I../../syrup -I../../glucose -I../../satoko -I../../abc -DDISABLE_NAUTY" \
    LDFLAGS="-Wl,--allow-multiple-definition -lz"
