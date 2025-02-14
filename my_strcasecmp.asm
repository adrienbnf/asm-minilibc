section .text
   global strcasecmp
strcasecmp:
    mov rax, 0 ;Initialize the return value to 0

strcasecmp_loop:
    mov al, byte [rdi]
    mov dl, byte [rsi]
    or al, 32
    or dl, 32
    sub al, dl
    movsx rax, al

    cmp al, 0
    jne strcasecmp_end ;If characters are different return
    cmp byte [rdi], 0x00 ;Verify if the character of str1 is \0
    je strcasecmp_end
    cmp byte [rsi], 0x00 ;Verify if the character of str2 is \0
    je strcasecmp_end

    inc rdi ;Pass to the next character of str1
    inc rsi ;Pass to the next character of str2
    jmp strcasecmp_loop ;Re-do operations

strcasecmp_end:
    ret