[org 0x0100]
jmp start

multiply_caller_cleanup:
    push bp                 
    mov bp,sp              
    push cx
    ;getting parameters
    mov ax,[bp+6]
    mov cx,[bp+4]
    ;multiply:AX=AX*CX
    mul cx
    ;restoring used ones
    pop cx
    pop bp
    ret                     
start:
    push 200h ;param 1 
    push 2 ;param 2 
    call multiply_caller_cleanup
    add sp, 4 ;manually adjusting sp to remove parameters
    mov ax, 0x4c00
    int 0x21