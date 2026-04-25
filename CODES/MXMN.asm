
[org 0x100]

mov bx,[arr]
mov [max],bx
mov [min],bx
mov bx,arr
mov cx,7 ;n-1
add bx,2
;loop
label:
    ; bring val
    mov ax,[bx]
    ; max
    cmp ax,[max]
    ja xswap
    xback:

    ; min
    cmp ax,[min]
    jb iswap
    iback:

    add bx,2
    loop label
;store


mov ax,0x4c00
int 0x21

xswap:
    mov [max],ax
    jmp xback
iswap:
    mov [min],ax
    jmp iback


arr dw 1,3,5,2,0,4,1,3
max dw 0
min dw 0
