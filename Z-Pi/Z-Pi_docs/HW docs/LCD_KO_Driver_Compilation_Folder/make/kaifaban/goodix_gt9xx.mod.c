#include <linux/module.h>
#include <linux/vermagic.h>
#include <linux/compiler.h>

MODULE_INFO(vermagic, VERMAGIC_STRING);
MODULE_INFO(name, KBUILD_MODNAME);

__visible struct module __this_module
__attribute__((section(".gnu.linkonce.this_module"))) = {
	.name = KBUILD_MODNAME,
	.init = init_module,
#ifdef CONFIG_MODULE_UNLOAD
	.exit = cleanup_module,
#endif
	.arch = MODULE_ARCH_INIT,
};

static const struct modversion_info ____versions[]
__used
__attribute__((section("__versions"))) = {
	{ 0x64cd2ee2, __VMLINUX_SYMBOL_STR(module_layout) },
	{ 0x7c93774b, __VMLINUX_SYMBOL_STR(i2c_del_driver) },
	{ 0x8f8ef765, __VMLINUX_SYMBOL_STR(i2c_register_driver) },
	{ 0xce2840e7, __VMLINUX_SYMBOL_STR(irq_set_irq_wake) },
	{ 0x7c140e47, __VMLINUX_SYMBOL_STR(input_mt_report_pointer_emulation) },
	{ 0x46bf1bc5, __VMLINUX_SYMBOL_STR(input_mt_report_slot_state) },
	{ 0x412904f4, __VMLINUX_SYMBOL_STR(input_event) },
	{ 0xe8b2ce56, __VMLINUX_SYMBOL_STR(device_init_wakeup) },
	{ 0xfa0a41a3, __VMLINUX_SYMBOL_STR(input_register_device) },
	{ 0xc50fb07a, __VMLINUX_SYMBOL_STR(input_mt_init_slots) },
	{ 0xd962e9bc, __VMLINUX_SYMBOL_STR(input_set_abs_params) },
	{ 0x1bd1de60, __VMLINUX_SYMBOL_STR(devm_input_allocate_device) },
	{ 0x5cd722f9, __VMLINUX_SYMBOL_STR(devm_request_threaded_irq) },
	{ 0xc566ce72, __VMLINUX_SYMBOL_STR(gpiod_direction_input) },
	{ 0x12a38747, __VMLINUX_SYMBOL_STR(usleep_range) },
	{ 0x392ada3c, __VMLINUX_SYMBOL_STR(gpiod_set_raw_value_cansleep) },
	{ 0x4ea3f103, __VMLINUX_SYMBOL_STR(gpio_to_desc) },
	{ 0x2ee3438a, __VMLINUX_SYMBOL_STR(devm_gpio_request_one) },
	{ 0x27e1a049, __VMLINUX_SYMBOL_STR(printk) },
	{ 0x42e7982c, __VMLINUX_SYMBOL_STR(of_get_named_gpio_flags) },
	{ 0xf57e88fa, __VMLINUX_SYMBOL_STR(of_property_read_variable_u32_array) },
	{ 0x224f2d3b, __VMLINUX_SYMBOL_STR(devm_kmalloc) },
	{ 0xe2d5255a, __VMLINUX_SYMBOL_STR(strcmp) },
	{ 0xf9a482f9, __VMLINUX_SYMBOL_STR(msleep) },
	{ 0x3f2d0a35, __VMLINUX_SYMBOL_STR(_dev_info) },
	{ 0x9d669763, __VMLINUX_SYMBOL_STR(memcpy) },
	{ 0x5f754e5a, __VMLINUX_SYMBOL_STR(memset) },
	{ 0xdf6b5d8a, __VMLINUX_SYMBOL_STR(dev_err) },
	{ 0x37c24bdd, __VMLINUX_SYMBOL_STR(i2c_transfer) },
	{ 0xefd6cf06, __VMLINUX_SYMBOL_STR(__aeabi_unwind_cpp_pr0) },
	{ 0xcea2caac, __VMLINUX_SYMBOL_STR(input_unregister_device) },
};

static const char __module_depends[]
__used
__attribute__((section(".modinfo"))) =
"depends=";

MODULE_ALIAS("of:N*T*Cgoodix,gt9xx");
MODULE_ALIAS("of:N*T*Cgoodix,gt9xxC*");
