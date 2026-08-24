#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
BUILD="$ROOT/sim/ghdl"
mkdir -p "$BUILD" "$ROOT/sim/waveforms"
cd "$BUILD"
FILES=(
 "$ROOT/rtl/ai_accelerator/mac_unit.vhd"
 "$ROOT/rtl/ai_accelerator/systolic_pe.vhd"
 "$ROOT/rtl/vision/grayscale_converter.vhd"
 "$ROOT/rtl/vision/sobel_3x3.vhd"
 "$ROOT/rtl/control/pwm_generator.vhd"
 "$ROOT/rtl/control/quadrature_encoder.vhd"
 "$ROOT/rtl/safety/watchdog_timer.vhd"
 "$ROOT/rtl/top/fpga_ai_robot_top.vhd"
 "$ROOT/tb/tb_mac_unit.vhd"
 "$ROOT/tb/tb_grayscale_converter.vhd"
 "$ROOT/tb/tb_watchdog_timer.vhd"
)
ghdl -a --std=08 "${FILES[@]}"
for tb in tb_mac_unit tb_grayscale_converter tb_watchdog_timer; do
 ghdl -e --std=08 "$tb"
 ghdl -r --std=08 "$tb" --stop-time=200ns --vcd="$ROOT/sim/waveforms/$tb.vcd"
done
echo "All RTL tests passed."
