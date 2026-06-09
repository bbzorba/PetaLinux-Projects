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
	{ 0xca54fee, __VMLINUX_SYMBOL_STR(_test_and_set_bit) },
	{ 0x92b57248, __VMLINUX_SYMBOL_STR(flush_work) },
	{ 0xb2d48a2e, __VMLINUX_SYMBOL_STR(queue_work_on) },
	{ 0xe5785f57, __VMLINUX_SYMBOL_STR(hrtimer_cancel) },
	{ 0xc1514a3b, __VMLINUX_SYMBOL_STR(free_irq) },
	{ 0x456913ac, __VMLINUX_SYMBOL_STR(sysfs_remove_group) },
	{ 0xfd792e2a, __VMLINUX_SYMBOL_STR(cancel_delayed_work_sync) },
	{ 0x5ee52022, __VMLINUX_SYMBOL_STR(init_timer_key) },
	{ 0x6b06fdce, __VMLINUX_SYMBOL_STR(delayed_work_timer_fn) },
	{ 0xcea2caac, __VMLINUX_SYMBOL_STR(input_unregister_device) },
	{ 0xd6b8e852, __VMLINUX_SYMBOL_STR(request_threaded_irq) },
	{ 0xa2d4fdb3, __VMLINUX_SYMBOL_STR(gpiod_to_irq) },
	{ 0xb80d6c9a, __VMLINUX_SYMBOL_STR(input_free_device) },
	{ 0xfa0a41a3, __VMLINUX_SYMBOL_STR(input_register_device) },
	{ 0xd962e9bc, __VMLINUX_SYMBOL_STR(input_set_abs_params) },
	{ 0x91a92eda, __VMLINUX_SYMBOL_STR(input_set_capability) },
	{ 0xc50fb07a, __VMLINUX_SYMBOL_STR(input_mt_init_slots) },
	{ 0xb12cbacb, __VMLINUX_SYMBOL_STR(fb_unregister_client) },
	{ 0xee84fce5, __VMLINUX_SYMBOL_STR(remove_proc_entry) },
	{ 0xdcab5c07, __VMLINUX_SYMBOL_STR(sysfs_create_group) },
	{ 0x6d875b0b, __VMLINUX_SYMBOL_STR(proc_create) },
	{ 0x80d68d3e, __VMLINUX_SYMBOL_STR(fb_register_client) },
	{ 0xce2840e7, __VMLINUX_SYMBOL_STR(irq_set_irq_wake) },
	{ 0xce58dc69, __VMLINUX_SYMBOL_STR(hrtimer_init) },
	{ 0x2aee63f4, __VMLINUX_SYMBOL_STR(__mutex_init) },
	{ 0x74352890, __VMLINUX_SYMBOL_STR(input_allocate_device) },
	{ 0xfe990052, __VMLINUX_SYMBOL_STR(gpio_free) },
	{ 0xa1af532e, __VMLINUX_SYMBOL_STR(pinctrl_lookup_state) },
	{ 0xb08cd996, __VMLINUX_SYMBOL_STR(devm_pinctrl_put) },
	{ 0x47229b5c, __VMLINUX_SYMBOL_STR(gpio_request) },
	{ 0xe0d657e1, __VMLINUX_SYMBOL_STR(devm_pinctrl_get) },
	{ 0x28af97c5, __VMLINUX_SYMBOL_STR(regulator_get) },
	{ 0x42e7982c, __VMLINUX_SYMBOL_STR(of_get_named_gpio_flags) },
	{ 0xf57e88fa, __VMLINUX_SYMBOL_STR(of_property_read_variable_u32_array) },
	{ 0x84f5c8d8, __VMLINUX_SYMBOL_STR(devm_kfree) },
	{ 0x224f2d3b, __VMLINUX_SYMBOL_STR(devm_kmalloc) },
	{ 0xe4ca3b4f, __VMLINUX_SYMBOL_STR(mutex_unlock) },
	{ 0xfd16e532, __VMLINUX_SYMBOL_STR(mutex_lock) },
	{ 0xd9589931, __VMLINUX_SYMBOL_STR(of_find_property) },
	{ 0x28cc25db, __VMLINUX_SYMBOL_STR(arm_copy_from_user) },
	{ 0x2d3385d3, __VMLINUX_SYMBOL_STR(system_wq) },
	{ 0x58d2273e, __VMLINUX_SYMBOL_STR(queue_delayed_work_on) },
	{ 0x27e1a049, __VMLINUX_SYMBOL_STR(printk) },
	{ 0xc566ce72, __VMLINUX_SYMBOL_STR(gpiod_direction_input) },
	{ 0xf9a482f9, __VMLINUX_SYMBOL_STR(msleep) },
	{ 0xe16d6c15, __VMLINUX_SYMBOL_STR(pinctrl_select_state) },
	{ 0xde436b34, __VMLINUX_SYMBOL_STR(gpiod_direction_output_raw) },
	{ 0x4ea3f103, __VMLINUX_SYMBOL_STR(gpio_to_desc) },
	{ 0x71c90087, __VMLINUX_SYMBOL_STR(memcmp) },
	{ 0xcb23cb6, __VMLINUX_SYMBOL_STR(dev_warn) },
	{ 0xe6932195, __VMLINUX_SYMBOL_STR(hrtimer_start_range_ns) },
	{ 0x58a75f09, __VMLINUX_SYMBOL_STR(input_mt_sync_frame) },
	{ 0x46bf1bc5, __VMLINUX_SYMBOL_STR(input_mt_report_slot_state) },
	{ 0x412904f4, __VMLINUX_SYMBOL_STR(input_event) },
	{ 0xfa2a45e, __VMLINUX_SYMBOL_STR(__memzero) },
	{ 0xcbc3f1f, __VMLINUX_SYMBOL_STR(kmalloc_caches) },
	{ 0x528c709d, __VMLINUX_SYMBOL_STR(simple_read_from_buffer) },
	{ 0xb81960ca, __VMLINUX_SYMBOL_STR(snprintf) },
	{ 0xe914e41e, __VMLINUX_SYMBOL_STR(strcpy) },
	{ 0xaf26042f, __VMLINUX_SYMBOL_STR(kmem_cache_alloc) },
	{ 0x37a0cba, __VMLINUX_SYMBOL_STR(kfree) },
	{ 0x12a38747, __VMLINUX_SYMBOL_STR(usleep_range) },
	{ 0x9d669763, __VMLINUX_SYMBOL_STR(memcpy) },
	{ 0x37c24bdd, __VMLINUX_SYMBOL_STR(i2c_transfer) },
	{ 0x12da5bb2, __VMLINUX_SYMBOL_STR(__kmalloc) },
	{ 0x5f754e5a, __VMLINUX_SYMBOL_STR(memset) },
	{ 0xe715bec6, __VMLINUX_SYMBOL_STR(regulator_put) },
	{ 0xf9e73082, __VMLINUX_SYMBOL_STR(scnprintf) },
	{ 0x996bdb64, __VMLINUX_SYMBOL_STR(_kstrtoul) },
	{ 0xa94ec346, __VMLINUX_SYMBOL_STR(regulator_enable) },
	{ 0x3f2d0a35, __VMLINUX_SYMBOL_STR(_dev_info) },
	{ 0x49ebacbd, __VMLINUX_SYMBOL_STR(_clear_bit) },
	{ 0xdf6b5d8a, __VMLINUX_SYMBOL_STR(dev_err) },
	{ 0x6c95a5e7, __VMLINUX_SYMBOL_STR(regulator_disable) },
	{ 0x676bbc0f, __VMLINUX_SYMBOL_STR(_set_bit) },
	{ 0xefd6cf06, __VMLINUX_SYMBOL_STR(__aeabi_unwind_cpp_pr0) },
};

static const char __module_depends[]
__used
__attribute__((section(".modinfo"))) =
"depends=";

