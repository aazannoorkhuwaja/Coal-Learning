[org 0x0100]
jmp start

;--- Variables ---
name:     db 'Name: Aazan Noor Khuwaja' ; Length 24
len_name: dw 24
roll_no:  db 'Roll No: 24P-0706'        ; Length 17
len_roll: dw 17
txt_sec:  db 'Section: 3D'              ; Length 11
len_sec:  dw 11
string:   db 'Fav Number: '             ; Length 12
len_num:  dw 12
my_fav:   dw 9876 

;----------------------------------------------------
; Subroutine: Print String
; Stack: [bp+10]=str, [bp+8]=len, [bp+6]=row, [bp+4]=col
;----------------------------------------------------
print_str:
    push bp
    mov bp,sp
    push es
    push ax
    push bx
    push cx
    push dx
    push si
    push di

    mov ax,0xB800
    mov es,ax

    mov si,[bp+10] ; String Address
    mov cx,[bp+8]  ; Length
    mov bx,[bp+6]  ; Row
    mov dx,[bp+4]  ; Column

    ; Calculate Offset: (Row * 80 + Col) * 2
    mov ax,80
    mul bx         ; ax = row * 80
    add ax,dx      ; ax = row * 80 + col
    shl ax,1       ; ax = (row * 80 + col) * 2
    mov di,ax      ; di now points to screen location

    cld            ; Forward direction
print_loop:
    mov al,[si]    ; Load char
    mov ah,0x07    ; Attribute (Grey on Black)
    mov [es:di],ax ; Write to screen
    add di,2       ; Next screen cell
    add si,1       ; Next char
    loop print_loop

    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    pop es
    pop bp
    ret 8

;----------------------------------------------------
; Subroutine: Print Number
; Stack: [bp+8]=num, [bp+6]=row, [bp+4]=col
;----------------------------------------------------
print_num:
    push bp
    mov bp,sp
    push es
    push ax
    push bx
    push cx
    push dx
    push si
    push di

    mov ax,0xB800
    mov es,ax

    mov ax,[bp+8] ; Number
    mov bx,[bp+6] ; Row
    mov dx,[bp+4] ; Column

    ; Calculate Offset
    push ax       ; Save number temporarily
    mov ax,80
    mul bx
    add ax,dx
    shl ax,1
    mov di,ax
    pop ax        ; Restore number

    mov bx,10     ; Divisor for decimal
    mov cx,0      ; Digit counter

extract_digits:
    xor dx,dx     ; Clear DX
    div bx        ; AX / 10
    push dx       ; Save remainder
    inc cx        ; Count digits
    cmp ax,0
    jne extract_digits

print_digits_loop:
    pop dx        ; Get digit
    add dl,0x30   ; Convert to ASCII
    mov dh,0x07   ; Attribute
    mov [es:di],dx
    add di,2
    loop print_digits_loop

    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    pop es
    pop bp
    ret 6

;----------------------------------------------------
; Subroutine: Draw Small Border
; Box from Row 6-18, Col 20-59
;----------------------------------------------------
draw_border:
    push bp
    mov bp,sp
    push es
    push ax
    push cx
    push dx
    push di

    mov ax,0xB800
    mov es,ax

    ;-- Top Line (Row 6) --
    mov ax,6      ; Row 6
    mov dx,80
    mul dx
    add ax,20     ; Start Col 20
    shl ax,1
    mov di,ax     
    
    mov ax,0x0F2A ; '*' with Bright White
    mov cx,40     ; Width 40
    rep stosw

    ;-- Bottom Line (Row 18) --
    mov ax,18     ; Row 18
    mov dx,80
    mul dx
    add ax,20     ; Start Col 20
    shl ax,1
    mov di,ax
    
    mov ax,0x0F2A ; '*'
    mov cx,40     ; Width 40
    rep stosw
    
    ;-- Side Lines (Rows 7 to 17) --
    ; Calculate start of Row 7, Col 20
    mov ax,7
    mov dx,80
    mul dx
    add ax,20
    shl ax,1
    mov di,ax     ; di is at Left Wall
    
    mov cx,11     ; Height (Rows 7 to 17 = 11 rows)
side_loop:
    mov word [es:di], 0x0F2A      ; Left Wall '*'
    mov word [es:di+78], 0x0F2A   ; Right Wall '*' (Offset 39 chars = 78 bytes)
    add di,160    ; Move down one full row
    loop side_loop
    
    pop di
    pop dx
    pop cx
    pop ax
    pop es
    pop bp
    ret

;----------------------------------------------------
; Main Program
;----------------------------------------------------
start:
    ; 1. Clear Screen
    mov ax,0x0003
    int 0x10
    
    call draw_border

    ; Screen Center is Column 40.

    ;--- Name (Row 9) ---
    ; Len 24. Start = 40 - 12 = 28
    mov ax,name
    push ax
    mov ax,[len_name]
    push ax
    mov ax,9      ; Row
    push ax
    mov ax,28     ; Col
    push ax
    call print_str

    ;--- Roll No (Row 11) ---
    ; Len 17. Start = 40 - 8 = 32
    mov ax,roll_no
    push ax
    mov ax,[len_roll]
    push ax
    mov ax,11     ; Row
    push ax
    mov ax,32     ; Col
    push ax
    call print_str

    ;--- Section (Row 13) ---
    ; Len 11. Start = 40 - 5 = 35
    mov ax,txt_sec
    push ax
    mov ax,[len_sec]
    push ax
    mov ax,13     ; Row
    push ax
    mov ax,35     ; Col
    push ax
    call print_str

    ;--- Fav Number Line (Row 15) ---
    ; "Fav Number: " is 12 chars. "9876" is 4 chars.
    ; Total 16 chars. Start = 40 - 8 = 32.
    
    ; Label starts at 32
    mov ax,string
    push ax
    mov ax,[len_num]
    push ax
    mov ax,15     ; Row
    push ax
    mov ax,32     ; Col
    push ax
    call print_str

    ; Number starts at 32 + 12 = 44
    mov ax,[my_fav]
    push ax
    mov ax,15     ; Row
    push ax
    mov ax,44     ; Col
    push ax
    call print_num

    ; 2. WAIT FOR KEY (Keep output on screen)
    mov ah,0x01
    int 0x21

    ; 3. Exit
    mov ax,0x4C00
    int 0x21