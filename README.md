# Nuts-Bolts

Nuts-Bolts es un sistema que registra los usuarios con los roles que se le asignan y regitra vehiculos de los usuarios que tienen rol "Cliente".

**Problemas que resuelve este sistema**

- Este sistema resuelve uno de los mayores retos para las empresas que se dedican a reparar carros, el reto más importante para dichas empresas es tener el orden de los datos y tener donde almacenarlos correctamente, sin la necesidad de usar lapiz y papel.

## Base datos

Para este sistema, se generaron dos tablas las cuales representan cada objeto (usuario, vehiculo).

![diagrama_ER](./assests/imgs/diagrama_ER.png)

El sistema hace registro de los datos usando como gestor de base de datos `PostgreSQL` donde se pueden almacenar y manejar distintos datos que ayudan a tener un mejor flujo de los datos a persistir.

**Explicación de las tablas**

Para estas tablas se agregaron distitos atributos para tener un mejor control de los datos.

Atributos que se generaron para la tabla `usuario`:

|Atributo|¿Por qué?|
|--|--|
|**id**|Para tener un control de que número de usuario es el que se registro.|
|**nombre**|Este atributo es importante ya que sirve para almacenar el nombre del usuario a registrar|
|**apellido**|Este atributo es importante ya que es el complemento del nombre para tener un nombre completo.|
|**dpi**|Es importante saber la identidad del usuario para saber a quien pertence o de que país es. En este contexto, nosotros lo integramos para Guatemala.|
|**correo**|Sirve para enviar correos de como esta el estado del vehiculo.|
|**rol**|Es importante ya que con el rol se puede saber que solo el usuario con el rol "Cliente" puede registrar un vehículo.|
|**activo**|Sirve para saber si un usuario esta activo o ya no.|

Atributos que se generaron para la tabla `vehiculo`:


|Atributo|¿Por qué?|
|--|--|
|**id**|Para tener un control de que número de vehiculo es el que se registro.|
|**dueno_id**|Este atributo es importante ya que sirve para almacenar id del usuario al que le pertenece el vehiculo|
|**tipo_vehiculo**|Este atributo es importante ya que es el complemento para saber que tipo de vehiculo se requiere registrar.|
|**tipo_alimentacion**|Es importante saber el tipo de alimentación del vehiculo si un vehiculo se alimenta de gasolina o de diesel.|
|**vin**|Es como el dpi para el vehiculo.|
|**modelo**|Es importante saber el año del carro para saber que repuestos se le debe implementar.|
|**observaciones**|Sirve para saber el estado en el que entro el vehiculo por primera vez.|

**Uso de ENUMS**

Para esta ocación se decidió usar los enums para saber los **roles**, **tipos de vehiculos** y **tipos de alimentación** que estan por predeterminado.

**Implementació de Triggers**

Se implementaron dos triggers el cual ayudan para:

1. Saber si el usuario ha puedo la cantidad de digitos requeridos para el DPI
2. Saber el rol de usuario para registrar un vehiculo.