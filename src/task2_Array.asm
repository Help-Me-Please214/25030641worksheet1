%include "asm_io.inc"

segment .data
    msg1 db "the sum of the array is: ", 0

segment .bss
    array resd 100
    result resd 1

segment .text
    global asm_main

asm_main:
    pusha

    mov ecx, 100 ; number of times loop should run 
    mov eax, 1 ; number to put in array
    mov edi, array ; pointer for positon in array

initialise:
    mov[edi], eax
    add eax, 1
    add edi, 4
    loop initialise 

    mov ecx, 100
    mov esi, array
    mov eax , 0

sum_loop:
    add eax, [esi]
    add esi , 4
    loop sum_loop

    mov [result], eax

    mov eax , msg1
    call print_string

    mov eax, [result]
    call print_int
    call print_nl

    popa
    mov eax , 0
    ret



