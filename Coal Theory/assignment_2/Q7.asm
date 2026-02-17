[org 0x0100]
jmp start

num dw 60 
divisor db 2 ;starting division from 2

start:
    mov ax,[num]
    mov bl,[divisor]
repeat:
    mov dx,0 ; in this will store reminder of division
    div bl ;ax/bl quotient in al remainder in ah
    cmp ah,0
    jne not_divisible

    mov ah,0
    mov [num],ax ;update number with quotient
    cmp ax,1 ;if(num=1) means done
    je done
    jmp repeat ;divide again by same divisor

not_divisible:
    inc bl ;if divisor not divisible then inc divisor
    cmp bl,[num] ;if divisor less and equal then num then continue
    jbe repeat
done:
    mov ax, 0x4c00
    int 0x21
