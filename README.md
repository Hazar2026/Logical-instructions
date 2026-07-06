# Logical Instructions Lab

## Objective

The objective of this lab is to learn how to perform logical instructions in Assembly language using NASM and GDB.

## Flowchart

The flowchart is included in this repository as flowchart.png.

Flowchart idea:

Start
Load value1 into EAX
XOR EAX with itself
Store result
Load value2 into EAX
TEST EAX with 1
Check if zero flag is set
If yes, the number is even and result = 0
If no, the number is odd and result = 1
End

## XOR Instruction

The first part of the program demonstrates that XORing an operand with itself changes the operand to 0.

The program first loads the value 25 into the EAX register.

Instruction used:

mov eax, [value1]
xor eax, eax

When an operand is XORed with itself, the result is 0. When I debugged the program in GDB, EAX changed from 25 to 0. This proves that XORing an operand with itself clears the value.

## TEST Instruction

The second part of the program gives a practical example of the TEST instruction.

The program loads the value 8 into EAX.

Instruction used:

mov eax, [value2]
test eax, 1

This checks the last bit of the number. If the last bit is 0, the number is even. If the last bit is 1, the number is odd.

The TEST instruction does not change the value in EAX. It only changes the CPU flags. Since 8 is even, the zero flag was set and the program jumped to the even_number label.

## Challenges

One challenge I had was understanding that the TEST instruction does not directly store a result. It only changes the CPU flags. I had to understand how the zero flag works so I could use the jump instruction correctly.

Another challenge was using GDB. I had to step through the program one instruction at a time and check the registers to see the result. At first, I typed assembly instructions inside GDB by mistake, but then I learned that GDB uses commands like stepi and info registers.

## Assembly Code

section .data
    value1 dd 25
    value2 dd 8
    result dd 0

section .text
    global _start

_start:
    ; Demonstrate XORing an operand with itself changes it to 0
    mov eax, [value1]
    xor eax, eax
    mov [result], eax

    ; Practical TEST example: check if value2 is even or odd
    mov eax, [value2]
    test eax, 1
    jz even_number

odd_number:
    mov dword [result], 1
    jmp end_program

even_number:
    mov dword [result], 0

end_program:
    mov eax, 1
    mov ebx, 0
    int 0x80

## Compile and Run

To compile:

nasm -f elf32 logical.asm -o logical.o

To link:

ld -m elf_i386 logical.o -o logical

To run:

./logical

## GDB Commands Used

gdb ./logical
break _start
run
disassemble _start
stepi
info registers eax
info registers eax eflags
quit

## Debugging Results

During debugging, EAX first contained 25. After stepping through the instruction xor eax, eax, EAX became 0.

For the TEST instruction, EAX contained 8. After test eax, 1, the zero flag was set because 8 is even. The program then jumped to the even_number label.