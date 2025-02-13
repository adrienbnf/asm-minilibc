section .text
   global memset
memset:
    mov rax,rdi

memset_end:
    ret ;Return adress stored in rax