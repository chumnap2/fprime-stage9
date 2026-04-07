#!/usr/bin/env bash
set -e

echo "===================================="
echo " Stage9 FPrime Restore Script"
echo "===================================="

WORKSPACE=~/fprime_stage9_clean

cd $WORKSPACE

echo "[1/4] Removing old build directory..."
rm -rf build-fprime-automatic-native

echo "[2/4] Generating FPrime CMake configuration..."
fprime-util generate

echo "[3/4] Building full system..."
fprime-util build

echo "[4/4] Done."
echo "===================================="
echo " Restore complete - system is clean"
echo "===================================="
