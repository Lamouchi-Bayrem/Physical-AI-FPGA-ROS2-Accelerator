# Version 0.1 architecture

This first version intentionally uses small, understandable blocks:

1. **Vision:** RGB-to-grayscale and combinational Sobel 3x3 processing.
2. **AI arithmetic:** signed INT8 MAC and a reusable systolic processing element.
3. **Control:** PWM output and quadrature position decoding.
4. **Safety:** heartbeat watchdog; the top-level disables PWM on timeout.
5. **ROS 2:** a minimal status publisher that is ready for a real UART/UDP transport in v0.2.

The RTL uses VHDL-2008 and is simulator-friendly. Streaming interfaces, line buffers, the complete 4x4 array, and hardware bus integration remain explicit follow-up work.
