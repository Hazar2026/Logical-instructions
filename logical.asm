section .data
    value1 dd 25
    value2 dd 8
    result dd 0

section .text
    global _start

_start:
    ; Part 1:
    ; Demonstrate that XORing an operand with itself changes it to 0

    mov eax, [value1]
    xor eax, eax
    mov [result], eax


    ; Part 2:
    ; Practical TEST example
    ; This checks if value2 is even or odd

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
