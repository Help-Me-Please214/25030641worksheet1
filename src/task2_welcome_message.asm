%include "asm_io.inc"
extern scanf

segment .data
    msg1 db "Enter your name: " , 0
    msg2 db "How many times to print? ", 0
    msg3 db " Welcome " , 0
    msg4 db "Error , number of times must be greater than 50 and less than 100", 0
    name_fmt db "%99s" , 0

segment .bss
    name resb 100
    number resd 1

segment .text
    global asm_main

asm_main:
    pusha

    ; get name from user
    mov eax, msg1 
    call print_string
    push name
    push name_fmt
    call scanf
    add esp, 8

    ;get number of times
    mov eax, msg2
    call print_string
    call read_int
    mov [number], eax
    mov eax, [number]

    ;if num of times is 50 or less prompts error
    cmp eax, 50
    jle error

    ;if num of times is 100 or more prompts error
    cmp eax, 100
    jge error

    mov ecx, [number]

loop_start:
    mov eax , msg3 
    call print_string

    mov eax, name
    call print_string

    loop loop_start 

    popa
    mov eax, 0
    ret

error:
    mov eax, msg4
    call print_string
    call print_nl
    popa
    mov eax , 0
    ret







