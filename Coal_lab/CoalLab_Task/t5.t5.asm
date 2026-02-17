[org 0x0100]
    mov bx,0        ;index arr
    mov si,0    ;index result 
    mov cx,5
array_numbs:
    mov ax,word[arr + bx]
    cmp ax,0
    je as_zero        ;if Ax=0 zf=1
    ; here if non-zero 
    mov word[res + si],ax
    sub ax, 200 ; 
    add ax, 20000
    test al, al       
    mov al, 0x0F
    add al, 1         
    jmp just_store_non_zero
as_zero:
    mov word[res + si],0
just_store_non_zero:
    add bx, 2        
    add si, 2
    dec cx
    jnz array_numbs  

    mov ax, 0x4c00
    int 0x21

arr: dw 0,-5,32000,-2,7
res: dw 0,0,0,0,0
