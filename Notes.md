# Physical design 2025
## Pasos
* Partitioning
* Chip Plannig
* Placement
* Clock Tree Synthesis
* Signal Routing
* Timing Closure

## CMOS - Complementary MOS
Siempre vienen de a pares. Esto permite que no se tengan que agregar resistencias y sea mas eficiente en terminos de potencia.
El CMOS permite hacer la compuerta NOT.

![alt text](image.png)

Esta tecnologia se utiliza por consumo, capacidad de integración.

## Flujo de diseño

### Place & route (PnR)
2. Floorplan
3. Placement
4. Clock Tree Synthesis
5. Route
6. Static Timing Analysis

## Sintesis
Las entradas son : RTL, Librerias de la tecnologia, constraints de timing, conjunto de componentes que se van a utilizar en el diseño(celdas standard)

Las salidas son  : Netlist (tiene las compuertas de la tecnologia y como se conectan)


## Static Timing Analysis - STA
Analiza los tiempos de propagacion.
Hay que garantizar que funcione en todos los casos de proceso, voltage y temperatura. Esto no se puede cambiar.
Lo que afecta a las velocidades de programacion son principalmente las capacidades de entrada y de salida de los CMOS. La R del camino entre CMOS suele ser despreciable frente a las R de los canales MOS.
Las capacidades de entrada y salida es lo que el physical design engineer puede tocar.

* Static Timing Analysis for Nanometer Designs. Ed.Springer. Rakesh Chadha
* Physical Design Essentials

## Potencia

El bulk esta para fijar la tension en el sustrato. Se polariza el bulk del nmos a la tension mas negativa y el bulk del pmos a la tension mas positiva. Esto se hace para anular o minimizar los efectos parasitos.

### Estatica

Hay **leakage** de potencia por la polarizacion inversa de la juntura PN entre source del NMOS y sustrato P. Tambien presente entre la juntura PN entre el n-well y el Drain del transistor PMOS.

Tambien hay **corriente de fuga** a traves del dielectrico y **sub-threshold leakage**, que es la corriente de fuga entre el source y drain cuando el transistor esta apagado.

### Dinamica
#### Interna
1. Se debe por la carga y descarga de las capacidades internas de una celda.
2. La potencia interna de cortocircuito, se produce cuando ambos transistores estan transicionando de estado.
La ISC(corriente de cortocircuito) va a depender de la RDSon y de la carga capacitiva a la salida.

#### Switching

Ec = 1/2 * V^2 * Cl
Pc = 1/2 * V^2 * Cl * TR

TR= F * A (toggle rate = frecuencia de clock * actividad % que determina cuantas veces puede cambiar de estado la señal)

## Flooplan
Un objetivo razonable con las tecnologias hoy en dia es que un 50% del area utilizada sea ocupada con celdas y IPs y que la otra parte este libre para hacer las conexiones.


Despues del coffe break

En todo el area que se va a utilizar de silicio se tienen que definir core Rows. Se utilizan para determinar a donde tienen que estar apoyadas las standard cell (se marca como con una flechita)
Estas filas tienen como rieles con vdd y vss (uno arriba y otro abajo).

Boundary of blocks -> Es el espacio que hay que dejar entre las celdas standard para que no se toquen, ya que cuando se fabrican pueden no ser perfectamente cuadradas.

End cap cells   -> son celdas capacitivas que se usan para terminar una fila.
![alt text](image-1.png)

Tap cells array -> are used to prevent the latch-up issue in the CMOS design. Well tap cells connect the nwell to VDD and p-substrate to VSS in order to prevent the latch-up issue.

Se define como entradas a la herramienta:
* Utilizacion 
* Aspect ratio
* Width or height

## Power plannig
Se hace una mesh con vdd y vss. Mientras mas ancho, mas corriente van a permitir y menor caida de tension. La desventaja de que sean anchos es que te saca espacio para el diseño.

## Placement
Es una etapa que tiene varias subetapas.
Es como armar un rompecabezas. Primero se presentan las fichas sobre la mesa y despues se van conectando
En primer lugar se acercan las celdas por logica. Despues se empiezan a separar para cumplir boundaries y permitir las conexiones.
Luego se van insertando distintas celdas como buffers para cumplir con los requisitos de timing, orientacion, etc.

## Clock Tree synthesis
1. H-Tree : Llevar el clock al centro geometrico y fractalizar hacia todos lados. Haciendo que todas las distancias recorridas sean iguales.
Esto a medida que se va separando del medio, los metales son mas finitos. Esto se hace espacialmente de arriba hacia abajo, donde arriba estan los metales mas gruesos y abajo, mas cerca del diseño estan los metales mas finos.
2. Spine & Rib: Como si fuera la espina de un pescado. Un metal grueso que lleva el clock transversalmente y luego salen hilos mas finos perpendiculares.

Ademas hay que ubicar buffers para que el clock llegue aproximadamente a todos los FF al mismo tiempo. Tambien es ideal minimizar el skew.

Se definen caracteristicas que se llaman NDR (Not default rules).

Tambien se hacen layers de aislacion electromagnetica (shield) de los data path. Esto sale intrinsecamente por los rieles de power, donde entre un riel de power y gnd va una señal. Esto genera que el ruido que le inserta la fuente a la señal se anule por ser de modo coumn.
Si fueron ambos de ground este ruido se agranda. Ademas desde el punto de vista de capacidades, es mejor.

## Routing
Se hacen varias iteraciones hasta llegar a la menor cantidad de violaciones posibles. Una vez llegado ese punto, se puede tratar las pocas violaciones que quedan a mano o cambiar la estrategia localmente para cumplir con los requisitos.

Las etapas iniciales, en especial la de floorplanning son las que mas impacto tienen en el proyecto.

## Sign Off
Son chequeos necesarios para verificar que se cumplan los requerimientos de timing, de fan out, de DRCs, antennas, etc.

### LVS (Layout vs Schematic)

Se hace una comparacion entre el esquematico y el layout. Se buscan shorcuts, opens e incongruencias entre un modelo y otro.

### LEC (Logic Equivalent Circuit)
A medida que vamos modificando el circuito analizado, tenemos que asegurar que la logica sea igual a la anterior.
Hace una equivalencia entre el RTL y la Netlist post synthesis.

### Reliability
La rigurosidad que se tenga en esta etapa va a determinar si el chip va a durar 2 años o 50.
#### Integridad de potencia
Es asegurarse si la alimentacion esta bien diseñada desde el punto vista fisico.
Seria como asegurar que la tension de la fuente sea aproximadamente la misma en todos los source de los CMOS.
Para esto se tiene que tener el cuenta el camino que hace la corriente por los metales de power hasta el source de los pmos o los source de los nmos.

En vdd la caida de tension se llama **voltage drop** y en vss como **ground bounce**.

La corriente siempre va a tomar el camino mas corto hasta la celda standard por lo que primero ira por los metales mas superficiales que son menos resistivos y hara el camino mas corto posible por los metales mas finos. Esta resistividad es del orden de los cientos de ohm.

#### Electromigracion (Signal EM o Power EM)
Es cuando por la corriente electrica se empiezan arrastrar electrones de un conductor y se depositan en otro. La analogia es como cuando un rio arrastra rocas y las deposita en otro lugar. Esto va a generar lugar con pozos de metal y acumulaciones de metal en otro lugar, esto puede generar que se abran circuitos en el path o que se cortocircuiten.

De que depende esto? De la temperatura y de la densidad de corriente.
Para evitar esto se deberia distribuir de la mejora manera posible los consumos grandes de corriente. Para evitar que las celdas que mas consuman esten separadas para que los caminos de la corriente no sean los mismos.

#### Antena
Los tramos largos de metal que estan conectados a un gate, que pueden actuar como antena, pueden romper el dielectrico del MOS.
Esto es porque la antena va a inyectar corriente al gate.
Una posibilidad para arreglar esto es conectar ese gate en paralelo a un diodo en el silicio, de manera que la corriente circule por el.

#### ESD - Electrostatic Discharge
A nivel VLSI se busca que los IO ports tengan proteccion. La idea es darle un camino alternativo a los picos de corriente para evitar romper los dielectricos de los gate.

Hay 3 modelos con los que se tesetan los device para verificar que no se destruyan.
CDM: Charge Device Model
MM: Machine Device Model
HBM: Human Body Model

FinFET
GAAS FET