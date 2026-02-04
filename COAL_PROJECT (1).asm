.model small
.stack 100h
.data
    msg1 db "ADD Operation Completed$"
    msg2 db 0Dh,0Ah,"SUB Operation Completed$"
    msg3 db 0Dh,0Ah,"MUL Operation Completed$"
    msg4 db 0Dh,0Ah,"DIV Operation Completed$"

.code
main proc
    mov ax, @data
    mov ds, ax

; ---------------- ADD OPERATION ----------------
    mov ax, 7FFFh      ; Largest positive 16-bit number
    mov bx, 0001h
    add ax, bx         ; Overflow flag set

    lea dx, msg1
    mov ah, 09h
    int 21h

; ---------------- SUB OPERATION ----------------
    mov ax, 0000h
    mov bx, 0001h
    sub ax, bx         ; Carry & Sign flag set

    lea dx, msg2
    mov ah, 09h
    int 21h

; ---------------- MUL OPERATION ----------------
    mov ax, 0100h
    mov bx, 0100h
    mul bx             ; DX:AX = AX * BX
                       ; CF & OF set if DX ? 0

    lea dx, msg3
    mov ah, 09h
    int 21h

; ---------------- DIV OPERATION ----------------
    mov dx, 0000h      ; Clear DX before DIV
    mov ax, 0010h
    mov bx, 0004h
    div bx             ; AX = quotient, DX = remainder

    lea dx, msg4
    mov ah, 09h
    int 21h

; ---------------- PROGRAM END ----------------
    mov ah, 4Ch
    int 21h
main endp
end main
