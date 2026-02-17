[org 0x0100]

mov al,10110010b ;8bit number
mov cl,8 ;here as loop will run 8 times to reverse this number
mov dl,0 ;in which we save each bit by using carry flag

loop1:
rcr al,1 ;this will LSB=0 to cf=0
rcl dl,1 ;here cf=0 to MSB it dl
loop loop1 ;this will continue till 8 times.

mov al,dl ;here after loop we have 01001101h in dl and we are moving it in al

;now we have reversed al=01001101h

mov ax,0x4c00
int 0x21