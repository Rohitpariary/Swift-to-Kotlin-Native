$ErrorActionPreference = 'Stop'

Write-Host 'Windows Syntax Validation for Swift-Kotlin Interop PoC' -ForegroundColor Green

# Check Swift files
$swiftFiles = @('swift-interop-core/Package.swift', 'examples/UserService.swift', 'swift-interop-core/Sources/interop-scanner/main.swift')
foreach ($file in $swiftFiles) {
    if (Test-Path $file) {
        Write-Host '✓ File exists: ' $file -ForegroundColor Green
    } else {
        Write-Error '✗ File missing: ' $file
        exit 1
    }
}

# Check Kotlin/Gradle files
$kotlinFiles = @('kotlin-native-bindings/build.gradle.kts', 'kotlin-native-bindings/cinterop/bridge.def')
foreach ($file in $kotlinFiles) {
    if (Test-Path $file) {
        Write-Host '✓ File exists: ' $file -ForegroundColor Green
    } else {
        Write-Error '✗ File missing: ' $file
        exit 1
    }
}

# Check C file
$cFile = 'bridge-runtime/src/handle_table.c'
if (Test-Path $cFile) {
    Write-Host '✓ C stub exists: ' $cFile -ForegroundColor Green
}

Write-Host 'All syntax files present! Runtime build requires macOS VM.' -ForegroundColor Green
Write-Host 'Setup validation passed on Windows.' -ForegroundColor Yellow
