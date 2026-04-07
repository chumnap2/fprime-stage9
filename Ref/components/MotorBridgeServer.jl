#!/usr/bin/env julia
using SerialPorts
using Dates

# --------------------------
# Configuration
# --------------------------
const VESC_PORT = "/dev/ttyACM0"   # Replace with your VESC port
const BAUD = 115200
const MAX_DUTY = 0.2
const RAMP_DURATION = 3.0
const HOLD_DURATION = 1.0
const STEPS = 50

# --------------------------
# Initialize Serial Port
# --------------------------
println("📡 Connecting to VESC on $VESC_PORT...")
sp = SerialPort(VESC_PORT, BAUD)   # Correct constructor

# --------------------------
# Function to send duty cycle
# --------------------------
function send_duty_cycle(duty::Float64)
    f = Float32(duty)               # Convert to 32-bit float
    bytes = reinterpret(UInt8, [f]) # Convert to 4-byte array
    write(sp, bytes)
    flush(sp)
end

# --------------------------
# Smooth ramp function
# --------------------------
function smooth_ramp(start::Float64, stop::Float64, duration::Float64; steps::Int=STEPS)
    delta = (stop - start) / steps
    delay = duration / steps
    duty = start
    for _ in 1:steps
        send_duty_cycle(duty)
        duty += delta
        sleep(delay)
    end
end

# --------------------------
# Safe shutdown
# --------------------------
function stop_motor()
    println("🔴 Stopping motor")
    send_duty_cycle(0.0)
end

atexit(stop_motor)  # Ensure motor stops if Julia exits

# --------------------------
# Continuous ramp loop
# --------------------------
println("🚀 Starting continuous ramp loop. Press Ctrl+C to stop safely.")

try
    while true
        println("🔼 Ramping UP")
        smooth_ramp(0.0, MAX_DUTY, RAMP_DURATION)

        println("⏸ Hold at $(MAX_DUTY) duty for $(HOLD_DURATION)s")
        send_duty_cycle(MAX_DUTY)
        sleep(HOLD_DURATION)

        println("🔽 Ramping DOWN")
        smooth_ramp(MAX_DUTY, 0.0, RAMP_DURATION)

        sleep(0.5)  # optional pause at zero
    end
finally
    stop_motor()
    close(sp)
end  # <--- this closes the try ... finally block
