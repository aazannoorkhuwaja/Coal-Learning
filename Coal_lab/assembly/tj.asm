[org 0x0100]           ; COM file start address

jmp start              ; jump over data section

; Data section
num1:    db 12          ; product 1 quantity
num2:    db 8           ; product 2 quantity
num3:    db 15          ; product 3 quantity

price1:  db 25          ; product 1 price
price2:  db 40          ; product 2 price
price3:  db 30          ; product 3 price

val1:    dw 0           ; product 1 total value
val2:    dw 0           ; product 2 total value
val3:    dw 0           ; product 3 total value

total:   dw 0           ; total inventory value


; --- start program ---
start:
    ; Initialize data segment
    mov ax, cs
    mov ds, ax
    
    jmp product1       ; jump to first calculation


; --- product 1 value = num1 * price1 ---
product1:
    mov  al, [num1]
    mov  bl, [price1]
    mul  bl              ; AX = AL * BL
    mov  [val1], ax
    jmp product2         ; go to next product


; --- product 2 value = num2 * price2 ---
product2:
    mov  al, [num2]
    mov  bl, [price2]
    mul  bl
    mov  [val2], ax
    jmp product3         ; go to next product


; --- product 3 value = num3 * price3 ---
product3:
    mov  al, [num3]
    mov  bl, [price3]
    mul  bl
    mov  [val3], ax
    jmp calc_total       ; jump to total calculation


; --- total = val1 + val2 + val3 ---
calc_total:
    mov  ax, [val1]
    add  ax, [val2]
    add  ax, [val3]
    mov  [total], ax
    jmp exit_program     ; jump to program exit


; --- exit program ---
exit_program:
    mov  ax, 0x4c00
    int  0x21
