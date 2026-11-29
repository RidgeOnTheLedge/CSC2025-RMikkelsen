.386P
.model flat

; ebx, ecx, edx, esi, edi 	

extern _ExitProcess@4: near

.data

n		DD 46
.code

main PROC near
_main:
	mov		eax, n	; eax = n
	mov		ecx, eax		
	mov		ebx, 1			; previous = 1
	mov		edx, 1			; current = 1
	mov		eax, 1			; next = 1

	cmp		ecx, 2
	jbe		_done			
	sub		ecx, 2		

_loop:
	mov		eax, edx		; next = current
	add		eax, ebx		; next = current + previous
	mov		ebx, edx		; previous = current
	mov		edx, eax		; current = next
	loop	_loop			
	

_done:
	push edx
	call _ExitProcess@4

main ENDP
END

