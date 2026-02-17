[org 0x0100]

mov ax, 100
mov bx, 8
sub ax, bx
mov cx, 22
sub ax, cx

mov ax, 0x4c00
int 0x21
