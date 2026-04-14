// SPDX-License-Identifier: MIT

pragma solidity 0.8.20;


contract Denuncias {

// ¿Qué vamos a medir?

// Entidades estructuras
uint id_movimiento = 0;
uint fecha_hora = 1;
string tipo = "ingreso";
uint public monto = 0;
string public programa = "texto";
string public origen_destino = "texto";
string public soporte = "texto";
string public registrado_por = "texto";
string bandera_alerta = "texto";

// Presupuesto programa

string programa_ = "programacion";
uint presupuesto_asignado = 0;
uint ejecutado = 0;


// ¿Que funciones le vamos a dar a la información?

function registrar_ingreso(uint _monto, string memory _origen, string memory _programa, string memory _soporte, string memory _registrado_por) 
public returns (string memory) {
    monto = _monto;
    origen_destino = _origen; 
    programa = _programa; 
    soporte = _soporte;
    registrado_por = _registrado_por;

    return "Funcion ejecutada correctamente";
}

// ¿Qué notificaciones vamos a generar?

   function validar_reglas() public view returns (
    uint, 
    string memory, 
    string memory
   ) {
    return (monto, programa, soporte);
   }

   function evaluar_alertas() public view returns (string memory) {


    if (ejecutado + monto > presupuesto_asignado) {
        return "Excede presupuesto";
    }

    if (monto != 0) {
        return "El monto es atipico";
    }

    return "Condiciones normales";
}


}