[org 0x0100]       ; program start for .COM file

jmp start          ; jump over data section

; Data section (before code)
num1:   db 15       ; first reading
num2:   db 25       ; second reading
num3:   db 35       ; third reading
num4:   db 20       ; fourth reading

total:  db 0        ; to store sum
avg:    db 0        ; to store average

start:
; Initialize data segment
mov ax, cs         ; for .COM files, code segment = data segment
mov ds, ax

; Add all numbers
mov  al, [num1]    ; put num1 in AL
add  al, [num2]    ; add num2
add  al, [num3]    ; add num3
add  al, [num4]    ; add num4
mov  [total], al   ; save result in total

; Divide total by 4 to find average
xor  ah, ah        ; clear AH before div
mov  al, [total]   ; load total again
mov  bl, 4         ; divisor = 4
div  bl            ; AL = AX/4 (quotient), AH = remainder
mov  [avg], al     ; save result in avg

; Exit
mov  ax, 0x4c00    ; exit to DOS
int  0x21
