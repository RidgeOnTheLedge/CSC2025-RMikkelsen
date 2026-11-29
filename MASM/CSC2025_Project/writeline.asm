.386P
.model flat

extern _GetStdHandle@4:near
extern _WriteConsoleA@20:near



.data

outputHandle    DD ?
written         DD ? 


.code

; The function writes a line, the arugment is the pointer to the string
_writeline PROC near
	; Subroutine Prologue
	push	ebp
	mov		ebp,	esp
	sub		esp,	4
	push	edi
    push    esi

	; Get stdout handle (-11)
    push    -11
    call    _GetStdHandle@4
    mov     outputHandle, eax       ; Save stdout handle

	;	Subroutine Body
	mov		eax,	[ebp+8] ; Move paramter 1 (msg) into EAX
    mov     esi, eax
    mov     edi, 0

	_loop_start:
        ; Read the byte at the address esi points to into al
        mov     al, [esi]
    
        ; Check for the null terminator (end of string)
        cmp     al, 0
        je      _loop_end

      
	    ; Write the single character pointed to by esi
        push    0
        push    offset written
        push    1                   ; length = 1 character
        push    esi                  ; pointer to the character
        push    outputHandle
        call    _WriteConsoleA@20


        ; Move to the next character in the string
        inc     edi
        inc     esi      
        jmp     _loop_start

    _loop_end:
	mov		[ebp-4],	edi
	mov     eax,        edi
    ; Subroutine Epilogue
    pop     esi
    pop		edi
	mov	    esp,	ebp
	pop		ebp
	ret


_writeline ENDP
END


