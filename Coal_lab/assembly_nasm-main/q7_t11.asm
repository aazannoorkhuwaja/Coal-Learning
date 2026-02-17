[org 0x0100]

mov ax,0xB800 ;to access vga
mov es,ax
mov bx,10 ;row
mov dx,5  ;column

;to get offset at row 10 and col 5 like in previous ones
mov ax,80
mul bx; ax= 10*80 which is 800
add ax,dx; ax = 800 + col which is 805
shl ax,1 ;as 2 bytes 
mov di,ax ;offset will be 1610

mov cx,50 ;50 times (=)
mov al,'=' ;character to display
mov ah,0x0A ; attributes

loop1:
    mov [es:di],ax
    add di,2 ;move to next character
loop loop1 ;repeat 50 times

mov ax, 0x4C00
int 0x21
