# Digital MCU — I2C

An I2C master/slave pair in Verilog, with a 4-digit 7-segment display driver to show the data on an FPGA board.

> 🚧 Work in progress: the display part is done; the I2C master and slave are next.

## Structure

| Folder | Contents | Status |
|---|---|---|
| `rtl_firstpart/display/` | `led_decoder.v` (4-bit → 7-segment, active-low) and `display_driver.v` (FSM that multiplexes 4 digits) | ✅ |
| `rtl_firstpart/tb/` | `tb_display.v`, testbench for the display driver | ✅ |
| `rtl_firstpart/i2c/`, `rtl_firstpart/top/` | I2C modules and top level | 🚧 |
| `rtl_secondpart/` | `mastermodule.v`, `slavemodule.v` | 🚧 |
