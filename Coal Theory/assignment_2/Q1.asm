[org 0x0100]

mov al,10110100b     
shr al,1 ;here as shift right so lsb value in CF will be:0 and al=01011010      

shl al,1 ;here as al=01011010 so msb in CF will be :0 and after that al=10110100

sar al,1 ;here as al=10110100 and lsb to CF will be:0 and after that al=11011010

ror al,1 ;here al=11011010 so after rotating right al=01101101 means lsb moved in msb bit and CF=0 because carry not used

rol al,1 ;here al=01101101 so after rotating left al=11011010 means msb moved in lsb bit and CF=0 because carry not used
mov ah,4Ch
int 21h
