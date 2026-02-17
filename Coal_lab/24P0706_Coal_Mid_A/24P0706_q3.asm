[org 0x0100]

jmp start
store: dw 10,20,30,40,50,60
reversed_Shift: dw 0,0,0,0,0,0

start:
mov bx,store
mov si,0
mov ax,[bx+si]
mov di,10
mov dx, [bx+di]
mov cx,3
loop1:
;shifting left here si 2 means before swaping 3rd element it will do SHL
    cmp si,2
    jz shift_left
    shift_left:
    SHL ax,1
        ;shifting arthimatic right si 4 means before swaping it will do SAR
        cmp si,4
        jz a_s_r
        a_s_r:
        SAR ax,2
;swaping
mov [bx+di],ax
add di,2
mov [bx+si],dx
add si,2
loop loop1

;move elements to reversed_shift label
mov cx,6
mov bx,0
loop2:
mov ax,[store+bx]
mov [reversed_Shift+bx],ax
add bx,2
loop loop2

mov ax,0x4c00
int 0x21







