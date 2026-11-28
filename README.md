# Practicas Lenguajes de Interfaz Unidad 4

- **Alumno:** Jesus Ivan Martinez Reyes
- **Materia:** Lenguajes de Interfaz
- **Docente:** Dr. Jose Luis Medina Jimenez
- **Unidad:** Unidad 4. Programacion de dispositivos
- **Horario:** 8:00 - 9:00 AM

## Indice

1. [PRACTICA 01 - POSICIONAMIENTO DEL CURSOR Y COLORES](Practica%201%20-%20Posicionamiento%20de%20cursor/plantillaInterfaces1/main.asm)

Se usa Gotoxy para mover el cursor y SetTextColor para cambiar el color de la letra y el fondo, al ejecutarlo vi que ABCD se escribe en la fila 2 y que al regresar el cursor encima de la B y escribir XY con otro color en pantalla queda AXYD.

2. [PRACTICA 02 - PROGRAMACION HIBRIDA](Practica2_Hibrida/Practica2_Hibrida)

Se hace un programa en C que llama al procedimiento Sumar hecho en ensamblador, los argumentos se mandan por la pila con stdcall, al ejecutarlo comprobe que el resultado que regresa en eax fue 33 y que despues del ret el programa regresa a C para imprimirlo.

3. [PRACTICA 03 - CONSULTA DE UNIDADES](Practica%203%20-%20Consulta%20de%20unidades%20de%20alm/plantillaInterfaces1/main.asm)

Se usa GetLogicalDrives para saber que unidades tiene Windows y se revisa la mascara bit por bit con test y shr de la A a la Z, al ejecutarlo vi que al conectar la USB y presionar una tecla aparece una unidad nueva en la lista y al retirarla desaparece.
