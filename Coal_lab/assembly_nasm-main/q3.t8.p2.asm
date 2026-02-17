[org 0x0100]
jmp start
num1: dw 0000h
num2: dw 0009h
high: dw 0000h

start:
mov ax,[num1]
sub ax,[num2]   ;here 0000h-0009h will be FFF7h and a cf=1 with borrow 
mov word[num1],ax
sbb word[high],0  ;in high there will be (0000h-0-1) hight = FFFFh

mov ax,0x4c00
int 0x21

;32 bit result will be : FFFF FFF7h
