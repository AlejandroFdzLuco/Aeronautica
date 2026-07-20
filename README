En este repositorio existen 5 scripts de MATLAB y 6 modelos de Simulink. En lo que se refiere a los scripts de MATLAB:

"helice_final_mas_despegue_nuevo_modif" --> Contiene el dimensionado de la hélice y los parámetros del motor. Tamaño: 53 kB

"curvas_fuel_cell_nuevo" --> Contiene el dimensionado de la pila de hidrógeno con sus condiciones nominales. Tamaño: 14 kB

"parametros_init_simulacion_v5_nuevo_modif" --> Contiene los parámetros para el calculo de los flujos, presiones, 
agua restante y otros parametros de la pila de combustible. Contiene además parámetros de la batería y de la pila 
de hidrógeno para las simulaciones de Simulink. Contiene el dimensionado del radiador y cálculo de los ventiladores
de la pila. Tamaño: 90 kB

"calculos_nuevo_modif" --> Contiene el dimensionado de la bateria, el calculo de las densidades de potencia necesarias
para la pila de hidrógeno y su área requerida. Además, contiene el alcance de la aeronave. Tamaño: 20 kB

"fuel_cell_simulink_prueba_nuevo_modif" --> Contiene los parámetros necesarios para la simulación de la pila de combustible
en Simulink y para la realización de su control térmico. Tamaño: 21 kB

En lo que respecta a los archivos de Simulink con los modelos, cada archivo contiene lo siguiente:

"bateria_v8_comprobacion_new_mod" --> Contiene el modelo de batería de la librería de Simscape configurado, así como el 
modelo equivalente generado con bloques de Simulink para la comprobación del anterior. Tamaño: 639 kB

"motor_DC_prueba_nuevo" --> Contiene el modelo de motor elaborado con bloques de la librería de Simscape, así como el 
modelo equivalente generado con bloques de Simulink para la comprobación del anterior. Tamaño: 322 kB

"pila_hidrogeno_vfinal_flujos_reac_edit_nuevo_modif" --> Contiene el modelo de la pila de hidrógeno desarrollado para
las diferentes condiciones de operación por separado (despegue, ascenso inicial, ascenso final, recarga, crucero y máxima
velocidad) tanto en condiciones nominales como degradadas. Tamaño: 1.51 MB

"prueba_helice_1_nuevo" --> Contiene el modelo de hélice de la librería de Simscape utilizado y configurado con los
parámetros presentes en el script "helice_final_mas_despegue_nuevo_modif". Tamaño: 202 kB

"prueba_helice_motor_juntos_simplificado_curvas_copia_new_mod_mejorado" --> Contiene el modelo conjunto de la hélice y el
motor desarrollado. También contiene el cálculo de la densidad, de la altura, de la resistencia y de la velocidad. Con este
se generan las gráficas de potencia demandada, de altitud de vuelo, de densidad de vuelo, de velocidad de vuelo y de 
velocidad desada que se utilizan en el código conjunto de la batería y la pila de hidrógeno. A la hora de ejecutarlo es 
necesario cambiarle el nombre eliminando "_mejorado" del nombre original si se ejecuta en MATLAB local por disponer más
de 260 caracteres. Tamaño: 536 kB

"union_pila_y_bateria_simplificado7_nuevo3_simp_mod" --> Contiene el modelo conjunto de la batería y la pila de 
hidrógeno. Emplea las matrices de datos generadas con el modelo anterior para calcular los voltajes, corrientes y potencias
entregadas por ambos sistemas, así como el SoC, el SoH de la batería y las temperaturas de ambos componentes. Tamaño: 1.135 MB

Nota1: para la ejecución y comprobación del código, resulta necesario disponer de la versión de MATLAB/Simulink 2026.a, junto con el paquete de librería de Simscape, en caso de que
no se disponga de la misma, los modelos de la librería de Simscape cambian.

Nota 2: Los archivos .mat que se adjuntan son para la ejecución de los modelos. Se han empleado bloques "signal editor" de
Simulink, por lo que resulta necesario guardar los archivos y cambiar la dirección de la carpeta en los bloques "signal 
editor".

Para cualquier duda, contactar con los autores a través de los siguientes correos electrónicos:
Alejandro Fernández de Luco Villarán: alejandrofdezdeluco@gmail.com
Pablo Venegas Bosom: pablo.venegas@cta.aero
Adrián García Gutiérrez: a.gutierrez@unileon.es
Gaizka Ansorena Pinedo: gaizka.ansorena@cta.aero
