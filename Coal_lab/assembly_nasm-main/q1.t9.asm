[org 0x0100]

mov al,9Ah ;1001 1010
mov bl,90h
and al,bl ;al will be: 1001 0000

mov bl,9Fh
or al,bl ;al will be: 1001 1111

mov bl,0Fh
xor al,bl ;al will be: 1001 0000

mov ax,0x4c00
int 0x21

