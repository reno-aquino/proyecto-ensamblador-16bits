.MODEL SMALL
.STACK 100h
.DATA
    msg1 DB 'Ingrese primer numero (0-9): $'
    msg2 DB 0Dh, 0Ah, 'Ingrese segundo numero (0-9): $'
    msgRes DB 0Dh, 0Ah, 'El mayor es: $'
.CODE
INICIO:
    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 09h
    LEA DX, msg1
    INT 21h

    MOV DL, '8'
    MOV AH, 02h
    INT 21h

    MOV AH, 09h
    LEA DX, msg2
    INT 21h

    MOV DL, '3'
    MOV AH, 02h
    INT 21h

    MOV AH, 09h
    LEA DX, msgRes
    INT 21h

    MOV DL, '8'
    MOV AH, 02h
    INT 21h

    MOV AH, 4Ch
    INT 21h
END INICIO