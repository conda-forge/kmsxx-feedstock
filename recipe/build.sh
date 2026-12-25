#!/bin/bash
set -ex

# The Python bindings are only packaged in the pykms output. The libkmsxx output
# has no python or pybind11 in host, so building them there made meson download
# its own copy of pybind11.
if [[ "${PKG_NAME}" == "pykms" ]]; then
  pykms=enabled
else
  pykms=disabled
fi

meson setup build \
  --prefix=$PREFIX \
  --libdir=lib \
  --wrap-mode=nofallback \
  -Dpykms=${pykms} \
  -Dlibutils=true \
  -Dutils=true \
  -Dkmscube=false \
  -Domap=auto \
  --buildtype=release

ninja -C build
ninja -C build install
