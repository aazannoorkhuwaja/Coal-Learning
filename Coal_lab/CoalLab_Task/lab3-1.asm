[org 0x0100]

mov [var1], 0099h
mov al, [var2]
mov bx, [var1]

int 0x21

var1 dw 1234h
var2 db 12h