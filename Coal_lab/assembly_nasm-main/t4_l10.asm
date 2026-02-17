[org 0x0100]
jmp start

multiply:
    push bp
    mov bp,sp ;bp points at sp 
    push cx   ;we will use this latter          

    mov ax,[bp+6] ;here we are passing that multiplicand into ax which is first num pushed in stack which is 100
    mov cx,[bp+4] ;here we are passing that multiplier into cx which is 2nd num pushed in stack whichis 50
    mul cx ;this will perform ax=ax*cx

    pop cx ;getting back used register
    pop bp ;restoring stored address back in bp or its value
    ret 4 ;here ret 4 because first return and then move directly 4 bytes down back at 0000 address in stack  

start:
    push 100 
    push 50 
    call multiply

    mov ax, 0x4c00
    int 0x21