;bubble sort
[org 0x0100]
jmp outer_loop
data: dw 60, 55, 45, 50, 40, 35, 25, 30, 10, 0
swap: db 0
count_swaps: db 0


outer_loop:
xor bx,bx

inner_loop:
mov ax,[data+bx]
cmp ax,[data+bx+2]
jae no_swap

;swap
mov dx,[data+bx+2]
mov [data+bx+2],ax
mov [data+bx],dx
mov byte[swap],1
add byte[count_swaps],1

no_swap:
add bx,2
cmp bx,18
jnz inner_loop

cmp byte[swap],1
je outer_loop

mov ax,0x4c00
int 0x21





;shifting
[org 0x0100]
num: dw 1432h
res_shr: dw 0
res_shl: dw 0
mov ax,[num]
shr ax,8
mov [res_shr],ax
mov ax,[num]
shl ax,8
mov [res_shl],ax
mov ax,[num]
shl ax,4
mov ax,[num]
sar ax,4
mov ax,0x4c00
int 0x21

;manual multiplication
[org 0x0100]
jmp start
multiplicand: dw 3
multiplier: dw 4
result: dw 0

start:
mov ax,[multiplicand]
mov bx,[multiplier]
mov cx,4
bit_cheak:
shr bx,1
jnc skip_result

add [result],ax


skip_result:
shl ax,1
loop bit_cheak

mov ax,0x4c00
int 0x21



;nested subroutine 
[org 0x0100]
call sub1
sub1:
mov ax,'A'
call sub2
ret
sub2:
mov ax,'B'
call sub3
ret
sub3:
mov ax,'C'
ret
