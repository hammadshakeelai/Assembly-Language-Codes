
[org 0x0100]

; task 1

; direct access
mov ax,[var]

; indirect access
mov bx,var + 2
mov cx,[bx]

mul cx
cmp ax, 20

jne exit

mov bx, 5
div bx

exit:
mov ax,0x4c00
int 0x21

var dw 4,5,2
