[org 0x0100]
jmp start
data: dw 60,55,45,50,40,35,25,30,10,0
swap: db 0 ;flag to cheak if any swap occured
count: dw 0 ;this will count number of swaps

start:
mov bx,0
mov byte[swap],0 ;here in start we resert swap to 0

loop1:
mov ax,[data+bx]
cmp ax,[data+bx+2] ;compare next element with first
jge no_swap ;this will jump if already gretaer  means no swap


; here is the logic for swap
mov dx,[data+bx+2]
mov [data+bx+2],ax
mov [data+bx],dx

;here as swap done so 1 set swap to one 
mov byte[swap],1

mov ax,[count] ;this is for counting number of swaps
add ax,1
mov [count],ax

;here if no swap occurs there it jumps and move to next element directly
no_swap:
add bx,2
cmp bx,18 ;compares till last numbeer
jne loop1

cmp byte[swap],1
je start

mov ax,0x4c00
int 0x21

