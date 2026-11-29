#!/bin/sh
set -eu

rm -rf build
mkdir build
cmake -S . -B build
cd build
make
