[org 0x0100]
jmp start
msg: db 'COAL LAB 13',0
length: dw 11

print_str:
push bp
mov bp,sp
;saving registers which i will use
push es
push ax
push bx
push cx
push dx
push si
push di

mov ax,0B800h ;to access video memory
mov es,ax

mov si,[bp+8] ;param1 string address
mov bx,[bp+6] ;param2 row
mov dx,[bp+4] ;param3 col

;calculating offset
mov ax,80
mul bx ;ax=80*row
add ax,dx ;ax=row*80 + col
shl ax,1 ;multiply by 2 to get exact cell
mov di,ax ;moving offset in di

mov cx,[bp+10] ;param4 length
cld ;forward direction

print_loop:
lodsb ;loading character from si to al and incrementing si
mov ah,0x07 ;normal attribute
mov [es:di],ax ;writing at calculated position
add di,2 ;moving to next video memory cell
loop print_loop

;restore registers
pop di
pop si
pop dx
pop cx
pop bx
pop ax
pop es
pop bp
ret 8 ;removing 4 parameters

start:
mov ax,[length]
push ax ;pushing length
mov ax,msg
push ax ;pushing string address
mov ax,3
push ax ;row i choosed
mov ax,20
push ax ;col i choosed
call print_str

mov ax,0x4C00
int 0x21