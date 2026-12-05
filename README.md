# Worksheet 1 - Cameron Gifford (25030641)
#### Claude was used for formatting the README all words are my own
## Task 1
### task1.asm – adding two integers

**Purpose:** this program adds two integers from memory and prints them.

#### Initialised data

segment .data tells the assembler the following lines are the intialised data section with both integer lines defining the numers.

```nasm
segment .data
    integer1 dd 15 ; first int
    integer2 dd 6 ; second int#
```

#### Uninitialised data

segment .bss tells assembler the below line is reserved for unintialsied data resd 1 reserves 1 double word which is for 4 bytes for the result.

```nasm
segment .bss
    result resd 1 ; result
```

#### Code

```nasm
segment .text
    global asm_main
    asm_main:
        pusha
        mov eax, [integer1] ; eax = int1
        add eax, [integer2] ; eax = int1 + int2
        mov [result], eax ; result = int1 + int2
        call print_int ; print result
        popa
        mov eax, 0
        ret ; return to driver.c
```

segment .text lets the assembler know where the instructions start. Global asm_main makes it so that the driver.c can find can calll it.

- **pusha** saves the values on all current registers onto the stack this makes it so that neccessary data isnt overwritten later.
- **mov eax, [integer1]** copies the value stored at the memory address which is integer1 into the eax the square brackets mean that get the value inside the memory address
- **add eax, [integer2]** fetches the value at integer2 and adds it to eax then stores the sum into eax
- **mov [result], eax** moves the value in the eax into the memory reserved for the result
- **call print_int** calls an external function from asm_io library which reads the value in eax and and prints it
- **popa** restores the original register values which werte pushed before
- **mov eax, 0** resets the eax value back to 0 this means that asm_main returns 0(success) to the drive.c
- **ret** ends asm_main and returns control to driver.c ,without it, execution goes into whatever code comes next.

#### Result

![alt text](Task1Output.png)

## Task1_2

**Purpose:** This program accepts 2 integers from the user and then adds them and outputs the sum along with text


#### Code

```nasm
segment .data
    msg1 db "Enter a number: ", 0
```
msg1 stores the string as an address.
db(defines bytes) gives a sequence of single bytes in memory each character taking 1 byte.
0 marks the end of the string in the memory this is because print_string reads one byte until it reaches 0.

```nasm
    mov  eax, msg1          ; address of the prompt
    call print_string
    call read_int
    mov  [integer1], eax
```
mov eax, msg1 loads the starting memory address to the text into eax msg1 has no brackets to signify it is a memory address which is what print_string expects to find where to start printing.

call read_int waits for the user to input a number and confirm it before converting it to binary and storing it into eax.

mov [integer1], eax takes the value inside of eax and stores it inside of the memory location integer1. integer1 uses bracket because the program needs the value instead of an address


### Problem: Prompt not appearing

![alt text](task1_2Problem.png)

When I ran the program it just waited for me to input a number and then the program asked me to input another number i did so and then it output the result with text giving the 2 numbers and the result. Initially when i had compiled and ran it i thought the first line of text would begin at the start and therefore was slighlty confused when nothing was happening when i tried typing i realised the issue and that code was solid. I think this may be because of the imported fucntion of print_string and how it renders the output by storing the results in memory first and only outputting them at the end.

#### Result

![alt text](task1_2Output.png)

## Task 2 Array

Had a few small issues when writing had a few attempts where i had to recompile because of misspelling such as mov to move was quickly remedied and not many other issues with the project. Decided pretty quickly that a pointer would be best to search through an array because of in class content and simplicicty.

#### Code

```nasm
segment .bss
    array resd 100
    result resd 1
```
array resd 100 reserves 100 ints which is 400 bytes because each int is a dd 100 is the size require for the project

```nasm
initialise:
    mov[edi], eax
    add eax, 1
    add edi, 4
    loop initialise 

    mov ecx, 100
    mov esi, array
    mov eax , 0
```

Edi is the pointer to the current position in the array

#### Result

![alt text](Task2_Array_Output.png)


## Task 2 welcome message

#### Purpose
This program takes the name of the user asks them how many times they want the welcome to be printed if it is between 51-99 it is printed otherwise an error appears because the worksheet says greater than 50 and less than 100.

Had an issue where I had put read_string meaning it wouldnt take the name however there isnt a function for that like there is for read_int. Therefore I used extern scanf to declare the scanf function to the assembler which came from the C library so that it can read the keyboard input and save it in memory for when it is later used.

![alt text](Task2_Welcome_ReadString.png)

Old code
```nasm
; get name from user
    mov eax, msg1 
    call print_string
    mov eax, name 
    call read_string
```

New code

```nasm
; get name from user
    mov eax, msg1 
    call print_string
    push name ; 2 argument is where to store text
    push name_fmt ; 1 argument %99s which reads 1 word and reads a max of 99 characters 
    call scanf
    add esp, 8 ; removes the 2 arguments
```

Had an issue where the loop wouldnt end so kept printing welcome immediately after giving my name. This was because read_int would store it in eax but it would never be saved which i had thought was what the line mov eax, [number] had been doing but it had been just loading it into eax i needed mov [number] , eax first. that is why when i tried to run it the loop tried to -1 from the ecx leading to a integer underflow causing it to loop.

![alt text](Task2_Welcome_Infinite_Loop.png)

Old code
```nasm
call read_int
mov eax, [number]
```
New Code
```nasm
    call read_int
    mov [number], eax
    mov eax, [number]
```

Had an issue where no matter which value i put in would not work this is because I had put the incorrect branching command. So that everything which was below 100 in the correct range would cause an error. I replaced jle with the correct jge so that everything over 100 or more was rejected.

![alt text](Task2_Welcome_Range_Error.png)

```nasm
    cmp eax, 100
    jle error
```

```nasm
    cmp eax, 100
    jge error
```

#### Results

Successful output 

![alt text](Task2_Welcome_Successful_Output.png)

51-99 within range

Lower bound test 

![alt text](Task2_Welcome_LBound.png)

50 rejected , not in 51-99 range

Upper bound test 

![alt text](Task2_Welcome_UBound.png)

100 rejected , not in 51-99