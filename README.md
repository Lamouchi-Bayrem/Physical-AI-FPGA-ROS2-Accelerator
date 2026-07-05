# Physical AI FPGA ROS 2 Accelerator

A professional embedded-systems project that combines **FPGA RTL design**, **AI inference acceleration**, **computer vision**, **robot control**, and **ROS 2 integration**.

This repository is designed as the next step after a basic VHDL SoC/microcontroller project. It extends the learning path toward:

- FPGA RTL IP design
- VHDL verification and testbenches
- INT8 AI inference acceleration
- Computer vision preprocessing
- ROS 2 perception/control nodes
- `ros2_control` hardware interface concepts
- Future Jetson / Isaac ROS / Space ROS integration

---

## System Architecture

```text
Camera / Sensor Stream
        |
        v
FPGA Vision RTL
  - Grayscale
  - Sobel edge detection
  - Thresholding
        |
        v
FPGA AI Accelerator RTL
  - INT8 MAC
  - Processing Element
  - 4x4 Systolic Array
  - ReLU / Quantization
        |
        v
FPGA Robot-Control RTL
  - PWM
  - Encoder decoder
  - Watchdog
        |
        v
ROS 2 Bridge / Inference Nodes
        |
        v
Robot Control / Simulation / Physical AI Application
```

---

## Repository Structure

```text
rtl/                  VHDL RTL IP blocks
  ai_accelerator/     INT8 MAC, PE, 4x4 systolic array
  vision/             Grayscale and Sobel preprocessing
  control/            PWM and quadrature encoder
  safety/             Watchdog and safety logic
  top/                Integrated FPGA top module

tb/                   VHDL testbenches
models/               Python golden models and sample vectors
ros2_ws/src/          ROS 2 package templates
scripts/              Simulation, deployment and helper scripts
docs/                 Architecture and deployment documentation
fpga/                 FPGA constraints and build placeholders
.github/workflows/    CI workflows for RTL and ROS 2
```

---

## Main RTL IP Blocks

| Module | Description |
|---|---|
| `mac_unit.vhd` | Signed INT8 multiply-accumulate block |
| `systolic_pe.vhd` | Systolic processing element |
| `systolic_array_4x4.vhd` | 4x4 INT8 systolic array prototype |
| `grayscale_converter.vhd` | RGB888 to grayscale conversion |
| `sobel_3x3.vhd` | 3x3 Sobel edge filter |
| `pwm_generator.vhd` | Motor-control PWM generator |
| `quadrature_encoder.vhd` | Incremental encoder decoder |
| `watchdog_timer.vhd` | Safety watchdog timer |
| `fpga_ai_robot_top.vhd` | Integration top-level |

---

## Quick Start: RTL Simulation

Install GHDL, then run:

```bash
chmod +x scripts/simulate/run_rtl_tests.sh
./scripts/simulate/run_rtl_tests.sh
```

Generated waveforms will be placed in:

```text
sim/waveforms/
```

---

## Quick Start: Python Golden Models

```bash
python3 models/golden_models/int8_matmul_golden.py
python3 models/golden_models/sobel_golden.py
```

---

## Quick Start: ROS 2 Workspace

From a ROS 2 environment:

```bash
cd ros2_ws
colcon build
source install/setup.bash
ros2 launch robot_bringup fpga_robot_bringup.launch.py
```

The ROS 2 packages are templates/skeletons ready to extend for real FPGA communication over UART, UDP, PCIe, or AXI/Linux userspace drivers.

---

## Roadmap

### Version 0.1
- RTL modules
- VHDL testbenches
- Python golden models
- ROS 2 package skeletons
- GitHub Actions CI

### Version 0.2
- UART/UDP FPGA bridge protocol
- Image-frame streaming test
- ROS 2 camera-to-FPGA node

### Version 0.3
- Real FPGA board deployment
- AXI4-Lite register map
- DMA/AXI-Stream support

### Version 0.4
- Tiny CNN inference
- hls4ml/Vitis AI notes
- Jetson/Isaac ROS bridge

### Version 0.5
- Space/robotics safety layer
- TMR voting
- ECC/CRC memory protection
- Space ROS / F Prime bridge concept

---

## Author

Lamouchi Med Bayrem  
Embedded Systems | FPGA | Robotics | Physical AI | IoT

---

## License

MIT License
