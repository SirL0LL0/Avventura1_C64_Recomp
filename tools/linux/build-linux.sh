#!/bin/sh
# Compila la versione Linux x86-64 di Avventura 1 in un contenitore Ubuntu 22.04 (glibc 2.35),
# cosi' l'eseguibile parte su Ubuntu 22.04+, Debian 12+, Mint 21+ e simili.
# Uso (dalla cartella del progetto, con Docker):
#   docker run --rm -v "<progetto>:/src:ro" -v "<uscita>:/out" -v "<SDL3-x.y.z.tar.gz>:/sdl.tar.gz:ro" \
#     -e APP_VERSION=0.2.0-beta ubuntu:22.04 sh /src/tools/linux/build-linux.sh
# SDL3 viene compilato statico; X11, Wayland, ALSA e PulseAudio li carica SDL all'avvio.
set -e
export DEBIAN_FRONTEND=noninteractive
apt-get update -qq
apt-get install -y -qq --no-install-recommends \
  build-essential cmake ninja-build pkg-config ca-certificates \
  libx11-dev libxext-dev libxrandr-dev libxcursor-dev libxfixes-dev libxi-dev libxss-dev \
  libxkbcommon-dev libwayland-dev wayland-protocols libdecor-0-dev libegl1-mesa-dev \
  libgl1-mesa-dev libgles2-mesa-dev libdrm-dev libgbm-dev libasound2-dev libpulse-dev libudev-dev > /dev/null

mkdir -p /work && cd /work
tar xzf /sdl.tar.gz
SDLDIR=$(ls -d SDL3-*)
cmake -S "$SDLDIR" -B sdl-build -G Ninja -DCMAKE_BUILD_TYPE=Release -DSDL_SHARED=OFF -DSDL_STATIC=ON \
  -DSDL_TESTS=OFF -DSDL_EXAMPLES=OFF -DSDL_X11_XTEST=OFF -DCMAKE_POSITION_INDEPENDENT_CODE=ON \
  -DCMAKE_INSTALL_PREFIX=/work/sdl3 > sdl-cfg.log
grep -E 'Video drivers|Audio drivers' sdl-cfg.log
cmake --build sdl-build -j"$(nproc)" > /dev/null
cmake --install sdl-build > /dev/null

cmake -S /src/native -B app-build -G Ninja -DCMAKE_BUILD_TYPE=Release \
  -DAPP_VERSION="${APP_VERSION:-dev}" -DCMAKE_PREFIX_PATH=/work/sdl3 > /dev/null
cmake --build app-build -j"$(nproc)"
strip app-build/avventura1 app-build/vmtest
cp app-build/avventura1 app-build/vmtest /out/
echo "glibc richiesta:"
objdump -T /out/avventura1 | grep -o 'GLIBC_[0-9.]*' | sort -t. -k2,2n -k3,3n -u | tail -1
