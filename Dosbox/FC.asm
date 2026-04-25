
[org 0x100]
; 5! factorial
mov cx,5
mov ax,1
label:
    mul cx
    loop label
mov [factorial],ax
mov ax,0x4c00
int 0x21
factorial: dw 0
