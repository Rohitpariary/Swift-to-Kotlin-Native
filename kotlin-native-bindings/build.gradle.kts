// build.gradle.kts for kotlin-native-bindings
// KMP library with appleMain (iOS/macOS), cinterop to bridge-runtime

plugins {
    kotlin("multiplatform")
}

kotlin {
    macosArm64 {
        binaries {
            executable()
        }
        compilations.getByName("main") {
            dependencies {
                // cinterop to bridge-runtime
                val bridge by creatingJvmNativeInterops {
                    defFile(project.file("cinterop/bridge.def"))
                    compilerOpts("-I../bridge-runtime/include")
                    linkerOpts("-L../bridge-runtime -lbridge_runtime")
                }
                nativeLibraryLink(bridge)
            }
        }
    }
}

