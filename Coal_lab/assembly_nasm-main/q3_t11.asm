[org 0x0100]
mov ax,0xb800 ;for vga
mov es,ax 
mov bx,12 ;the row  which i selected is 12
mov cx,40 ;and col is 40

; for offset by using this formula (row*80+col)*2
mov dx,bx
mov ax,80
mul dx ;ax=ax*dx means ax=80 * 12
add ax, cx ; ax = ax+ col
mov bx,2 ;here will multiply 2 to whole result of ax
mul bx ;ax=ax*bx
mov word[es:ax], 0x1E23
mov ax,0x4c00
int 0x21