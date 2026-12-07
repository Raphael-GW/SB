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
  cmpl $1, %eax
  jle fim

  movl $0, %edx
  movl $2, %r8d
  div %r8d
  movl %edx, localSize(%rbp)
  movl %eax, %edi
  call bin
  movl $10, %ecx
  mull %ecx
  movl localSize(%rbp), %ecx
  addl %ecx, %eax
fim:
  movq %rbp, %rsp
  popq %rbp
  ret
  
