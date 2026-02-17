[org 0x0100]
jmp start

find_mini:
    push bp
    mov bp,sp

;getting parameters
    mov ax,[bp+6] ;initial minimum parameter in ax
    cmp ax,[bp+4] ;compare parameter 1 vs parameter 2
    jle is_min ;if(p1<=p2) then ax already holds p1

    ; if p2 is smaller dont jump
    mov ax, [bp+4] ;ax=p2 this is true minimum

is_min:
;here ax holds minimum
    pop bp ;giving back values to bp from stack
    ret 4 ;now removing 4 bytes of parameters

start:
    push 900 ;parameter 1
    push 1200 ;parameter 2
    call find_mini

    push 500
    push 100
    call find_mini
    
    
    mov ax, 0x4c00
    int 0x21