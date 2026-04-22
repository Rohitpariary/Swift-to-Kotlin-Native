# Contributing

Thank you for your interest in this project! This is a GSoC 2026 research PoC under JetBrains. Contributions, feedback, and issue reports are all welcome.

## Development Setup

### Requirements

- macOS 13+ (Apple Silicon or Intel)
- Xcode 15.2+ with Swift 5.9+
- Kotlin 2.0+, Gradle 8.5+
- Python 3.11+ (for test scripts)

### Clone and build

```bash
git clone https://github.com/your-username/swift-kotlin-interop
cd swift-kotlin-interop

# Build swift-interop-core
cd swift-interop-core
swift build

# Build bridge-runtime
cd ../bridge-runtime
make

# Build kotlin-native-bindings
cd ../kotlin-native-bindings
./gradlew build
```

### Run all tests

```bash
./scripts/validate.sh
```

## Contribution Guidelines

### Opening issues

Before opening an issue, please search existing issues. When reporting a bug, include:
- macOS and Xcode version
- The Swift source file being processed (or a minimal reproduction)
- The full error output

### Pull requests

1. Fork the repository and create a branch from `main`.
2. Keep PRs focused — one logical change per PR.
3. Include tests for any new functionality.
4. Run `./scripts/validate.sh` before submitting.
5. Update documentation if you change any public interfaces.

### Code style

- Swift: follow Swift API Design Guidelines; 4-space indent
- Kotlin: follow Kotlin coding conventions; 4-space indent
- C headers: annotate every function with a lifecycle comment (who retains, who releases)

