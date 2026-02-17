[org 0x0100]
mov ax,9
mov bx,9
cmp ax,bx

je equal
mov [num],0
jmp done

equal:
mov [num],1

done:
mov ax,0x4c00
int 0x21


num: dw 0