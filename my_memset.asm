section .text
   global memset
memset:
    mov rax, rdi ;Store adress passed in arguments

memset_loop:
    cmp rdx, 0 ;If no more byte to fill return
    je memset_end
    mov dword [rdi], esi ;Replace 4 byte store at rdi adress by the int constant
    dec rdx
    inc rdi ;Passing to next adress of memory area
    jmp memset_loop

memset_end:
    ret ;Return adress stored in rax