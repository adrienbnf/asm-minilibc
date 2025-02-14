section .text
   global strcmp
strcmp:
    mov rax, 0 ;Initialize the return value to 0

strcmp_loop:
    mov al, byte [rdi]
    mov dl, byte [rsi]
    sub rdi, rsi
    movsx rax, al
    cmp al, 0
    jne strcmp_end ;If characters are different return
    cmp byte [rdi], 0x00 ;Verify if the character of str1 is \0
    je strcmp_end
    cmp byte [rsi], 0x00 ;Verify if the character of str2 is \0
    je strcmp_end
    inc rdi ;Pass to the next character of str1
    inc rsi ;Pass to the next character of str2
    jmp strcmp_loop ;Re-do operations

strcmp_end:
    ret