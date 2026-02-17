[org 0x0100]

mov ax, 70     
mov bx, 41    
add ax, bx    
mov dx, 85    
add dx, ax  

mov ax, 0x4c00
int 0x21
