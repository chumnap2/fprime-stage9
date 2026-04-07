#!/usr/bin/env bash
set -e

echo "🔧 Applying TCP MotorBridge fix (DIRECT WRITE MODE)"

# ----------------------------
# 1. HEADER PATCH
# ----------------------------
cat << 'EOF' >> Stage9MotorBridge.hpp

// ===== TCP MOTORBRIDGE PATCH =====
private:
    int sock = -1;
    struct sockaddr_in serverAddr;
    bool connected = false;
// ===== END PATCH =====
EOF

# ----------------------------
# 2. CPP PATCH
# ----------------------------
cat << 'EOF' >> Stage9MotorBridge.cpp

// ===== TCP MOTORBRIDGE PATCH =====
#include <sys/socket.h>
#include <arpa/inet.h>
#include <unistd.h>
#include <string.h>
#include <string>
#include <stdio.h>

void Stage9MotorBridge::connectMotor()
{
    if (connected) return;

    sock = socket(AF_INET, SOCK_STREAM, 0);
    if (sock < 0) {
        printf("❌ Socket creation failed\n");
        return;
    }

    serverAddr.sin_family = AF_INET;
    serverAddr.sin_port = htons(12345);

    if (inet_pton(AF_INET, "127.0.0.1", &serverAddr.sin_addr) <= 0) {
        printf("❌ Invalid address\n");
        return;
    }

    if (connect(sock, (struct sockaddr*)&serverAddr, sizeof(serverAddr)) < 0) {
        printf("❌ Connection failed\n");
        connected = false;
        return;
    }

    connected = true;
    printf("✅ Connected to MotorBridge\n");
}
// ===== END PATCH =====
EOF

echo "✅ Patch applied successfully"
echo "🔁 Now rebuild with: fprime-util build"
