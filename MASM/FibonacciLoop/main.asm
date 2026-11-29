.386P
.model flat

; ebx, ecx, edx, esi, edi 	

extern _ExitProcess@4: near

.data

n		DD 46
.code

main PROC near
_main:
	


mov ebx, 1 ; previous
mov ecx, 1 ; current
mov	edx, 0 ; next
mov eax, 3 ; i

_loop:
	
	cmp		n, eax ; eax is i 
	jl		_done

	lea edx, [ecx + ebx] ; next = current + previous 
	mov ebx, ecx ; previous = current
	mov ecx, edx ; current = next 

	inc		eax 
	jmp _loop
	

_done:
	push edx
	call _ExitProcess@4

main ENDP
END

