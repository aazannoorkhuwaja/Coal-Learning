[org 0x0100]
jmp start

vptr: dw 0, 0B800h ;offset 0, segment 0B800h

write_h:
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

;loading pointer using les
les di,[vptr] ;es will get 0B800h and di will get 0

mov ax,0x0F48 ; as H is 48h and attribute is 0Fh
stosw ;storing ax at es:di and incrementing di

;restore registers
pop di
pop si
pop dx
pop cx
pop bx
pop ax
pop es
pop bp
ret ;no parameters pushed so simple ret

start:
call write_h

mov ax,0x4C00
int 0x21