[org 0x0100]
jmp start

num: dw FACEh ;this is the 16 bit number
;these are memory locations to store each part.
shift_to_rigt: dw 0
shift_to_left: dw 0
left_to_4: dw 0
art_right_4: dw 0

start:
mov ax,[num]
mov bx,ax

mov cx,ax
shr cx,8 ;as here we are shifting 8 bits this will become 00FAh in 16 bit
;bcz first ones moved to right
mov [shift_to_rigt],cx

mov dx,ax
shl dx,8 ;here bcz of left shifting by 8 bits number will be CE00h
mov [shift_to_left],dx

mov ax, [num]
shl ax, 4 ; here bcz of 4bits shift will be ACE0h
mov [left_to_4], ax

mov ax, [num]
sar ax, 4 ;here as arthimatic shift so will be msb to right : FFACh
mov [art_right_4], ax

mov ax, 0x4c00
int 0x21
