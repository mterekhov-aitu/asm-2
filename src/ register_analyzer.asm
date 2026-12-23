section .data
    ; task 1
    value_a     dq 100
    value_b     dq 250
    value_c     dq 500
    byte_data   db 0x3A
    word_data   dw 0x1234

    numbers     dq 10, 20, 30, 40, 50
    ; task 4
    bit_a       db 0x3C
    bit_b       db 0x0F

section .bss
    ; task 2
    direct_res      resq 1
    indirect_res    resq 1
    indexed_res     resq 1
    elem2_res       resq 1
    elem3_res       resq 1
    elem5_res       resq 1

    ;task 4
    and_res     resb 1
    or_res      resb 1
    xor_res     resb 1
    not_res     resb 1

section .text
global main

main:
    ; task 1
    mov rax, [value_a]
    mov rbx, [value_b]
    mov rcx, [value_c]
    mov al,  [byte_data]
    mov dx,  [word_data]

    mov rax, 0x123456789ABCDEF0

    mov al, 0x55

    mov ax, 0x1122

    mov eax, 0xAABBCCDD

    ; task 2
    mov rax, rbx
    mov rcx, 100
    mov rdx, 0x1234

    mov rax, [numbers]
    mov [direct_res], rax

    lea rbx, [numbers]
    mov rax, [rbx]
    mov [indirect_res], rax

    mov rcx, 2
    mov rax, [rbx + rcx*8]
    mov [indexed_res], rax

    mov rax, [rbx + 8]
    mov [elem2_res], rax

    mov rax, [rbx + 16]
    mov [elem3_res], rax

    mov rax, [rbx + 32]
    mov [elem5_res], rax

    ; task 3
    mov rax, 25
    sub rax, 25

    mov ax, 3
    sub ax, 5

    mov al, 127
    add al, 1
    xor rax, rax

    ; task 4
    mov al, [bit_a]
    and al, [bit_b]
    mov [and_res], al

    mov al, [bit_a]
    or  al, [bit_b]
    mov [or_res], al

    mov al, [bit_a]
    xor al, [bit_b]
    mov [xor_res], al

    mov al, [bit_a]
    not al
    mov [not_res], al

    xor rax, rax
    ret
