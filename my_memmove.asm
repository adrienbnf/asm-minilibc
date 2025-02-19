section .text
   global memmove
memmove:
    mov rax, rdi ;Store adress passed in arguments

memmove_loop:
    cmp rdx, 0 ;If no more byte to copy return
    je memmove_end
    mov cl, byte [rsi + rdx - 1] ;Replacing bytes by the end
    mov byte [rdi + rdx - 1], cl
    dec rdx
    jmp memmove_loop

memmove_end:
    ret ;Return adress stored in rax