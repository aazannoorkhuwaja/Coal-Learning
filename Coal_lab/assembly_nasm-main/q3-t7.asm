[org 0x0100]
jmp start
data: dw 5,2,8,1,3   
count: dw 5

start:
;part 1: this is the logic for bubble sorting in ascending order
outer:
mov bx,0
mov byte [swap],0

inner:
mov ax,[data+bx]
cmp ax,[data+bx+2]
jbe noswap

mov dx,[data+bx+2]
mov [data+bx+2],ax
mov [data+bx],dx
mov byte [swap],1

noswap:
add bx,2
cmp bx,8
jne inner

cmp byte [swap],1
je outer

;part 2: here is the bit shift on sorted elements
mov cx,0
next_el:
mov ax,[data+cx*2]
mov cl,ch            
shr cl,1             

shl ax,cl ;here shifting left by position
shr ax,3 ;here shifting right by 3
sar ax,1 ;arthimatic shift to right by 1
mov [data+cx*2],ax ;here storing modified value

add cx,1
cmp cx,[count]
jb next_el

mov ax,0x4C00
int 0x21

swap: db 0
