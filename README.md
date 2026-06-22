En este repositorio existen 5 scripts de MATLAB y 6 modelos de Simulink. En lo que se refiere a los scripts de MATLAB:

"helice_final_mas_despegue_nuevo_modif" --> Contiene el dimensionado de la hélice y los parámetros del motor

"curvas_fuel_cell_nuevo" --> Contiene el dimensionado de la pila de hidrógeno con sus condiciones nominales

"parametros_init_simulacion_v5_nuevo_modif" --> Contiene los parámetros para el calculo de los flujos, presiones, 
agua restante y otros parametros de la pila de combustible. Contiene además parámetros de la batería y de la pila 
de hidrógeno para las simulaciones de Simulink. Contiene el dimensionado del radiador y cáclulo de las necesidades 
de los ventiladores de la pila

"calculos_nuevo_modif" --> Contiene el dimensionado de la bateria, el calculo de las densidades de potencia necesarias
para la pila de hidrógeno y su área requerida. Además, contiene el alcance de la aeronave

"fuel_cell_simulink_prueba_nuevo_modif" --> Contiene los parámetros necesarios para la simulación de la pila de combustible
en Simulink y para la realización de su control térmico.

En lo que respecta a los archivos de Simulink con los modelos, cada archivo contiene lo siguiente:

"bateria_v8_comprobacion_new_mod" --> Contiene el modelo de batería de la librería de Simscape configurado, así como el 
modelo equivalente generado con bloques de Simulink para la comprobación del anterior.

"motor_DC_prueba_nuevo" --> Contiene el modelo de motor elaborado con bloques de la librería de Simscape, así como el 
modelo equivalente generado con bloques de Simulink para la comprobación del anterior.

"pila_hidrogeno_vfinal_flujos_reac_edit_nuevo_modif" --> Contiene el modelo de la pila de hidrógeno desarrollado para
las diferentes condiciones de operación por separado (despegue, ascenso inicial, ascenso final, recarga, crucero y máxima
velocidad) tanto en condiciones nominales como degradadas.

"prueba_helice_1_nuevo" --> Contiene el modelo de hélice de la librería de Simscape utilizado y configurado con los
parámetros presentes en el script "helice_final_mas_despegue_nuevo_modif".

