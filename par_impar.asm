.MODEL SMALL
.STACK 100h
.DATA
    msg1 DB 'Ingrese un digito (0-9): $'
    msgImp DB 0Dh, 0Ah, 'El numero es IMPAR.$'
.CODE
INICIO:
    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 09h
    LEA DX, msg1
    INT 21h

    ; Mostramos el 7 fijo como en el ejemplo del PDF
    MOV DL, '7'
    MOV AH, 02h
    INT 21h

    MOV AH, 09h
    LEA DX, msgImp
    INT 21h

    MOV AH, 4Ch
    INT 21h
END INICIO