[org 0x0100]
jmp start
hex_conv:
    push bp
    mov  bp,sp
    ;saving registers which i will use
    push es
    push ax
    push bx
    push cx
    push dx
    push si
    push di
    mov ax,[bp+4] ; number which i will convert into hex
    mov cx,4 ;as total 4 digits in hex
    mov bx,16; this is divisor for hex

hex_loop:
    xor dx,dx ;clearing dx before dividing
    div bx ;remainder in dx
    mov dl,dl ;only dl contains remainder  from 0-15

    ;hex to ascii conversion
    cmp dl,9
    jle digit_0_to_9
    add dl,55 ;for A-F 55h = 'A'-10
    jmp store_hex

digit_0_to_9:
    add dl,48 ;convert 0-9 by adding '0'

store_hex:
    push dx ;pushing ascii hex digit on stack
    loop hex_loop
    ;now printing hex digits from stack left to right
    mov ax,0xB800
    mov es,ax
    mov bx,[bp+6] ;row
    mov dx,[bp+8] ;col
    ;same calculation
    mov ax,80
    mul bx ;ax = 80*row
    add ax,dx
    shl ax,1 ;multiply by 2 for exact cell
    mov di,ax ;offset of starting cell
    mov cx,4 ;now to print 4 digits
print_hex_loop:
    pop dx ;dx contains hex ascii in dl
    mov al,dl ;character part
    mov ah,0x0E ;attribute bright yellow
    mov [es:di],ax ;printing at di
    add di,2 ;move to next cell
    loop print_hex_loop
    ;restore registers
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    pop es
    pop bp
    ret 6 ;as passed previously 3 parameters which will be 6 bytes
start:
    mov ax,2AF3h ; 16bit to convert
    mov bx,0
    mov dx,5
    push bx ;pushed row & col
    push dx
    push ax ; this is number pushing in stack
    call hex_conv
    mov ax,0x4c00
    int 21h
