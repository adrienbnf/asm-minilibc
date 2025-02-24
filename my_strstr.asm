section .text
   global strstr

strstr:
    xor rax, rax ;Initialize the return value to NULL

strstr_loop:
    mov rdx, rsi ;Store beginning of needle in rdx
    mov rcx, rdi ;Store beginning of haystackin rcx
    jmp check_needle

check_needle:
    mov al, byte [rdx] ;Stock char of the needle in al

    cmp al, 0 ;If all needle has been checked
    je strstr_found ;Needle is found at rdi adress

    cmp byte [rcx], al ;Check if char of needle and char of haystack part are equal
    jne next_segment_char ;Needle is not at rdi adress

    inc rdx ;Check next character of needle
    inc rcx ;Check next character of haystack
    jmp check_needle

next_segment_char:
    cmp byte [rdi], 0 ;If end of the haystack string and not found yet
    je strstr_not_found 

    inc rdi ;Pass to the next character
    jmp strstr_loop

strstr_not_found
    xor rax, rax ;Initialize return value to NULL
    ret ;Return NULL

strstr_found
    mov rax, rdi
    ret ;Return rdi adress