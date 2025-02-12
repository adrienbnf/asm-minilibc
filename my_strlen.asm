section .text
   global strlen
strlen:
    xor rax, rax ;Initialize the return value to 0

strlen_loop:
    cmp byte [rdi], 0x00 ;Verify if the character is \0
    je programm_end ;If condition above is true, jump to the end of the programm
    inc rdi
    inc rax
    jmp strlen_loop
programm_end:
    ret ;Return count previously stored in rax