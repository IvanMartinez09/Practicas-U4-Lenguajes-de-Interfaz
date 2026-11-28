;MATERIA: LENGUAJE DE INTERFACES
;ALUMNO: JESUS IVAN MARTINEZ REYES
;HORARIO: 8:00 - 9:00 AM
;DOCENTE: Dr: JOSE LUIS MEDINA JIMENEZ
;PRACTICA # : 2
;DESCRIPCION: Programacion hibrida entre C y ensamblador.
;             Procedimiento que recibe dos enteros desde C, los suma
;             y regresa el resultado en EAX.

INCLUDE Irvine32.inc

option casemap:none             ; respeta mayusculas porque C las distingue

.data

.code
; Sumar es PUBLIC para que C lo pueda encontrar al enlazar
; primero y segundo los manda C por la pila (stdcall)
Sumar PROC PUBLIC primero:SDWORD, segundo:SDWORD
	mov eax, primero            ; paso el primer numero a EAX
	add eax, segundo            ; le sumo el segundo
	                            ; el resultado queda en EAX y C lo toma de ahi

	ret                         ; regreso a C, ret saca los argumentos de la pila

	exit
Sumar ENDP

END