%include "asm_io.inc"
extern scanf

segment .data
    ; Messages to display
    msg1 db "Enter your name: " , 0
    msg2 db "How many times to print? ", 0
    msg3 db " Welcome " , 0
    msg4 db "Error , number of times must be greater than 50 and less than 100", 0
    name_fmt db "%99s" , 0

segment .bss
    ;reserves memory to store input
    name resb 100 ; reserves 100 bytes for name
    number resd 1 ; reserves 4 bytes for num

segment .text
    global asm_main

asm_main:
    pusha

    ; get name from user
    mov eax, msg1 ; loads msg1
    call print_string
    push name ; where scanf stores name 
    push name_fmt ; pushes scanf format onto the stack
    call scanf ; reads and stores name
    add esp, 8 ; cleans up the 8 bytes used in the arguments

    ;get number of times
    mov eax, msg2 ; loads msg2
    call print_string
    call read_int ; reads int from user ,stores it in eax
    mov [number], eax ; stores the entered value in num
    mov eax, [number] ; loads num in eax for cmp

    ;if num of times is 50 or less prompts error
    cmp eax, 50 ; compares eax value
    jle error ; jumps to error if eax <= 50

    ;if num of times is 100 or more prompts error
    cmp eax, 100 
    jge error ; jumps to error if eax >= 100

    mov ecx, [number] ; sets ecx to num of loops input 

loop_start:
    ;prints Welcome + name once per loop
    mov eax , msg3 
    call print_string

    mov eax, name
    call print_string

    loop loop_start ; decreases ecx by 1 and repeats until ecx is 0

    popa
    mov eax, 0
    ret

error:
    ;out of range print error then return to driver.c
    mov eax, msg4
    call print_string
    call print_nl
    popa
    mov eax , 0
    ret