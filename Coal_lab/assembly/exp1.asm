[org 0x0100]
mov bx, myArray ; Indirect Addressing
mov ax, [bx]
add bx, 2
mov cx, [bx]
mov ax, 0x4c00
int 0x21
myArray dw 10, 20, 30