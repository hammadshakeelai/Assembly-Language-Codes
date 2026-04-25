[org 0x100]

mov ax,0
mov bx,arr
mov cx,10
label:
    add ax,[bx]
    add bx,2
    loop label
mov [sum],ax

mov ax,0x4c00
int 0x21

arr dw 1,2,3,4,5,6,0,7,8,9
sum dw 0
