[org 0x0100]        
    mov ax,0       
    mov bx,0       
    mov cx,7      
lp1:
    add ax,[num + bx] 
    add bx,2          
    dec cx             
    jnz lp1        
    mov [result],ax
    mov ax,0x4c00      
    int 0x21
num: dw 10,20,30,40,50,60,70
result: dw  0                            
