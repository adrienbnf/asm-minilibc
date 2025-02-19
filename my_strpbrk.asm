section .text
   global strpbrk
strpbrk:
    xor rax, rax ;Initialize the return value to NULL

strpbrk_loop:
    mov rdx, rsi ;Store beginning of accept in rdx
    jmp check_accept_list

check_accept_list:
    mov al, byte [rdx]

    cmp al, 0
    je next_segment_char ;Go to next character of segment

    cmp byte [rdi], al
    je strpbrk_found ;End programm and return adress in rdi

    inc rdx
    jmp check_accept_list

next_segment_char:
    cmp byte [rdi], 0
    je strpbrk_not_found ;If condition above is true, return NULL

    inc rdi ;Pass to the next character
    jmp strpbrk_loop

strpbrk_not_found
    ret ;Return NULL

strpbrk_found
    mov rax, rdi
    ret ;Return rdi adress