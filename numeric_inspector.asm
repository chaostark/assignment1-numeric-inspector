MULTIPLIER equ 3

section .data
    byte_value db 0x2A
    word_value dw 0x1234
    dword_value dd 0x12345678
    qword_value dq 0x1122334455667788
    first_number dq 125
    second_number dq 8
    signed_number dq -37
    
section .bss
    byte_value_copy resb 1
    word_value_copy   resw 1
    dword_value_copy  resd 1
    qword_value_copy  resq 1
    first_number_copy  resq 1
    second_number_copy resq 1
    
    add_result resq 1
    sub_result resq 1
    imul_result resq 1
    quotient resq 1
    remainder resq 1
    signed_result resq 1
  
section .text
global main
main:
    mov rbp, rsp; for correct debugging
    movzx rax, byte [byte_value]
    movzx rbx, word [word_value]
    mov ecx, [dword_value]
    mov rdx, [qword_value]
    mov r8, [first_number]
    mov r9, [second_number]
    
    mov [byte_value_copy], al
    mov [word_value_copy], bx
    mov [dword_value_copy], ecx
    mov [qword_value_copy], rdx
    mov [first_number_copy], r8
    mov [second_number_copy], r9
    
    mov rax, r8
    add rax, r9
    mov [add_result], rax
    
    mov rax, r8
    sub rax, r9
    mov [sub_result], rax
    
    mov rax, r8
    imul rax, r9
    mov [imul_result], rax
    
    mov rax, r8
    xor rdx, rdx
    div r9
    mov [quotient], rax
    mov [remainder], rdx
    
    mov rax, [signed_number]
    add rax, r9
    mov [signed_result], rax
    
    xor rax, rax
    ret