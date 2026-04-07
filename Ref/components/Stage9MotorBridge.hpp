#pragma once
class Stage9MotorBridge {};

// ===== TCP MOTORBRIDGE PATCH =====
private:
    int sock = -1;
    struct sockaddr_in serverAddr;
    bool connected = false;
// ===== END PATCH =====
