OUTPUT_ARCH(riscv)
ENTRY(start)
SECTIONS {
  . = 0x00100000;
  .vectors : { KEEP(*(.vectors)) }
  .text : { *(.text) }
}
