;MATERIA: LENGUAJE DE INTERFACES
;ALUMNO: JESUS IVAN MARTINEZ REYES
;HORARIO: 8:00 - 9:00 AM
;DOCENTE: Dr: JOSE LUIS MEDINA JIMENEZ
;PRACTICA # : 3
;DESCRIPCION: Consulta de unidades de almacenamiento y deteccion de una nueva unidad. Muestra las unidades que tiene Windows y se  actualiza al presionar una tecla para ver si se conecto o se retiro una USB.

INCLUDE Irvine32.inc


GetLogicalDrives PROTO STDCALL

.data
    titulo BYTE "UNIDADES DISPONIBLES:", 0
    aviso BYTE "CONECTE O RETIRE LA USB Y PRESIONE UNA TECLA PARA ACTUALIZAR", 0
    salida BYTE "PRESIONE ESC PARA TERMINAR", 0
    msgError BYTE "Error al leer las unidades del sistema.", 0
    unidad BYTE "A:\", 0        ; aqui se va cambiando la letra de la unidad
    mascara DWORD ?            

.code
main PROC
Actualizar:
    call Clrscr                 ; limpio para volver a mostrar la lista

    ; muestro el titulo
    mov edx, OFFSET titulo
    call WriteString
    call Crlf
    call Crlf

  
    INVOKE GetLogicalDrives
    cmp eax, 0                  ; si regresa 0 hubo un error
    je ErrorLectura

    mov mascara, eax            ; guardo los bits para irlos revisando
    mov unidad, 'A'             ; empiezo desde la letra A

Revisar:
    test mascara, 1             ; reviso el bit de la derecha
    jz Siguiente                ; si es 0 esa unidad no existe

    ; si es 1 la unidad existe y la imprimo
    mov edx, OFFSET unidad
    call WriteString
    call Crlf

Siguiente:
    shr mascara, 1              ; recorro los bits para revisar la siguiente unidad
    inc unidad                  ; paso a la siguiente letra
    cmp unidad, 'Z'
    jbe Revisar                 ; repito hasta llegar a la Z

    ; instrucciones para el usuario
    call Crlf
    mov edx, OFFSET aviso
    call WriteString
    call Crlf
    mov edx, OFFSET salida
    call WriteString
    call Crlf

Esperar:
    call ReadChar               ; espero una tecla, queda en AL
    cmp al, 0                   ; teclas especiales (flechas, F1...) regresan 0
    je Esperar                  ; esas las ignoro
    cmp al, 27                  ; 27 es la tecla ESC
    je Salir
    jmp Actualizar              ; cualquier otra tecla vuelve a consultar

ErrorLectura:
    mov edx, OFFSET msgError
    call WriteString
    call Crlf

Salir:
    exit
main ENDP

END main