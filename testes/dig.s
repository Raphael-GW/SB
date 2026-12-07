.equ localSize, -16

.section .rodata
printFormat:
  .string "%d\n"

.text
.globl dig
.type dig, @function
dig:
  pushq %rbp
  movq %rsp, %rbp
  addq $localSize, %rsp

  movl %edi, %eax
  cmpl $9, %eax
  jle fim

  movl $10, %ecx
  movl $0, %edx
  divl %ecx
  movl %edx, localSize(%rbp)
  
  movl %eax, %edi
  call dig
  movl localSize(%rbp), %r8d
  addl %r8d, %eax
fim:
  movq %rbp, %rsp
  popq %rbp
  ret
