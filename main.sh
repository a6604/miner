#!/bin/bash
sudo apt update && sudo apt upgrade -y
sudo apt install git build-essential cmake libuv1-dev libssl-dev libhwloc-dev -y
git clone https://github.com/xmrig/xmrig.git
cd xmrig
mkdir build && cd build
cmake ..
make -j$(nproc)
./xmrig -o pool.supportxmr.com:3333 -u 4AAGSM32zq3A4YvzLkFgNLRfPCZHCxDf5XgA4wvneLmAENkL39Bqapx4HtWgHZ6vy1AYm2U1LbUkD2FbLoJ32qKHGTEo472 -p x --threads=$(nproc)
