#!/bin/sh
set -eu

cd "$(dirname "$0")"
if [ "$#" -ne 1 ] || [ ! -f "examples/$1/src/main.rt" ]; then
  echo "Usage: $0 01-hello-world" >&2
  exit 1
fi

# Compile the standard library from the sources bundled with the image.
docker run --rm --platform linux/amd64 \
  -v "$PWD/examples:/examples:ro" \
  dmitriiz/rattle bash -c '
  rattle build --unproved --crate-name example --output /tmp/example \
    --library-crates core,os,access,heap,global,alloc,std \
    core=library/core/src/lib.rt \
    os=library/os/src/lib.rt,core \
    access=library/access/src/lib.rt,core,os \
    heap=library/heap/src/lib.rt,core,access,os \
    global=library/global/src/lib.rt,core \
    alloc=library/alloc/src/lib.rt,core,global \
    std=library/std/src/lib.rt,core,access,alloc,global,heap,os \
    "example=/examples/$1/src/main.rt,core,std" &&
  /tmp/example
' bash "$1"
