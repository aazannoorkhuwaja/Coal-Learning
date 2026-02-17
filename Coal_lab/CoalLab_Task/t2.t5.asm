[org 0x0100]
    mov ax,0
    mov bx,0       
lp1:
    add ax,[num + bx] 
    add bx,2           
    cmp bx,20          
    jne lp1
    mov [result],ax    

    mov ax,0x4c00      
    int 0x21
num: dw 1,2,3,4,5,6,7,8,9,10  
result: dw 0                             
