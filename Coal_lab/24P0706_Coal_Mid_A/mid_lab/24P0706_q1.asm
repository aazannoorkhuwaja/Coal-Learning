[org 0x0100]

jmp start
a: db 45
b: dw 0x1200
char: db 'k' 
data: db 5,10,15,20

start:
mov ax,cs
mov ds,ax
;making cs and ds same to point them at soame address

xor ax,ax
mov cl,[a]
mov ax,[b]
mov dh,[char]

mov bl,0
mov ch,4
loop1:
mov dl,[data+bl]
add dl,5
mov [data+bl],dl
add bx,1
loop loop1

mov ax,0x4c00
int 0x21


;size_mismatch
;mov al,[b] 
;here this is size mismatch because we are moving 16bit a define word value to 8 bit register which is not possible thats why size mismatch

