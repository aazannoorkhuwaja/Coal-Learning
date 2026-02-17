[org 0x0100]
mov ax, 0
mov cx, 3 ;loop counter = 3
mov bx, data
loop_start:
add ax, [bx] ;add current word to AX
add bx, 2 ;move to next word
dec cx ;decrement counter
jnz  loop_start ;repeat until CX = 0 ;jnz stands for jump if not zero
mov [result], ax
mov ax, 0x4c00
int 0x21
data: dw 10, 20, 30
result: dw 0s