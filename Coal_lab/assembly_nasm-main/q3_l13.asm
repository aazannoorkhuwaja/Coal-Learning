[org 0x0100]
jmp start

copy_row_back:
push bp
mov bp,sp
;save registers in same way like previous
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

mov bx,[bp+6] ;param1 row1 from
mov dx,[bp+4] ;param2 to row2

;offset of last word in row1
mov ax,80
mul bx
shl ax,1
add ax,158 ;(79*2)=158 last cell
mov si,ax

;offset of last word in row2
mov ax,80
mul dx
shl ax,1
add ax,158
mov di,ax

std ;backward direction
mov cx,80 ;80 words in a row
rep movsw ;copy backward
cld ;reset direction flag


;restore registers
pop di
pop si
pop dx
pop cx
pop bx
pop ax
pop es
pop bp
ret 4 ;remove 2 parameters which were pushed

start:
mov ax,0 ;row1 from
push ax
mov ax,1 ; to row2
push ax
call copy_row_back

mov ax,0x4C00
int 0x21
