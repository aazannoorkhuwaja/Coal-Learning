[org 0x0100]

;as at start to set CF=1
mov bl,0FFh
add bl,01h
;here cf=1

mov al,11001010b
rcr al,1 ;here rcr will rotate al through carry to right as al=11001010 and CF=1 
         ;cf value will be at MSB and LSB will be in CF=0 and al will be: al=11100101

rcl al,1 ;here rcl will rotate al through carry to left as al=11100101 and CF=0 
         ;cf value will be at LSB and MSB will be in CF=1 and al will be: al=11001010

mov ah,4Ch
int 21h
