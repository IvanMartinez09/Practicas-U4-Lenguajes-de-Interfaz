;MATERIA: LENGUAJE DE INTERFACES
;ALUMNO: JESUS IVAN MARTINEZ REYES
;HORARIO: 8:00 - 9:00 AM
;DOCENTE: Dr: JOSE LUIS MEDINA JIMENEZ
;PRACTICA # : 1
;DESCRIPCION: Posicionamiento del cursor y cambio de colores en consola.

INCLUDE Irvine32.inc

.data
aviso        BYTE "Presiona una tecla para avanzar.",0
textoInicial BYTE "ABCD",0 ; texto que se escribe primero
reemplazo    BYTE "XY",0    ; texto que va a tapar la B y la C

.code
main PROC
    ; color de inicio: letra amarilla con fondo azul
    ; el valor es letra + (fondo * 16)
    mov eax, yellow + (blue * 16)
    call SetTextColor
    call Clrscr                 ; Se limpia la pantalla para que agarre el color

    
    mov edx, OFFSET aviso ; mensaje para ir avanzando con una tecla
    call WriteString
    call ReadChar

    ; muevo el cursor a la columna 64, fila 2
    ; DL = columna (X) y DH = fila (Y)
    mov dl, 64
    mov dh, 2
    call Gotoxy

    ; A queda en la 64, B en la 65, C en la 66 y D en la 67
    mov edx, OFFSET textoInicial
    call WriteString
    call ReadChar

    ; regreso el cursor una columna a la derecha de la A
    mov dl, 65
    mov dh, 2
    call Gotoxy

    ; cambio el color para lo siguiente que escriba
    ; letra negra con fondo blanco
    mov eax, black + (white * 16)
    call SetTextColor
    call ReadChar

    ; escribo XY encima de B y C
    ; en pantalla se ve AXYD con la X y la Y en otro color
    mov edx, OFFSET reemplazo
    call WriteString
    call ReadChar

    ; regreso al color original y limpio la pantalla
    mov eax, yellow + (blue * 16)
    call SetTextColor
    call Clrscr

    exit
main ENDP

END main

;ALUMNO: JESUS IVAN MARTINEZ REYES
