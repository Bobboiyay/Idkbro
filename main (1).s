.extern printf
.data
minmaxerror:
    .asciz "Minimum(%lu) cannot be greater or equal to the maximum(%lu)\n"
.text
.globl rdrand64
.globl rand
.globl strlen
rdrand64:
    rdrand %rax
    ret
rand:
    sub %rdi, %rsi
    jle failure
    rdrand %rax
    xor %rdx, %rdx
    inc %rsi
    div %rsi
    mov %rdx, %rax
    add %rdi, %rax
    ret
failure:
    add %rdi, %rsi
    mov %rsi, %rdx
    mov %rdi, %rsi
    xor %rax, %rax
    lea minmaxerror(%rip), %rdi
    call printf
    mov $-10, %rdi
    mov $60, %rax
    syscall
strlen:
    xor %rbx, %rbx
    xor %rax, %rax
strlen_loop:
    add %rbx, (%rdi, %rax)
    jz strlen_ret
    inc %rax
    jmp strlen_loop
strlen_ret:
    ret
itoa:
    mov $1000000000000000000, %rbx
    xor %rcx, %rcx
    inc %rcx
    xor %rdx, %rdx
    add %rdx, %rdi
    js itoa_negloop
itoa_loop:
    sub %rbx, %rdi
    jz itoa_ret
    js itoa_next
    inc %rcx
itoa_negloop:
    sub %rbx, %rdi
    
.section .note.GNU-stack,"",@progbits
    