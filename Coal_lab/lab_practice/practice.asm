[org 0x0100]
jmp start
print:
push bp
mov bp,sp
push ax
push cx
push di
mov ax,0xb800
mov es,ax
mov ax,[bp+6]
mov cx,[bp+4]
xor di,di
cld
rep stosw
pop di
pop cx
pop ax
pop bp
ret 4
start:
mov ah,0x1E
mov al,'X'
mov cx,400
push ax
push cx
call print
mov ax,0x4c00
int 0x21
