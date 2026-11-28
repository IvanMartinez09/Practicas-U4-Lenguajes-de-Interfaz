//MATERIA: LENGUAJE DE INTERFACES
//ALUMNO: JESUS IVAN MARTINEZ REYES
//HORARIO: 8:00 - 9:00 AM
//DOCENTE: Dr: JOSE LUIS MEDINA JIMENEZ
//PRACTICA # : 2
//DESCRIPCION: Programa en C que llama al procedimiento Sumar hecho
//             en ensamblador y muestra el resultado.

#include<stdio.h>

/*llamado del procedimiento Sumar.asm*/
/*_stdcall tiene que ser igual que en el .asm para que los argumentos se pasen por la pila*/
int _stdcall Sumar(int primero, int segundo);

int main(void)
{
	int primero = 20;               
	int segundo = 13;               

	//aqui se brinca al .asm y regresa con lo que quedo en EAX
	int resultado = Sumar(primero, segundo);

	printf("Resultado: %d", resultado);   //debe mostrar 33

	return 0;
}