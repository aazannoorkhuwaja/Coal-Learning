[org 0x0100]
jmp start

start:
mov ax,0B800h ;video memory
mov es,ax
cld ;forward direction
mov ax,0x1E58 ;58 is X
mov cx,80 ;as 80 characters in a row and stosw writes words so cx=80
xor di,di ;start at row 0, col 0 -> offset 0
rep stosw ;this will fill first row until cx=0 

mov ax,0x4C00
int 0x21
