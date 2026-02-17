[org 0x0100]
jmp start

    bit_3_set: dw 0
    bit_3_clear: dw 0

start:
    mov ax,002Ch ;here 0000 0000 0010 1100 as bit 3=1 means bit 3 is set 
    test ax,0008h ;as this number is 0000 0000 0000 1000
    jz bit_is_clear ; if ((bit 3=0) then move or jump to bitisclear label
     
    mov [bit_3_set],ax ; else bit 3 is 1 and store in bit 3 set.
    jmp done

bit_is_clear:

    mov [bit_3_clear],ax

done:
mov ax,0x4c00
int 0x21



