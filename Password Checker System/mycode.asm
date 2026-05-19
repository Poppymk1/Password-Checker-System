
.model small
.stack 100h

.data
    msg1 DB 0Dh,0Ah,'Enter 4-digit password: $'
    msg2 DB 0Dh,0Ah,'Access Granted!$'
    msg3 DB 0Dh,0Ah,'Wrong Password!$'
    msg4 DB 0Dh,0Ah,'Account Locked!$'

    password DB '1234'
    input    DB 4 DUP(?)
    attempts DB 3

.code
MAIN PROC FAR
    mov ax, @data
    mov ds, ax

START:
    mov al, attempts
    cmp al, 0
    je LOCKED

    lea dx, msg1
    mov ah, 09h
    int 21h

    mov cx, 4
    lea si, input

INPUT_LOOP:
    mov ah, 01h
    int 21h
    mov [si], al
    inc si
    loop INPUT_LOOP

    mov cx, 4
    lea si, input
    lea di, password

COMPARE_LOOP:
    mov al, [si]
    mov bl, [di]
    cmp al, bl
    jne WRONG

    inc si
    inc di
    loop COMPARE_LOOP

    lea dx, msg2
    mov ah, 09h
    int 21h
    jmp EXIT

WRONG:
    dec attempts
    lea dx, msg3
    mov ah, 09h
    int 21h
    jmp START

LOCKED:
    lea dx, msg4
    mov ah, 09h
    int 21h

EXIT:
    mov ah, 4Ch
    int 21h

MAIN ENDP
END MAIN

