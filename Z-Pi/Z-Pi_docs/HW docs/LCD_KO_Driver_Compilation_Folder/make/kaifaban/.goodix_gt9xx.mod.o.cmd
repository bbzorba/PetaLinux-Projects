cmd_/home/geyuxi/Desktop/make/kaifaban/goodix_gt9xx.mod.o := arm-linux-gnueabihf-gcc -Wp,-MD,/home/geyuxi/Desktop/make/kaifaban/.goodix_gt9xx.mod.o.d  -nostdinc -isystem /home/geyuxi/opt/pkg/petalinux/2018.3/tools/linux-i386/gcc-arm-linux-gnueabi/bin/../lib/gcc/arm-linux-gnueabihf/7.3.1/include -I/home/geyuxi/Desktop/kernel-zdyz/arch/arm/include -I./arch/arm/include/generated  -I/home/geyuxi/Desktop/kernel-zdyz/include -I./include -I/home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/uapi -I./arch/arm/include/generated/uapi -I/home/geyuxi/Desktop/kernel-zdyz/include/uapi -I./include/generated/uapi -include /home/geyuxi/Desktop/kernel-zdyz/include/linux/kconfig.h  -I/home/geyuxi/Desktop/make/kaifaban -I/home/geyuxi/Desktop/make/kaifaban -D__KERNEL__ -mlittle-endian -Wall -Wundef -Wstrict-prototypes -Wno-trigraphs -fno-strict-aliasing -fno-common -fshort-wchar -Werror-implicit-function-declaration -Wno-format-security -std=gnu89 -fno-PIE -fno-dwarf2-cfi-asm -fno-ipa-sra -mabi=aapcs-linux -mno-thumb-interwork -mfpu=vfp -funwind-tables -marm -D__LINUX_ARM_ARCH__=7 -march=armv7-a -msoft-float -Uarm -fno-delete-null-pointer-checks -Wno-frame-address -Wno-format-truncation -Wno-format-overflow -Wno-int-in-bool-context -Os -Wno-maybe-uninitialized --param=allow-store-data-races=0 -DCC_HAVE_ASM_GOTO -Wframe-larger-than=1024 -fno-stack-protector -Wno-unused-but-set-variable -Wno-unused-const-variable -fomit-frame-pointer -fno-var-tracking-assignments -Wdeclaration-after-statement -Wno-pointer-sign -fno-strict-overflow -fconserve-stack -Werror=implicit-int -Werror=strict-prototypes -Werror=date-time -Werror=incompatible-pointer-types -Werror=designated-init  -DKBUILD_BASENAME='"goodix_gt9xx.mod"'  -DKBUILD_MODNAME='"goodix_gt9xx"' -DMODULE  -c -o /home/geyuxi/Desktop/make/kaifaban/goodix_gt9xx.mod.o /home/geyuxi/Desktop/make/kaifaban/goodix_gt9xx.mod.c

source_/home/geyuxi/Desktop/make/kaifaban/goodix_gt9xx.mod.o := /home/geyuxi/Desktop/make/kaifaban/goodix_gt9xx.mod.c

deps_/home/geyuxi/Desktop/make/kaifaban/goodix_gt9xx.mod.o := \
    $(wildcard include/config/module/unload.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/module.h \
    $(wildcard include/config/modules.h) \
    $(wildcard include/config/sysfs.h) \
    $(wildcard include/config/modules/tree/lookup.h) \
    $(wildcard include/config/livepatch.h) \
    $(wildcard include/config/unused/symbols.h) \
    $(wildcard include/config/module/sig.h) \
    $(wildcard include/config/generic/bug.h) \
    $(wildcard include/config/kallsyms.h) \
    $(wildcard include/config/smp.h) \
    $(wildcard include/config/tracepoints.h) \
    $(wildcard include/config/tracing.h) \
    $(wildcard include/config/event/tracing.h) \
    $(wildcard include/config/ftrace/mcount/record.h) \
    $(wildcard include/config/constructors.h) \
    $(wildcard include/config/strict/module/rwx.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/list.h \
    $(wildcard include/config/debug/list.h) \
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
  /home/geyuxi/opt/pkg/petalinux/2018.3/tools/linux-i386/gcc-arm-linux-gnueabi/lib/gcc/arm-linux-gnueabihf/7.3.1/include/stdarg.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/linkage.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/stringify.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/export.h \
    $(wildcard include/config/have/underscore/symbol/prefix.h) \
    $(wildcard include/config/modversions.h) \
    $(wildcard include/config/module/rel/crcs.h) \
    $(wildcard include/config/trim/unused/ksyms.h) \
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
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/stat.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/uapi/asm/stat.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/stat.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/time.h \
    $(wildcard include/config/arch/uses/gettimeoffset.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/seqlock.h \
    $(wildcard include/config/debug/lock/alloc.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/spinlock.h \
    $(wildcard include/config/debug/spinlock.h) \
    $(wildcard include/config/generic/lockbreak.h) \
    $(wildcard include/config/preempt.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/preempt.h \
    $(wildcard include/config/preempt/count.h) \
    $(wildcard include/config/debug/preempt.h) \
    $(wildcard include/config/preempt/notifiers.h) \
  arch/arm/include/generated/asm/preempt.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/preempt.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/thread_info.h \
    $(wildcard include/config/thread/info/in/task.h) \
    $(wildcard include/config/debug/stack/usage.h) \
    $(wildcard include/config/debug/kmemleak.h) \
    $(wildcard include/config/have/arch/within/stack/frames.h) \
    $(wildcard include/config/hardened/usercopy.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/bug.h \
    $(wildcard include/config/bug/on/data/corruption.h) \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/bug.h \
    $(wildcard include/config/debug/bugverbose.h) \
    $(wildcard include/config/arm/lpae.h) \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/opcodes.h \
    $(wildcard include/config/cpu/endian/be32.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/bug.h \
    $(wildcard include/config/bug.h) \
    $(wildcard include/config/generic/bug/relative/pointers.h) \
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
    $(wildcard include/config/cpu/sa1100.h) \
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
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/bottom_half.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/spinlock_types.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/spinlock_types.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/lockdep.h \
    $(wildcard include/config/lockdep.h) \
    $(wildcard include/config/lock/stat.h) \
    $(wildcard include/config/lockdep/crossrelease.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/rwlock_types.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/spinlock.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/prefetch.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/processor.h \
    $(wildcard include/config/have/hw/breakpoint.h) \
    $(wildcard include/config/arm/errata/754327.h) \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/hw_breakpoint.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/unified.h \
    $(wildcard include/config/arm/asm/unified.h) \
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
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/atomic.h \
    $(wildcard include/config/generic/atomic64.h) \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/atomic.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/cmpxchg.h \
    $(wildcard include/config/cpu/sa110.h) \
    $(wildcard include/config/cpu/v6.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/cmpxchg-local.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/asm-generic/atomic-long.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/math64.h \
    $(wildcard include/config/arch/supports/int128.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/time64.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/time.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/uidgid.h \
    $(wildcard include/config/multiuser.h) \
    $(wildcard include/config/user/ns.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/highuid.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/kmod.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/umh.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/gfp.h \
    $(wildcard include/config/zone/dma.h) \
    $(wildcard include/config/zone/dma32.h) \
    $(wildcard include/config/zone/device.h) \
    $(wildcard include/config/numa.h) \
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
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/threads.h \
    $(wildcard include/config/nr/cpus.h) \
    $(wildcard include/config/base/small.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/numa.h \
    $(wildcard include/config/nodes/shift.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/nodemask.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/bitmap.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/string.h \
    $(wildcard include/config/binary/printf.h) \
    $(wildcard include/config/fortify/source.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/string.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/string.h \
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
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/errno.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/errno.h \
  arch/arm/include/generated/uapi/asm/errno.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/asm-generic/errno.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/asm-generic/errno-base.h \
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
    $(wildcard include/config/hotplug/cpu.h) \
    $(wildcard include/config/prove/rcu.h) \
    $(wildcard include/config/rcu/boost.h) \
    $(wildcard include/config/arch/weak/release/acquire.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/cpumask.h \
    $(wildcard include/config/cpumask/offstack.h) \
    $(wildcard include/config/debug/per/cpu/maps.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/rcutree.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/workqueue.h \
    $(wildcard include/config/debug/objects/work.h) \
    $(wildcard include/config/freezer.h) \
    $(wildcard include/config/wq/watchdog.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/timer.h \
    $(wildcard include/config/debug/objects/timers.h) \
    $(wildcard include/config/no/hz/common.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/ktime.h \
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
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/smp.h \
    $(wildcard include/config/up/late/init.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/llist.h \
    $(wildcard include/config/arch/have/nmi/safe/cmpxchg.h) \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/smp.h \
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
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/sysctl.h \
    $(wildcard include/config/sysctl.h) \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/rbtree.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/sysctl.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/elf.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/elf.h \
    $(wildcard include/config/vdso.h) \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/auxvec.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/uapi/asm/auxvec.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/vdso_datapage.h \
  /home/geyuxi/Desktop/kernel-zdyz/arch/arm/include/asm/user.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/elf.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/uapi/linux/elf-em.h \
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
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/kref.h \
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/refcount.h \
    $(wildcard include/config/refcount/full.h) \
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
  /home/geyuxi/Desktop/kernel-zdyz/include/linux/vermagic.h \
  include/generated/utsrelease.h \

/home/geyuxi/Desktop/make/kaifaban/goodix_gt9xx.mod.o: $(deps_/home/geyuxi/Desktop/make/kaifaban/goodix_gt9xx.mod.o)

$(deps_/home/geyuxi/Desktop/make/kaifaban/goodix_gt9xx.mod.o):
