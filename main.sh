#!/bin/bash
sudo apt update && sudo apt upgrade -y
sudo apt install git build-essential cmake libuv1-dev libssl-dev libhwloc-dev -y
git clone https://github.com/xmrig/xmrig.git
cd xmrig
mkdir build && cd build
cmake ..
make -j$(nproc)
./xmrig -o pool.supportxmr.com:3333 -u YOUR_XMR_WALLET -p x --threads=$(nproc)
