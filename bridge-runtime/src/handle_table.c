/* handle_table.c - Stub for HandleTable */

#include "../include/bridge_runtime.h"

struct SwiftHandle {
    void* obj;
    int rc;
};

// Stub implementation - full lock-free hashmap in future
struct SwiftHandle* handle_table[1024] = {0}; // Simple array for PoC

struct SwiftHandle* retain_handle(struct SwiftHandle* h) {
    if (h) h->rc++;
    return h;
}

void release_handle(struct SwiftHandle* h) {
    if (h && --h->rc == 0) {
        free(h);
    }
}



