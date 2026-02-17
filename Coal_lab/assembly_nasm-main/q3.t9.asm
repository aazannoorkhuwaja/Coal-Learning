[org 0x0100]
jmp start
masked_value: db 0


clear_lower:  ; this is subroutine 
and bl,F0h
mov [masked_value],bl
ret


start:
mov bl,59h ;0101 1001
CALL clear_lower ;after this function execute bl will be : 0101 0000h now bl is 50h

mov ax,0x4c00
int 0x21

