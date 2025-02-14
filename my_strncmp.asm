section .text
   global strncmp
strncmp:
    mov rax, 0 ;Initialize the return value to 0

strncmp_loop:
    cmp rdx, 0 ;If n parameter is 0 return
    je strncmp_end

    mov al, byte [rdi]
    mov cl, byte [rsi]
    sub al, cl
    movsx rax, al

    cmp al, 0
    jne strncmp_end ;If characters are different return
    cmp byte [rdi], 0x00 ;Verify if the character of str1 is \0
    je strncmp_end
    cmp byte [rsi], 0x00 ;Verify if the character of str2 is \0
    je strncmp_end

    inc rdi ;Pass to the next character of str1
    inc rsi ;Pass to the next character of str2
    dec rdx ;Decrement n parameter

    jmp strncmp_loop ;Re-do operations

strncmp_end:
    ret