[org 0x0100]
jmp start

copy_row:
push bp
mov bp,sp
;save regs
push es
push ax
push bx
push cx
push dx
push si
push di
mov ax,0B800h
mov ds,ax ;this is vga memory
mov es,ax
mov bx,[bp+6];param1 from row1
mov dx,[bp+4];param2 to row2
;offset of row1
mov ax,80
mul bx
shl ax,1
mov si,ax
;offset of dest row2
mov ax,80
mul dx
shl ax,1
mov di,ax
cld
mov cx,80 ;80 words in a row
rep movsw ;copy entire row
;restore regs
pop di
pop si
pop dx
pop cx
pop bx
pop ax
pop es
pop bp
ret 4 ;remove only 2 parameters

start:
mov ax,5
push ax ;row1 from
mov ax,10
push ax ;to row2
call copy_row

mov ax,0x4C00
int 0x21
