.386P
.model flat

extern _GetStdHandle@4:near
extern _ReadConsoleA@20:near
extern _WriteConsoleA@20:near
extern _ExitProcess@4:near
extern _writeline: near
extern _readline: near
extern _atoi: near
extern _itoa: near

.data

promptNum1				DB	'Enter number 1: ', 0
promptNum2				DB	'Enter number 2: ', 0
promptResult			DB	'The multiplication result is: ', 0
.code

main PROC near
_main:

	; Prolog
	push	offset promptNum1
	call	_writeline
	add		esp,	4

	call	_readline
	
	push	eax
	call	_atoi
	add		esp,	4

	mov		ebx,	eax	

	push	offset promptNum2
	call	_writeline
	add		esp,	4

	call	_readline

	push	eax
	call	_atoi
	add		esp,	4

	mul		ebx

	push	eax
	call	_itoa	; _itoa should add the zero to the end of the string?
	add		esp,	4
	
	mov		ebx,	eax	; move return stirng point in eax to ebx 

	push	offset promptResult ; write prompt
	call	_writeline
	add		esp,	4


	push	ebx ; write multplied number
	call	_writeline
	add		esp,	4


	; Epilog
	push 0
	call _ExitProcess@4

main ENDP
END