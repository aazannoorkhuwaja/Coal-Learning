[org 0x0100]
jmp start

num: db 7   ;0000 0111 
result: db 0

start:
mov al,[num]
ROL al,1  ; after this binary number will be: 0000 1110 
ROR al,1  ; after this it will be same as before: 0000 0111

mov [result],al

mov ax,0x4c00
int 0x21

