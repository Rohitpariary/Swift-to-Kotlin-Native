#!/bin/bash
# validate.sh - Smoke test pipeline

set -e

echo "Building swift-interop-core..."
cd ../swift-interop-core &amp;&amp; swift build

echo "Building bridge-runtime..."
cd ../bridge-runtime &amp;&amp; make

echo "Building kotlin-native-bindings..."
cd ../kotlin-native-bindings &amp;&amp; ./gradlew test

echo "All tests passed!"

