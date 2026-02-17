[org 0x0100]

jmp start
num1: db FFh
num2: db CAh
result: db 0

start:
mov al,[num1]
mov bl,[num2]
and al,bl  ;1111 1111 and 1100 1010
mov [result],al  ;result=1100 1010 CAh


mov al,[num1]
or al,bl       ;1111 1111 and 1100 1010
mov [result],al     ;result=1111 1111 = FFh


mov al,[num1]
xor al,bl          ;1111 1111 and 1100 1010
mov [result],al     ;result=0011 0101 = 35h


mov al,[num2]
not al             ;1100 1010(not)
mov [result],al ; result = 0011 0101 = 35h

mov ax, 0x4c00
int 0x21