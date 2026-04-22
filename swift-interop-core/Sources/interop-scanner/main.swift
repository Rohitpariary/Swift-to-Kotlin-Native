// main.swift - Stub scanner CLI

import Foundation
import SwiftSyntax
import SwiftSyntaxParser

// Stub: Parse input Swift file → emit C header
print("Stub scanner: Would parse \\(CommandLine.arguments[1]) and emit C header")
print("TODO: Implement APIModel + CodeGen")

// Copy example output for demo
let stubHeader = """
SwiftHandle* swift_UserService_init(void);
[...]"""
try! stubHeader.write(toFile: "/dev/stdout", atomically: true, encoding: .utf8)

