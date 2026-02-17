[org 0x0100]
jmp start

i   db 0
sum db 0

start:
mov al,[i]
mov bl,[sum]     

while_loop:
    cmp al,10 ;the condition of while loop
    jg  end_while ;this will end while if al>10     
    cmp al,5       ;if (i==5)
    
    je  break_loop  ;then break
    add bl,al  ;this is sum += i
    inc al      ;i++
jmp while_loop

break_loop:
    mov [i],al ;restoring back al in i
    mov [sum],bl ; and in same way bl in sum after loop
jmp done

end_while:
    mov [i],al
    mov [sum],bl

done:
    mov ax,0x4c00
    int 0x21
