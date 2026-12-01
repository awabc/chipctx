LLVM ?= /opt/homebrew/opt/llvm/bin
LLD  ?= /opt/homebrew/opt/lld/bin/ld.lld
%.elf: %.S link.ld common.inc
	$(LLVM)/llvm-mc -triple=riscv32 -mattr=+m,+c,+zcmp -filetype=obj $< -o $*.o
	$(LLD) -T link.ld $*.o -o $@
	rm -f $*.o
all: zcmp_lost.elf minstret_write.elf minstret_stall.elf
