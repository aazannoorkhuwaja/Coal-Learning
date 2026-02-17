[org 0x0100]

jmp start
multiplicand: db 3 ;0000 0011
multiple: db 7   ;0000 0111
result: db 0

start:
mov al,[multiplicand]
mov bl,[multiple]
mov cl,8
mov ah,0

bit_cheaking:
shr bl,1     ;this will shift least significant bit in carry then if carry 1 will 
             ;add multiplicand in result other wise if c=0 then skip and shift multiplicand to left 
jnc skip
mov ah,[result]
add ah,al
mov [result],ah


skip:
shl al,1   ;here in skip we are shifting multiplicand to left 
dec cl
jnz bit_cheaking

mov ax,0x4c00
int 0x21

