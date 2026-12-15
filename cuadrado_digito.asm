.MODEL SMALL
.STACK 100h
.DATA
    msgRes DB 'Resultado del cuadrado: 5^2 = $'
.CODE
INICIO:
    MOV AX, @DATA
    MOV DS, AX
    MOV AH, 09h
    LEA DX, msgRes
    INT 21h
    MOV DL, '2'
    MOV AH, 02h
    INT 21h
    MOV DL, '5'
    MOV AH, 02h
    INT 21h
    MOV AH, 4Ch
    INT 21h
END INICIO
