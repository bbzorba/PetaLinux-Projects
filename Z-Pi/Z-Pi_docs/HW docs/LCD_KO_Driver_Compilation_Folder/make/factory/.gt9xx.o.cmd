cmd_/home/geyuxi/Desktop/make/factory/gt9xx.o := arm-linux-gnueabihf-gcc -Wp,-MD,/home/geyuxi/Desktop/make/factory/.gt9xx.o.d  -nostdinc -isystem /home/geyuxi/opt/pkg/petalinux/2018.3/tools/linux-i386/gcc-arm-linux-gnueabi/bin/../lib/gcc/arm-linux-gnueabihf/7.3.1/include -I/home/geyuxi/Desktop/kernel-zdyz/arch/arm/include -I./arch/arm/include/generated  -I/home/geyuxi/Desktop/kernel-zdyz/include -I./include -I/home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/uapi -I./arch/arm/include/generated/uapi -I/home/geyuxi/Desktop/kernel-zdyz/include/uapi -I./include/generated/uapi -include /home/geyuxi/Desktop/kernel-zdyz/include/linux/kconfig.h  -I/home/geyuxi/Desktop/make/factory -I/home/geyuxi/Desktop/make/factory -D__KERNEL__ -mlittle-endian -Wall -Wundef -Wstrict-prototypes -Wno-trigraphs -fno-strict-aliasing -fno-common -fshort-wchar -Werror-implicit-function-declaration -Wno-format-security -std=gnu89 -fno-PIE -fno-dwarf2-cfi-asm -fno-ipa-sra -mabi=aapcs-linux -mno-thumb-interwork -mfpu=vfp -funwind-tables -marm -D__LINUX_ARM_ARCH__=7 -march=armv7-a -msoft-float -Uarm -fno-delete-null-pointer-checks -Wno-frame-address -Wno-format-truncation -Wno-format-overflow -Wno-int-in-bool-context -Os -Wno-maybe-uninitialized --param=allow-store-data-races=0 -DCC_HAVE_ASM_GOTO -Wframe-larger-than=1024 -fno-stack-protector -Wno-unused-but-set-variable -Wno-unused-const-variable -fomit-frame-pointer -fno-var-tracking-assignments -Wdeclaration-after-statement -Wno-pointer-sign -fno-strict-overflow -fconserve-stack -Werror=implicit-int -Werror=strict-prototypes -Werror=date-time -Werror=incompatible-pointer-types -Werror=designated-init  -DMODULE  -DKBUILD_BASENAME='"gt9xx"'  -DKBUILD_MODNAME='"gt9xx"' -c -o /home/geyuxi/Desktop/make/factory/.tmp_gt9xx.o /home/geyuxi/Desktop/make/factory/gt9xx.c

source_/home/geyuxi/Desktop/make/factory/gt9xx.o := /home/geyuxi/Desktop/make/factory/gt9xx.c

deps_/home/geyuxi/Desktop/make/factory/gt9xx.o := \
    $(wildcard include/config/max/length.h) \
    $(wildcard include/config/of.h) \
    $(wildcard include/config/min/length.h) \
    $(wildcard include/config/data.h) \
    $(wildcard include/config/touchscreen/gt9xx/update.h) \
    $(wildcard include/config/proc/file.h) \
    $(wildcard include/config/touchscreen/gt9xx/tool.h) \
    $(wildcard include/config/fb.h) \
    $(wildcard include/config/pm.h) \
    $(wildcard include/config/has/earlysuspend.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/irq.h \
    $(wildcard include/config/numa.h) \
    $(wildcard include/config/generic/irq/effective/aff/mask.h) \
    $(wildcard include/config/generic/irq/ipi.h) \
    $(wildcard include/config/irq/domain/hierarchy.h) \
    $(wildcard include/config/smp.h) \
    $(wildcard include/config/generic/irq/migration.h) \
    $(wildcard include/config/generic/pending/irq.h) \
    $(wildcard include/config/hardirqs/sw/resend.h) \
    $(wildcard include/config/generic/irq/legacy/alloc/hwirq.h) \
    $(wildcard include/config/generic/irq/legacy.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/smp.h \
    $(wildcard include/config/up/late/init.h) \
    $(wildcard include/config/debug/preempt.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/errno.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/errno.h \
  arch/arm/include/generated/uapi/asm/errno.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/asm-generic/errno.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/asm-generic/errno-base.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/types.h \
    $(wildcard include/config/have/uid16.h) \
    $(wildcard include/config/uid16.h) \
    $(wildcard include/config/lbdaf.h) \
    $(wildcard include/config/arch/dma/addr/t/64bit.h) \
    $(wildcard include/config/phys/addr/t/64bit.h) \
    $(wildcard include/config/64bit.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/types.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/uapi/asm/types.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/int-ll64.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/asm-generic/int-ll64.h \
  arch/arm/include/generated/uapi/asm/bitsperlong.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/bitsperlong.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/asm-generic/bitsperlong.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/posix_types.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/stddef.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/stddef.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/compiler.h \
    $(wildcard include/config/trace/branch/profiling.h) \
    $(wildcard include/config/profile/all/branches.h) \
    $(wildcard include/config/stack/validation.h) \
    $(wildcard include/config/kasan.h) \
    $(wildcard include/config/enable/must/check.h) \
    $(wildcard include/config/enable/warn/deprecated.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/compiler-gcc.h \
    $(wildcard include/config/arch/supports/optimized/inlining.h) \
    $(wildcard include/config/optimize/inlining.h) \
    $(wildcard include/config/gcov/kernel.h) \
    $(wildcard include/config/arch/use/builtin/bswap.h) \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/uapi/asm/posix_types.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/asm-generic/posix_types.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/list.h \
    $(wildcard include/config/debug/list.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/poison.h \
    $(wildcard include/config/illegal/pointer/value.h) \
    $(wildcard include/config/page/poisoning/zero.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/const.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/kernel.h \
    $(wildcard include/config/preempt/voluntary.h) \
    $(wildcard include/config/debug/atomic/sleep.h) \
    $(wildcard include/config/mmu.h) \
    $(wildcard include/config/prove/locking.h) \
    $(wildcard include/config/arch/has/refcount.h) \
    $(wildcard include/config/panic/timeout.h) \
    $(wildcard include/config/tracing.h) \
    $(wildcard include/config/ftrace/mcount/record.h) \
  /home/geyuxi/opt/pkg/petalinux/2018.3/tools/linux-i386/gcc-arm-linux-gnueabi/lib/gcc/arm-linux-gnueabihf/7.3.1/include/stdarg.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/linkage.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/stringify.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/export.h \
    $(wildcard include/config/have/underscore/symbol/prefix.h) \
    $(wildcard include/config/modules.h) \
    $(wildcard include/config/modversions.h) \
    $(wildcard include/config/module/rel/crcs.h) \
    $(wildcard include/config/trim/unused/ksyms.h) \
    $(wildcard include/config/unused/symbols.h) \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/linkage.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/bitops.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/bitops.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/irqflags.h \
    $(wildcard include/config/trace/irqflags.h) \
    $(wildcard include/config/irqsoff/tracer.h) \
    $(wildcard include/config/preempt/tracer.h) \
    $(wildcard include/config/trace/irqflags/support.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/typecheck.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/irqflags.h \
    $(wildcard include/config/cpu/v7m.h) \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/ptrace.h \
    $(wildcard include/config/arm/thumb.h) \
    $(wildcard include/config/thumb2/kernel.h) \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/uapi/asm/ptrace.h \
    $(wildcard include/config/cpu/endian/be8.h) \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/hwcap.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/uapi/asm/hwcap.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/irqflags.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/barrier.h \
    $(wildcard include/config/cpu/32v6k.h) \
    $(wildcard include/config/cpu/xsc3.h) \
    $(wildcard include/config/cpu/fa526.h) \
    $(wildcard include/config/arm/heavy/mb.h) \
    $(wildcard include/config/arm/dma/mem/bufferable.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/barrier.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/bitops/non-atomic.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/bitops/fls64.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/bitops/sched.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/bitops/hweight.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/bitops/arch_hweight.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/bitops/const_hweight.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/bitops/lock.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/bitops/le.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/uapi/asm/byteorder.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/byteorder/little_endian.h \
    $(wildcard include/config/cpu/big/endian.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/byteorder/little_endian.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/swab.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/swab.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/swab.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/uapi/asm/swab.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/byteorder/generic.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/bitops/ext2-atomic-setbit.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/log2.h \
    $(wildcard include/config/arch/has/ilog2/u32.h) \
    $(wildcard include/config/arch/has/ilog2/u64.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/printk.h \
    $(wildcard include/config/message/loglevel/default.h) \
    $(wildcard include/config/console/loglevel/default.h) \
    $(wildcard include/config/early/printk.h) \
    $(wildcard include/config/printk/nmi.h) \
    $(wildcard include/config/printk.h) \
    $(wildcard include/config/dynamic/debug.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/init.h \
    $(wildcard include/config/strict/kernel/rwx.h) \
    $(wildcard include/config/strict/module/rwx.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/kern_levels.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/cache.h \
    $(wildcard include/config/arch/has/cache/line/size.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/kernel.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/sysinfo.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/cache.h \
    $(wildcard include/config/arm/l1/cache/shift.h) \
    $(wildcard include/config/aeabi.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/build_bug.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/div64.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/compiler.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/div64.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/cpumask.h \
    $(wildcard include/config/cpumask/offstack.h) \
    $(wildcard include/config/hotplug/cpu.h) \
    $(wildcard include/config/debug/per/cpu/maps.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/threads.h \
    $(wildcard include/config/nr/cpus.h) \
    $(wildcard include/config/base/small.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/bitmap.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/string.h \
    $(wildcard include/config/binary/printf.h) \
    $(wildcard include/config/fortify/source.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/string.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/string.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/bug.h \
    $(wildcard include/config/generic/bug.h) \
    $(wildcard include/config/bug/on/data/corruption.h) \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/bug.h \
    $(wildcard include/config/debug/bugverbose.h) \
    $(wildcard include/config/arm/lpae.h) \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/opcodes.h \
    $(wildcard include/config/cpu/endian/be32.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/bug.h \
    $(wildcard include/config/bug.h) \
    $(wildcard include/config/generic/bug/relative/pointers.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/llist.h \
    $(wildcard include/config/arch/have/nmi/safe/cmpxchg.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/atomic.h \
    $(wildcard include/config/generic/atomic64.h) \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/atomic.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/prefetch.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/processor.h \
    $(wildcard include/config/have/hw/breakpoint.h) \
    $(wildcard include/config/arm/errata/754327.h) \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/hw_breakpoint.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/unified.h \
    $(wildcard include/config/arm/asm/unified.h) \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/cmpxchg.h \
    $(wildcard include/config/cpu/sa1100.h) \
    $(wildcard include/config/cpu/sa110.h) \
    $(wildcard include/config/cpu/v6.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/cmpxchg-local.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/atomic-long.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/preempt.h \
    $(wildcard include/config/preempt/count.h) \
    $(wildcard include/config/preempt.h) \
    $(wildcard include/config/preempt/notifiers.h) \
  arch/arm/include/generated/asm/preempt.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/preempt.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/thread_info.h \
    $(wildcard include/config/thread/info/in/task.h) \
    $(wildcard include/config/debug/stack/usage.h) \
    $(wildcard include/config/debug/kmemleak.h) \
    $(wildcard include/config/have/arch/within/stack/frames.h) \
    $(wildcard include/config/hardened/usercopy.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/restart_block.h \
    $(wildcard include/config/compat.h) \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/thread_info.h \
    $(wildcard include/config/crunch.h) \
    $(wildcard include/config/arm/thumbee.h) \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/fpstate.h \
    $(wildcard include/config/vfpv3.h) \
    $(wildcard include/config/iwmmxt.h) \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/page.h \
    $(wildcard include/config/cpu/copy/v4wt.h) \
    $(wildcard include/config/cpu/copy/v4wb.h) \
    $(wildcard include/config/cpu/copy/feroceon.h) \
    $(wildcard include/config/cpu/copy/fa.h) \
    $(wildcard include/config/cpu/xscale.h) \
    $(wildcard include/config/cpu/copy/v6.h) \
    $(wildcard include/config/kuser/helpers.h) \
    $(wildcard include/config/have/arch/pfn/valid.h) \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/glue.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/pgtable-2level-types.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/memory.h \
    $(wildcard include/config/need/mach/memory/h.h) \
    $(wildcard include/config/page/offset.h) \
    $(wildcard include/config/highmem.h) \
    $(wildcard include/config/dram/base.h) \
    $(wildcard include/config/dram/size.h) \
    $(wildcard include/config/xip/kernel.h) \
    $(wildcard include/config/have/tcm.h) \
    $(wildcard include/config/arm/patch/phys/virt.h) \
    $(wildcard include/config/phys/offset.h) \
    $(wildcard include/config/xip/phys/addr.h) \
    $(wildcard include/config/debug/virtual.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/sizes.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/memory_model.h \
    $(wildcard include/config/flatmem.h) \
    $(wildcard include/config/discontigmem.h) \
    $(wildcard include/config/sparsemem/vmemmap.h) \
    $(wildcard include/config/sparsemem.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/pfn.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/getorder.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/smp.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/spinlock.h \
    $(wildcard include/config/debug/spinlock.h) \
    $(wildcard include/config/generic/lockbreak.h) \
    $(wildcard include/config/debug/lock/alloc.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/bottom_half.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/spinlock_types.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/spinlock_types.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/lockdep.h \
    $(wildcard include/config/lockdep.h) \
    $(wildcard include/config/lock/stat.h) \
    $(wildcard include/config/lockdep/crossrelease.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/rwlock_types.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/spinlock.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/rwlock.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/spinlock_api_smp.h \
    $(wildcard include/config/inline/spin/lock.h) \
    $(wildcard include/config/inline/spin/lock/bh.h) \
    $(wildcard include/config/inline/spin/lock/irq.h) \
    $(wildcard include/config/inline/spin/lock/irqsave.h) \
    $(wildcard include/config/inline/spin/trylock.h) \
    $(wildcard include/config/inline/spin/trylock/bh.h) \
    $(wildcard include/config/uninline/spin/unlock.h) \
    $(wildcard include/config/inline/spin/unlock/bh.h) \
    $(wildcard include/config/inline/spin/unlock/irq.h) \
    $(wildcard include/config/inline/spin/unlock/irqrestore.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/rwlock_api_smp.h \
    $(wildcard include/config/inline/read/lock.h) \
    $(wildcard include/config/inline/write/lock.h) \
    $(wildcard include/config/inline/read/lock/bh.h) \
    $(wildcard include/config/inline/write/lock/bh.h) \
    $(wildcard include/config/inline/read/lock/irq.h) \
    $(wildcard include/config/inline/write/lock/irq.h) \
    $(wildcard include/config/inline/read/lock/irqsave.h) \
    $(wildcard include/config/inline/write/lock/irqsave.h) \
    $(wildcard include/config/inline/read/trylock.h) \
    $(wildcard include/config/inline/write/trylock.h) \
    $(wildcard include/config/inline/read/unlock.h) \
    $(wildcard include/config/inline/write/unlock.h) \
    $(wildcard include/config/inline/read/unlock/bh.h) \
    $(wildcard include/config/inline/write/unlock/bh.h) \
    $(wildcard include/config/inline/read/unlock/irq.h) \
    $(wildcard include/config/inline/write/unlock/irq.h) \
    $(wildcard include/config/inline/read/unlock/irqrestore.h) \
    $(wildcard include/config/inline/write/unlock/irqrestore.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/gfp.h \
    $(wildcard include/config/zone/dma.h) \
    $(wildcard include/config/zone/dma32.h) \
    $(wildcard include/config/zone/device.h) \
    $(wildcard include/config/pm/sleep.h) \
    $(wildcard include/config/memory/isolation.h) \
    $(wildcard include/config/compaction.h) \
    $(wildcard include/config/cma.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/mmdebug.h \
    $(wildcard include/config/debug/vm.h) \
    $(wildcard include/config/debug/vm/pgflags.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/mmzone.h \
    $(wildcard include/config/force/max/zoneorder.h) \
    $(wildcard include/config/zsmalloc.h) \
    $(wildcard include/config/memcg.h) \
    $(wildcard include/config/memory/hotplug.h) \
    $(wildcard include/config/flat/node/mem/map.h) \
    $(wildcard include/config/page/extension.h) \
    $(wildcard include/config/no/bootmem.h) \
    $(wildcard include/config/numa/balancing.h) \
    $(wildcard include/config/deferred/struct/page/init.h) \
    $(wildcard include/config/transparent/hugepage.h) \
    $(wildcard include/config/have/memory/present.h) \
    $(wildcard include/config/have/memoryless/nodes.h) \
    $(wildcard include/config/need/node/memmap/size.h) \
    $(wildcard include/config/have/memblock/node/map.h) \
    $(wildcard include/config/need/multiple/nodes.h) \
    $(wildcard include/config/have/arch/early/pfn/to/nid.h) \
    $(wildcard include/config/sparsemem/extreme.h) \
    $(wildcard include/config/memory/hotremove.h) \
    $(wildcard include/config/holes/in/zone.h) \
    $(wildcard include/config/arch/has/holes/memorymodel.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/wait.h \
  arch/arm/include/generated/asm/current.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/current.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/wait.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/numa.h \
    $(wildcard include/config/nodes/shift.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/seqlock.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/nodemask.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/pageblock-flags.h \
    $(wildcard include/config/hugetlb/page.h) \
    $(wildcard include/config/hugetlb/page/size/variable.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/page-flags-layout.h \
  include/generated/bounds.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/memory_hotplug.h \
    $(wildcard include/config/arch/has/add/pages.h) \
    $(wildcard include/config/have/arch/nodedata/extension.h) \
    $(wildcard include/config/have/bootmem/info/node.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/notifier.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/mutex.h \
    $(wildcard include/config/mutex/spin/on/owner.h) \
    $(wildcard include/config/debug/mutexes.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/osq_lock.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/debug_locks.h \
    $(wildcard include/config/debug/locking/api/selftests.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/rwsem.h \
    $(wildcard include/config/rwsem/spin/on/owner.h) \
    $(wildcard include/config/rwsem/generic/spinlock.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/err.h \
  arch/arm/include/generated/asm/rwsem.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/rwsem.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/srcu.h \
    $(wildcard include/config/tiny/srcu.h) \
    $(wildcard include/config/tree/srcu.h) \
    $(wildcard include/config/srcu.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/rcupdate.h \
    $(wildcard include/config/preempt/rcu.h) \
    $(wildcard include/config/rcu/stall/common.h) \
    $(wildcard include/config/no/hz/full.h) \
    $(wildcard include/config/rcu/nocb/cpu.h) \
    $(wildcard include/config/tasks/rcu.h) \
    $(wildcard include/config/tree/rcu.h) \
    $(wildcard include/config/tiny/rcu.h) \
    $(wildcard include/config/debug/objects/rcu/head.h) \
    $(wildcard include/config/prove/rcu.h) \
    $(wildcard include/config/rcu/boost.h) \
    $(wildcard include/config/arch/weak/release/acquire.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/rcutree.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/workqueue.h \
    $(wildcard include/config/debug/objects/work.h) \
    $(wildcard include/config/freezer.h) \
    $(wildcard include/config/sysfs.h) \
    $(wildcard include/config/wq/watchdog.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/timer.h \
    $(wildcard include/config/debug/objects/timers.h) \
    $(wildcard include/config/no/hz/common.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/ktime.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/time.h \
    $(wildcard include/config/arch/uses/gettimeoffset.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/math64.h \
    $(wildcard include/config/arch/supports/int128.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/time64.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/time.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/jiffies.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/timex.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/timex.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/param.h \
  arch/arm/include/generated/uapi/asm/param.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/param.h \
    $(wildcard include/config/hz.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/asm-generic/param.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/timex.h \
  include/generated/timeconst.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/timekeeping.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/debugobjects.h \
    $(wildcard include/config/debug/objects.h) \
    $(wildcard include/config/debug/objects/free.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/rcu_segcblist.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/srcutree.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/rcu_node_tree.h \
    $(wildcard include/config/rcu/fanout.h) \
    $(wildcard include/config/rcu/fanout/leaf.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/completion.h \
    $(wildcard include/config/lockdep/completions.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/topology.h \
    $(wildcard include/config/use/percpu/numa/node/id.h) \
    $(wildcard include/config/sched/smt.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/percpu.h \
    $(wildcard include/config/need/per/cpu/embed/first/chunk.h) \
    $(wildcard include/config/need/per/cpu/page/first/chunk.h) \
    $(wildcard include/config/have/setup/per/cpu/area.h) \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/percpu.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/percpu.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/percpu-defs.h \
    $(wildcard include/config/debug/force/weak/per/cpu.h) \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/topology.h \
    $(wildcard include/config/arm/cpu/topology.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/topology.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/irqhandler.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/irqreturn.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/irqnr.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/irqnr.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/io.h \
    $(wildcard include/config/have/arch/huge/vmap.h) \
    $(wildcard include/config/has/ioport/map.h) \
    $(wildcard include/config/pci.h) \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/io.h \
    $(wildcard include/config/need/mach/io/h.h) \
    $(wildcard include/config/pcmcia/soc/common.h) \
    $(wildcard include/config/isa.h) \
    $(wildcard include/config/pccard.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/pci_iomap.h \
    $(wildcard include/config/no/generic/pci/ioport/map.h) \
    $(wildcard include/config/generic/pci/iomap.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/xen/xen.h \
    $(wildcard include/config/xen.h) \
    $(wildcard include/config/xen/pvh.h) \
    $(wildcard include/config/xen/dom0.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/io.h \
    $(wildcard include/config/generic/iomap.h) \
    $(wildcard include/config/virt/to/bus.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/vmalloc.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/rbtree.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/slab.h \
    $(wildcard include/config/debug/slab.h) \
    $(wildcard include/config/kmemcheck.h) \
    $(wildcard include/config/failslab.h) \
    $(wildcard include/config/slob.h) \
    $(wildcard include/config/have/hardened/usercopy/allocator.h) \
    $(wildcard include/config/slab.h) \
    $(wildcard include/config/slub.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/kmemleak.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/kasan.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/irq.h \
    $(wildcard include/config/sparse/irq.h) \
    $(wildcard include/config/multi/irq/handler.h) \
  arch/arm/include/generated/asm/irq_regs.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/irq_regs.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/irqdesc.h \
    $(wildcard include/config/irq/preflow/fasteoi.h) \
    $(wildcard include/config/proc/fs.h) \
    $(wildcard include/config/generic/irq/debugfs.h) \
    $(wildcard include/config/handle/domain/irq.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/kobject.h \
    $(wildcard include/config/uevent/helper.h) \
    $(wildcard include/config/debug/kobject/release.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/sysfs.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/kernfs.h \
    $(wildcard include/config/kernfs.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/idr.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/radix-tree.h \
    $(wildcard include/config/radix/tree/multiorder.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/kobject_ns.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/stat.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/uapi/asm/stat.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/stat.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/uidgid.h \
    $(wildcard include/config/multiuser.h) \
    $(wildcard include/config/user/ns.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/highuid.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/kref.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/refcount.h \
    $(wildcard include/config/refcount/full.h) \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/hw_irq.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/platform_device.h \
    $(wildcard include/config/suspend.h) \
    $(wildcard include/config/hibernate/callbacks.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/device.h \
    $(wildcard include/config/debug/devres.h) \
    $(wildcard include/config/generic/msi/irq/domain.h) \
    $(wildcard include/config/pinctrl.h) \
    $(wildcard include/config/generic/msi/irq.h) \
    $(wildcard include/config/dma/cma.h) \
    $(wildcard include/config/devtmpfs.h) \
    $(wildcard include/config/sysfs/deprecated.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/ioport.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/klist.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/pinctrl/devinfo.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/pinctrl/consumer.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/seq_file.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/fs.h \
    $(wildcard include/config/fs/posix/acl.h) \
    $(wildcard include/config/security.h) \
    $(wildcard include/config/cgroup/writeback.h) \
    $(wildcard include/config/ima.h) \
    $(wildcard include/config/fsnotify.h) \
    $(wildcard include/config/fs/encryption.h) \
    $(wildcard include/config/epoll.h) \
    $(wildcard include/config/file/locking.h) \
    $(wildcard include/config/quota.h) \
    $(wildcard include/config/fs/dax.h) \
    $(wildcard include/config/mandatory/file/locking.h) \
    $(wildcard include/config/block.h) \
    $(wildcard include/config/migration.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/wait_bit.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/kdev_t.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/kdev_t.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/dcache.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/rculist.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/rculist_bl.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/list_bl.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/bit_spinlock.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/lockref.h \
    $(wildcard include/config/arch/use/cmpxchg/lockref.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/stringhash.h \
    $(wildcard include/config/dcache/word/access.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/hash.h \
    $(wildcard include/config/have/arch/hash.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/path.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/list_lru.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/shrinker.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/pid.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/mm_types.h \
    $(wildcard include/config/have/cmpxchg/double.h) \
    $(wildcard include/config/have/aligned/struct/page.h) \
    $(wildcard include/config/userfaultfd.h) \
    $(wildcard include/config/have/arch/compat/mmap/bases.h) \
    $(wildcard include/config/pgtable/levels.h) \
    $(wildcard include/config/membarrier.h) \
    $(wildcard include/config/aio.h) \
    $(wildcard include/config/mmu/notifier.h) \
    $(wildcard include/config/arch/want/batched/unmap/tlb/flush.h) \
    $(wildcard include/config/hmm.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/mm_types_task.h \
    $(wildcard include/config/split/ptlock/cpus.h) \
    $(wildcard include/config/arch/enable/split/pmd/ptlock.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/auxvec.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/auxvec.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/auxvec.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/uapi/asm/auxvec.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/uprobes.h \
    $(wildcard include/config/uprobes.h) \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/mmu.h \
    $(wildcard include/config/cpu/has/asid.h) \
    $(wildcard include/config/vdso.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/capability.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/capability.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/semaphore.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/fcntl.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/fcntl.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/uapi/asm/fcntl.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/asm-generic/fcntl.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/fiemap.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/migrate_mode.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/percpu-rwsem.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/rcuwait.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/rcu_sync.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/delayed_call.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/uuid.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/uuid.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/errseq.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/fs.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/limits.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/ioctl.h \
  arch/arm/include/generated/uapi/asm/ioctl.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/ioctl.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/asm-generic/ioctl.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/quota.h \
    $(wildcard include/config/quota/netlink/interface.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/percpu_counter.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/dqblk_xfs.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/dqblk_v1.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/dqblk_v2.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/dqblk_qtree.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/projid.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/quota.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/nfs_fs_i.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/cred.h \
    $(wildcard include/config/debug/credentials.h) \
    $(wildcard include/config/keys.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/key.h \
    $(wildcard include/config/sysctl.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/sysctl.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/sysctl.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/assoc_array.h \
    $(wildcard include/config/associative/array.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/selinux.h \
    $(wildcard include/config/security/selinux.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/sched.h \
    $(wildcard include/config/virt/cpu/accounting/native.h) \
    $(wildcard include/config/sched/info.h) \
    $(wildcard include/config/schedstats.h) \
    $(wildcard include/config/fair/group/sched.h) \
    $(wildcard include/config/rt/group/sched.h) \
    $(wildcard include/config/cgroup/sched.h) \
    $(wildcard include/config/blk/dev/io/trace.h) \
    $(wildcard include/config/compat/brk.h) \
    $(wildcard include/config/cgroups.h) \
    $(wildcard include/config/cc/stackprotector.h) \
    $(wildcard include/config/arch/has/scaled/cputime.h) \
    $(wildcard include/config/virt/cpu/accounting/gen.h) \
    $(wildcard include/config/posix/timers.h) \
    $(wildcard include/config/sysvipc.h) \
    $(wildcard include/config/detect/hung/task.h) \
    $(wildcard include/config/auditsyscall.h) \
    $(wildcard include/config/rt/mutexes.h) \
    $(wildcard include/config/ubsan.h) \
    $(wildcard include/config/task/xacct.h) \
    $(wildcard include/config/cpusets.h) \
    $(wildcard include/config/intel/rdt.h) \
    $(wildcard include/config/futex.h) \
    $(wildcard include/config/perf/events.h) \
    $(wildcard include/config/task/delay/acct.h) \
    $(wildcard include/config/fault/injection.h) \
    $(wildcard include/config/latencytop.h) \
    $(wildcard include/config/function/graph/tracer.h) \
    $(wildcard include/config/kcov.h) \
    $(wildcard include/config/bcache.h) \
    $(wildcard include/config/vmap/stack.h) \
    $(wildcard include/config/livepatch.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/sched.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/sem.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/sem.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/ipc.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/rhashtable.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/jhash.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/unaligned/packed_struct.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/list_nulls.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/ipc.h \
  arch/arm/include/generated/uapi/asm/ipcbuf.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/asm-generic/ipcbuf.h \
  arch/arm/include/generated/uapi/asm/sembuf.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/asm-generic/sembuf.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/shm.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/shm.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/asm-generic/hugetlb_encode.h \
  arch/arm/include/generated/uapi/asm/shmbuf.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/asm-generic/shmbuf.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/shmparam.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/kcov.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/kcov.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/plist.h \
    $(wildcard include/config/debug/pi/list.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/hrtimer.h \
    $(wildcard include/config/high/res/timers.h) \
    $(wildcard include/config/time/low/res.h) \
    $(wildcard include/config/timerfd.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/timerqueue.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/seccomp.h \
    $(wildcard include/config/seccomp.h) \
    $(wildcard include/config/have/arch/seccomp/filter.h) \
    $(wildcard include/config/seccomp/filter.h) \
    $(wildcard include/config/checkpoint/restore.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/seccomp.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/resource.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/resource.h \
  arch/arm/include/generated/uapi/asm/resource.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/resource.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/asm-generic/resource.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/latencytop.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/sched/prio.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/signal_types.h \
    $(wildcard include/config/old/sigaction.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/signal.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/signal.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/uapi/asm/signal.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/asm-generic/signal-defs.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/uapi/asm/sigcontext.h \
  arch/arm/include/generated/uapi/asm/siginfo.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/asm-generic/siginfo.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/task_io_accounting.h \
    $(wildcard include/config/task/io/accounting.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/sched/user.h \
    $(wildcard include/config/fanotify.h) \
    $(wildcard include/config/posix/mqueue.h) \
    $(wildcard include/config/bpf/syscall.h) \
    $(wildcard include/config/net.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/pinctrl/pinctrl-state.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/pm.h \
    $(wildcard include/config/vt/console/sleep.h) \
    $(wildcard include/config/pm/clk.h) \
    $(wildcard include/config/pm/generic/domains.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/ratelimit.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/device.h \
    $(wildcard include/config/dmabounce.h) \
    $(wildcard include/config/iommu/api.h) \
    $(wildcard include/config/arm/dma/use/iommu.h) \
    $(wildcard include/config/arch/omap.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/pm_wakeup.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/mod_devicetable.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/input/mt.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/input.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/input.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/input-event-codes.h \
  /home/geyuxi/Desktop/make/factory/gt9xx.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/i2c.h \
    $(wildcard include/config/i2c.h) \
    $(wildcard include/config/i2c/slave.h) \
    $(wildcard include/config/i2c/boardinfo.h) \
    $(wildcard include/config/i2c/mux.h) \
    $(wildcard include/config/acpi.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/rtmutex.h \
    $(wildcard include/config/debug/rt/mutexes.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/irqdomain.h \
    $(wildcard include/config/irq/domain.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/of.h \
    $(wildcard include/config/sparc.h) \
    $(wildcard include/config/of/dynamic.h) \
    $(wildcard include/config/attach/node.h) \
    $(wildcard include/config/detach/node.h) \
    $(wildcard include/config/add/property.h) \
    $(wildcard include/config/remove/property.h) \
    $(wildcard include/config/update/property.h) \
    $(wildcard include/config/of/numa.h) \
    $(wildcard include/config/no/change.h) \
    $(wildcard include/config/change/add.h) \
    $(wildcard include/config/change/remove.h) \
    $(wildcard include/config/of/resolve.h) \
    $(wildcard include/config/of/overlay.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/property.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/fwnode.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/i2c.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/module.h \
    $(wildcard include/config/modules/tree/lookup.h) \
    $(wildcard include/config/module/sig.h) \
    $(wildcard include/config/kallsyms.h) \
    $(wildcard include/config/tracepoints.h) \
    $(wildcard include/config/event/tracing.h) \
    $(wildcard include/config/module/unload.h) \
    $(wildcard include/config/constructors.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/kmod.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/umh.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/elf.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/elf.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/vdso_datapage.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/user.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/elf.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/elf-em.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/moduleparam.h \
    $(wildcard include/config/alpha.h) \
    $(wildcard include/config/ia64.h) \
    $(wildcard include/config/ppc64.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/jump_label.h \
    $(wildcard include/config/jump/label.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/rbtree_latch.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/module.h \
    $(wildcard include/config/arm/unwind.h) \
    $(wildcard include/config/arm/module/plts.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/module.h \
    $(wildcard include/config/have/mod/arch/specific.h) \
    $(wildcard include/config/modules/use/elf/rel.h) \
    $(wildcard include/config/modules/use/elf/rela.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/delay.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/delay.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/proc_fs.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/uaccess.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/kasan-checks.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/uaccess.h \
    $(wildcard include/config/cpu/sw/domain/pan.h) \
    $(wildcard include/config/cpu/use/domains.h) \
    $(wildcard include/config/uaccess/with/memcpy.h) \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/domain.h \
    $(wildcard include/config/io/36.h) \
    $(wildcard include/config/cpu/cp15/mmu.h) \
  arch/arm/include/generated/asm/extable.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/extable.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/interrupt.h \
    $(wildcard include/config/irq/forced/threading.h) \
    $(wildcard include/config/generic/irq/probe.h) \
    $(wildcard include/config/irq/timings.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/hardirq.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/ftrace_irq.h \
    $(wildcard include/config/ftrace/nmi/enter.h) \
    $(wildcard include/config/hwlat/tracer.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/vtime.h \
    $(wildcard include/config/virt/cpu/accounting.h) \
    $(wildcard include/config/irq/time/accounting.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/context_tracking_state.h \
    $(wildcard include/config/context/tracking.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/static_key.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/hardirq.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/irq_cpustat.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/sections.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/sections.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/gpio.h \
    $(wildcard include/config/gpiolib.h) \
    $(wildcard include/config/arch/have/custom/gpio/h.h) \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/gpio.h \
    $(wildcard include/config/arch/nr/gpio.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/gpio.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/gpio/driver.h \
    $(wildcard include/config/gpio/generic.h) \
    $(wildcard include/config/gpiolib/irqchip.h) \
    $(wildcard include/config/of/gpio.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/irqchip/chained_irq.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/pinctrl/pinctrl.h \
    $(wildcard include/config/generic/pinconf.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/pinctrl/pinconf-generic.h \
    $(wildcard include/config/bias/bus/hold.h) \
    $(wildcard include/config/bias/disable.h) \
    $(wildcard include/config/bias/high/impedance.h) \
    $(wildcard include/config/bias/pull/down.h) \
    $(wildcard include/config/bias/pull/pin/default.h) \
    $(wildcard include/config/bias/pull/up.h) \
    $(wildcard include/config/drive/open/drain.h) \
    $(wildcard include/config/drive/open/source.h) \
    $(wildcard include/config/drive/push/pull.h) \
    $(wildcard include/config/drive/strength.h) \
    $(wildcard include/config/input/debounce.h) \
    $(wildcard include/config/input/enable.h) \
    $(wildcard include/config/input/schmitt.h) \
    $(wildcard include/config/input/schmitt/enable.h) \
    $(wildcard include/config/low/power/mode.h) \
    $(wildcard include/config/output/enable.h) \
    $(wildcard include/config/output.h) \
    $(wildcard include/config/power/source.h) \
    $(wildcard include/config/sleep/hardware/state.h) \
    $(wildcard include/config/slew/rate.h) \
    $(wildcard include/config/end.h) \
    $(wildcard include/config/max.h) \
    $(wildcard include/config/debug/fs.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/pinctrl/machine.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/gpio/consumer.h \
    $(wildcard include/config/gpio/sysfs.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/regulator/consumer.h \
    $(wildcard include/config/regulator.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/major.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/of_gpio.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/fb.h \
    $(wildcard include/config/fb/notify.h) \
    $(wildcard include/config/fb/deferred/io.h) \
    $(wildcard include/config/fb/tileblitting.h) \
    $(wildcard include/config/fb/backlight.h) \
    $(wildcard include/config/fb/foreign/endian.h) \
    $(wildcard include/config/fb/both/endian.h) \
    $(wildcard include/config/fb/big/endian.h) \
    $(wildcard include/config/fb/little/endian.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/kgdb.h \
    $(wildcard include/config/have/arch/kgdb.h) \
    $(wildcard include/config/kgdb.h) \
    $(wildcard include/config/serial/kgdb/nmi.h) \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/kgdb.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/ptrace.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/sched/signal.h \
    $(wildcard include/config/sched/autogroup.h) \
    $(wildcard include/config/bsd/process/acct.h) \
    $(wildcard include/config/taskstats.h) \
    $(wildcard include/config/audit.h) \
    $(wildcard include/config/stack/growsup.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/signal.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/sched/jobctl.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/sched/task.h \
    $(wildcard include/config/have/copy/thread/tls.h) \
    $(wildcard include/config/have/exit/thread.h) \
    $(wildcard include/config/arch/wants/dynamic/task/struct.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/pid_namespace.h \
    $(wildcard include/config/pid/ns.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/mm.h \
    $(wildcard include/config/have/arch/mmap/rnd/bits.h) \
    $(wildcard include/config/have/arch/mmap/rnd/compat/bits.h) \
    $(wildcard include/config/mem/soft/dirty.h) \
    $(wildcard include/config/arch/uses/high/vma/flags.h) \
    $(wildcard include/config/x86.h) \
    $(wildcard include/config/x86/intel/memory/protection/keys.h) \
    $(wildcard include/config/ppc.h) \
    $(wildcard include/config/parisc.h) \
    $(wildcard include/config/metag.h) \
    $(wildcard include/config/x86/intel/mpx.h) \
    $(wildcard include/config/device/private.h) \
    $(wildcard include/config/device/public.h) \
    $(wildcard include/config/shmem.h) \
    $(wildcard include/config/debug/vm/rb.h) \
    $(wildcard include/config/page/poisoning.h) \
    $(wildcard include/config/debug/pagealloc.h) \
    $(wildcard include/config/hibernation.h) \
    $(wildcard include/config/hugetlbfs.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/range.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/percpu-refcount.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/page_ext.h \
    $(wildcard include/config/idle/page/tracking.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/stacktrace.h \
    $(wildcard include/config/stacktrace.h) \
    $(wildcard include/config/user/stacktrace/support.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/stackdepot.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/page_ref.h \
    $(wildcard include/config/debug/page/ref.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/page-flags.h \
    $(wildcard include/config/arch/uses/pg/uncached.h) \
    $(wildcard include/config/memory/failure.h) \
    $(wildcard include/config/swap.h) \
    $(wildcard include/config/thp/swap.h) \
    $(wildcard include/config/ksm.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/tracepoint-defs.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/memremap.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/pgtable.h \
    $(wildcard include/config/highpte.h) \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/proc-fns.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/glue-proc.h \
    $(wildcard include/config/cpu/arm7tdmi.h) \
    $(wildcard include/config/cpu/arm720t.h) \
    $(wildcard include/config/cpu/arm740t.h) \
    $(wildcard include/config/cpu/arm9tdmi.h) \
    $(wildcard include/config/cpu/arm920t.h) \
    $(wildcard include/config/cpu/arm922t.h) \
    $(wildcard include/config/cpu/arm925t.h) \
    $(wildcard include/config/cpu/arm926t.h) \
    $(wildcard include/config/cpu/arm940t.h) \
    $(wildcard include/config/cpu/arm946e.h) \
    $(wildcard include/config/cpu/arm1020.h) \
    $(wildcard include/config/cpu/arm1020e.h) \
    $(wildcard include/config/cpu/arm1022.h) \
    $(wildcard include/config/cpu/arm1026.h) \
    $(wildcard include/config/cpu/mohawk.h) \
    $(wildcard include/config/cpu/feroceon.h) \
    $(wildcard include/config/cpu/v6k.h) \
    $(wildcard include/config/cpu/pj4b.h) \
    $(wildcard include/config/cpu/v7.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/pgtable-nopud.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/pgtable-nop4d-hack.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/5level-fixup.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/pgtable-hwdef.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/pgtable-2level-hwdef.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/tlbflush.h \
    $(wildcard include/config/smp/on/up.h) \
    $(wildcard include/config/cpu/tlb/v4wt.h) \
    $(wildcard include/config/cpu/tlb/fa.h) \
    $(wildcard include/config/cpu/tlb/v4wbi.h) \
    $(wildcard include/config/cpu/tlb/feroceon.h) \
    $(wildcard include/config/cpu/tlb/v4wb.h) \
    $(wildcard include/config/cpu/tlb/v6.h) \
    $(wildcard include/config/cpu/tlb/v7.h) \
    $(wildcard include/config/arm/errata/720789.h) \
    $(wildcard include/config/arm/errata/798181.h) \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/pgtable-2level.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/pgtable.h \
    $(wildcard include/config/have/arch/transparent/hugepage/pud.h) \
    $(wildcard include/config/have/arch/soft/dirty.h) \
    $(wildcard include/config/arch/enable/thp/migration.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/huge_mm.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/sched/coredump.h \
    $(wildcard include/config/core/dump/default/elf/headers.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/vmstat.h \
    $(wildcard include/config/vm/event/counters.h) \
    $(wildcard include/config/debug/tlbflush.h) \
    $(wildcard include/config/debug/vm/vmacache.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/vm_event_item.h \
    $(wildcard include/config/memory/balloon.h) \
    $(wildcard include/config/balloon/compaction.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/nsproxy.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/ns_common.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/ptrace.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/fb.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/backlight.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/usb.h \
    $(wildcard include/config/usb/mon.h) \
    $(wildcard include/config/usb/led/trig.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/usb/ch9.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/usb/ch9.h \
    $(wildcard include/config/size.h) \
    $(wildcard include/config/att/one.h) \
    $(wildcard include/config/att/selfpower.h) \
    $(wildcard include/config/att/wakeup.h) \
    $(wildcard include/config/att/battery.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/pm_runtime.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/power_supply.h \
    $(wildcard include/config/thermal.h) \
    $(wildcard include/config/leds/triggers.h) \
    $(wildcard include/config/power/supply.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/leds.h \
    $(wildcard include/config/leds/brightness/hw/changed.h) \
    $(wildcard include/config/leds/trigger/disk.h) \
    $(wildcard include/config/leds/trigger/mtd.h) \
    $(wildcard include/config/leds/trigger/camera.h) \
    $(wildcard include/config/new/leds.h) \
    $(wildcard include/config/leds/trigger/cpu.h) \

/home/geyuxi/Desktop/make/factory/gt9xx.o: $(deps_/home/geyuxi/Desktop/make/factory/gt9xx.o)

$(deps_/home/geyuxi/Desktop/make/factory/gt9xx.o):
