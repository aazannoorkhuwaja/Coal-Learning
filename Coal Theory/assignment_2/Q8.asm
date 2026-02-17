[org 0x0100]
jmp start

num dw 0FADCh
result dw 0

reverse_nibble:
push cx
    mov bl,0        
    mov cl,4 ;for nibble its must to loop for 4

rev_loop:
    shl bl,1 ;this will empty space for next bit
    rcr al,1 ;there it will rotate lsb into carry
    adc bl,0 ;this will add carry in to bl
    loop rev_loop
    mov al,bl
    pop cx
ret

start:
    mov ax,[num]
    mov bx,ax ;copy of original
    mov cx,4 ;as 4 nibbles in 16 bits
    mov si,0 ;used to count how many nibbles processed

process_nibbles:
    mov ax,bx
    and ax,0Fh ;get lowest nibble
    call reverse_nibble
    mov ah,0

    ;set shift amount according to nibble index (si)
    mov cl,0
    cmp si,0
    je shift_ok
    cmp si,4
    je shift_4
    cmp si,8
    je shift_8
    cmp si,12
    je shift_12

shift_4:
    mov cl,4
    jmp shift_ok
shift_8:
    mov cl,8
    jmp shift_ok
shift_12:
    mov cl,12
    jmp shift_ok

shift_ok:
    shl ax,cl ;shift reversed nibble into correct position
    or ax,[result] ;combine with previous result
    mov [result],ax ;store updated result

    shr bx,4 ;move next nibble into position
    add si,4 ;go for next nibble
    loop process_nibbles

done:
    mov ax,0x4c00
    int 0x21
