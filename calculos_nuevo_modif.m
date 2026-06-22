run("helice_final_mas_despegue_nuevo_modif.m"); 


function [i_valor, v_valor] = interpolar(i, v, p, p_valor)
    idx_sup = find(round(p,4) > p_valor, 1, "first");
    idx_inf = find(round(p,4) < p_valor, 1, "last");
    if idx_sup - idx_inf > 1
        idx = (idx_sup + idx_inf) / 2;
        v_valor = v(idx);
        i_valor = i(idx);
    else
        v_valor = interp1([p(idx_inf), p(idx_sup)], [v(idx_inf), v(idx_sup)], p_valor, "linear");
        i_valor = interp1([p(idx_inf), p(idx_sup)], [i(idx_inf), i(idx_sup)], p_valor, "linear");
    end
end

g = 9.81; % m/s2

% Voltajes, intensidades y potencias de cada fase
% Crucero
I_crucero = (B * (rpm_crucero * 2 * pi / 60) + Q_crucero_BET + Torque_coulomb) / km;
V_crucero = R * I_crucero + kb * (rpm_crucero * 2 * pi / 60);
P_crucero = I_crucero * V_crucero;

% Ascenso
I_ascenso = (B * (rpm_ascenso * 2 * pi / 60) + Q_ascenso_BET + Torque_coulomb) / km;
V_ascenso = R * I_ascenso + kb * (rpm_ascenso * 2 * pi / 60);
P_ascenso = I_ascenso * V_ascenso;

% Ascenso final
I_ascenso_final = (B * (rpm_ascenso_final * 2 * pi / 60) + Q_ascenso_final_BET + Torque_coulomb) / km;
V_ascenso_final = R * I_ascenso_final + kb * (rpm_ascenso_final * 2 * pi / 60);
P_ascenso_final = I_ascenso_final * V_ascenso_final;

% High speed
I_high_speed = (B * (rpm_high_speed * 2 * pi / 60) + Q_high_speed_BET + Torque_coulomb) / km;
V_high_speed = R * I_high_speed + kb * (rpm_high_speed * 2 * pi / 60);
P_high_speed = I_high_speed * V_high_speed;

% Despegue
I_despegue1 = (B * (rpm_despegue1 * 2 * pi / 60) + Q_despegue_BET(1:103,1) + Torque_coulomb) / km;
V_despegue1 = R * I_despegue1 + kb * (rpm_despegue1 * 2 * pi / 60);
P_despegue1 = I_despegue1 .* V_despegue1;
I_despegue2 = (B * (rpm_despegue2 * 2 * pi / 60) + Q_despegue_BET(104:end,1) + Torque_coulomb) / km;
V_despegue2 = R * I_despegue2 + kb * (rpm_despegue2 * 2 * pi / 60);
P_despegue2 = I_despegue2 .* V_despegue2;

Imax = max([I_crucero, I_ascenso, I_ascenso_final, I_high_speed, transpose(I_despegue1), transpose(I_despegue2)]);
Vmax = max([V_crucero, V_ascenso, V_ascenso_final, V_high_speed, transpose(V_despegue1), transpose(V_despegue2)]);
Pmax = max([P_crucero, P_ascenso, P_ascenso_final, P_high_speed, transpose(P_despegue1), transpose(P_despegue2)]);

run("curvas_fuel_cell_nuevo.m")
% Condiciones por normativa
Lim_sat_I = Imax * 1.2; % Un 20% extra para margen dinamico
Lim_sat_V = Vmax / 0.9; % El PWM no debe superar el 85-90% del duty cicle

P_max_bat = 55000; 
P_ascenso_bat = 45000; 
P_ascenso_final_bat = 55000;
P_max_pila = (Pmax - P_max_bat) / (0.98 * 0.98); % rendimiento del dc-dc 98% y buck 98%

% Necesito lo primero de todo calcular la potencia y energia requerida en
% el despegue y ascenso (fases donde se usan las baterias y pilas)

var_F = [transpose(T_despegue_BET(1:100)), T_despegue_BET(100), transpose(T_despegue_BET(100:end)), T_despegue_BET(end)] - [T_init_carrera_necesario, max(T_vtr_necesario_0ft(2:end)), T_vtr_necesario_3ft(2:end), max(T_vtr_necesario_3_50ft(2:end))];
aceleracion_inst = var_F / (W / g); % Aceleracion en cada instante
% Asumiendo un movimiento rectilineo uniformemente acelerado y las
% ecuaciones del Anderson formula 6.92
tiempo_despegue = zeros([1,length(v_despegue_vect) - 1]);
v_despegue_vect_calc = [0, v_despegue_vect];

% segun CS-23 solo debe superar el obstaculo de 15 metros
tiempo_transcurrido = 0;
for j = 2:length(v_despegue_vect_calc)
    t = (v_despegue_vect_calc(j) - v_despegue_vect_calc(j - 1)) / aceleracion_inst(j - 1);
    tiempo_despegue(j - 1) = t;
    tiempo_transcurrido(j) = tiempo_transcurrido(j - 1) + t;
    if v_despegue_vect_calc(j) < v_ascenso
        x(j - 1) = ((v_despegue_vect_calc(j - 1) + v_despegue_vect_calc(j)) / 2) * t + (1/2) * aceleracion_inst(j - 1) * t^2;
    else
        t_15 = (h_obstaculo - (h_3ft + h_ala_suelo)) / v_ascenso;
        x(j - 1) = v_ascenso * t_15;
        y(j - 1) = h_obstaculo;
        
        ang_despegue(j - 1) = rad2deg(atan(y(j-1)/x(j-1)));
    end
end
tiempo_transcurrido = tiempo_transcurrido(2:end);
sg_despegue_total = sum(x);
tiempo_total_despegue = sum(tiempo_despegue) + t_15;

% Ascenso--> Movimiento acelerado, supongo mas o menos uniformemente
acely = (v_ascenso * sin(atan(8.35/100)) * (v_ascenso_fin * sin(atan(8.35/100)) - v_ascenso * sin(atan(8.35/100))) + (1/2) * (v_ascenso_fin * sin(atan(8.35/100)) - v_ascenso * sin(atan(8.35/100)))^2) / (h - sum(y));
t_ascenso = (v_ascenso_fin * sin(atan(8.35/100)) - v_ascenso * sin(atan(8.35/100))) / acely; % s
acelx = (v_ascenso_fin * cos(atan(8.35/100)) - v_ascenso * cos(atan(8.35/100))) / t_ascenso;
x_ascenso = t_ascenso * (v_ascenso * cos(atan(8.35/100))) + (1/2) * acelx * t_ascenso^2;

% En despegue y ascenso se usan las baterias + pila: en despegue la bateria
% da 55000 W y luego en ascenso da 45000 W que llegan al motor
% Dimensionado de bateria
Energia_bat = (P_max_bat * sum(tiempo_despegue) + (P_ascenso_bat + P_ascenso_final_bat) / 2 * t_ascenso) / 3600; % Wh
% Si considero una tasa de descarga del 20% y el rendimiento del buck-boost
% del 98% y el rendimiento de un dc-dc del 98%
Energia_bat = Energia_bat / (0.8 * 0.98 * 0.98);
V_saturacion = Vmax / 0.9;
% Bateria la que empleo el Taurus G4 de Kokam por ingenieria inversa
% Emplearon Kokam ya que para el taurus G2 (electrico) emplearon Kokam con
% 5 meses de diferencia. Ellos emplearon una de capacidad 92-93 Ah
% personalizada
% La SLPB 120255255
% La SLPB 125255255
V_max_celda = 4.2; % V
Vnom_celda_taurus = 325 / 88; % sobre 3.7
Q_nom_taurus = 90000 / 325 / 3; % sobre 92 Ah
Vnomcelda = 3.566;%3.58; % V 3.2
Vcortecelda = 2.7; %2 V
Qcelda = 75; %87 Ah
% Peor condicion de degradacion (EOL)
Rcelda = 0.0012 + 0.0018; %0.6e-3 + 9.36e-4; 
Cesperado = 2.2427;% tasa de descarga
masa_celda = 1.58; % kg

% Duty cicle maximo de 0.9. El bus de 305 V como Taurus G4
Vnom_serie = 305 / 0.9;

% Caida de voltaje nominal si tasa de descarga = 3
I_caida = Cesperado * Qcelda;
V_caida = I_caida * Rcelda;
Vnomcelda_trascaida = Vnomcelda - V_caida;
N_celdas_serie = ceil(Vnom_serie / Vnomcelda_trascaida);

% Calculadas las celdas en serie a poner, ahora se calculan las celdas en
% paralelo debiendo aumentar la capacidad en un 20% por SOH
Q_bateria = (Energia_bat / (N_celdas_serie * Vnomcelda_trascaida)) * 1.25; % 1.18
N_celdas_paralelo = ceil(Q_bateria / Qcelda);
I_maxima_bateria = (P_max_bat / (0.98 * 0.98)) / (Vcortecelda * N_celdas_serie);
I_nominal_bateria = (P_ascenso_bat / (0.98 * 0.98)) / (N_celdas_serie * Vnomcelda_trascaida);
Cpeorcaso = I_maxima_bateria / (N_celdas_paralelo * Qcelda);
Cnominal = I_nominal_bateria / (N_celdas_paralelo * Qcelda);
Cmedio = (Cpeorcaso * sum(tiempo_despegue) + Cnominal * t_ascenso) / (sum(tiempo_despegue) + t_ascenso) * 1.2;
Peso_bateria = N_celdas_paralelo * N_celdas_serie * masa_celda; % kg

% Voltaje y corriente de recarga de la bateria nominal
V_bat_recarga = 4.2; 
I_bat_recarga = 50; 

% Dimensionado de la pila de hidrogeno. Debe estar sobredimensionada
% teniendo en cuenta que su fin de vida es cuando el voltaje en condiciones
% nominales disminuye un 10%
% y se requiere un 14-10% para accionar equipos auxiliares (14%)
P_max_pila_real = P_max_pila / (0.86);
P_nominal_pila = P_crucero / (0.98 * 0.98 * 0.86);
P_ascenso_pila = (P_ascenso - P_ascenso_bat) / (0.98 * 0.98 * 0.86);
P_ascenso_final_pila = (P_ascenso_final - P_ascenso_final_bat) / (0.98 * 0.98 * 0.86);
P_nom_recarga_pila = (((V_bat_recarga * I_bat_recarga * N_celdas_serie * N_celdas_paralelo) * 0.8) + P_crucero / 0.98) / (0.98 * 0.86);
P_high_speed_pila = P_high_speed / (0.98 * 0.98 * 0.86);

% De las curvas de voltaje y corriente de mi pila
ipmax = 1.3; % A/cm2
index = find(round(i, 4) == ipmax);
vpmax = v_deg(index); % V
pmax = ipmax * vpmax; % W/cm2
id_recarga = 1.1; 
index = find(round(i, 4) == id_recarga);
vd_recarga = v_deg(index); % V
pd_recarga = id_recarga * vd_recarga;
id_ascenso = 1.2;
index = find(round(i, 4) == id_ascenso);
vd_ascenso = v_deg(index);
pd_ascenso = id_ascenso * vd_ascenso;
id_ascenso_final = 1.3;
index = find(round(i, 4) == id_ascenso_final);
vd_ascenso_final = v_deg(index);
pd_ascenso_final = id_ascenso_final * vd_ascenso_final;
id = 0.8; % A/cm2
index = find(round(i, 4) == id);
vd = v_deg(index);
pd = id * vd; % W/cm2
id_high_speed = 1; 
index = find(round(i, 4) == id_high_speed);
vd_high_speed = v_deg(index); % V
pd_high_speed = id_high_speed * vd_high_speed;
Aeff = 400; % cm2

% Necesidades de superficie para cada condicion
A_req_max = P_max_pila_real / pmax;
A_req_nominal = P_nominal_pila / pd;
A_req_ascenso = P_ascenso_pila / pd_ascenso;
A_req_ascenso_final = P_ascenso_final_pila / pd_ascenso_final;
A_req_nom_recarga = P_nom_recarga_pila / pd_recarga;
A_req_high_speed = P_high_speed_pila / pd_high_speed;

A_max = max([A_req_max, A_req_nominal, A_req_ascenso, A_req_ascenso_final, A_req_nom_recarga, A_req_high_speed]);
N_celdas_pila_serie = ceil(A_max / Aeff);

% En este caso, la condicion mas restrictiva es la de maxima velocidad.
% Ahora bien, el motor no me va a demandar toda la potencia que van a dar
% estas pilas, salvo en max potencia, entonces defino las intensidades y
% potencias por unidad de area para cada condicion que va a demandar el
% motor de la pila tanto para la condicion nominal como condicion de
% fin de vida 

% Maxima potencia
pmax_T = P_max_pila_real/ A_max;
[ipmax_T, vpmax_T] = interpolar(i, v, p, pmax_T);
pmax_Tmax = P_max_pila_real / A_max;
[ipmax_Tmax, vpmax_Tmax] = interpolar(i, v_deg, p_deg, pmax_Tmax);

% Nominal
pd_T = P_nominal_pila / A_max;
[ipd_T, vpd_T] = interpolar(i, v, p, pd_T);
pd_Tmax = P_nominal_pila / A_max;
[ipd_Tmax, vpd_Tmax] = interpolar(i, v_deg, p_deg, pd_Tmax);

% Ascenso
pd_ascenso_T = P_ascenso_pila / A_max;
[ipd_ascenso_T, vpd_ascenso_T] = interpolar(i, v, p, pd_ascenso_T);
pd_ascenso_Tmax = P_ascenso_pila / A_max;
[ipd_ascenso_Tmax, vpd_ascenso_Tmax] = interpolar(i, v_deg, p_deg, pd_ascenso_Tmax);

% Ascenso_final
pd_ascenso_final_T = P_ascenso_final_pila / A_max;
[ipd_ascenso_final_T, vpd_ascenso_final_T] = interpolar(i, v, p, pd_ascenso_final_T);
pd_ascenso_final_Tmax = P_ascenso_final_pila / A_max;
[ipd_ascenso_final_Tmax, vpd_ascenso_final_Tmax] = interpolar(i, v_deg, p_deg, pd_ascenso_final_Tmax);

% Nominal + recarga
pd_recarga_T = P_nom_recarga_pila / A_max;
[ipd_recarga_T, vpd_recarga_T] = interpolar(i, v, p, pd_recarga_T);
pd_recarga_Tmax = P_nom_recarga_pila / A_max;
[ipd_recarga_Tmax, vpd_recarga_Tmax] = interpolar(i, v_deg, p_deg, pd_recarga_Tmax);

% High speed
pd_high_speed_T = P_high_speed_pila / A_max;
[ipd_high_speed_T, vpd_high_speed_T] = interpolar(i, v, p, pd_high_speed_T);
pd_high_speed_Tmax = P_high_speed_pila / A_max;
[ipd_high_speed_Tmax, vpd_high_speed_Tmax] = interpolar(i, v_deg, p_deg, pd_high_speed_Tmax);

dens_pot_deg = [pmax_Tmax, pd_Tmax, pd_ascenso_Tmax, pd_ascenso_final_Tmax, pd_recarga_Tmax, pd_high_speed_Tmax];
dens_pot_nom = [pmax_T, pd_T, pd_ascenso_T, pd_ascenso_final_T, pd_recarga_T, pd_high_speed_T];
volt_deg = [vpmax_Tmax, vpd_Tmax, vpd_ascenso_Tmax, vpd_ascenso_final_Tmax, vpd_recarga_Tmax, vpd_high_speed_Tmax];
volt_nom = [vpmax_T, vpd_T, vpd_ascenso_T, vpd_ascenso_final_T, vpd_recarga_T, vpd_high_speed_T];

% Parametros del stack de pilas
Atransfer = Aeff * N_celdas_pila_serie;
rho_aluminio = 2.7 / 1000; % kg/cm3
Atotal = 1.125 * Aeff;
taluminio = 0.2 / 10; % cm
W_celda = rho_aluminio * Atotal * taluminio * N_celdas_pila_serie; % kg
W_stack_metalico = W_celda + (22.31 - W_celda) + 5.2485; % kg


% Valores de los voltajes y de las potencias en base a la pila dimensionada
% en el documento parametros_init_simulacion_v5_nuevo_modif
pmax_T = 0.693169133499209;
vpmax_T = 0.728974299993278;
pmax_Tmax = 0.693125719525816;
vpmax_Tmax = 0.639565729237859;

pd_T = 0.394110275838754;
vpd_T = 0.772212700242843;
pd_Tmax = 0.394142964620346;
vpd_Tmax = 0.690650892082218;

pd_ascenso_T = 0.649288764419074;
vpd_ascenso_T = 0.737720119420310;
pd_ascenso_Tmax = 0.649241260774608;
vpd_ascenso_Tmax = 0.650690728215062;

pd_ascenso_final_T = 0.693169133499209;
vpd_ascenso_final_T = 0.728974299993278;
pd_ascenso_final_Tmax = 0.672908065609965;
vpd_ascenso_final_Tmax = 0.639588641739428;

pd_recarga_T = 0.672899338947742;
vpd_recarga_T = 0.733137300387341;
pd_recarga_Tmax = 0.689484854629221;
vpd_recarga_Tmax = 0.644977199530995;

pd_high_speed_T = 0.650280576023800;
vpd_high_speed_T = 0.737273955389159;
pd_high_speed_Tmax = 0.650348630029175;
vpd_high_speed_Tmax = 0.650348630029175;


% Flujos de hidrogeno reaccionados para condicion de vuelo. (Un vuelo
% estandar comprende despegue-->ascenso-->Crucero + recarga bat-->crucero)
% El alcance se calcula para la condicion nominal y la peor
flujo_H2_despegue_T = 7.907386521168840e-04; % kg/s
flujo_H2_despegue_Tmax = 9.012241067678889e-04; % kg/s
flujo_H2_crucero_T = 4.244111535460681e-04;
flujo_H2_crucero_Tmax = 4.745709737127809e-04;
flujo_H2_ascenso_T = 7.319008135286362e-04;
flujo_H2_ascenso_Tmax = 8.297312823014652e-04;
flujo_H2_ascenso_final_T = 7.907386521168840e-04;
flujo_H2_ascenso_final_Tmax = 9.012241067678889e-04;
flujo_H2_recarga_T = 7.632569292003615e-04;
flujo_H2_recarga_Tmax = 8.675956017249659e-04;
flujo_H2_high_speed_T = 7.334624069861214e-04;
flujo_H2_high_speed_Tmax = 8.315837038135969e-04;

% Antes de hallar los consumos, determino la potencia real que entrega la
% bateria conocida la potencia que entrega la pila y compruebo los margenes
% establecidos
Energia_bat_recalc = 13177.6; 
% Sacado de la simulacion Wh y considerando que el ventilador esta al 
% maximo desde el segundo 100 hasta el segundo 340; y considerando que el 
% ventilador esta consumiendo la corriente máxima
% Si considero una tasa de descarga del 20%, que empieza en SOC del 95 % y 
% el rendimiento del buck-boost del 98% y el rendimiento de un dc-dc del 98%
Energia_bat_recalc = Energia_bat_recalc / (0.8 * 0.98 * 0.98);
Cesperado = 2.248;
I_caida = Cesperado * Qcelda;
V_caida = I_caida * Rcelda;
Vnomcelda_trascaida = Vnomcelda - V_caida;
N_celdas_serie = ceil(Vnom_serie / Vnomcelda_trascaida);

Q_bateria = (Energia_bat_recalc / (N_celdas_serie * Vnomcelda_trascaida)) * 1.25;
N_celdas_paralelo = ceil(Q_bateria / Qcelda);
I_maxima_bateria = (P_max_bat / (0.98 * 0.98)) / (Vcortecelda * N_celdas_serie);
I_nominal_bateria = (P_ascenso_bat / (0.98 * 0.98)) / (N_celdas_serie * Vnomcelda_trascaida);
Cpeorcaso = I_maxima_bateria / (N_celdas_paralelo * Qcelda);
Cnominal = I_nominal_bateria / (N_celdas_paralelo * Qcelda);
Cmedio = (Cpeorcaso * 57.7 + Cnominal * 1142.3) / (57.7 + 1142.3) * 1.2;
Peso_bateria = N_celdas_paralelo * N_celdas_serie * masa_celda; % kg
% Se cumplen los margenes establecidos anteriormente

% Calculo del alcance estimado y pesos de los tanques
Peso_fuel_cell_y_sistemas_aux = 135.185; % kg del informe tecnico
Peso_pasajero = 86.3; % kg en invierno y masculino
Peso_equipaje_facturado = 18; % kg
Peso_equipaje_mano = 7; % kg
EW = 630; % kg de empty weight
Peso_total_disp = W/g - (Peso_pasajero + Peso_equipaje_facturado + Peso_equipaje_mano) * 4 - EW; % kg
Peso_disponible_tanque = Peso_total_disp - Peso_fuel_cell_y_sistemas_aux - Peso_bateria; % kg
relacion_H2_liq_tanque = 12.5; % 11.5 kg de tanque por 1 kg de H2
relacion_H2_gas_tanque = (12.5 + 25) / 2; % 17.75 kg de tanque por 1 kg de H2
Peso_H2_liquido = Peso_disponible_tanque / relacion_H2_liq_tanque;
Peso_H2_tanque_liquido = Peso_disponible_tanque - Peso_H2_liquido;
Peso_H2_comprimido = Peso_disponible_tanque / relacion_H2_gas_tanque;
Peso_H2_tanque_comprimido = Peso_disponible_tanque - Peso_H2_comprimido;

% Distancia del despegue y ascenso
Distancia_despegue_ascenso_recarga = 455 + 26.905e3 * cos(atan(8.35/100));
% El siguiente consumo seria considerando el arranque, el despegue y el
% ascenso
Consumo_H2_inicio_T = 0.88385; %2.8969 este es con la recarga

% Hay una serie de restricciones segun Reglamento UE nº965/2012 de EASA
% Anexo VII, (Part-NCO), seccion NCO.OP.125, Suministro de Combustible y
% Aceite (pag 2050), con vuelo VFR
% Volar 30 mins a v_crucero
% Volar 10 mins a v_max_crucero
% taxi fuel = 99%, descenso = 99%, aprox y aterrizaje = 99.7%
% 5% extra para contingencias

% Primera restriccion de max continuous cruise power a 450 m (max
% continuous cruise power es aquella a la velocidad maxima)
P_max_cruise_pila = P_max_cruise / (0.98 * 0.98 * 0.86);
flujo_H2_max_cruise = interp1([P_nominal_pila, P_ascenso_pila], [flujo_H2_crucero_T, flujo_H2_ascenso_T], P_max_cruise_pila);

% Segunda restriccion de holding speed a 450 m (esta velocidad es 1.4 la
% velocidad de perdida)
P_espera_pila = P_espera / (0.98 * 0.98 * 0.86);
flujo_H2_espera = interp1([P_nominal_pila, P_ascenso_pila, P_high_speed_pila, P_nom_recarga_pila, P_max_pila_real], [flujo_H2_crucero_T, flujo_H2_ascenso_T, flujo_H2_high_speed_T, flujo_H2_recarga_T, flujo_H2_despegue_T], P_espera_pila, "linear", "extrap");

Consumo_H2_reglamento = 1800 * flujo_H2_espera + 600 * flujo_H2_max_cruise;
Distancia_reglamento = (Consumo_H2_reglamento / flujo_H2_crucero_T) * v_crucero;

Peso_H2_liquido_disponible = Peso_H2_liquido * (0.95) - Consumo_H2_reglamento - Consumo_H2_inicio_T;
Peso_H2_comprimido_disponible = Peso_H2_comprimido * (0.95) - Consumo_H2_reglamento - Consumo_H2_inicio_T;

% Perdidas por instalacion del 98%
eficiencia_propulsiva = max([eficiencia_BET_ascenso; eficiencia_BET_ascenso_final; eficiencia_BET_crucero; eficiencia_BET_high_speed]) * 0.98;
% Eficiencia electrica (convertidores DC-DC, motor)
eficiencia_electrica = 0.98^2 * 0.88;
LHV_H2 = 33322 * 3600; % Wh/kg 
energia_especifica_pila_liq = eficiencia_real(3) * LHV_H2;
energia_especifica_pila_comp = eficiencia_real(3) * LHV_H2;
L_D_max = 1 / (2 * sqrt(cd0_crucero * K_crucero));
Energia_inicio_fase_liq = (Peso_H2_liquido - Consumo_H2_inicio_T) * energia_especifica_pila_liq;
Energia_inicio_fase_comp = (Peso_H2_comprimido - Consumo_H2_inicio_T) * energia_especifica_pila_comp;
alcance_liq_motor = eficiencia_propulsiva * eficiencia_electrica * 0.86 * (energia_especifica_pila_liq / g) * L_D_max * log((1500 - Consumo_H2_inicio_T) / ((1500 - Peso_H2_liquido))) + Distancia_despegue_ascenso_recarga;
alcance_comp_motor = eficiencia_propulsiva * eficiencia_electrica * 0.86 * (energia_especifica_pila_comp / g) * L_D_max * log((1500 - Consumo_H2_inicio_T) / ((1500 - Peso_H2_comprimido))) + Distancia_despegue_ascenso_recarga;

alcance_liq_motor_reserva = eficiencia_propulsiva * eficiencia_electrica * 0.86 * (energia_especifica_pila_liq / g) * L_D_max * log((1500 - Consumo_H2_inicio_T) / ((1500 - Peso_H2_liquido_disponible))) + Distancia_despegue_ascenso_recarga;
alcance_comp_motor_reserva = eficiencia_propulsiva * eficiencia_electrica * 0.86 * (energia_especifica_pila_liq / g) * L_D_max * log((1500 - Consumo_H2_inicio_T) / ((1500 - Peso_H2_comprimido_disponible))) + Distancia_despegue_ascenso_recarga;

% Sumando el planeo que podría realizar el motoplaneador con helice en 
% bandera
% Coef sustentacion helice
v_L_D_max = sqrt(2 * W / (rho_despegue * S * sqrt(cd0_crucero / K_crucero))); % m/s
cd0_planeo = cd0_crucero + var_cd_bandera;
e_planeo = (1/(1.02 + 0.2 * cd0_planeo * pi * AR)) * (1 - (df/b)^2);
K_planeo = (1 / (e_planeo * pi * AR));
L_D_planeo = (1/2) / sqrt(cd0_planeo * K_planeo);
R_planeo = h * L_D_planeo;

% Sumando remanente de la bateria en caso de estar en condiciones nominales
% por estar sobredimensionada
alcance_bat = eficiencia_propulsiva * eficiencia_electrica * L_D_max * ((Q_bateria * (N_celdas_serie * Vnomcelda_trascaida) - Energia_bat_recalc) * 3600 / (W));

alcance_total_liq = (alcance_liq_motor + R_planeo + alcance_bat) / 1000; % km
alcance_total_comp = (alcance_comp_motor + R_planeo + alcance_bat) / 1000; % km
alcance_total_liq_reserva = (alcance_liq_motor_reserva + R_planeo + alcance_bat) / 1000; % km
alcance_total_comp_reserva = (alcance_comp_motor_reserva + R_planeo + alcance_bat) / 1000; % km