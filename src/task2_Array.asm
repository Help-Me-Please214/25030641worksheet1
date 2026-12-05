%include "asm_io.inc"

segment .data
    ;message to display
    msg1 db "the sum of the array is: ", 0

segment .bss
    ;reserves memory for array and result
    array resd 100 ; reserves 100 ints (400 bytes)
    result resd 1 ; reserves 1 int (4 bytes)

segment .text
    global asm_main

asm_main:
    pusha
    
    ;initialise array from 1-100
    mov ecx, 100 ; number of times loop should run 
    mov eax, 1 ; number to put in array
    mov edi, array ; pointer for positon in array

initialise:
    mov[edi], eax ; stores current num in current array positon
    add eax, 1 ; increases num by 1 for next array element
    add edi, 4 ; moves pointer to next array positon
    loop initialise ; decreases ecx by 1 until ecx is 0

    ;calculate sum of all elements
    mov ecx, 100 ; sets ecx to 100 num of elements to sum
    mov esi, array ; sets esi to starting array positon
    mov eax , 0 ; sets eax to 0, starting value for sum

sum_loop:
    add eax, [esi] ;adds current array element to total in eax
    add esi , 4 ; moves esi to next element 
    loop sum_loop ; decreases ecx by 1 until all elements are added

    mov [result], eax ; stores final sum from eax into result

    ;display result
    mov eax , msg1
    call print_string

    mov eax, [result] ; loads final sum into eax
    call print_int
    call print_nl

    popa
    mov eax , 0
    ret



