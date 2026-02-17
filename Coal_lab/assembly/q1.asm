[org 0x0100]
jmp start

name_: db 'Name: Aazan Noor Khuwaja', 0
len_name: dw 24
roll_no: db 'Roll no: 24P-0706', 0
len_roll: dw 17
txt_sec: db 'Section: D', 0   
len_sec: dw 11
fav_num: db 'Fav Number: ', 0 
len_fav: dw 12
num: dw 1432
char_star: db '*'

print_string:
    push bp
    mov bp,sp
    ; saving registers which i will use
    push ax
    push si
    push di
    
    mov si,[bp + 4] ;string address accessed here
    mov ah,0x07     ;setting attribute
    
    printing:
        mov al,byte[si]
        cmp al,0        ;checking for null terminator
        je print_done    ;if null, exit loop
        
        mov word [es: di], ax ; writing char + attribute at offset
        
        add si,1;moving to next character
        add di,2;moving to next video memory cell
        jmp printing
        
    print_done:
    ; restoring registers
    pop di
    pop si
    pop ax
    pop bp
    ret 2 ; one parameter cleared

print_nums:
    ; saving registers which i will use
    push ax
    push bx
    push cx
    push dx
    push es
    push di

    mov ax, 0xb800
    mov es, ax      ; setting es for video memory access

    mov ax, word [num] ; number which i will convert
    mov bx, 10 ; divisor for decimal
    mov cx, 0 ; digit counter starts at 0

separate:
    xor dx, dx ; clearing dx
    div bx ; ax = ax/10, remainder in dx
    add dx, 0x0730 ; adding attribute 07h and ascii '0'
    push dx ; pushing combined word onto stack
    inc cx ; increasing digit count
    cmp ax, 0
    jnz separate ; loop if ax is not zero

printing_nums:
    pop ax              ;getting digit back from stack
    mov word [es: di], ax ;printing digit at offset
    add di, 2           ;moving to next cell
    loop printing_nums  ;using cx counter

    ; restoring registers
    pop di
    pop es
    pop dx
    pop cx
    pop bx
    pop ax
    ret
    
draw_border:
    ; saving registers which i will use
    push ax
    push cx
    push di
    push es

    mov ax, 0xb800
    mov es, ax      ; accessing video memory

    ;top line row 0 
    xor di,di     ; starting offset at 0
    mov al,[char_star]
    mov ah,0x07  ; setting attribute
    mov cx,80    ; 80 columns
    rep stosw     ; drawing top line

    ;bottom line row 24
    mov di,3840  ;offset for row 24
    mov cx,80
    rep stosw     ; drawing bottom line
    
    ;side lines rows 1 to 23
    mov di,160 ; starting offset at row 1
    mov cx,23 ; 23 rows for height
side_loop:
    mov word [es:di],0x072A ;left wall '*'
    mov word [es:di+158],0x072A  ;right wall '*'
    add di, 160 ;moving to next row
    loop side_loop
    
    ; restoring registers
    pop es
    pop di
    pop cx
    pop ax
    ret

clear_screen:
    ; saving registers which i will use
    push ax
    push cx
    push di
    push es

    mov ax, 0xb800
    mov es, ax
    mov cx, 2000 ; 2000 cells (80*25) for full screen
    mov ax, 0x0720 ; space char with attribute
    xor di, di ; starting at offset 0
    rep stosw ; drawing spaces over whole screen
    
    ; restoring registers
    pop es
    pop di
    pop cx
    pop ax
    ret

start:
    mov ax,0xb800
    mov es,ax
    mov di,0
    
    call clear_screen ;first clear the screen
    call draw_border ;then draw the full border

    
    ;Printing starts from here 
    ;name-Row 10, Col 28
    mov di,1660      ; offset for row 10(1600)+col 28*2 = 1656
    push word name_
    call print_string

    ; roll no Row 11,Col 32
    mov di,1660 ; offset for row 10
    add di,160 ; moving to row 11
    add di,6 ; offset adjustment for centering
    push word roll_no
    call print_string

    ; section Row 12,Col 35
    mov di, 1660 ; offset for row 10
    add di, 320 ; moving to row 12
    add di, 14 ; offset adjustment for centering
    push word txt_sec
    call print_string

    ;Fav number label Row 13,Col 32
    mov di, 1660 ; offset for row 10
    add di, 480 ; moving to row 13
    add di, 6 ; offset adjustment for centering
    push word fav_num
    call print_string

    ;fav number value Row 13,Col 44
    mov di, 1660      ; offset for row 10
    add di, 480       ; moving to row 13
    add di, 30        ; offset adjustment for placement
    call print_nums

    ;Wait for keypress 
    mov ax, 0x0000
    int 0x16
    mov ax, 0x4c00
    int 0x21