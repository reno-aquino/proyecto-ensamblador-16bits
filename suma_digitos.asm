.MODEL SMALL
.STACK 100h
.DATA
    msgRes DB 'Resultado de la suma: 4 + 5 = $'
.CODE
INICIO:
    MOV AX, @DATA
    MOV DS, AX
    MOV AH, 09h
    LEA DX, msgRes
    INT 21h
    MOV DL, '9'
    MOV AH, 02h
    INT 21h
    MOV AH, 4Ch
    INT 21h
END INICIO