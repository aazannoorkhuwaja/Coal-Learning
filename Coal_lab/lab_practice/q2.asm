;use of flags and jumps and branching
[org 0x0100]
jmp start
data: dw -2,2,5,0
positive: dw 0
negative: dw 0
zero: dw 0

start:
mov bx,data
mov si,0
mov cx,4
loop1:
mov ax,[bx+si]
cmp ax,0
jnz its_not_zero

mov word[zero],1
jmp next

its_not_zero:
test ax,ax
js its_negative

mov word[positive],2
jmp next

its_negative:
mov word[negative],ax
jmp next

next:
add si,2
loop loop1

mov ax,0x4c00
int 0x21