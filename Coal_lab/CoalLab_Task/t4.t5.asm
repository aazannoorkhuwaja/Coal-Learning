[org 0x0100]
;Zero Flag
mov ax,33
sub ax,33 ;show zf=1      
mov ax,100
sub ax,25  ;zf=0  
;Sign Flag
mov ax,15
sub ax,40  ;SF=1
mov ax,200
sub ax,150     ;SF=0
;Carry Flag
mov al,20
cmp al,200    ;CF=1 borrow
mov al,240
cmp al,50      ;CF=0
;Overflow Flag
mov al,120
add al,50   ;as out of 8 bits so OF=1  out of 127
mov al,80
add al,20      ;within range OF=0
;Parity Flag 
mov al,6       
test al,al     ;here as 6 is even and its binary representaion is of even 1'ns so test updates flag to PF=1 
mov al,13      
test al,al    ;here PF=0
;Auxiliary Flag
mov al,0x2F    
add al,1       ;AF=1
mov al,0x14    
add al,1      ;AF=0

mov ax,0x4c00
int 0x21
