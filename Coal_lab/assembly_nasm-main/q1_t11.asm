[org 0x0100]
jmp start

gen_sq:
    push bp
    mov bp,sp
    sub sp,2 ;here created local variable
    mov ax,[bp+4] ;accessed previous parameter
    mov [bp-2],ax ;used local variable and stored ax
    mul word [bp-2] ;here ax=ax*that local variable value
    mov sp,bp ;moving sp back at bp 
    pop bp;returning bp 
ret 2 ;this will clear stack sp and that parameter and get out from stack frame

start:
mov ax,2
push ax
mov ax,0x4c00
int 0x21

