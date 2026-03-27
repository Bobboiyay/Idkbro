.extern printf
.data
minmaxerror:
    .asciz "Minimum(%lu) cannot be greater or equal to the maximum(%lu)\n"
.text
.globl rdrand64
.globl rand
.globl strlen
.globl itoa
append:
    xor %rbx, %rbx # current string
    xor %rcx, %rcx # string num
append_loop:
    sub $8, %rsp
    cmp $0, 8(%rsp)
    jne append_continue
    add $8, %rsp
    
append_continue:
    inc %rcx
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
    mov %rdi, %r10
    mov $10, %r9
    mov $12, %rax
    xor %rdi, %rdi
    syscall
    add $17, %rax
    mov $16, %rbx
    mov %rax, %rdi
    mov $12, %rax
    syscall
    mov %rax, %rsi # pointer
    xor %r11, %r11 # 0 flag idk
    xor %rdx, %rdx
    jmp itoa_skip
    or %r10, %rdx
    jns itoa_skip
    mov $0x7fffffffffffffff, %rcx
    and %rcx, %r10
    movb $45, 1(%rsi, %rbx)
    dec %rbx
itoa_skip:
    mov %r10, %rax
    xor %rdx, %rdx
    div %r9
    add $48, %rdx
    mov %rax, %r10
    movb %dl, 1(%rsi, %rbx)
    dec %rbx
    xor %rcx, %rcx
    add %r10, %rcx
    jnz itoa_skip
    mov %rsi, %rdi
    add $25, %rdi
    mov %rsi, %rax
trimmer:
    cmpb $48, 1(%rax)
    jl trimmed
    cmpb $57, 1(%rax)
    jg trimmed
    inc %rax
    ret
trimmed:
    inc %rax
    jmp trimmer
reversal:
    movb 1(%rsi), %dl
    movb 1(%rdi), %cl
    movb %cl, 1(%rsi)
    movb %dl, 1(%rdi)
    inc %rsi
    dec %rdi
    cmp %rdi, %rsi
    jg reversal
    ret
.section .note.GNU-stack,"",@progbits
    