#!/bin/bash
# generate.sh - Full codegen pipeline

set -e

echo "1. Run swift-interop-core scanner..."
cd ../swift-interop-core
swift run interop-scanner ../examples/UserService.swift --output ../bridge-runtime/include/bridge_UserService.h

echo "2. Build bridge-runtime..."
cd ../bridge-runtime
make

echo "3. Kotlin/Native cinterop &amp;&amp; build..."
cd ../kotlin-native-bindings
./gradlew generateKotlinNativeInterops
./gradlew build

echo "Pipeline complete!"

