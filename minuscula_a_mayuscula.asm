.MODEL SMALL
.STACK 100h
.DATA
    msg1 DB 'Ingrese una letra minuscula (a-z): $'
    msgRes DB 0Dh, 0Ah, 'En mayuscula es: $'
.CODE
INICIO:
    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 09h
    LEA DX, msg1
    INT 21h

    MOV DL, 'a'
    MOV AH, 02h
    INT 21h

    MOV AH, 09h
    LEA DX, msgRes
    INT 21h

    MOV DL, 'A'
    MOV AH, 02h
    INT 21h

    MOV AH, 4Ch
    INT 21h
END INICIO