.section .bss
.lcomm vet1, 256
.lcomm vet2, 256
.lcomm vet3, 512

.section .rodata
printFormat:
 .string "%d "

.text
.globl main
.type main, @function
main:
  pushq %rbp
  movq %rsp, %rbp

  movq $vet1, %rcx
  movq $vet2, %rdx
  movl $3, %r8d
  movl $4, %r9d
  movl $0, %ebx
loop1:
  movl %ebx, %eax
  imull %r8d, %eax
  movl %eax, (%rcx)

  movl %ebx, %eax
  imull %r9d, %eax
  movl %eax, (%rdx)

  addq $4, %rdx
  addq $4, %rcx
  incl %ebx
  cmpl $64, %ebx
  jl loop1

  movq $vet1, %rcx
  movq $vet2, %rbx
  movq $vet3, %rdx
  movl $0, %r8d
loop2:
  movl (%rcx), %eax
  movl %eax, (%rdx)
  addq $4, %rdx
  
  movl (%rbx), %eax
  movl %eax, (%rdx)
  addq $4, %rdx

  addl $2, %r8d
  addq $4, %rcx
  addq $4, %rbx
  cmpl $128, %r8d
  jl loop2

  movq $vet3, %r12
  movl $0, %ebx
lopp:
  movl (%r12), %esi
  movq $printFormat, %rdi
  movl $0, %eax
  call printf

  addq $4, %r12
  incl %ebx
  cmp $128, %ebx
  jl lopp

  movl $0, %eax
  movq %rbp, %rsp
  popq %rbp
  ret
