[org 0x0100]
jmp start

delay:
;just for delay used this as it delays til si become zero
    mov si,5000
d1:
    dec si
    jnz d1
ret

start:
mov ax,0B800h ; accessing vga
mov es,ax 

mov bx,12 ;row
mov cx,80 ; total col in that row
mov dx,0 ; starting col

move_loop:
; in same as previously we found offset
mov ax,80
mul bx
add ax,dx
shl ax,1
mov di,ax; off set in di

mov ax,0x0F2A ;al = * = 2Ah, ah=attribute 0Fh which is bright white on black
mov [es:di],ax

;small delay so movement is visible
call delay ;simple delay routine

;to erase the previous written character of *
mov ax,0x0F20
mov [es:di], ax; write space at that position

inc dx ; move to next column
cmp dx,cx ; check if we reached the end of the row
jl move_loop

mov ax, 4C00h
int 21h