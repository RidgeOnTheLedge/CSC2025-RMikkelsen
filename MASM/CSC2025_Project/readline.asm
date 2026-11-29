.386P
.model flat

    extern _GetStdHandle@4:near
    extern _ReadConsoleA@20:near

.data

    inputHandle     DD ?
    outputHandle    DD ?
    prompt          DB 'Enter number 1: ', 0
    written         DD ?
    numCharsRead    DD ?
    numCharsToRead  DD 1024
    readBuffer      DB 1024 DUP(00h)

.code
; ebx, -ecx, edx
_readline PROC
    ; Subroutine Prologue
	push	ebp				
	mov		ebp, esp

	; mov		eax, [ebp+8]	; arg 

    ; stdin
    push -10
    call _GetStdHandle@4
    mov inputHandle, eax

    push 0
    push offset numCharsRead
    push numCharsToRead
    push offset readBuffer
    push inputHandle
    call _ReadConsoleA@20
    
    mov     ecx, numCharsRead
    mov     al, 0
    mov     readBuffer[ecx], al

    ; epilogue
    ; return in EAX
    mov eax, offset readBuffer ; offset return pointer
	pop		ebp				; epilogue
	ret
    
_readline ENDP
END