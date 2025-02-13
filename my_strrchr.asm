section .text
   global strrchr
strrchr:
    mov rax,0x00 ;Initialize the return value to 0

strrchr_loop:
    cmp byte [rdi], sil ;Verify if the character is equal to the searched character
    je store_adress ;If condition above is true, end and return adress of the char in the string
    cmp byte [rdi], 0x00 ;Verify if the character is \0
    je strrchr_end ;If condition above is true, end and return NULL
    inc rdi ;Pass to the next character
    jmp strrchr_loop ;Re-do operations

store_adress:
    mov rax, rdi ;Store last occurence of searched char
    cmp sil, 0x00 ;If the searched character is \0 we should not go further in the string
    je strrchr_end
    inc rdi ;Pass to the next character
    jmp strrchr_loop ;Re-do operations

strrchr_end:
    ret ;Return adress stored in rax
