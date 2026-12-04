.386P
.model flat

.data

	
.code

_pricing PROC  ; -eax, -edi, -esi, -ecx, -ebx, -eax

	; Subroutine Prologue
	push	ebp
	mov		ebp, esp
	push	ebx
	push	esi
	push	edi

	mov eax, [ebp+8]   ; area
	mov esi, [ebp+12]  ; parm
	mov ebx, [ebp+16]  ; flooring cost
	mov edi, [ebp+20]  ; trim cost



	mul ebx ; eax = area * flooring cost 

	; paramters * 
	mov ebx, edi ; trim cost in ebx
	mov edi, eax ; mov area * flooring into edi
	mov	eax, esi ; move parm into eax

	mul ebx ; eax = trim * parm

	add eax, edi ; trim * parm + area * flooring


	; Subroutine Epilogue
	pop		edi
	pop		esi
	pop		ebx
	pop		ebp
	ret

_pricing ENDP
END