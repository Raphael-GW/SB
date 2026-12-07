.equ localSize, -16

.section .rodata
printF:
  .string "%d\n"

.text
.globl bin
.type bin, @function
bin:
  pushq %rbp
  movq %rsp, %rbp
  addq $localSize, %rsp

  movl %edi, %eax
  
