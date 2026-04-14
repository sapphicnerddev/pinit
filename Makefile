# pinit makefile
# heavily adapted from the prism makefile

# CPU arch
ARCH ?= aarch64

SRC_ROOT := $(shell pwd)/src

# select the compiler based on ARCH
ifeq ($(ARCH), aarch64)
    CC      = aarch64-linux-gnu-gcc
    LD      = aarch64-linux-gnu-ld
else ifeq ($(ARCH), x86_64)
    CC      = x86_64-linux-gnu-gcc
    LD      = x86_64-linux-gnu-ld
else ifeq ($(ARCH), x86)
    CC      = gcc -m32
    LD      = ld -m elf_i386
else ifeq ($(ARCH), riscv64)
    CC      = riscv64-linux-gnu-gcc
    LD      = riscv64-linux-gnu-ld
else ifeq ($(ARCH), powerpc)
    CC      = powerpc-unknown-linux-gnu-gcc
    LD      = powerpc-unknown-linux-gnu-ld
else
    $(error Unsupported ARCH: $(ARCH). See Makefile for supported targets.)
endif

# stolen straight out of prism, keeping things simple :)
ifeq ($(ARCH), aarch64)
	CFLAGS_ARCH := -mgeneral-regs-only
else ifeq ($(ARCH), x86_64)
	CFLAGS_ARCH := -mno-sse -mno-sse2 -mno-mmx -mno-3dnow -mno-avx -mno-avx2
else ifeq ($(ARCH), x86)
	CFLAGS_ARCH := -mno-sse -mno-sse2 -mno-mmx -mno-3dnow -march=i686
else ifeq ($(ARCH), riscv64)
	CFLAGS_ARCH := -mno-relax -march=rv64imac -mabi=lp64
else ifeq ($(ARCH), powerpc)
	CFLAGS_ARCH := -mno-altivec -mno-vsx -msoft-float
endif

#
# very unfinished :3
#
