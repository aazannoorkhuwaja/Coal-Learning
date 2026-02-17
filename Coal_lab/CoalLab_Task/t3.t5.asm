[org 0x0100]
    mov bx,0
    mov ax,[num3 + bx]     
    add bx,2               
    mov cx,4
loop_for_max:
    cmp ax,[num3 + bx]     
    jge skip_update
    mov ax,[num3 + bx]     
skip_update:
    add bx,2               
    dec cx
    jnz loop_for_max            
    mov [result],ax        
    mov ax,0x4c00          
    int 0x21
num3: dw 12,45,67,23,89
result: dw  0                                       
