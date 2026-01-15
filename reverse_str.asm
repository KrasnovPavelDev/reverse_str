; this program reads text from the standard input
; stream until a newline character is encountered
; or an end of file condition occurs, and after
; finishing the reading outputs all characters of
; the entered string in reverse order

global _start

section .data
new_line    db      10
nl_len      equ     $-new_line

section .bss
char        resb    1
char_len    equ     $-char

section .text
_start:
    xor     edi, edi    ; character counter

main:
    mov     eax, 3      ; read call
    mov     ebx, 0      ; standard input
    mov     ecx, char
    mov     edx, char_len
    int     80h

    cmp     eax, 1      ; we check the input
    jne     eof_reached ;  result for error and EOF

    mov     al, [char]

	cmp     al, 10
	je      qmain
	
	push	eax         ; add a character to the stack
	inc     edi
	jmp     main

eof_reached:
qmain:	
print:
    pop     eax         ; remove a character from the stack
    mov     [char], eax

    mov     eax, 4      ; write call
    mov     ebx, 1      ; standard output
    mov     ecx, char
    mov     edx, 1
    int     80h

    dec     edi
    jnz     print

    mov     eax, 4      ; write call
    mov     ebx, 1      ; standard output
    mov     ecx, new_line
    mov     edx, nl_len
    int     80h

	mov     eax, 1      ; _exit call
    mov     ebx, 0      ; success code
    int     80h
