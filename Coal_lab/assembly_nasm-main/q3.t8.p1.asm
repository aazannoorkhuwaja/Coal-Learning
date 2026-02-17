[org 0x0100]
jmp start
num1: dw FFFFh
num2: dw 0007h
high: dw 0000h

start:
mov ax,[num1]
add ax,[num2]  ;here ffffh+0007h= 0006h and cf=1
mov word[num1],ax
adc word[high],0  ;here it will be (0000h+0+1) so in high=0001h of carry flag 

mov ax,0x4c00
int 0x21

;32 bit result will be : high(0001) num1(0006)= 0001 0006