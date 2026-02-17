[org 0x0100]
mov cl,5
mov di,num

back:
mov [di],cl
add di,1
dec cl
jne back

mov ax,0x4c00
int 0x2

num: db 0,0,0,0,0