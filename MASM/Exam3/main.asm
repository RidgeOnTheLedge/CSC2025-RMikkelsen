.386P
.model flat

extern _ExitProcess@4: near

extern _pricing: near
extern _calc_area: near
extern _calc_perimeter: near

.data


room_length     DD  8
breadth         DD  5
floor_cost      DD  3
trim_cost       DD  2


.code

main PROC near
_main:
	;prolog
	push	room_length  ; length
	push	breadth	; bredth
	call	_calc_area
	add		esp,	8
	mov ebx, eax
	

	push	room_length  ; length
	push	breadth	 ; bredth
	call	_calc_perimeter
	add		esp,	8
	mov ecx, eax

	push	ebx ; area
	push	ecx ; perimeter
	push	floor_cost ; floor cost
	push	trim_cost ; trim cost
	call	_pricing
	add		esp,	16


	; epilog
	push eax ; print out total cost
	call _ExitProcess@4

main ENDP
END