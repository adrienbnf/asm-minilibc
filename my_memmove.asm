section .text
   global memmove
memmove:
    mov rax, rdi ;Store adress passed in arguments

memmove_loop:
    cmp rdx, 0 ;If no more byte to copy return
    je memmove_end
    mov al, byte [rsi] ;Take first byte of store at pointer src
    mov byte [rdi], al ;Copy to first byte stored at pointer dest
    dec rdx
    inc rdi ;Passing to next adress of memory area
    inc rsi ;Passing to next adress of memory area
    jmp memmove_loop

memmove_end:
    ret ;Return adress stored in rax