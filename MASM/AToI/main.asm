.386P
.model flat

extern _GetStdHandle@4:near
extern _ReadConsoleA@20:near
extern _ExitProcess@4:near

.data

	inputHandle     DD ?
	numCharsRead    DD ?
	numCharsToRead  DD 1024
	readBuffer      DB 1024 DUP(0)
	answer          DD ?
.code

main PROC near
_main:

	push	ebp
	mov		ebp, esp

	call _atoi

	mov		esp, ebp
	pop		ebp

	push 0
	call _ExitProcess@4
main ENDP

_atoi PROC near
	; Subroutine Prologue
	push	ebp
	mov		ebp, esp
	push	ebx
	push	esi
	push	edi

	; Get stdin handle (-10)
	push	-10
	call	_GetStdHandle@4
	mov		inputHandle, eax

	; Read the string from the console
	push	0
	push	offset numCharsRead
	push	numCharsToRead
	push	offset readBuffer
	push	inputHandle
	call	_ReadConsoleA@20

	; Subroutine Body
	mov		edi, offset readBuffer	; first char
	mov		eax, 0					; result = 0
	mov		esi, 0					; i = 0
	mov		ebx, 10

	_loopStart:
		mov		ecx, 0
		mov		cl, [edi+esi]		; cl = str[i]

		cmp		cl, '0'
		jb		_loopEnd			; below '0'
		cmp		cl, '9'
		ja		_loopEnd			; above '9'

		sub		ecx, '0'			; digit = str[i] - '0'
		mul		ebx					; result = result * 10
		add		eax, ecx			; result = result + digit

		inc		esi					; i++
		jmp		_loopStart

	_loopEnd:
		add		eax, 23					; add 23
		mov		answer, eax				; save to memory location answer\
	
	; Subroutine Epilogue
		pop		edi
		pop		esi
		pop		ebx
		mov		esp, ebp
		pop		ebp
		ret


_atoi ENDP
END