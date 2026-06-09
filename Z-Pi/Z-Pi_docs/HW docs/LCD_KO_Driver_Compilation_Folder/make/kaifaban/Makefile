 KDIR=/home/geyuxi/Desktop/zynq_linux/build/tmp/work/plnx_zynq7-xilinx-linux-gnueabi/linux-xlnx/4.14-xilinx-v2018.3+git999-r0/linux-xlnx-4.14-xilinx-v2018.3+git999

 
PWD := $(shell pwd)
 
CC 	= $(CROSS_COMPILE)gcc
 
ARCH =arm
 
MAKE =make
 
obj-m:=goodix_gt9xx.o
 
 
 
modules:
 
	$(MAKE) -C $(KDIR) ARCH=$(ARCH) CROSS_COMPLE=$(CROSS_COMPILE) M=$(PWD) modules
 
clean:
 
	make -C $(KDIR) ARCH=$(ARCH) CROSS_COMPLE=$(CROSS_COMPILE) M=$(PWD) clean
