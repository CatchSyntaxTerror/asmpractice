/*
 * This program takes in two numbers and adds them
 * Author: Youssef Amin
 */

.global _start
.intel_syntax noprefix

# glabal variables?
.section .data
    prompt1:    .asciz "Enter first number: "
    prompt2:    .asciz "Enter second number: "
    resultMsg:  .asciz "Result: "
    newline:    .asciz "\n"

# Allocate space... 
# Sort of like initializing a variable?
.section .bss
    num1:   .skip 8
    num2:   .skip 8
    result: .skip 8

.section .text
_start:
    # Prompt for first number
    mov rax, 1             # sys_write
    mov rdi, 1             # stdout
    lea rsi, prompt1
    mov rdx, 20            # length includes spaces
    syscall

    # Read first number
    mov rax, 0             # sys_read
    mov rdi, 0             # stdin
    lea rsi, num1
    mov rdx, 8
    syscall

    # Prompt for second number
    mov rax, 1
    mov rdi, 1
    lea rsi, prompt2
    mov rdx, 21
    syscall

    # Read second number
    mov rax, 0
    mov rdi, 0
    lea rsi, num2
    mov rdx, 8
    syscall

    # Convert ASCII to int 
    movzx eax, byte ptr [num1]   # convert first number
    sub eax, '0'
    movzx ebx, byte ptr [num2]   # convert second
    sub ebx, '0'

    # Add them
    add eax, ebx

    # Convert result to ASCII
    add eax, '0'
    mov [result], al

    # Print result 
    mov rax, 1
    mov rdi, 1
    lea rsi, resultMsg
    mov rdx, 8
    syscall

    # actually print the number >:(
    mov rax, 1
    mov rdi, 1
    lea rsi, result
    mov rdx, 1
    syscall

    # Print newline
    mov rax, 1
    mov rdi, 1
    lea rsi, newline
    mov rdx, 1
    syscall

    # Exit
    mov rax, 60
    xor rdi, rdi
    syscall