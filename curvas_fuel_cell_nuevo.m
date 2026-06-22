% Pila combustible %
% Condiciones nominales %
T_pila = 75 + 273.15; % K
t_pila = T_pila / 1000;
hO2 = 31.32234 * t_pila - 20.23531 * t_pila^2/2 + 57.86644 * t_pila^3/3 - 36.50624 * t_pila^4/4 + 0.007374/t_pila - 8.903471 + 0.0 - 0.0; % kJ/mol, h0(298.15) = 0
sO2 = 31.32234 * log(t_pila) - 20.23531 * t_pila + 57.86644 * t_pila^2/2 - 36.50624 * t_pila^3/3 + 0.007374/(2 * t_pila^2) + 246.7945; % kJ/mol
cpO2 = 31.32234 - 20.23531 * t_pila + 57.86644 * t_pila^2 - 36.50624 * t_pila^3 - 0.007374/t_pila^2; % kJ/mol
hH2 = 33.066178 * t_pila - 11.363417 * t_pila^2/2 + 11.432816 * t_pila^3/3 - 2.772874 * t_pila^4/4 + 0.158558/t_pila - 9.980797 + 0.0 - 0.0; % kJ/mol, hH(298.15) = 0
sH2 = 33.066178 * log(t_pila) - 11.363417 * t_pila + 11.432816 * t_pila^2/2 - 2.772874 * t_pila^3/3 + 0.158558/(2 * t_pila^2) + 172.707974; % kJ/mol
cpH2 = 33.066178 - 11.363417 * t_pila + 11.432816 * t_pila^2 - 2.772874 * t_pila^3 - 0.158558/t_pila^2; % kJ/mol
hH2O = -203.6060 * t_pila + 1523.290 * t_pila^2/2 - 3196.413 * t_pila^3/3 + 2474.455 * t_pila^4/4 - 3.855326/t_pila - 256.5478 + 285.8304 - 285.8; % kJ/mol, hH20(298.15) = -285.8 kJ/mol
sH2O = -203.6060 * log(t_pila) + 1523.290 * t_pila - 3196.413 * t_pila^2/2 + 2474.455 * t_pila^3/3 - 3.855326/(2 * t_pila^2) - 488.7163; % kJ/mol
cpH2O = -203.6060 + 1523.290 * t_pila - 3196.413 * t_pila^2 + 2474.455 * t_pila^3 + 3.855326/t_pila^2; % kJ/mol
var_h = hH2O - hH2 - (1/2) * hO2;
num_avogadro = 6.02214076e23; % moleculas
carga_electron = 1.6022e-19; % Coulomb
Faraday = num_avogadro * carga_electron; % culombios/mol
N_electron = 2; % numero electrones en la reaccion
Eh = - var_h / (N_electron * Faraday) * 1000; % voltaje reversible ideal (V)
var_s = sH2O - sH2 - (1/2) * sO2;
P_stack = 1.8; % presion del stack en bar
R = 8.3144621; % J/molK
RH2 = 0.88; % Humedad relativa del 88%
RO2 = 0.98; % Humedad relativa del 98%
PH2O = 2; % bar
xO2 = 0.2095; % fraccion molar O2 en aire
Psat = 0.01 * 10^(-1.69e-10 * T_pila^4 + 3.85e-7 * T_pila^3 - 3.39e-4 * T_pila^2 + 0.143 * T_pila - 20.92); % presion de saturacion del agua bar
PO2 = xO2 * (P_stack - RO2 * Psat); % bar
PH2 = P_stack; % bar
Er = - ((var_h * 1000) - T_pila * var_s) / (N_electron * Faraday) + ((R*T_pila) / (N_electron * Faraday)) * (log(PH2 / 1.01325) + 0.5 * log(PO2 / 1.01325)); % Voltaje Nernst V
eficiencia_i = Er / Eh; % Eficiencia termodinamica ideal
% Perdidas
% Perdidas activacion
na = 2; % numero de moles de electrones liberados en el anodo por mol de hidrogeno 
nc = 4; % numero de moles de electrones capturados en el catodo por mol de oxigeno 
i0 = 1e-4; % valor estandar de referencias, densidad de corriente de intercambio A/cm2
i = linspace(0,2,101); % densidad de corriente de la pila A/cm2
i_max = 2.2; % densidad de corriente que causa una caida de voltaje precipitada A/cm2
c1 = 10;
v0 = 0.279 - 8.5e-4 * (T_pila-298.15) + ((R*T_pila) / (N_electron * Faraday)) * (log((PH2 - Psat) / 1.01325) + 0.5 * log(0.1173 * (PH2 - Psat) / 1.01325)); % V
va = (-1.618e-5 * T_pila + 1.618e-2) * (PO2 / 0.1173 + Psat)^2 + (1.8e-4 * T_pila - 0.166) * (PO2 / 0.1173 + Psat) + (-5.8e-4 * T_pila + 0.5736); % V
V_act = v0 + va * (1 - exp(-c1 * i)); % perdidas de voltaje por la activacion V

% Perdidas ohmicas
RHm = (RH2 + RO2) / 2; % Humedad relativa membrana

% Masas moleculares
MO2 = 32e-3; % g/mol
MH2 = 2.016e-3; % g/mol
MN2 = 28e-3; % g/mol
Mw = 18.02e-3; % g/mol la del vapor de agua

% Humedades relativas
a_anodo = RH2;%(Mw / (Mw + MH2)) * PH2 / Psat;
a_catodo = RO2;%(Mw / (Mw + MN2 + MO2)) * PO2 / Psat;
a_membrana = (a_anodo + a_catodo) / 2;
ai = min(a_anodo, a_catodo); % Cogemos el mas restrictivo
if ai < 1
    lambda_m = 0.043 + 17.81 * ai - 39.85 * ai^2 + 36 * ai^3; % contenido agua membrana
else
    lambda_m = 14 + 1.4 * (ai - 1);
end
b1 = 0.005139 * lambda_m - 0.00326;
b2 = 350; % parametros de la literatura
sigma_m = b1 * exp(b2 * (1/303 - 1/T_pila)); % conductividad de la membrana
tm = 0.00254; % para Nafion 211 cm 
R_ohm = tm/sigma_m;
V_ohm = i .* R_ohm; % Perdidas ohmicas de voltaje V

% Perdidas concentracion
if (PO2 / 0.1173 + Psat) < 2
    c2 = (7.16e-4 * T_pila - 0.622) * (PO2 / 0.1173 + Psat) + (-1.45e-3 * T_pila + 1.68);
else
    c2 = (8.66e-5 * T_pila - 0.068) * (PO2 / 0.1173 + Psat) + (-1.6e-4 * T_pila + 0.54);
end
c3 = 2;
V_conc = i .* (c2 * i / i_max).^c3; % Perdidas de voltaje por concentracion V

% Voltaje real de una única celda
v = Er - V_act - V_ohm - V_conc; % V
p = i.*v;
eficiencia_r = v/Er; % Eficiencia de voltaje
eficiencia_real = v/Eh; % Eficiencia real

% Condiciones degradadas->reduccion del 10% del voltaje de la pila para la
% misma densidad de corriente
v_deg = v - 0.1 .* v;
p_deg = i .* v_deg;
eficiencia_r_deg = v_deg / Er;
eficiencia_real_deg = v_deg / Eh;

% Calculos del agua necesaria y balance de agua. Se activa solo para el
% dimensionamiento de la celda base. No debe estar activado siempre, sino,
% generaria errores en otros códigos por llamadas a este


%{
plot(i,v)
grid on
hold on
title('V Vs I')
xlabel('Densidad de corriente (A/cm^{2})')
ylabel('voltaje (V)')
axis([0 2 0.3 1])
set(gca, 'FontSize', 18)



plot(i,p)
grid on
hold on
title('p Vs i')
xlabel('Densidad de corriente (A/cm^{2})')
ylabel('Densidad de potencia (W/cm^{2})')
axis([0 2 0 1.2])
set(gca, 'FontSize', 18)
%}


%{
N_celdas = 199;
Aeff = 400;
% Flujos en anodo
rv = 461.5; % constante de gases ideales para vapor agua J/(kg K)
rH2 = 4124.3; % constante de gases ideales para hidrogeno J/(kg K)
Van = N_celdas * 0.11 * Aeff * 1.4 * 0.12 / (1000 * 1000); % volumen del anodo m3
Pv_an = RH2 * Psat; % presion de vapor en el anodo bar
Pan = PH2 + Pv_an; % presion en el anodo bar
mv_max = (Psat * 100000) * Van ./ (rv * T_pila); % kg
mv_an = (Pv_an * 100000) * Van ./ (rv * T_pila); % kg
% Como mv_an es menor que mv_max se necesitara un humidificador
mH2_an = (PH2 * 100000) .* Van ./ (rH2 * T_pila); % kg
SH2 = 1; % moles de hidrogeno en la reaccion parcial
flux_H2_react = SH2 * MH2 * i * Aeff * N_celdas / (Faraday * na); % vector de flujos en kg/s
flux_H2_in = flux_H2_react * 1.3; % flujo de H2 que se suministra en kg/s
RH2_in = 0.9; % humedad a la entrada del anodo
Pv_an_in = RH2_in .* Psat; % Presion parcial del vapor a la entrada del anodo

Pfuel = 3.4193;
ratio_humedad_in_an = (Mw / MH2) * (Pv_an_in ./ (Pfuel - Pv_an_in));
y_H20_an_in = Pv_an_in./Pfuel; % fraccion molar de agua en el anodo
y_H2 = (1 - y_H20_an_in);
Mfuel = y_H2 * MH2 + y_H20_an_in * Mw;
flux_in_an = flux_H2_in .* (1 + ratio_humedad_in_an);
flux_H20_in_an = flux_in_an - flux_H2_in;
xH2_an = flux_H2_in ./ flux_in_an;
rho_fuel = (Pfuel * 100000) .* Mfuel ./ (R * T_pila); % densidad de H2 en kg/m3
UH2 = (N_celdas .* i .* R .* T_pila) ./ (2 * Faraday .* Pfuel .* 100000 .* (flux_in_an ./ rho_fuel) .* xH2_an);
PH2_nueva = Pfuel .* xH2_an .* (1 - UH2 / 2);
Pan_in = Pfuel;

flux_H2_out = flux_H2_in - flux_H2_react; % flujo de H2 que sale y se debe recircular en kg/s

rho_H2 = (PH2 * 100000) * MH2 ./ (R * T_pila); % densidad de H2 en kg/m3
rho_H2O_an_in = (Pv_an_in * 100000) * Mw ./ (R * T_pila); % densidad de H20 vapor en kg/m3
flux_H2_in_lmin = (flux_H2_in ./ rho_H2) * (1000 * 60); % flujo de H2 en l/min
flux_H2O_in_lmin = (flux_H20_in_an ./ rho_H2O_an_in) * (1000 * 60); % flujo de H2O en l/min
flux_in_an_lmin = flux_H2_in_lmin + flux_H2O_in_lmin; % flujo de entrada al anodo en l/min

% Viabilidad
rho_H2O = (Pv_an * 100000) * Mw ./ (R * T_pila); % densidad de H20 vapor en kg/m3
tau_an = Van ./ (flux_H2_in ./ rho_H2 + flux_H20_in_an ./ rho_H2O); % tiempo de residencia del flujo dentro de la celda s
v_an = (flux_H2_in ./ rho_H2 + flux_H20_in_an ./ rho_H2O) / (0.005); % velocidad del flujo a traves de canales m/s, 0.005 es area de paso
% Valores aceptables del tiempo de residencia (0.05-0.25) s.
% Valores aceptables de la velocidad del flujo (0.5-5) m/s.

% Flujos en membrana
rho_m_dry = 0.00198; % densidad de la membrana seca kg/cm3
M_m_dry = 1.1; % peso equivalente de la membrana seca kg/mol
if a_catodo < 1
    lambda_catodo = 0.043 + 17.81 * a_catodo - 39.85 * a_catodo^2 + 36 * a_catodo^3; % contenido agua catodo
else
    lambda_catodo = 14 + 1.4 * (a_catodo - 1);
end
if a_anodo < 1
    lambda_anodo = 0.043 + 17.81 * a_anodo - 39.85 * a_anodo^2 + 36 * a_anodo^3; % contenido agua anodo
else
    lambda_anodo = 14 + 1.4 * (a_anodo - 1);
end
cv_anodo = rho_m_dry * lambda_anodo / M_m_dry; % concentracion de agua en el flujo del anodo mol/cm3
cv_catodo = rho_m_dry * lambda_catodo / M_m_dry; % concentracion de agua en el flujo del catodo mol/cm3
nd = 0.0029 * lambda_m^2 + 0.05 * lambda_m - 3.4e-19; % coeficiente de drag electrosmótico
if lambda_m < 2
    D_lambda = 1e-6;
elseif lambda_m <= 3
    D_lambda = 1e-6 * (1 + 2 * (lambda_m - 2));
elseif lambda_m < 4.5
    D_lambda = 1e-6 * (3 - 1.67 * (lambda_m - 3));
else
    D_lambda = 1.25e-6;
end
D_w = D_lambda * exp(2416 * ((1 / 303) - (1 ./ T_pila))); % coeficiente de difusion del agua cm2/s
Nv_m = nd * (i / Faraday) - D_w * (cv_catodo - cv_anodo) / (tm); % flujo neto de agua de catodo a anodo mol/(s cm2)
flux_v_m = Nv_m * Mw * Aeff * N_celdas; % flujo de vapor de agua a traves de la membrana kg/s
% Nota: el flujo de vapor es de anodo a catodo si positivo

% Flujo en catodo
xN2 = 1 - xO2; % Asumo que todo el aire seco es nitrogeno y oxigeno
rO2 = 259.8; % J/(kg K)
rN2 = 296.8; % J/(kg K)
SO2 = (1/2); % moles de oxigeno en la reaccion parcial
Sv = 1; % moles de vapor de agua generados en la reaccion
RO2_in = 0.5; % Humedad del aire de entrada 50%
mass_frac_O2 = xO2 * MO2 / (xO2 * MO2 + xN2 * MN2);
mass_frac_N2 = xN2 * MN2 / (xO2 * MO2 + xN2 * MN2);
flux_O2_react = SO2 * MO2 * i * Aeff * N_celdas / (Faraday * na); % flujo de O2 que reacciona en kg/s
flux_v_gen = Sv * Mw * i * Aeff * N_celdas / (Faraday * na); % flujo de vapor de agua que reacciona en kg/s
flux_N2_cat = flux_O2_react .* (mass_frac_N2 / mass_frac_O2); % flujo de N2 dentro del catodo para el flujo de O2 que reacciona kg/s
flux_a_in = 1.5 .* (flux_N2_cat + flux_O2_react); % flujo de aire seco a la entrada del catodo kg/s
flux_O2_ca_in = 1.5 .* flux_O2_react;
flux_N2_ca_in = flux_a_in - flux_O2_ca_in;
Pv_cat_in = RO2_in .* Psat; % presion de vapor a la entrada del catodo bar
Paire = 2.364;
Pa_cat_in = Paire - Pv_cat_in; % presion del aire seco a la entrada del catodo
Ma_ca_in = xO2 * MO2 + xN2 * MN2; % masa molar del aire seco kg/mol
ratio_humedad_in = (Mw / Ma_ca_in) * (Pv_cat_in ./ Pa_cat_in); % ratio de humedad asumiendo que la presion del aire seco es la misma a la entrada que en el interior ya que se asume la misma T
flux_ca_in = flux_a_in .* (1 + ratio_humedad_in); % flujo de entrada al catodo kg/s
flux_v_ca_in = flux_ca_in - flux_a_in; % flujo de vapor de agua a la entrada del catodo kg/s
flux_v_ca = flux_v_ca_in + flux_v_gen; % flujo de agua en el catodo

xH20_aire_todo = Pv_cat_in ./ Paire;
xO2_aire_todo = (1 - xH20_aire_todo) * xO2;
xN2_aire_todo = (1 - xH20_aire_todo - xO2_aire_todo);
Maire = xO2_aire_todo * MO2 + xN2_aire_todo * MN2 + xH20_aire_todo * Mw;

rho_aire = (Paire * 100000) .* Maire ./ (R * T_pila); % densidad de O2 en kg/m3

UO2 = (N_celdas .* i .* Aeff .* R .* T_pila) ./ (4 * Faraday .* Paire * 100000 .* (flux_ca_in ./ rho_aire) .* xO2_aire_todo);
PO2_nueva = Paire .* xO2_aire_todo .* (1 - UO2 / 2);
PN2_in = xN2 * (Paire - Pv_cat_in); % bar, RO2 * Psat es la Pv_cat
PO2_in = xO2 * (Paire - Pv_cat_in); % bar

rho_O2_in = (PO2_in * 100000) * MO2 ./ (R * T_pila); % densidad de O2 en kg/m3
rho_N2_in = (PN2_in * 100000) * MN2 ./ (R * T_pila); % densidad de N2 en kg/m3
rho_H2O_cat_in = (Pv_cat_in * 100000) * Mw ./ (R * T_pila); % densidad de H20 vapor en kg/m3

Pv_cat = RO2 .* Psat; % presion de vapor en el catodo bar
Vcat = N_celdas * 0.11 * Aeff * 1.4 * 0.18 / (1000 * 1000); % volumen del catodo m3
PN2 = P_stack - PO2 - Pv_cat;
mO2_cat = (PO2 * 100000) * Vcat ./ (T_pila * rO2); % masa de O2 en catodo kg
mN2_cat = (PN2 * 100000) * Vcat ./ (T_pila * rN2); % masa de N2 en catodo kg
mv_max_cat = (Psat* 100000) * Vcat ./ (rv * T_pila); % masa de vapor maxima en el catodo
mv_cat = (Pv_cat * 100000) * Vcat ./ (rv * T_pila); % masa de vapor en el catodo
Pa_cat = PO2 + PN2; % presion del aire seco en el catodo bar
P_cat = Pa_cat + Pv_cat; % presion en el catodo bar
P_cat_in = Paire; % presion a la entrada del catodo bar

flux_O2_ca_in_lmin = (flux_a_in .* mass_frac_O2 ./ rho_O2_in) * (1000 * 60); % flujo de O2 que se introduce al catodo l/min
flux_N2_ca_in_lmin = (flux_a_in .* mass_frac_N2 ./ rho_N2_in) * (1000 * 60); % flujo de N2 que se introduce al catodo l/min
flux_v_ca_in_lmin = (flux_ca_in - flux_a_in) ./ rho_H2O_cat_in * (1000 * 60); % flujo de vapor de agua a la entrada del catodo l/min
flux_in_cat_lmin = flux_O2_ca_in_lmin + flux_N2_ca_in_lmin + flux_v_ca_in_lmin; % flujo de entrada al catodo l/min
flux_a_in_cat_lmin = flux_O2_ca_in_lmin + flux_N2_ca_in_lmin; % flujo de aire seco a la entrada al catodo l/min

% Capacidad de evaporacion de agua
% Catodo
flujo_moles_salida_catodo = flux_N2_ca_in / MN2 + (flux_O2_ca_in - flux_O2_react) / MO2; % mol/s de N2
flujo_moles_vapor_max_catodo = flujo_moles_salida_catodo .* (Psat ./ (P_stack - Psat));
flujo_agua_catodo_evaporado = flujo_moles_vapor_max_catodo * Mw; % kg/s
agua_restante_catodo = flux_v_ca_in + flux_v_m + flux_v_gen - flujo_agua_catodo_evaporado;

% Anodo
flujo_moles_salida_anodo = (flux_H2_in - flux_H2_react) / MH2; % mol/s de H2
flujo_moles_vapor_max_anodo = flujo_moles_salida_anodo .* (Psat ./ (P_stack - Psat));
flujo_agua_anodo_evaporado = flujo_moles_vapor_max_anodo * Mw; % kg/s
agua_restante_anodo = flux_H20_in_an - flux_v_m - flujo_agua_anodo_evaporado;
% Valores buenos (entre 0.003 y 0.0005 positivos, nunca negativos)
% Los valores de las presiones, humedades a la entrada, temperaturas y
% flujos de aire son los que se han variado para lograr que estos valores
% sean positivos. 

% Porcentajes de cada uno de los componentes
% Entradas
Porcentaje_H2_in = ((Pfuel - Pv_an_in) ./ Pan_in) * 100;
Porcentaje_O2_in = (PO2_in ./ P_cat_in) * 100;
Porcentaje_H2O_in = (Pv_cat_in ./ P_cat_in) * 100;

% Dentro ya
Porcentaje_H2 = (PH2 ./ Pan) * 100;
Porcentaje_O2 = (PO2 ./ P_cat) * 100;
Porcentaje_H2O = (Pv_cat ./ P_cat) * 100;
%}