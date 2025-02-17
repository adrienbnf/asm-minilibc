section .text
   global memcpy
memcpy:
    mov rax, rdi ;Store adress passed in arguments

memcpy_loop:
    cmp rdx, 0 ;If no more byte to copy return
    je memcpy_end
    mov al, byte [rsi] ;Take first byte of store at pointer src
    mov byte [rdi], al ;Copy to first byte stored at pointer dest
    dec rdx
    inc rdi ;Passing to next adress of memory area
    inc rsi ;Passing to next adress of memory area
    jmp memcpy_loop

memcpy_end:
    ret ;Return adress stored in rax