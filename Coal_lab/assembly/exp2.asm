[org 0x0100]
xor ax, ax
xor bx, bx
mov al, [data]
mov bl, [data+1]
add al, bl
mov bl, [data+2]
add al, bl
mov [data+3], al
mov ax, 0x4c00
int 0x21
data: db 10, 20, 30, 0