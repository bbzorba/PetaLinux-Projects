# flash_zpi.tcl — Z-PI QSPI Flash Programmer
# Called by flash_zpi_jtag.bat via:
#   vivado -mode batch -source flash_zpi.tcl -tclargs <BOOT.BIN path> <zynq_fsbl.elf path>
#
# Programs the W25Q128FVSG QSPI flash on the Z-PI board through Vivado
# Hardware Manager using the JTAG connection.

set bootbin [lindex $argv 0]
set fsbl    [lindex $argv 1]

if {$bootbin eq ""} {
    puts "ERROR: No BOOT.BIN path provided."
    exit 1
}
if {![file exists $bootbin]} {
    puts "ERROR: BOOT.BIN not found at: $bootbin"
    exit 1
}
if {$fsbl eq ""} {
    puts "ERROR: No zynq_fsbl.elf path provided."
    exit 1
}
if {![file exists $fsbl]} {
    puts "ERROR: zynq_fsbl.elf not found at: $fsbl"
    exit 1
}
puts "BOOT.BIN  : $bootbin"
puts "FSBL      : $fsbl"

puts ""
puts "Opening Hardware Manager..."
open_hw_manager
connect_hw_server -allow_non_jtag
open_hw_target

# The JTAG chain contains arm_dap_0 AND xc7z010_0.
# cfgmem programming only works on the Zynq FPGA device (xc7z*), not the DAP.
set device ""
foreach d [get_hw_devices] {
    if {[string match "*xc7z*" $d]} {
        set device $d
        break
    }
}
if {$device eq ""} {
    puts "ERROR: No xc7z device found in JTAG chain."
    puts "Available devices: [get_hw_devices]"
    puts "Check board is powered and in JTAG boot mode (SW1-1=ON, SW1-2=ON)."
    close_hw_manager
    exit 1
}
puts "Device    : $device"
current_hw_device $device
refresh_hw_device $device

# Find a cfgmem part valid for the Zynq PS QSPI controller.
# Zynq-compatible parts use "qspi-x4-single" (not "spi-x4").
# The board uses W25Q128FVSG; prefer exact Winbond qspi-x4-single names first.
set flash_part ""
foreach candidate {
    w25q128fv-qspi-x4-single
    w25q128fw-qspi-x4-single
    w25q128fvsig-qspi-x4-single
    w25q128fvssig-qspi-x4-single
    w25q128jvsiq-qspi-x4-single
    w25q128jvssiq-qspi-x4-single
    s25fl128sxxxxxx0-qspi-x4-single
    mt25ql128-qspi-x4-single
    n25q128-3.3v-qspi-x4-single
} {
    set found [get_cfgmem_parts -quiet "*${candidate}*"]
    if {[llength $found] > 0} {
        set flash_part [lindex $found 0]
        break
    }
}

if {$flash_part eq ""} {
    puts "ERROR: No compatible qspi-x4-single flash part found in the Vivado cfgmem database."
    puts ""
    puts "Available qspi-x4-single parts on this Vivado install:"
    foreach p [get_cfgmem_parts -quiet "*qspi-x4-single*"] { puts "  $p" }
    close_hw_manager
    exit 1
}
puts "Flash part: $flash_part"

# Configure the cfgmem object
# create_hw_cfgmem returns the cfgmem object directly
set cfgmem [create_hw_cfgmem -hw_device $device $flash_part]

set_property PROGRAM.BLANK_CHECK         0 $cfgmem
set_property PROGRAM.ERASE               1 $cfgmem
set_property PROGRAM.CFG_PROGRAM         1 $cfgmem
set_property PROGRAM.VERIFY              1 $cfgmem
set_property PROGRAM.CHECKSUM            0 $cfgmem
set_property PROGRAM.ADDRESS_RANGE       {use_file} $cfgmem
set_property PROGRAM.FILES               [list $bootbin] $cfgmem
set_property PROGRAM.PRM_FILE            {} $cfgmem
set_property PROGRAM.ZYNQ_FSBL                $fsbl    $cfgmem

refresh_hw_device $device

puts ""
puts "Erasing and programming QSPI flash — please wait (2-3 minutes)..."
program_hw_cfgmem -hw_cfgmem $cfgmem

puts ""
puts "FLASH DONE"
close_hw_manager
