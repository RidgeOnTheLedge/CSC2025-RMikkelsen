.386P
.model flat

extern _GetStdHandle@4:near
extern _WriteConsoleA@20:near
extern _ExitProcess@4:near

.data
message         DB 'Hello from World', 13, 10, 0
outputHandle    DD ?
written         DD ?

.code

main PROC near
_main:
	; Subroutine Prologue
	push	ebp
	mov		ebp, esp

	push	offset message
	call	_PrintLine
	add		esp, 4				; eax = number of bytes written

	; Subroutine Epilogue
	mov		esp, ebp
	pop		ebp

	push	0
	call	_ExitProcess@4
main ENDP


_PrintLine PROC near
	; Subroutine Prologue
	push	ebp
	mov		ebp, esp
	push	esi

	; Get stdout handle (-11)
	push	-11
	call	_GetStdHandle@4
	mov		outputHandle, eax

	; find the length of the string
	mov		esi, [ebp+8] 
	mov		ecx, 0				; length = 0
	_count:
		cmp		byte ptr [esi+ecx], 0
		je		_counted		
		inc		ecx
		jmp		_count
	_counted:

	; WriteConsole
	push	0
	push	offset written
	push	ecx ; length
	push	esi	; string address
	push	outputHandle
	call	_WriteConsoleA@20

	mov		eax, written		; return the number of bytes written

	; Subroutine Epilogue
	pop		esi
	mov		esp, ebp
	pop		ebp
	ret
_PrintLine ENDP

END