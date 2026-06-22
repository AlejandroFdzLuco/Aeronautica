run("parametros_init_simulacion_v5_nuevo_modif.m")
F = 96485; % A*s/mol
R = 8.3145; % J/(mol K)
e = 1.602e-19; % C/electron

Req = 0.048603; % ohmios * cm^2
z0 = 2;
Ve = R * 298.15 / (z0 * F);
% Mi condicion nominal, para la que he diseñado la pila es el script de
% curvas_fuel_cell, donde he establecido la temperatura y presiones
% nominales

% Valores de curvas_fuel_cell
Tnom = 75 + 273.15;
RH2_nom = 0.88;
RO2_nom = 0.98;
P_stack_nom = 1.8; 
PH2_nom = 1.8; 
PO2_nom = 0.3060; 
Psat_nom = 0.01 * 10.^(-1.69e-10 * Tnom^4 + 3.85e-7 * Tnom^3 - 3.39e-4 * Tnom^2 + 0.143 * Tnom - 20.92);
Pv_nom_an = RH2_nom * Psat_nom;
Pv_nom_cat = RO2_nom * Psat_nom;
xO2 = 0.2095;
xN2 = 1 - xO2;
PN2_nom_cat = xN2 * (P_stack_nom - RO2 * Psat_nom);
xH2 = PH2_nom / (PH2_nom + Pv_nom_an);
xH2_in = 88.6527 / 100;
xH2O = Pv_nom_cat / (Pv_nom_cat + PN2_nom_cat + PO2_nom);
xH2O_in = 11.8833 / 100;
Enom = 1.1867 * N_celdas_pila_serie; 
inom = 1.06; 
vnom = 0.7141; 

% Son 199 celdas por modulo para poder escribir todas las ecuaciones

% Calculos para la condicion nominal establecida
Eoc_adm = Enom;
E0 = (Eoc_adm / N_celdas_pila_serie) - ((R * Tnom) / (2 * F)) * log((PH2_nom * xH2) * (PO2_nom * xO2)^(1/2));
i_lim = 2.2;
Econc_nom = N_celdas_pila_serie * (R * Tnom / (2 * F)) * log(i_lim / (i_lim - inom));
Etafel_nom = N_celdas_pila_serie * (E0 + (R * Tnom / (2 * F)) * log(PH2_nom * PO2_nom^(1/2))) - vnom * N_celdas_pila_serie - Econc_nom - N_celdas_pila_serie * Req * inom;
i_0 = 1e-4;
At = Etafel_nom / (N_celdas_pila_serie * log(inom / i_0));
A = At * Tnom / Tnom;
alpha = R * Tnom / (z0 * F * A);

% Ahora tengo que analizar cada condicion
% High speed
ihigh_speed = ipd_high_speed_T; % A
vhigh_speed = vpd_high_speed_T; % V
Thigh_speed = T_pila(11); % K
xO2 = 0.2095;
xH2 = 1;

P_fuel_high_speed = Pan_in(11) - Pv_an_in(11); % bar
P_aire_high_speed = P_cat_in(11) - Pv_cat_in(11); % bar
Q_fuel_high_speed = flux_in_an_lmin(11) - flux_H2O_in_lmin(11); % lpm
Q_aire_high_speed = flux_in_cat_lmin(11) - flux_v_ca_in_lmin(11); % lpm
UH2_high_speed = 60000 * ihigh_speed * Aeff * R * Thigh_speed * N_celdas_pila_serie / (z0 * F * P_fuel_high_speed * 100000 * Q_fuel_high_speed * xH2);
UO2_high_speed = 60000 * ihigh_speed * Aeff * R * Thigh_speed * N_celdas_pila_serie/ (2 * z0 * F * P_aire_high_speed * 100000 * Q_aire_high_speed * xO2);
PH2_high_speed = P_fuel_high_speed * xH2 * (1 - UH2_high_speed / 2);
PO2_high_speed = P_aire_high_speed * xO2 * (1 - UO2_high_speed / 2);

z_high_speed = 2;
Etafel_high_speed = N_celdas_pila_serie * (A * Thigh_speed / Tnom) * log(ihigh_speed / i_0);
Econc_high_speed = N_celdas_pila_serie * (R * Thigh_speed / (2 * F)) * log(i_lim / (i_lim - ihigh_speed));
Erhigh_speed = N_celdas_pila_serie * (E0 + (R * Thigh_speed / (2 * F)) * log(PH2_high_speed * PO2_high_speed^(1/2))) - Etafel_high_speed - Econc_high_speed;
vhigh_speed_calc = Erhigh_speed - Req * ihigh_speed * N_celdas_pila_serie;

calor_generado_high_speed = (1.472 - vhigh_speed) * ihigh_speed * Aeff * N_celdas_pila_serie; % Watt
coef_convec_esperado_high_speed = calor_generado_high_speed / (Atransferencia * (Thigh_speed - (288.15 - 0.0065 * h)));

% Maxima potencia (despegue)
imax = ipmax_T;
vmax = vpmax_T;
Tmax = T_pila(1);
P_fuelmax = Pan_in(1) - Pv_an_in(1); % bar
P_airemax = P_cat_in(1) - Pv_cat_in(1); % bar
Q_fuelmax = flux_in_an_lmin(1) - flux_H2O_in_lmin(1); % lpm
Q_airemax = flux_in_cat_lmin(1) - flux_v_ca_in_lmin(1); % lpm
UH2max = 60000 * imax * Aeff * R * Tmax * N_celdas_pila_serie / (z0 * F * P_fuelmax * 100000 * Q_fuelmax * xH2);
UO2max = 60000 * imax * Aeff * R * Tmax * N_celdas_pila_serie/ (2 * z0 * F * P_airemax * 100000 * Q_airemax * xO2);
PH2_max = P_fuelmax * xH2 * (1 - UH2max / 2);
PO2_max = P_airemax * xO2 * (1 - UO2max / 2);

z_max = 2;
Etafel_max = N_celdas_pila_serie * (A * Tmax / Tnom) * log(imax / i_0);
Econc_max = N_celdas_pila_serie * (R * Tmax / (2 * F)) * log(i_lim / (i_lim - imax));
Ermax = N_celdas_pila_serie * (E0 + (R * Tmax / (2 * F)) * log(PH2_max * PO2_max^(1/2))) - Etafel_max - Econc_max;
vmax_calc = Ermax - Req * imax * N_celdas_pila_serie;

% Recarga
irecarga = ipd_recarga_T;
vrecarga = vpd_recarga_T;
Trecarga = T_pila(9);
P_fuelrecarga = Pan_in(9) - Pv_an_in(9);
P_airerecarga = P_cat_in(9) - Pv_cat_in(9);
Q_fuelrecarga = flux_in_an_lmin(9) - flux_H2O_in_lmin(9); % lpm
Q_airerecarga = flux_in_cat_lmin(9) - flux_v_ca_in_lmin(9); % lpm
UH2recarga = 60000 * irecarga * Aeff * R * Trecarga * N_celdas_pila_serie / (z0 * F * P_fuelrecarga * 100000 * Q_fuelrecarga * xH2);
UO2recarga = 60000 * irecarga * Aeff * R * Trecarga * N_celdas_pila_serie/ (2 * z0 * F * P_airerecarga * 100000 * Q_airerecarga * xO2);
PH2_recarga = P_fuelrecarga * xH2 * (1 - UH2recarga / 2);
PO2_recarga = P_airerecarga * xO2 * (1 - UO2recarga / 2);

z_recarga = 2;
Etafel_recarga = N_celdas_pila_serie * (A * Trecarga / Tnom) * log(irecarga / i_0);
Econc_recarga = N_celdas_pila_serie * (R * Trecarga / (2 * F)) * log(i_lim / (i_lim - irecarga));
Errecarga = N_celdas_pila_serie * (E0 + (R * Trecarga / (2 * F)) * log(PH2_recarga * PO2_recarga^(1/2))) - Etafel_recarga - Econc_recarga;
vrecarga_calc = Errecarga - Req * irecarga * N_celdas_pila_serie;

% Ascenso
iascenso = ipd_ascenso_T;
vascenso = vpd_ascenso_T;
Tascenso = T_pila(5);
P_fuelascenso = Pan_in(5) - Pv_an_in(5); % bar
P_aireascenso = P_cat_in(5) - Pv_cat_in(5); % bar
Q_fuelascenso = flux_in_an_lmin(5) - flux_H2O_in_lmin(5); % lpm
Q_aireascenso = flux_in_cat_lmin(5) - flux_v_ca_in_lmin(5); % lpm
UH2ascenso = 60000 * iascenso * Aeff * R * Tascenso * N_celdas_pila_serie / (z0 * F * P_fuelascenso * 100000 * Q_fuelascenso * xH2);
UO2ascenso = 60000 * iascenso * Aeff * R * Tascenso * N_celdas_pila_serie/ (2 * z0 * F * P_aireascenso * 100000 * Q_aireascenso * xO2);
PH2_ascenso = P_fuelascenso * xH2 * (1 - UH2ascenso / 2);
PO2_ascenso = P_aireascenso * xO2 * (1 - UO2ascenso / 2);

z_ascenso = 2;
Etafel_ascenso = N_celdas_pila_serie * (A * Tascenso / Tnom) * log(iascenso / i_0);
Econc_ascenso = N_celdas_pila_serie * (R * Tascenso / (2 * F)) * log(i_lim / (i_lim - iascenso));
Erascenso = N_celdas_pila_serie * (E0 + (R * Tascenso / (2 * F)) * log(PH2_ascenso * PO2_ascenso^(1/2))) - Etafel_ascenso - Econc_ascenso;
vascenso_calc = Erascenso - Req * iascenso * N_celdas_pila_serie;

% Ascenso_final
iascenso_final = ipd_ascenso_final_T;
vascenso_final = vpd_ascenso_final_T;
Tascenso_final = T_pila(7);
P_fuelascenso_final = Pan_in(7) - Pv_an_in(7); % bar
P_aireascenso_final = P_cat_in(7) - Pv_cat_in(7); % bar
Q_fuelascenso_final = flux_in_an_lmin(7) - flux_H2O_in_lmin(7); % lpm
Q_aireascenso_final = flux_in_cat_lmin(7) - flux_v_ca_in_lmin(7); % lpm
UH2ascenso_final = 60000 * iascenso_final * Aeff * R * Tascenso_final * N_celdas_pila_serie / (z0 * F * P_fuelascenso_final * 100000 * Q_fuelascenso_final * xH2);
UO2ascenso_final = 60000 * iascenso_final * Aeff * R * Tascenso_final * N_celdas_pila_serie/ (2 * z0 * F * P_aireascenso_final * 100000 * Q_aireascenso_final * xO2);
PH2_ascenso_final = P_fuelascenso_final * xH2 * (1 - UH2ascenso_final / 2);
PO2_ascenso_final = P_aireascenso_final * xO2 * (1 - UO2ascenso_final / 2);

z_ascenso = 2;
Etafel_ascenso_final = N_celdas_pila_serie * (A * Tascenso_final / Tnom) * log(iascenso_final / i_0);
Econc_ascenso_final = N_celdas_pila_serie * (R * Tascenso_final / (2 * F)) * log(i_lim / (i_lim - iascenso_final));
Erascenso_final = N_celdas_pila_serie * (E0 + (R * Tascenso_final / (2 * F)) * log(PH2_ascenso_final * PO2_ascenso_final^(1/2))) - Etafel_ascenso_final - Econc_ascenso_final;
vascenso_final_calc = Erascenso_final - Req * iascenso_final * N_celdas_pila_serie;

% Crucero
icrucero = ipd_T;
vcrucero = vpd_T;
Tcrucero = T_pila(3);
P_fuel_crucero = Pan_in(3) - Pv_an_in(3);
P_aire_crucero = P_cat_in(3) - Pv_cat_in(3);
Q_fuel_crucero = flux_in_an_lmin(3) - flux_H2O_in_lmin(3); % lpm
Q_aire_crucero = flux_in_cat_lmin(3) - flux_v_ca_in_lmin(3); % lpm
UH2_crucero = 60000 * icrucero * Aeff * R * Tcrucero * N_celdas_pila_serie / (z0 * F * P_fuel_crucero * 100000 * Q_fuel_crucero * xH2);
UO2_crucero = 60000 * icrucero * Aeff * R * Tcrucero * N_celdas_pila_serie/ (2 * z0 * F * P_aire_crucero * 100000 * Q_aire_crucero * xO2);
PH2_crucero = P_fuel_crucero * xH2 * (1 - UH2_crucero / 2);
PO2_crucero = P_aire_crucero * xO2 * (1 - UO2_crucero / 2);

z_crucero = 2;
Etafel_crucero = N_celdas_pila_serie * (A * Tcrucero / Tnom) * log(icrucero / i_0);
Econc_crucero = N_celdas_pila_serie * (R * Tcrucero / (2 * F)) * log(i_lim / (i_lim - icrucero));
Ercrucero = N_celdas_pila_serie * (E0 + (R * Tcrucero / (2 * F)) * log(PH2_crucero * PO2_crucero^(1/2))) - Etafel_crucero - Econc_crucero;
vcrucero_calc = Ercrucero - Req * icrucero * N_celdas_pila_serie;

% Presion atmosferica en el crucero
P_crucero_ambiente = (101325 * (1 - 0.0065 * h / 288.15)^(9.81 / (0.0065 * 287))) / 100000; % bares
% Temperaturas en cada fase deseadas
T_deseadas = [Tmax, Tcrucero, Tascenso, Tascenso_final, Trecarga, Thigh_speed];

% Coeficientes de conveccion
coef_conv_pilas = [25.72, 13.26, 24.87, 20.56, 19.68, 19.4]; % El 1 es despegue, 2 crucero, 3 y el 4 son para ascenso, el 5 para recarga y el 6 para high_speed

% Constantes PID termico funcionamiento normal
% Despegue 
tau1 = Masa_pila * cp_pila  / (coef_conv_pilas(1) * Atransferencia);
kplanta1 = - (Tmax - 288.15) / coef_conv_pilas(1);
kp1 = tau1 / (kplanta1 * tau1 / 20); % El valor del tc se ha ajustado para evitar overshoots muy grandes de temperatura iniciales
ki1 = 1 / (kplanta1 * tau1 / 20);

% Crucero
tau2 = Masa_pila * cp_pila  / (coef_conv_pilas(2) * Atransferencia);
kplanta2 = - (Tcrucero - 273.826) / coef_conv_pilas(2);
kp2 = tau2 / (kplanta2 * tau2 / 20);
ki2 = 1 / (kplanta2 * tau2 / 20);

% Inicio del ascenso
tau3 = Masa_pila * cp_pila  / (coef_conv_pilas(3) * Atransferencia);
kplanta3 = - (Tascenso - 288.15) / coef_conv_pilas(3);
kp3 = tau3 / (kplanta3 * tau3 / 10);
ki3 = 1 / (kplanta3 * tau3 / 10);

% Final del ascenso
tau4 = Masa_pila * cp_pila  / (coef_conv_pilas(4) * Atransferencia);
kplanta4 = - (Tascenso_final - 273.826) / coef_conv_pilas(4);
kp4 = tau4 / (kplanta4 * tau4 / 15);
ki4 = 1 / (kplanta4 * tau4 / 15);

% Recarga
tau5 = Masa_pila * cp_pila  / (coef_conv_pilas(5) * Atransferencia);
kplanta5 = - (Trecarga - 273.826) / coef_conv_pilas(5);
kp5 = tau5 / (kplanta5 * tau5 / 10);
ki5 = 1 / (kplanta5 * tau5 / 10);


% Velocidad máxima
tau6 = Masa_pila * cp_pila  / (coef_conv_pilas(6) * Atransferencia);
kplanta6 = - (Thigh_speed - 273.826) / coef_conv_pilas(6);
kp6 = tau6 / (kplanta6 * tau6 / 10);
ki6 = 1 / (kplanta6 * tau6 / 10);

% Constantes PID termico funcionamiento maximo
% Degradada las perdidas por concentracion aumentan un 25%, las de ohm un 
% 38% y las de activacion un 50%
Eoc_adm = Enom;
E0 = (Eoc_adm / N_celdas_pila_serie) - ((R * Tnom) / (2 * F)) * log((PH2_nom) * (PO2_nom)^(1/2));
i_lim_deg = 2.2 - 2.2 * 0.25;
Econc_deg = N_celdas_pila_serie * (R * Tnom / (2 * F)) * log(i_lim_deg / (i_lim_deg - inom));
Eohm_deg = (Req * 1.38) * inom * N_celdas_pila_serie;
i_0_deg = 1e-4 - 1e-4 * 0.5;
Etafel_deg = N_celdas_pila_serie * At * log(inom / i_0_deg);
vnom_calc_deg = N_celdas_pila_serie * (E0 + (R * Tnom / (2 * F)) * log(PH2_nom * PO2_nom^(1/2))) - Econc_deg - Eohm_deg - Etafel_deg;

% Despegue 
coef_conv_pilas_max = [31.70, 16.06, 30.15, 26.03, 24.77, 24.25]; % El 1 es despegue, 2 crucero, 3 y el 4 son para ascenso, el 5 para recarga y el 6 para high_speed

idespegue_max = ipmax_Tmax;
P_fueldespegue_max = Pan_in(2) - Pv_an_in(2);
P_airedespegue_max = P_cat_in(2) - Pv_cat_in(2);
Q_fueldespegue_max = flux_in_an_lmin(2) - flux_H2O_in_lmin(2);
Q_airedespegue_max = flux_in_cat_lmin(2) - flux_v_ca_in_lmin(2);
Tdespegue_max = T_pila(2);

UH2despegue_max = 60000 * idespegue_max * Aeff * R * Tdespegue_max * N_celdas_pila_serie / (z0 * F * P_fueldespegue_max * 100000 * Q_fueldespegue_max * xH2);
UO2despegue_max = 60000 * idespegue_max * Aeff * R * Tdespegue_max * N_celdas_pila_serie/ (2 * z0 * F * P_airedespegue_max * 100000 * Q_airedespegue_max * xO2);
PH2despegue_max = P_fueldespegue_max * xH2 * (1 - UH2despegue_max / 2);
PO2despegue_max = P_airedespegue_max * xO2 * (1 - UO2despegue_max / 2);

z_max = 2;
Etafeldespegue_max = N_celdas_pila_serie * (A * Tdespegue_max / Tnom) * log(idespegue_max / i_0_deg);
Econcdespegue_max = N_celdas_pila_serie * (R * Tdespegue_max / (2 * F)) * log(i_lim_deg / (i_lim_deg - idespegue_max));
Erdespegue_max = N_celdas_pila_serie * (E0 + (R * Tdespegue_max / (2 * F)) * log(PH2despegue_max * PO2despegue_max^(1/2))) - Etafeldespegue_max - Econcdespegue_max;
vdespegue_max_calc = Erdespegue_max - (Req * 1.4) * idespegue_max * N_celdas_pila_serie;


tau7 = Masa_pila * cp_pila  / (coef_conv_pilas_max(1) * Atransferencia);
kplanta7 = - (Tdespegue_max - 288.15) / coef_conv_pilas_max(1);
kp7 = tau7 / (kplanta7 * tau7 / 10);
ki7 = 1 / (kplanta7 * tau7 / 10);

% Crucero
icrucero_max = ipd_Tmax;
P_fuelcrucero_max = Pan_in(4) - Pv_an_in(4);
P_airecrucero_max = P_cat_in(4) - Pv_cat_in(4);
Q_fuelcrucero_max = flux_in_an_lmin(4) - flux_H2O_in_lmin(4);
Q_airecrucero_max = flux_in_cat_lmin(4) - flux_v_ca_in_lmin(4);
Tcrucero_max = T_pila(4);
tau8 = Masa_pila * cp_pila  / (coef_conv_pilas_max(2) * Atransferencia);
kplanta8 = - (Tcrucero_max - 273.826) / coef_conv_pilas_max(2);
kp8 = tau8 / (kplanta8 * tau8 / 20);
ki8 = 1 / (kplanta8 * tau8 / 20);
UH2_crucero_max = 60000 * icrucero_max * Aeff * R * Tcrucero_max * N_celdas_pila_serie / (z0 * F * P_fuelcrucero_max * 100000 * Q_fuelcrucero_max * xH2);
UO2_crucero_max = 60000 * icrucero_max * Aeff * R * Tcrucero_max * N_celdas_pila_serie/ (2 * z0 * F * P_airecrucero_max * 100000 * Q_airecrucero_max * xO2);
PH2crucero_max = P_fuelcrucero_max * xH2 * (1 - UH2_crucero_max / 2);
PO2crucero_max = P_airecrucero_max * xO2 * (1 - UO2_crucero_max / 2);

z_max = 2;
Etafelcrucero_max = N_celdas_pila_serie * (A * Tcrucero_max / Tnom) * log(icrucero_max / i_0_deg);
Econccrucero_max = N_celdas_pila_serie * (R * Tcrucero_max / (2 * F)) * log(i_lim_deg / (i_lim_deg - icrucero_max));
Ercrucero_max = N_celdas_pila_serie * (E0 + (R * Tcrucero_max / (2 * F)) * log(PH2crucero_max * PO2crucero_max^(1/2))) - Etafelcrucero_max - Econccrucero_max;
vcrucero_max_calc = Ercrucero_max - (Req * 1.4) * icrucero_max * N_celdas_pila_serie;

% Inicio del ascenso
iascenso_max = ipd_ascenso_Tmax;
P_fuelascenso_max = Pan_in(6) - Pv_an_in(6);
P_aireascenso_max = P_cat_in(6) - Pv_cat_in(6);
Q_fuelascenso_max = flux_in_an_lmin(6) - flux_H2O_in_lmin(6);
Q_aireascenso_max = flux_in_cat_lmin(6) - flux_v_ca_in_lmin(6);
Tascenso_max = T_pila(6);
tau9 = Masa_pila * cp_pila  / (coef_conv_pilas_max(3) * Atransferencia);
kplanta9 = - (Tascenso_max - 288.15) / coef_conv_pilas_max(3);
kp9 = tau9 / (kplanta9 * tau9 / 10);
ki9 = 1 / (kplanta9 * tau9 / 10);

UH2_ascenso_max = 60000 * iascenso_max * Aeff * R * Tascenso_max * N_celdas_pila_serie / (z0 * F * P_fuelascenso_max * 100000 * Q_fuelascenso_max * xH2);
UO2_ascenso_max = 60000 * iascenso_max * Aeff * R * Tascenso_max * N_celdas_pila_serie/ (2 * z0 * F * P_aireascenso_max * 100000 * Q_aireascenso_max * xO2);
PH2ascenso_max = P_fuelascenso_max * xH2 * (1 - UH2_ascenso_max / 2);
PO2ascenso_max = P_aireascenso_max * xO2 * (1 - UO2_ascenso_max / 2);

z_max = 2;
Etafelascenso_max = N_celdas_pila_serie * (A * Tascenso_max / Tnom) * log(iascenso_max / i_0_deg);
Econcascenso_max = N_celdas_pila_serie * (R * Tascenso_max / (2 * F)) * log(i_lim_deg / (i_lim_deg - iascenso_max));
Erascenso_max = N_celdas_pila_serie * (E0 + (R * Tascenso_max / (2 * F)) * log(PH2ascenso_max * PO2ascenso_max^(1/2))) - Etafelascenso_max - Econcascenso_max;
vascenso_max_calc = Erascenso_max - (Req * 1.4) * iascenso_max * N_celdas_pila_serie;

% Final del ascenso
iascenso_final_max = ipd_ascenso_final_Tmax;
P_fuelascenso_final_max = Pan_in(8) - Pv_an_in(8);
P_aireascenso_final_max = P_cat_in(8) - Pv_cat_in(8);
Q_fuelascenso_final_max = flux_in_an_lmin(8) - flux_H2O_in_lmin(8);
Q_aireascenso_final_max = flux_in_cat_lmin(8) - flux_v_ca_in_lmin(8);
Tascenso_final_max = T_pila(8);
tau10 = Masa_pila * cp_pila  / (coef_conv_pilas_max(4) * Atransferencia);
kplanta10 = - (Tascenso_final_max - 273.826) / coef_conv_pilas_max(4);
kp10 = tau10 / (kplanta10 * tau10 / 10);
ki10 = 1 / (kplanta10 * tau10 / 10);

UH2_ascenso_final_max = 60000 * iascenso_final_max * Aeff * R * Tascenso_final_max * N_celdas_pila_serie / (z0 * F * P_fuelascenso_final_max * 100000 * Q_fuelascenso_final_max * xH2);
UO2_ascenso_final_max = 60000 * iascenso_final_max * Aeff * R * Tascenso_final_max * N_celdas_pila_serie/ (2 * z0 * F * P_aireascenso_final_max * 100000 * Q_aireascenso_final_max * xO2);
PH2ascenso_final_max = P_fuelascenso_final_max * xH2 * (1 - UH2_ascenso_final_max / 2);
PO2ascenso_final_max = P_aireascenso_final_max * xO2 * (1 - UO2_ascenso_final_max / 2);

z_max = 2;
Etafelascenso_final_max = N_celdas_pila_serie * (A * Tascenso_final_max / Tnom) * log(iascenso_final_max / i_0_deg);
Econcascenso_final_max = N_celdas_pila_serie * (R * Tascenso_final_max / (2 * F)) * log(i_lim_deg / (i_lim_deg - iascenso_final_max));
Erascenso_final_max = N_celdas_pila_serie * (E0 + (R * Tascenso_final_max / (2 * F)) * log(PH2ascenso_final_max * PO2ascenso_final_max^(1/2))) - Etafelascenso_final_max - Econcascenso_final_max;
vascenso_final_max_calc = Erascenso_final_max - (Req * 1.4) * iascenso_final_max * N_celdas_pila_serie;

% Recarga
irecarga_max = ipd_recarga_Tmax;
P_fuelrecarga_max = Pan_in(10) - Pv_an_in(10);
P_airerecarga_max = P_cat_in(10) - Pv_cat_in(10);
Q_fuelrecarga_max = flux_in_an_lmin(10) - flux_H2O_in_lmin(10);
Q_airerecarga_max = flux_in_cat_lmin(10) - flux_v_ca_in_lmin(10);
Trecarga_max = T_pila(10);
tau11 = Masa_pila * cp_pila  / (coef_conv_pilas_max(5) * Atransferencia);
kplanta11 = - (Trecarga_max - 273.826) / coef_conv_pilas_max(5);
kp11 = tau11 / (kplanta11 * tau11 / 10);
ki11 = 1 / (kplanta11 * tau11 / 10);


% Velocidad máxima
ihigh_speed_max = ipd_high_speed_Tmax;
P_fuelhigh_speed_max = Pan_in(12) - Pv_an_in(12);
P_airehigh_speed_max = P_cat_in(12) - Pv_cat_in(12);
Q_fuelhigh_speed_max = flux_in_an_lmin(12) - flux_H2O_in_lmin(12);
Q_airehigh_speed_max = flux_in_cat_lmin(12) - flux_v_ca_in_lmin(12);
Thigh_speed_max = T_pila(12);
tau12 = Masa_pila * cp_pila  / (coef_conv_pilas_max(6) * Atransferencia);
kplanta12 = - (Thigh_speed_max - 273.826) / coef_conv_pilas_max(6);
kp12 = tau12 / (kplanta12 * tau12 / 10);
ki12 = 1 / (kplanta12 * tau12 / 10);


corriente_demandada = [0, icrucero, iascenso, ihigh_speed, irecarga, iascenso_final, imax + 0.001] * Aeff;
Kp_vector = [0, kp2, kp3, kp6, kp5, kp4, kp1];
Ki_vector = [0, ki2, ki3, ki6, ki5, ki4, ki1];
Q_fuel_demandado = [10, Q_fuel_crucero, Q_fuelascenso, Q_fuel_high_speed, Q_fuelrecarga, Q_fuelascenso_final, Q_fuelmax];
Q_aire_demandado = [80, Q_aire_crucero, Q_aireascenso, Q_aire_high_speed, Q_airerecarga, Q_aireascenso_final, Q_airemax];
P_fuel_demandado = [0.1, P_fuel_crucero, P_fuelascenso, P_fuel_high_speed, P_fuelrecarga, P_fuelascenso_final, P_fuelmax];
P_aire_demandado = [1.11235, P_aire_crucero, P_aireascenso, P_aire_high_speed, P_airerecarga, P_aireascenso_final, P_airemax];
T_deseada_pila = [298.15, Tcrucero, Tascenso, Thigh_speed, Trecarga, Tascenso_final, Tmax];
h_deseada_pila = [4.99, coef_conv_pilas(2), coef_conv_pilas(3), coef_conv_pilas(6), coef_conv_pilas(5), coef_conv_pilas(4), coef_conv_pilas(1)];

corriente_demandada_max = [icrucero_max, iascenso_max, ihigh_speed_max, irecarga_max, iascenso_final_max, idespegue_max + 0.001] * Aeff;
Kp_vector_max = [kp8, kp9, kp12, kp11, kp10, kp7];
Ki_vector_max = [ki8, ki9, ki12, ki11, ki10, ki7];
Q_fuel_demandado_max = [Q_fuelcrucero_max, Q_fuelascenso_max, Q_fuelhigh_speed_max, Q_fuelrecarga_max, Q_fuelascenso_final_max, Q_fueldespegue_max];
Q_aire_demandado_max = [Q_airecrucero_max, Q_aireascenso_max, Q_airehigh_speed_max, Q_airerecarga_max, Q_aireascenso_final_max, Q_airedespegue_max];
P_fuel_demandado_max = [P_fuelcrucero_max, P_fuelascenso_max, P_fuelhigh_speed_max, P_fuelrecarga_max, P_fuelascenso_final_max, P_fueldespegue_max];
P_aire_demandado_max = [P_airecrucero_max, P_aireascenso_max, P_airehigh_speed_max, P_airerecarga_max, P_aireascenso_final_max, P_airedespegue_max];
T_deseada_pila_max = [Tcrucero_max, Tascenso_max, Thigh_speed_max, Trecarga_max, Tascenso_final_max, Tdespegue_max];
h_deseada_pila_max = [coef_conv_pilas_max(2), coef_conv_pilas_max(3), coef_conv_pilas_max(6), coef_conv_pilas_max(5), coef_conv_pilas_max(4), coef_conv_pilas_max(1)];
