[org 0x0100]
jmp start

modify_registers:
    push ax
    push bx
    mov ax,3333h
    mov bx,1111h

    sub ax,bx ;ax=2222h
    ;here poping in reverse order
    pop bx
    pop ax                  
    ret
start:
    mov ax,5555h
    mov bx,2222h
    mov cx,9999h ;here cx initialized not modified vy subroutine
    ;here calling subroutine
    call modify_registers
    mov ax, 0x4c00
    int 0x21