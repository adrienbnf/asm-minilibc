section .text
   global strchr
strchr:
    mov rax,0x00 ;Initialize the return value to 0

strchr_loop:
    cmp byte [rdi], sil ;Verify if the character is equal to the searched character
    je strchr_end_found ;If condition above is true, end and return adress of the char in the string
    cmp byte [rdi], 0x00 ;Verify if the character is \0
    je strchr_end_not_found ;If condition above is true, end and return NULL
    inc rdi ;Pass to the next character
    jmp strchr_loop ;Re-do operations

strchr_end_found:
    mov rax, rdi
    ret ;Return adress stored in rax

strchr_end_not_found:
    ret ;Return adress stored in rax