.386P
.model flat



.data
    buffer DB 12 DUP(0)
    
.code

_itoa PROC near
    ; Subroutine Prologue
    push    ebp
    mov     ebp, esp
    push    ebx
    push    esi
    push    edi

    mov     eax, [ebp+8]    

    mov edi, offset buffer ; char[12]
    mov esi, 11 ; ptr = 11
    mov byte ptr [edi + esi], 0 ; move null to end
    
    ; if num == 0
    cmp eax, 0
    jne _loop

    ; Add 0 to the string and return
    dec esi
    mov byte ptr [edi+esi], '0'
    jmp _return

_loop: ; number != 0 
    cmp eax, 0
    je  _return  
    
    mov edx, 0 ; edx is used in div so it needs to be cleared 
    mov ebx, 10
    div ebx ; edx = digit, eax = number ; Also the changer for the loop
    dec esi ; ptr--

    add dl,  '0'
    mov [edi+esi], dl

    jmp _loop

_return:
    ; Subroutine Epilogue
    mov     eax, edi
    add     eax, esi
    pop     edi
    pop     esi
    pop     ebx
    pop     ebp
    ret
        
_itoa ENDP
END