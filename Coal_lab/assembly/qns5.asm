[org 0x0100]

mov ax, 23
mov bx, 34
add ax, bx
mov cx, 15
sub ax, cx
mov dx, ax

mov ax, 0x4c00
int 0x21
