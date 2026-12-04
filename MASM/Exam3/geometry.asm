.386P
.model flat



extern _GetStdHandle@4:near
extern _WriteConsoleA@20:near
extern _ExitProcess@4:near

.data

outputHandle    DD ?
prompt          DB 'Length or breadth cannot be 0', 0
written         DD ? 


.code


_calc_area PROC ; -eax, -edi, -esi, -ecx, -ebx, -eax

	; Subroutine Prologue
	push	ebp
	mov		ebp, esp
	push	ebx
	push	esi
	push	edi

	mov		ebx, [ebp+8] ; length
	mov		eax, [ebp+12] ; breadth

	cmp	ebx, 0
	je _exit

	cmp eax, 0 
	je _exit

	; eax * ebx
	mul ebx

	; Subroutine Epilogue
	pop		edi
	pop		esi
	pop		ebx
	pop		ebp
	ret

	_exit:
		; Get stdout handle (-11)
		push -11
		call _GetStdHandle@4
		mov outputHandle, eax       ; Save stdout handle!

		push    0
		push    offset written
		push    30                ; length
		push    offset prompt                ; message
		push    outputHandle
		call    _WriteConsoleA@20
	
		push 0 ; print out total cost
		call _ExitProcess@4



	

_calc_area ENDP

_calc_perimeter PROC

	; Subroutine Prologue
	push	ebp
	mov		ebp, esp
	push	ebx
	push	esi
	push	edi

	mov		ebx, [ebp+8] ; length
	mov		eax, [ebp+12] ; breadth

	cmp	ebx, 0
	je _exit

	cmp eax, 0 
	je _exit

	; calc perm
	add		eax,	ebx
	mov		ebx,	2
	mul		ebx

	; Subroutine Epilogue
	pop		edi
	pop		esi
	pop		ebx
	pop		ebp
	ret

	_exit:
		; Get stdout handle (-11)
		push -11
		call _GetStdHandle@4
		mov outputHandle, eax       ; Save stdout handle!

		push    0
		push    offset written
		push    30                ; length
		push    offset prompt                ; message
		push    outputHandle
		call    _WriteConsoleA@20
		
		push 0 ; print out total cost
		call _ExitProcess@4

_calc_perimeter	ENDP

END

