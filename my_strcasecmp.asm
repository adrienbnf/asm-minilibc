section .text
   global strcasecmp
strcasecmp:
    mov rax, 0 ;Initialize the return value to 0

strcasecmp_loop:
    mov al, byte [rdi] ;Store character at rdi adress in al
    mov dl, byte [rsi] ;Store character at rdi adress in dl
    
convert_char1:
    cmp al, 'A' ;If al is not an uppercase letter go to comparaison
    jl convert_char2

    cmp al, 'Z' ;If al is not an uppercase letter go to comparaison
    jg convert_char2

    add al, 32 ;Make al a lowercase letter

convert_char2:
    cmp dl, 'A' ;If dl is not an uppercase letter go to comparaison
    jl strcasecmp_comparaison

    cmp dl, 'Z' ;If dl is not an uppercase letter go to comparaison
    jg strcasecmp_comparaison

    add dl, 32 ;Make dl a lowercase letter

strcasecmp_comparaison:
    sub al, dl ;Make difference between char of str1 and char of str2
    movsx rax, al ;Make difference between char of str1 and char of str2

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