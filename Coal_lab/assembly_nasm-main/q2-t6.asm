[org 0x0100]
mov bx, -4

cmp bx,0
JL negative

cmp bx,0
Je zero

;it means positive thats why 1
mov [result],1
jmp done

negative:
mov [result],-1
jmp done

zero:
mov [result],0

done:
mov ax,0x4c00
int 0x21

result: dw 0
