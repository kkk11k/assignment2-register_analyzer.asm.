section .data
value_a dq 100
value_b dq 250
value_c dq 500
byte_data db 0x3A
word_data dw 0x1234
numbers dq 10, 20, 30, 40, 50
first_value dq 0
second_value dq 0
third_value dq 0
fifth_value dq 0
fifth_displacement dq 0
first_direct dq 0
bit_a db 0x3C
bit_b db 0x0F
and_result db 0
or_result db 0
xor_result db 0
not_result db 0
section .bss
section .text
global main
main:
    mov rbp, rsp; for correct debugging
    mov rax, [value_a]
    mov rbx, [value_b]
    mov rcx, [value_c]
    mov al, [byte_data]
    mov dx, [word_data]
    mov rax, 0x123456789ABCDEF0
    mov al, 0x55
    mov ax, 0x1122
    mov eax,0xAABBCCDD
    mov rax, rbx
    mov rcx, 100
    mov rdx, 0x1234
    mov rax, [numbers]
    mov [first_direct], rax
    lea rbx, [numbers]
    mov rax, [rbx]
    mov [first_value], rax
    lea rbx, [numbers]
    mov rcx, 2
    mov rax, [rbx + rcx*8]
    mov [third_value], rax
    mov rax,[numbers + 8]
    mov [second_value], rax
    lea rbx, [numbers]
    mov rcx, 4
    mov rax, [rbx + rcx*8]
    mov [fifth_value], rax
    lea rbx, [numbers]
    mov rax, [rbx + 32]
    mov [fifth_displacement], rax
    mov rax, 25 
    sub rax, 25 
    mov ax, 3 
    sub ax, 5
    mov al, 127
    add al, 1 
    mov al, [bit_a] 
    and al, [bit_b] 
    mov [and_result], al
    mov al, [bit_a] 
    or al, [bit_b]
    mov [or_result], al
    mov al, [bit_a] 
    xor al, [bit_b]
    mov [xor_result], al
    mov al, [bit_a] 
    not al 
    mov [not_result], al
    ret
