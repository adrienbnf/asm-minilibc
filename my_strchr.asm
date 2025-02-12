section .text
   global strchr
strchr:
    mov rax,0x00 ;Initialize the return value to 0

strchr_loop:
    cmp byte [rdi], 0x00 ;Verify if the character is \0
    je programm_end_not_found ;If condition above is true, end and return NULL
    cmp byte [rdi], sil ;Verify if the character is equal to the searched character
    je programm_end_found ;If condition above is true, end and return adress of the char in the string
    inc rdi ;Pass to the next character
    jmp strchr_loop ;Re-do operations
programm_end_found:
    mov rax, rdi
    ret ;Return adress stored in rax

programm_end_not_found:
    ret ;Return adress stored in rax