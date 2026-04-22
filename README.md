# swift-kotlin-interop

> **Proof of Concept** — Swift-to-Kotlin/Native interoperability via a C ABI bridge layer.

> GSoC 2026 project under [JetBrains](https://www.jetbrains.com) | Mentor: Artem Olkov

[![GSoC 2026](https://img.shields.io/badge/GSoC-2026-orange?logo=google&logoColor=white)](https://summerofcode.withgoogle.com)
[![JetBrains](https://img.shields.io/badge/org-JetBrains-black?logo=jetbrains)](https://www.jetbrains.com)
[![Swift](https://img.shields.io/badge/Swift-5.9+-orange?logo=swift&logoColor=white)](https://swift.org)
[![Kotlin](https://img.shields.io/badge/Kotlin-2.0+-purple?logo=kotlin&logoColor=white)](https://kotlinlang.org)
[![License](https://img.shields.io/badge/license-Apache%202.0-blue)](LICENSE)

## Overview

Modern mobile and multiplatform projects frequently span both Apple ecosystems (where Swift dominates) and shared Kotlin Multiplatform logic. Today, bridging these two runtimes requires routing through Objective-C headers, losing Swift-native types, and writing extensive glue code by hand.

This project builds a **proof-of-concept pipeline** that allows Kotlin/Native code to directly consume Swift APIs — with automatic type mapping, memory-safe ownership bridging, and a code-generation toolchain.

```
┌─────────────────────────────────────────────────────────────────┐
│  Swift API                                                        │
│  class UserService { func getUser(id: Int) -> User? { ... } }   │
└───────────────────────┬─────────────────────────────────────────┘
                        │  swift-interop-core generates ↓
┌───────────────────────▼─────────────────────────────────────────┐
│  C ABI Bridge  (bridge-runtime)                                   │
│  extern "C" SwiftHandle* swift_UserService_getUser(int64_t id)  │
└───────────────────────┬─────────────────────────────────────────┘
                        │  kotlin-native-bindings generates ↓
┌───────────────────────▼─────────────────────────────────────────┐
│  Kotlin/Native  (kotlin-native-bindings)                         │
│  val service = UserService(); val user = service.getUser(42)    │
└─────────────────────────────────────────────────────────────────┘
```

## Repository Structure

```
swift-kotlin-interop/
├── swift-interop-core/        # Swift-side: API scanning + C shim generation
├── bridge-runtime/            # C ABI glue layer (compiled to .dylib/.a)
├── kotlin-native-bindings/    # Kotlin/Native: cinterop + idiomatic wrappers
├── examples/
├── tests/
├── docs/
├── scripts/
├── CONTRIBUTING.md
└── README.md
```

## Quick Start

### Prerequisites

- macOS 14+ (Sonoma) or macOS 13+ with Xcode 15+
- Swift 5.9+
- Kotlin 2.0+, Gradle 8.5+

### Windows Setup (Syntax validation)

```powershell
# Run Windows validation
. \scripts\validate_win.ps1

# (JDK17+ needed for Gradle)
```

### Full Build (macOS)

```bash
# Step 1: Generate C bridge from Swift API
./scripts/generate.sh examples/UserService.swift

# Step 2: Build bridge
cd bridge-runtime && make

# Step 3: Run Kotlin/Native
cd ../kotlin-native-bindings && ./gradlew test
```

## Technical Approach

See [ARCHITECTURE.md](docs/ARCHITECTURE.md), [DESIGN_DECISIONS.md](docs/DESIGN_DECISIONS.md).

## Status

| Component | Status |
|---|---|
| API Scanner | ✅ Setup complete (Windows validated) |
| C Bridge | ✅ Setup complete (Windows validated) |
| Kotlin Bindings | ✅ Setup complete (Windows validated) |

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

Apache 2.0.

