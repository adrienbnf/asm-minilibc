section .text
   global strstr

strstr:
    xor rax, rax ;Initialize the return value to NULL

strstr_loop:
    mov rdx, rsi ;Store beginning of needle in rdx
    mov rcx, rdi ;Store beginning of haystackin rcx
    jmp check_needle

check_needle:

    cmp dl, 0
    je strstr_found ;Needle is found at rdi adress

    cmp cl, dl
    jne next_segment_char ;Needle is not at rdi adress

    inc rdx
    inc rcx
    jmp check_needle

next_segment_char:
    cmp byte [rdi], 0
    je strstr_not_found ;If condition above is true, return NULL

    inc rdi ;Pass to the next character
    jmp strstr_loop

strstr_not_found
    ret ;Return NULL

strstr_found
    mov rax, rdi
    ret ;Return rdi adress