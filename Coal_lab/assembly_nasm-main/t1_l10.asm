[org 0x0100]
jmp start
start:
    mov ax,1234h
    mov bx,5678h
    mov cx,90ABh

    push ax 
    push bx 
    push cx 
    ;pushed all three in stack

    pop dx  ; will be dx=90ABh
    pop si  ; will be si=5678h
    pop di  ; will be di=1234h

    xchg dx,si ;exchanged 

    mov ax, 0x4c00
    int 0x21