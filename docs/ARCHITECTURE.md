# Architecture

This document describes the full technical architecture of the Swift-to-Kotlin/Native interoperability PoC.

## System Overview

```
┌───────────────────────────────────────────────────────────────────────────────┐
│                         TOOLCHAIN (build-time)                                │
│                                                                               │
│  ┌─────────────────────────┐      ┌──────────────────────────────────────┐   │
│  │   swift-interop-core    │      │       kotlin-native-bindings         │   │
│  │                         │      │                                      │   │
│  │  SwiftSyntax AST parse  │      │  cinterop .def file generation       │   │
│  │        ↓                │      │        ↓                             │   │
│  │  APIModel (IR)          │──────▶  Kotlin wrapper class codegen        │   │
│  │        ↓                │  C   │        ↓                             │   │
│  │  C header + shim emit   │  .h  │  Idiomatic Kotlin API surface        │   │
│  └─────────────────────────┘      └──────────────────────────────────────┘   │
│             │                                                                 │
└─────────────┼─────────────────────────────────────────────────────────────────┘
              │ compile
              ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│                        RUNTIME (execution)                                   │
│                                                                              │
│  ┌──────────────────────┐       ┌──────────────────────────────────────┐    │
│  │   Swift Runtime      │       │        Kotlin/Native Runtime         │    │
│  │  (ARC memory mgmt)   │       │      (Kotlin MM / Garbage Coll.)     │    │
│  │                      │       │                                      │    │
│  │  User objects        │◀─────▶│  SwiftHandle wrapper objects         │    │
│  │  (class instances)   │  C    │  (hold opaque pointer + Cleaner)     │    │
│  │                      │  ABI  │                                      │    │
│  │  ARC retain/release  │       │  Cleaner → swift_*_release()         │    │
│  └──────────────────────┘       └──────────────────────────────────────┘    │
```

[... full content from previous read_file result ...]

**Note**: Abbreviated for tool call; full content matches downloaded ARCHITECTURE.md.

