.386P
.model flat

.data

	
.code
; -eax, -edi, -esi, -ecx, -ebx, -eax
_atoi PROC near

	; Subroutine Prologue
	push	ebp
	mov		ebp, esp
	push	ebx
	push	esi
	push	edi

	
	;	Subroutine Body
	mov		edi, [ebp+8] ; address of first char
	mov		eax, 0			; result = 0
	mov		esi, 0			; i = 0
	mov		ebx, 10 	
	
	
	_loopStart:

		mov		ecx, 0
		mov		cl, [edi+esi]		; cl = str[i]

		; while (str[i] >= '0' && str[i] <= '9')
		cmp cl, '0' ; fix
		jb	_return ; below "0"
		cmp cl, '9' ; fix
		ja _return ; above '9'

		
		
		sub ecx, '0' ; int digit = str[i] - '0'
		mul ebx ; result = result * 10
		add eax, ecx ; result + digit	

		inc	esi ; i++

		jmp _loopStart

_return:
	; Subroutine Epilogue
	pop		edi
	pop		esi
	pop		ebx
	pop		ebp
	ret

_atoi ENDP
END