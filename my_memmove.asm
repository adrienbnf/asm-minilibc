section .text
   global memmove
memmove:
    mov rax, rdi ;Store adress passed in arguments
    cmp rdi, rsi ;Check if src adress is superior or inferior
    jl memmove_loop_src_adress_superior
    jge memmove_loop_src_adress_inferior_or_equal

memmove_loop_src_adress_superior:
    cmp rdx, 0 ;If no more byte to copy return
    je memmove_end
    mov cl, byte [rsi] ;Replacing bytes by the begining to avoid overlap
    mov byte [rdi], cl
    dec rdx
    inc rdi ;Passing to next adress of memory area
    inc rsi ;Passing to next adress of memory area
    jmp memmove_loop_src_adress_superior

memmove_loop_src_adress_inferior_or_equal:
    cmp rdx, 0 ;If no more byte to copy return
    je memmove_end
    mov cl, byte [rsi + rdx - 1] ;Replacing bytes by the end to avoid overlap
    mov byte [rdi + rdx - 1], cl
    dec rdx
    jmp memmove_loop_src_adress_inferior_or_equal

memmove_end:
    ret ;Return adress stored in rax