/* SPDX-License-Identifier: GPL-2.0 */
/*
 * Xilinx Video Timing Controller (VTC) API declarations.
 *
 * This is a minimal header for out-of-tree module use.
 * The actual implementation is in the kernel's built-in
 * xilinx-vtc driver (CONFIG_VIDEO_XILINX_VTC=y).
 *
 * Based on drivers/media/platform/xilinx/xilinx-vtc.h
 */

#ifndef __XILINX_VTC_H__
#define __XILINX_VTC_H__

#include <video/videomode.h>

struct device;
struct device_node;

/* Opaque VTC handle - allocated and managed by the kernel driver */
struct xilinx_vtc;

/**
 * xilinx_vtc_probe - Acquire a VTC instance from a device-tree phandle node.
 * @dev:  Calling device (used for error reporting).
 * @node: DT node of the VTC IP block.
 *
 * Returns a pointer on success, ERR_PTR() on error.
 */
struct xilinx_vtc *xilinx_vtc_probe(struct device *dev,
				    struct device_node *node);

/** xilinx_vtc_enable  - Enable the VTC signal output. */
void xilinx_vtc_enable(struct xilinx_vtc *vtc);

/** xilinx_vtc_disable - Disable the VTC signal output. */
void xilinx_vtc_disable(struct xilinx_vtc *vtc);

/** xilinx_vtc_reset   - Assert then deassert the VTC reset. */
void xilinx_vtc_reset(struct xilinx_vtc *vtc);

/**
 * xilinx_vtc_config_sig - Program the VTC with timing from a videomode struct.
 * @vtc:  VTC instance obtained from xilinx_vtc_probe().
 * @vm:   Videomode containing hactive/vactive/sync timing to program.
 */
int xilinx_vtc_config_sig(struct xilinx_vtc *vtc, struct videomode *vm);

#endif /* __XILINX_VTC_H__ */
