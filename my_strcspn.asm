section .text
   global strcspn
strcspn:
    mov rax, 0 ;Initialize the return value to 0

strcspn_loop:
    cmp byte [rdi], 0
    je strcspn_end ;If end of the segment return rax

    mov rdx, rsi ;Store beginning of reject in rdx
    jmp check_reject_list

check_reject_list:
    mov dl, byte [rdx]

    cmp dl, 0
    je next_segment_char ;Go to next character of segment

    cmp byte [rdi], dl
    je strcspn_end ;End programm and return rax

    inc rdx
    jmp check_reject_list

next_segment_char:
    inc rdi ;Pass to the next character
    inc rax ;Increment lenght without chat in reject
    jmp strcspn_loop

strcspn_end
    ret ;Return counter
