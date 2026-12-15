.MODEL SMALL
.STACK 100h
.DATA
    msg DB 'Contando: $'
.CODE
INICIO:
    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 09h
    LEA DX, msg
    INT 21h

    MOV CX, 9
    MOV DL, '1'

BUCLE:
    MOV AH, 02h
    INT 21h
    INC DL
    LOOP BUCLE

    MOV AH, 4Ch
    INT 21h
END INICIO