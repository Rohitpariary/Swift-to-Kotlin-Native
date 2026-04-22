# Makefile for bridge-runtime
# Compiles C/Swift bridge to .dylib

CC = clang
SWIFTC = swiftc
DYLIB_FLAGS = -dynamiclib -fPIC

TARGET = libbridge_runtime.dylib
SOURCES = src/handle_table.c src/arc_wrappers.swift
INCLUDES = -Iinclude

all: $(TARGET)

$(TARGET): $(SOURCES)
	$(CC) $(DYLIB_FLAGS) $(INCLUDES) -o $@ src/handle_table.c
	$(SWIFTC) $(DYLIB_FLAGS) -I include src/arc_wrappers.swift -o $@.swift -module-link-name bridge_runtime

clean:
	rm -f *.dylib

.PHONY: all clean

