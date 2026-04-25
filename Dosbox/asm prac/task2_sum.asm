
[org 0x0100]
;using indirect addressing mode.
mov bx,arr
mov cx,10
mov ax,0

back:
add ax,[bx]
add bx,2
loop back


mov ax,0x4c00
int 0x21

arr dw 8,3,6,3,8,5,0,2,1,6
