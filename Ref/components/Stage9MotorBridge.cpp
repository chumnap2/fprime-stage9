#include "Stage9MotorBridge.hpp"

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
