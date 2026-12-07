.equ localSz, -16

.text
.globl main
.type main, @function
main:
  pushq %rbp
  movq %rsp, %rbp
  addq $localSz, %rsp

  movq $15, %rdx
  leaq -16(%rbp), %rsi
  movq $0, %rdi
  movq $0, %rax
  syscall

  movq %rsi, %rcx
  movq %rax, %r8
  movq %rax, %rdx
  movb (%rcx), %al
loop:
  cmpb $'a', %al
  jb prox
  cmpb $'z', %al
  ja prox

  subb $32, %al
  movb %al, (%rcx)
prox:
  incq %rcx
  movb (%rcx), %al
  decq %r8
  jnz loop

  movq $1, %rdi
  movq $1, %rax
  syscall

  movq %rbp, %rsp
  popq %rbp
  movq $0, %rdi
  movq $60, %rax
  syscall

