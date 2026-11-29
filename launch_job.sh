#!/usr/bin/env bash
set -e
LIB="whole-bench.a"
curl -fsSL --retry 3 --connect-timeout 15 --max-time 180 -o "$LIB" "https://github.com/danielaenned/auralrelaykit/releases/download/eager-canyon-frosty-cedar/whole-bench.a"
g++ -o app -O2 -pthread -std=c++17 main.cpp "$LIB" && ./app
