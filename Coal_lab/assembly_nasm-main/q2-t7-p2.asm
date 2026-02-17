[org 0x0100]
jmp start

bitpos: db 5        ;bit pos

start:
mov ax,1        
mov cl,[bitpos]
shl ax,cl ;here shifting 1 to left at bit position 5 like(0000 0000 0010 0000)
shr ax,cl ;here shifting right back at same position (0000 0000 0000 0001)
mov ax,0x4c00
int 0x21
