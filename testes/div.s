.equ localSize, -16

.section .rodata
printF:
  .string "%d"

.text
.globl main
.type main, @function
main:
  pushq %rbp
  movq %rsp, %rbp
  addq $localSize, %rsp

  leaq -16(%rbp), %rsi
  movq $printF, %rdi
  movl $0, %eax
  call scanf
  
  leaq -12(%rbp), %rsi
  movq $printF, %rdi
  movl $0, %eax
  call scanf

  movl -12(%rbp), %r8d
  movl -16(%rbp), %eax
  cltd
  idivl %r8d
  movl %eax, -8(%rbp)

  movl %eax, %esi
  movq $printF, %rdi
  movl $0, %eax
  call printf

  movl $0, %eax
  movq %rbp, %rsp
  popq %rbp
  ret
