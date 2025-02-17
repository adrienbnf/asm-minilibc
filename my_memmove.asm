section .text
   global memmove
memmove:
    mov rax, rdi ;Store adress passed in arguments

memmove_loop:
    cmp rdx, 0 ;If no more byte to copy return
    je memmove_end
    mov al, byte [rsi + rdx - 1] ;Take first byte of store at pointer src
    mov byte [rdi + rdx - 1], al ;Copy to first byte stored at pointer dest
    dec rdx
    jmp memmove_loop

memmove_end:
    ret ;Return adress stored in rax