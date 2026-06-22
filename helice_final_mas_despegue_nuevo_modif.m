% Parametros de partida %
b = 21.36; % m envergadura
S = 21.6; % m2 articulo 2013
AR = b^2 / S;
c = b / AR; % m de cuerda
df = 1.16 * 2; % valor del Stemme, pero para el HY4 el doble (dos fuselajes)
fric_suelo = 0.04; % entre 0.03 y 0.05 para pista pavimentada
T_ascenso = 1699.12; % N
T_crucero = 525.536; % N
T_despegue = 1532.57; % N
W = 1500 * 9.81; % N
torque_crucero = 115.97; % Nm
torque_high_speed = 198.87; % Nm

% Eficiencias minimas necesarias
eficiencia_necesaria_crucero = 0.8;
eficiencia_necesaria_ascenso = 0.6218;
eficiencia_necesaria_despegue = 0.5; 
eficiencia_high_speed = 0.77;

v_crucero = 145 / 3.6; % m/s
v_despegue = 0; % m/s
v_ascenso = 29.2752; % supongo la mejor v de ascenso m/s
v_high_speed = 200 / 3.6; % m/s 48.4
M_tip_max = 0.75; % libro pag 20
cL_max = 2.8;
v_perdida = 82 / 3.6;
h = 2203.7; % m
Temp = 288.15 - 0.0065 * h; % K
Presion_crucero = 101325 * (1 - 0.0065 * h / 288.15)^(9.81 / (287 * 0.0065));
rho_crucero = Presion_crucero / (287 * Temp);
rho_despegue = 1.225;
L_ascenso_fin = W * cos(atan(8.35/100) + 0.036336) / cos(0.036336);
v_ascenso_fin = sqrt(2 * L_ascenso_fin / (rho_crucero * S * 1.289354127680039)); 

% rpm necesarias para lograr empujes con helice %
rpm_crucero = 1665; % rpm 
rpm_ascenso = 2240; % rpm 
rpm_ascenso_final = 2410; % rpm
rpm_high_speed = 1768; % rpm 
rpm_despegue1 = 2050; % rpm 2300
rpm_despegue2 = 2140; % rpm 2390

P_high_speed_motor = 2112.86 * (2 * pi) / 60 * torque_high_speed;
T_high_speed = P_high_speed_motor * eficiencia_high_speed/ (v_high_speed);

% AP330CTF-WWR70W es la helice a emplear (archivo helice_2)
Diametro = 1.7; % m 1.905
Weight_blade = 0.822;%0.935; % kg
n_palas = 4; % 3 por el hub
rpm_max = 2550; % rpm
c_pala = 0.122; % m (cuerda)

%%%% Funcion BET %%%%

function [omega_nuevo, exit_var] = calc_omega(r, omega, n_palas, c_y, rpm, v, cl, cd)
h = 0.01;

fw = ((8 * pi * r .* omega) ./ (n_palas * c_y)) - sqrt(1 + (((rpm * 2 * pi / 60)^2 .* (r.^2)) ./ (v + omega).^2)) .* (cl .* (rpm * 2 * pi / 60 .* r) - cd .* (v + omega));

fw_mash = ((8 * pi * r .* (omega + h)) ./ (n_palas * c_y)) - sqrt(1 + ((rpm * 2 * pi / 60)^2 * r.^2) ./ (v + (omega + h)).^2) .* (cl .* (rpm * 2 * pi / 60 .* r) - cd .* (v + (omega + h)));

fw_menosh = ((8 * pi * r .* (omega - h)) ./ (n_palas * c_y)) - sqrt(1 + ((rpm * 2 * pi / 60)^2 * r.^2) ./ (v + (omega - h)).^2) .* (cl .* (rpm * 2 * pi / 60 .* r) - cd .* (v + (omega - h)));

derfw = (fw_mash - fw_menosh) ./ (2 * h);

omega_BET_nuevo = omega - (fw ./ derfw);

if any(abs(omega_BET_nuevo - omega) > h) == true
    omega_nuevo = omega_BET_nuevo;
    exit_var = 0;
else
    omega_nuevo = omega_BET_nuevo;
    exit_var = 1;
end

end

function [beta, helix_angle, alpha_i, ve, vr_pala, M, AOA, Re, cl, cd, omega] = iter_func(a, v, rpm, r, omega, beta_init, rho, mu, c_y, n_palas, exit_var, M_vuelo, condicion)
count = 0;

% Valores para el metodo de Viterna
AR_helice = 9;%21.36^2 / 18.156; del pdf
cd_max = 1.11 + 0.018 * AR_helice;
cl_stall = 1.17106;
alpha_stall = deg2rad(9.12875536);
cd_stall = 1.348578e-5 * rad2deg(alpha_stall)^4 - 4.144035e-5 * rad2deg(alpha_stall)^3 + 5.877931e-4 * rad2deg(alpha_stall)^2 + 1.300776e-4 * rad2deg(alpha_stall) + 3.635483e-3;
A1 = cd_max / 2;
A2 = (cl_stall - cd_max * sin(alpha_stall) * cos(alpha_stall)) * (sin(alpha_stall) / cos(alpha_stall)^2);
B1 = cd_max;
B2 = (cd_stall - cd_max * sin(alpha_stall)^2) / cos(alpha_stall);

while exit_var == 0
    helix_angle = atan(v ./ ((rpm * 2 * pi / 60) .* r)); % rad
    alpha_i = asin(omega ./ sqrt(v^2 + ((rpm * 2 * pi / 60) .* r).^2)); % rad
    ve = sqrt((v + omega).^2 + ((rpm * 2 * pi / 60) .* r).^2);
    vr_pala = sqrt((v^2 + ((rpm * 2 * pi / 60).*r).^2));
    M = ve ./ a;
    if condicion == "ascenso"
        beta = beta_init + alpha_i + helix_angle;
    else
        beta = beta_init;
    end
    AOA = beta - alpha_i - helix_angle;
    Re = rho .* vr_pala .* c_y ./ mu;
    
    % resultados buenos
    %cl = (5.888898e-6 * rad2deg(AOA).^4 - 5.631910e-5 * rad2deg(AOA).^3 - 3.289430e-3 * rad2deg(AOA).^2 + 1.080352e-1 * rad2deg(AOA) + 4.682779e-1);
    %cd = 2.845500e-5 * rad2deg(AOA).^4 - 1.110103e-4 * rad2deg(AOA).^3 + 2.415623e-4 * rad2deg(AOA).^2 + 1.052701e-3 * rad2deg(AOA) + 4.883729e-3;
    
    for i = 1:length(AOA)
        if rad2deg(AOA(i)) > rad2deg(alpha_stall)
            cl(i) = A1 * sin(2 * AOA(i)) + A2 * cos(AOA(i))^2 / sin(AOA(i));
            cd(i) = B1 * sin(AOA(i))^2 + B2 * cos(AOA(i));
        else
            cl(i) = -1.853778e-5 * rad2deg(AOA(i)).^5 + 2.356648e-4 * rad2deg(AOA(i)).^4 - 1.361416e-4 * rad2deg(AOA(i)).^3 - 8.319034e-3 * rad2deg(AOA(i)).^2 + 1.122641e-1 * rad2deg(AOA(i)) + 4.829883e-1;
            cd(i) = 1.348578e-5 * rad2deg(AOA(i)).^4 - 4.144035e-5 * rad2deg(AOA(i)).^3 + 5.877931e-4 * rad2deg(AOA(i)).^2 + 1.300776e-4 * rad2deg(AOA(i)) + 3.635483e-3;
        end
    end

    [omega, exit_var] = calc_omega(r, omega, n_palas, c_y, rpm, v, cl, cd);
    
    if count == 150
        exit_var = 1;
        count = 0;
    else
        count = count + 1;
    end

end
helix_angle = atan(v ./ ((rpm * 2 * pi / 60) .* r)); % rad
alpha_i = asin(omega ./ sqrt(v^2 + ((rpm * 2 * pi / 60) .* r).^2)); % rad
if condicion == "ascenso"
    beta = beta_init + alpha_i + helix_angle;
else
    beta = beta_init;
end
ve = sqrt((v + omega).^2 + ((rpm * 2 * pi / 60) .* r).^2);
vr_pala = sqrt((v^2 + ((rpm * 2 * pi / 60).*r).^2));
M = ve ./ a;
AOA = beta - alpha_i - helix_angle;
Re = rho .* vr_pala .* c_y ./ mu;
% buenos
%cl = (5.888898e-6 * rad2deg(AOA).^4 - 5.631910e-5 * rad2deg(AOA).^3 - 3.289430e-3 * rad2deg(AOA).^2 + 1.080352e-1 * rad2deg(AOA) + 4.682779e-1);
%cd = 2.845500e-5 * rad2deg(AOA).^4 - 1.110103e-4 * rad2deg(AOA).^3 + 2.415623e-4 * rad2deg(AOA).^2 + 1.052701e-3 * rad2deg(AOA) + 4.883729e-3;

for i = 1:length(AOA)
    if rad2deg(AOA(i)) > rad2deg(alpha_stall)
        cl(i) = A1 * sin(2 * AOA(i)) + A2 * cos(AOA(i))^2 / sin(AOA(i));
        cd(i) = B1 * sin(AOA(i))^2 + B2 * cos(AOA(i));
    else
        cl(i) = -1.853778e-5 * rad2deg(AOA(i)).^5 + 2.356648e-4 * rad2deg(AOA(i)).^4 - 1.361416e-4 * rad2deg(AOA(i)).^3 - 8.319034e-3 * rad2deg(AOA(i)).^2 + 1.122641e-1 * rad2deg(AOA(i)) + 4.829883e-1;
        cd(i) = 1.348578e-5 * rad2deg(AOA(i)).^4 - 4.144035e-5 * rad2deg(AOA(i)).^3 + 5.877931e-4 * rad2deg(AOA(i)).^2 + 1.300776e-4 * rad2deg(AOA(i)) + 3.635483e-3;
    end
end

end

% Calculos %

v_rot = 26.1; % m/s
v_lof = 26.1; % m/s
v_tr = 27.286; % m/s
v_despegue_vect1 = linspace(1,v_rot,100);
v_despegue_vect2 = linspace(v_rot,v_tr,5);
v_despegue_vect3 = linspace(v_tr, v_ascenso, 5);
v_despegue_vect = [v_despegue_vect1(1:end-1), v_despegue_vect2(1:end-1), v_despegue_vect3];
v_tip_crucero_max = M_tip_max * sqrt(1.4 * 287 * Temp); % m/s
v_tip_ascenso_max = M_tip_max * sqrt(1.4 * 287 * 288.15); % m/s
v_tip_high_speed_max = M_tip_max * sqrt(1.4 * 287 * Temp); % m/s
v_tip_despegue_max = M_tip_max * sqrt(1.4 * 287 * 288.15); % m/s

% Para crucero la velocidad de punta de pala sería
v_tip_crucero = sqrt(v_crucero^2 + (pi * Diametro * rpm_crucero / 60)^2); % m/s
% NO SE SUPERA LA VELOCIDAD DE PUNTA DE PALA MAX

% Para ascenso la velocidad de punta de pala sería
v_tip_ascenso = sqrt(v_ascenso^2 + (pi * Diametro * rpm_ascenso / 60)^2); % m/s
% NO SE SUPERA LA VELOCIDAD DE PUNTA DE PALA MAX

% Para ascenso final la velocidad de punta de pala sería
v_tip_ascenso_final = sqrt(v_ascenso_fin^2 + (pi * Diametro * rpm_ascenso_final / 60)^2); % m/s
% NO SE SUPERA LA VELOCIDAD DE PUNTA DE PALA MAX

% Para velocidad maxima la velocidad de punta de pala sería
v_tip_high_speed = sqrt(v_high_speed^2 + (pi * Diametro * rpm_high_speed / 60)^2); % m/s
% NO SE SUPERA LA VELOCIDAD DE PUNTA DE PALA MAX

% Para velocidad de despegue la velocidad de punta de pala sería
v_tip_despegue = sqrt(v_despegue_vect.^2 + (pi * Diametro * rpm_despegue2 / 60)^2); % m/s
% NO SE SUPERA LA VELOCIDAD DE PUNTA DE PALA MAX

% Ratio de avance %
J_crucero = v_crucero / (Diametro * rpm_crucero / 60);
J_ascenso = v_ascenso / (Diametro * rpm_ascenso / 60);
J_ascenso_final = v_ascenso_fin / (Diametro * rpm_ascenso_final / 60);
J_high_speed = v_high_speed / (Diametro * rpm_high_speed / 60);
J_despegue1 = v_despegue_vect ./ (Diametro * rpm_despegue1 / 60);
J_despegue2 = v_despegue_vect ./ (Diametro * rpm_despegue2 / 60);
% Se requeriria helice de paso variable

% Factor de actividad (medida de la absorcion de potencia de la helice)
funcion = @(x) x.^3;
AF = 100000/16 * (c_pala / Diametro) * integral(funcion, 0.15, 1);
AF_tot = AF * n_palas;

% Calculo eficiencia ideal y viscosa
Ap = pi * (Diametro / 2)^2;
omega_crucero = (1/2) * (- v_crucero + sqrt(v_crucero^2 + 2 * T_crucero / (rho_crucero * Ap)));
omega_ascenso = (1/2) * (- v_ascenso + sqrt(v_ascenso^2 + 2 * T_ascenso / (1.225 * Ap)));
omega_high_speed = (1/2) * (- v_high_speed + sqrt(v_high_speed^2 + 2 * T_high_speed / (1.225 * Ap)));
eficiencia_crucero_i = 1 / (1 + omega_crucero / v_crucero);
eficiencia_ascenso_i = 1 / (1 + omega_ascenso / v_ascenso);
eficiencia_high_speed_i = 1 / (1 + omega_high_speed / v_high_speed);
eficiencia_viscosa_crucero = eficiencia_necesaria_crucero / eficiencia_crucero_i;
eficiencia_viscosa_ascenso = eficiencia_necesaria_ascenso / eficiencia_ascenso_i;
eficiencia_viscosa_high_speed = eficiencia_high_speed / eficiencia_high_speed_i;

% Momento de inercia
I_prop = Weight_blade * 9.81 * n_palas * (Diametro/2)^2 / (3 * 9.81); % kgm2

%%%%%%% Momentum theory %%%%%%
Diametro_spinner = Diametro / 4;
A_spinner = pi * (Diametro_spinner / 2)^2;
Kp = 0.72; % tabla 15-6 desde 0.7 hasta 0.75 si constant speed y medium

%{
v_disp = [v_ascenso, v_crucero, v_high_speed];
v_min_grafica = 0.1;
T_disp = [T_ascenso, T_crucero, T_high_speed];
ef_disp = [ef_ascenso, ef_crucero, ef_high_speed];
v_grafica = v_ascenso:v_min_grafica:v_high_speed; % m/s
T_grafica = interp1(v_disp, T_disp, v_grafica, "spline");
ef_grafica = interp1(v_disp, ef_disp, v_grafica, "spline");
yyaxis left
plot(v_grafica, T_grafica)
ylim([0,2200])
yyaxis right
plot(v_grafica, ef_grafica)
ylim([0.73,0.82])
%}

%%%% Blade Element Theory %%%%

% Valores de la posicion de cada elemento
R_hub = 0.15 * (Diametro/2);
divisiones = 50;
var_r = (1 / divisiones) * ((Diametro / 2) - R_hub) / 2;
r = (R_hub + var_r):var_r:((Diametro / 2) - var_r); % m

% valores de la velocidad del sonido en las condiciones de vuelo
a_ascenso = sqrt(1.4 * 287 * 288.15); % m/s
a_crucero = sqrt(1.4 * 287 * Temp);
a_high_speed = sqrt(1.4 * 287 * Temp);
a_despegue = a_ascenso;

% Inicializacion de los valores de la velocidad inducida %
omega_crucero_BET = ones([1, length(r)]) * omega_crucero;
omega_ascenso_BET = zeros([1, length(r)]) * omega_ascenso;
omega_high_speed_BET = zeros([1, length(r)]) * omega_high_speed;
omega_despegue_BET_val = zeros([1, length(r)]);
% Inicializacion iter %

% Perfil NACA 16-506 (valores de cl y cd con alpha en excel), 
% cmax = 0.123 en r/R = 0.32 y perfil parabolico
r_R = r./(Diametro/2);
c_y_35_100 = 0.1288 * sqrt(1 - (r_R(20:end)).^2); % 0.1288 es para que en 0.32 aprox haya 0.122
c_y_15_35 = flip(c_y_35_100(2:20), 2);
c_y = [c_y_15_35, c_y_35_100];

% Superficie de la pala y velocidades de 
S_pala = c_y * var_r; % m2

% Valores de entrada para el calculo de cada uno de los terminos del BET
mu = 1.82e-5; % Pa * s
M_crucero = v_crucero / a_crucero;
M_ascenso = v_ascenso / a_ascenso;
M_ascenso_final = v_ascenso_fin / a_crucero;
M_high_speed = v_high_speed / a_high_speed;
M_despegue = v_despegue_vect ./ a_despegue; 

Temperaturas_vector = [-20, -10, 0, 10, 20, 30, 40, 50, 60, 70, 80, 90] + 273.15;
mu_vector = [1.61, 1.67, 1.72, 1.76, 1.81, 1.86, 1.91, 1.95, 2.00, 2.05, 2.09, 2.13] * 1e-5;

% Valores ascenso (lo que me restringe)
exit_var = 0;
condicion = "ascenso";
beta_ascenso = deg2rad(5); % 6 grados 
mu = interp1(Temperaturas_vector, mu_vector, 15 + 273.15);
[beta_ascenso, helix_angle_ascenso, alpha_i_ascenso, ve_ascenso, vr_ascenso_pala, M_ascenso_pala, AOA_ascenso, Re_ascenso, cl_ascenso, cd_ascenso, omega_ascenso_BET] = iter_func(a_ascenso, v_ascenso, rpm_ascenso, r, omega_ascenso_BET, beta_ascenso, 1.225, mu, c_y, n_palas, exit_var, M_ascenso, condicion);

% Valores ascenso final
exit_var = 0;
condicion = "ascenso_final";
beta_ascenso_final = beta_ascenso + deg2rad(1.5); % 6 grados 
mu = interp1(Temperaturas_vector, mu_vector, (15 + 273.15) - 0.0065 * h);
[beta_ascenso_final, helix_angle_ascenso_final, alpha_i_ascenso_final, ve_ascenso_final, vr_ascenso_pala_final, M_ascenso_pala_final, AOA_ascenso_final, Re_ascenso_final, cl_ascenso_final, cd_ascenso_final, omega_ascenso_final_BET] = iter_func(a_crucero, v_ascenso_fin, rpm_ascenso_final, r, omega_ascenso_BET, beta_ascenso_final, rho_crucero, mu, c_y, n_palas, exit_var, M_ascenso_final, condicion);

% Valores crucero
beta_crucero = beta_ascenso + deg2rad(3.5);
exit_var = 0;
condicion = "crucero";
mu = interp1(Temperaturas_vector, mu_vector, (15 + 273.15) - 0.0065 * h);
[beta_crucero, helix_angle_crucero, alpha_i_crucero, ve_crucero, vr_crucero_pala, M_crucero_pala, AOA_crucero, Re_crucero, cl_crucero, cd_crucero, omega_crucero_BET] = iter_func(a_crucero, v_crucero, rpm_crucero, r, omega_crucero_BET, beta_crucero, rho_crucero, mu, c_y, n_palas, exit_var, M_crucero, condicion);

% Valores high_speed
beta_high_speed = beta_ascenso + deg2rad(10);
exit_var = 0;
condicion = "high_speed";
mu = interp1(Temperaturas_vector, mu_vector, (15 + 273.15) - 0.0065 * h);
[beta_high_speed, helix_angle_high_speed, alpha_i_high_speed, ve_high_speed, vr_high_speed_pala, M_high_speed_pala, AOA_high_speed, Re_high_speed, cl_high_speed, cd_high_speed, omega_high_speed_BET] = iter_func(a_high_speed, v_high_speed, rpm_high_speed, r, omega_high_speed_BET, beta_high_speed, rho_crucero, mu, c_y, n_palas, exit_var, M_high_speed, condicion);

% Valores despegue
mu = interp1(Temperaturas_vector, mu_vector, (15 + 273.15));
beta_despegue_val1 = beta_ascenso + deg2rad(0.5);
beta_despegue_val2 = beta_ascenso + deg2rad(2);
exit_var = 0;
condicion = "despegue";
J_helice_despegue = zeros([1, length(v_despegue_vect)]);
beta_despegue_vect = zeros([length(v_despegue_vect), length(r)]);
helix_angle_despegue_vect = zeros([length(v_despegue_vect), length(r)]);
alpha_i_despegue_vect = zeros([length(v_despegue_vect), length(r)]);
ve_despegue_vect = zeros([length(v_despegue_vect), length(r)]);
vr_despegue_pala_vect = zeros([length(v_despegue_vect), length(r)]);
M_despegue_pala_vect = zeros([length(v_despegue_vect), length(r)]);
AOA_despegue_vect = zeros([length(v_despegue_vect), length(r)]);
Re_despegue_vect = zeros([length(v_despegue_vect), length(r)]);
cl_despegue_vect = zeros([length(v_despegue_vect), length(r)]);
cd_despegue_vect = zeros([length(v_despegue_vect), length(r)]);
omega_despegue_BET_vect = zeros([length(v_despegue_vect), length(r)]);
dL_despegue_vect = zeros([length(v_despegue_vect), length(r)]);
dD_despegue_vect = zeros([length(v_despegue_vect), length(r)]);
dT_despegue_vect = zeros([length(v_despegue_vect), length(r)]);
dQ_despegue_vect = zeros([length(v_despegue_vect), length(r)]);
dP_despegue = zeros([length(v_despegue_vect), length(r)]);
P_tip_despegue = zeros([length(v_despegue_vect), length(r)]);
F_tip_despegue = zeros([length(v_despegue_vect), length(r)]);
P_hub_despegue = zeros([length(v_despegue_vect), length(r)]);
F_hub_despegue = zeros([length(v_despegue_vect), length(r)]);
Fp_despegue = zeros([length(v_despegue_vect), length(r)]);
T_despegue_BET = zeros([length(v_despegue_vect), 1]);
ct_despegue_BET = zeros([length(v_despegue_vect), 1]);
Q_despegue_BET = zeros([length(v_despegue_vect), 1]);
cq_despegue_BET = zeros([length(v_despegue_vect), 1]);
P_despegue_BET = zeros([length(v_despegue_vect), 1]);
cp_despegue_BET = zeros([length(v_despegue_vect), 1]);
eficiencia_BET_despegue = zeros([length(v_despegue_vect), 1]);

for i = 1:length(v_despegue_vect)
    v_despegue_val = v_despegue_vect(i);
    if v_despegue_val >= v_tr
        beta_despegue_val = beta_despegue_val2;
        rpm_despegue = rpm_despegue2;
        J_despegue = J_despegue2;
        J_helice_despegue(i) = J_despegue2(i);
    else
        beta_despegue_val = beta_despegue_val1;
        rpm_despegue = rpm_despegue1;
        J_despegue = J_despegue1;
        J_helice_despegue(i) = J_despegue1(i);
    end
    M_despegue_val = M_despegue(i);
    [beta_despegue, helix_angle_despegue, alpha_i_despegue, ve_despegue, vr_despegue_pala, M_despegue_pala, AOA_despegue, Re_despegue, cl_despegue, cd_despegue, omega_despegue_BET] = iter_func(a_despegue, v_despegue_val, rpm_despegue, r, omega_despegue_BET_val, beta_despegue_val, rho_despegue, mu, c_y, n_palas, exit_var, M_despegue_val, condicion);
    beta_despegue_vect(i,:) = beta_despegue;
    helix_angle_despegue_vect(i,:) = helix_angle_despegue;
    alpha_i_despegue_vect(i,:) = alpha_i_despegue;
    ve_despegue_vect(i,:) = ve_despegue;
    vr_despegue_pala_vect(i,:) = vr_despegue_pala;
    M_despegue_pala_vect(i,:) = M_despegue_pala;
    AOA_despegue_vect(i,:) = AOA_despegue;
    Re_despegue_vect(i,:) = Re_despegue;
    cl_despegue_vect(i,:) = cl_despegue;
    cd_despegue_vect(i,:) = cd_despegue;
    omega_despegue_BET_vect(i,:) = omega_despegue_BET;

    dL_despegue_vect(i,:) = (1/2) * rho_despegue * ve_despegue.^2 .* S_pala .* cl_despegue;
    dD_despegue_vect(i,:) = (1/2) * rho_despegue * ve_despegue.^2 .* S_pala .* cd_despegue;
    dT_despegue_vect(i,:) = dL_despegue_vect(i,:) .* cos(helix_angle_despegue + alpha_i_despegue) - dD_despegue_vect(i,:) .* sin(helix_angle_despegue + alpha_i_despegue);
    dQ_despegue_vect(i,:) = r.*(dL_despegue_vect(i,:) .* sin(helix_angle_despegue + alpha_i_despegue) + dD_despegue_vect(i,:) .* cos(helix_angle_despegue + alpha_i_despegue));
    dP_despegue(i,:) = ((rpm_despegue * 2 * pi / 60) * r).*(dL_despegue_vect(i,:) .* sin(helix_angle_despegue + alpha_i_despegue) + dD_despegue_vect(i,:) .* cos(helix_angle_despegue + alpha_i_despegue));
    P_tip_despegue(i,:) = n_palas * ((Diametro / 2) - r) ./ (2 * r.* sin(helix_angle_despegue));
    F_tip_despegue(i,:) = (2 / pi) * acos(exp(-P_tip_despegue(i,:)));
    P_hub_despegue(i,:) = n_palas * (r - R_hub) ./ (2 * r.* sin(helix_angle_despegue));
    F_hub_despegue(i,:) = (2 / pi) * acos(exp(-P_hub_despegue(i,:)));
    Fp_despegue(i,:) = F_hub_despegue(i,:) .* F_tip_despegue(i,:);
    T_despegue_BET(i,1) = n_palas * (sum(Fp_despegue(i,:) .* dT_despegue_vect(i,:)));
    ct_despegue_BET(i,1) = T_despegue_BET(i,1) / (rho_despegue * (rpm_despegue / 60)^2 * Diametro^4);
    Q_despegue_BET(i,1) = n_palas * (sum(Fp_despegue(i,:) .* dQ_despegue_vect(i,:)));
    cq_despegue_BET(i,1) = Q_despegue_BET(i,1) / (rho_despegue * (rpm_despegue / 60)^2 * Diametro^5);
    P_despegue_BET(i,1) = n_palas * (sum(Fp_despegue(i,:) .* dP_despegue(i,:)));
    cp_despegue_BET(i,1) = P_despegue_BET(i,1) / (rho_despegue * (rpm_despegue / 60)^3 * Diametro^5);
    eficiencia_BET_despegue(i,1) = J_despegue(i) * ct_despegue_BET(i,1) / cp_despegue_BET(i,1);

    i =+ 1;
end

% Angulo de ataque de la helice (grados) en cada fase 
AOA_crucero_deg = rad2deg(AOA_crucero);
AOA_ascenso_deg = rad2deg(AOA_ascenso);
AOA_ascenso_final_deg = rad2deg(AOA_ascenso_final);
AOA_high_speed_deg = rad2deg(AOA_high_speed);
AOA_despegue_deg = rad2deg(AOA_despegue_vect);

% diferenciales de sustentacion y resistencia generado por cada segmento
dL_crucero = (1/2) * rho_crucero * ve_crucero.^2 .* S_pala .* cl_crucero;
dL_ascenso = (1/2) * 1.225 * ve_ascenso.^2 .* S_pala .* cl_ascenso;
dL_ascenso_final = (1/2) * rho_crucero * ve_ascenso_final.^2 .* S_pala .* cl_ascenso_final;
dL_high_speed = (1/2) * rho_crucero * ve_high_speed.^2 .* S_pala .* cl_high_speed;
dD_crucero = (1/2) * rho_crucero * ve_crucero.^2 .* S_pala .* cd_crucero;
dD_ascenso = (1/2) * 1.225 * ve_ascenso.^2 .* S_pala .* cd_ascenso;
dD_ascenso_final = (1/2) * rho_crucero * ve_ascenso_final.^2 .* S_pala .* cd_ascenso_final;
dD_high_speed = (1/2) * rho_crucero * ve_high_speed.^2 .* S_pala .* cd_high_speed;

% Diferenciales de empuje, torque y potencia de cada segmento
dT_crucero = dL_crucero .* cos(helix_angle_crucero + alpha_i_crucero) - dD_crucero .* sin(helix_angle_crucero + alpha_i_crucero);
dT_ascenso = dL_ascenso .* cos(helix_angle_ascenso + alpha_i_ascenso) - dD_ascenso .* sin(helix_angle_ascenso + alpha_i_ascenso);
dT_ascenso_final = dL_ascenso_final .* cos(helix_angle_ascenso_final + alpha_i_ascenso_final) - dD_ascenso_final .* sin(helix_angle_ascenso_final + alpha_i_ascenso_final);
dT_high_speed = dL_high_speed .* cos(helix_angle_high_speed + alpha_i_high_speed) - dD_high_speed .* sin(helix_angle_high_speed + alpha_i_high_speed);

dQ_crucero = r.*(dL_crucero .* sin(helix_angle_crucero + alpha_i_crucero) + dD_crucero .* cos(helix_angle_crucero + alpha_i_crucero));
dQ_ascenso = r.*(dL_ascenso .* sin(helix_angle_ascenso + alpha_i_ascenso) + dD_ascenso .* cos(helix_angle_ascenso + alpha_i_ascenso));
dQ_ascenso_final = r.*(dL_ascenso_final .* sin(helix_angle_ascenso_final + alpha_i_ascenso_final) + dD_ascenso_final .* cos(helix_angle_ascenso_final + alpha_i_ascenso_final));
dQ_high_speed = r.*(dL_high_speed .* sin(helix_angle_high_speed + alpha_i_high_speed) + dD_high_speed .* cos(helix_angle_high_speed + alpha_i_high_speed));

dP_crucero = ((rpm_crucero * 2 * pi / 60) * r).*(dL_crucero .* sin(helix_angle_crucero + alpha_i_crucero) + dD_crucero .* cos(helix_angle_crucero + alpha_i_crucero));
dP_ascenso = ((rpm_ascenso * 2 * pi / 60) * r).*(dL_ascenso .* sin(helix_angle_ascenso + alpha_i_ascenso) + dD_ascenso .* cos(helix_angle_ascenso + alpha_i_ascenso));
dP_ascenso_final = ((rpm_ascenso_final * 2 * pi / 60) * r).*(dL_ascenso_final .* sin(helix_angle_ascenso_final + alpha_i_ascenso_final) + dD_ascenso_final .* cos(helix_angle_ascenso_final + alpha_i_ascenso_final));
dP_high_speed = ((rpm_high_speed * 2 * pi / 60) * r).*(dL_high_speed .* sin(helix_angle_high_speed + alpha_i_high_speed) + dD_high_speed .* cos(helix_angle_high_speed + alpha_i_high_speed));

% Correcciones de perdidas en la punta y en el buje de Prandtl
P_tip_crucero = n_palas * ((Diametro / 2) - r) ./ (2 * r.* sin(helix_angle_crucero));
F_tip_crucero = (2 / pi) * acos(exp(-P_tip_crucero));
P_tip_ascenso = n_palas * ((Diametro / 2) - r) ./ (2 * r.* sin(helix_angle_ascenso));
F_tip_ascenso = (2 / pi) * acos(exp(-P_tip_ascenso));
P_tip_ascenso_final = n_palas * ((Diametro / 2) - r) ./ (2 * r.* sin(helix_angle_ascenso_final));
F_tip_ascenso_final = (2 / pi) * acos(exp(-P_tip_ascenso_final));
P_tip_high_speed = n_palas * ((Diametro / 2) - r) ./ (2 * r.* sin(helix_angle_high_speed));
F_tip_high_speed = (2 / pi) * acos(exp(-P_tip_high_speed));

P_hub_crucero = n_palas * (r - R_hub) ./ (2 * r.* sin(helix_angle_crucero));
F_hub_crucero = (2 / pi) * acos(exp(-P_hub_crucero));
P_hub_ascenso = n_palas * (r - R_hub) ./ (2 * r.* sin(helix_angle_ascenso));
F_hub_ascenso = (2 / pi) * acos(exp(-P_hub_ascenso));
P_hub_ascenso_final = n_palas * (r - R_hub) ./ (2 * r.* sin(helix_angle_ascenso_final));
F_hub_ascenso_final = (2 / pi) * acos(exp(-P_hub_ascenso_final));
P_hub_high_speed = n_palas * (r - R_hub) ./ (2 * r.* sin(helix_angle_high_speed));
F_hub_high_speed = (2 / pi) * acos(exp(-P_hub_high_speed));

Fp_crucero = F_hub_crucero .* F_tip_crucero;
Fp_ascenso = F_hub_ascenso .* F_tip_ascenso;
Fp_ascenso_final = F_hub_ascenso_final .* F_tip_ascenso_final;
Fp_high_speed = F_hub_high_speed .* F_tip_high_speed;

% Empujes, torques, potencias y sus coeficientes demandadas por la hélice al motor
T_crucero_BET = n_palas * (sum(Fp_crucero .* dT_crucero));
ct_crucero_BET = T_crucero_BET / (rho_crucero * (rpm_crucero / 60)^2 * Diametro^4);
T_ascenso_BET = n_palas * (sum(Fp_ascenso .* dT_ascenso));
ct_ascenso_BET = T_ascenso_BET / (1.225 * (rpm_ascenso / 60)^2 * Diametro^4);
T_ascenso_final_BET = n_palas * (sum(Fp_ascenso_final .* dT_ascenso_final));
ct_ascenso_final_BET = T_ascenso_final_BET / (rho_crucero * (rpm_ascenso_final / 60)^2 * Diametro^4);
T_high_speed_BET = n_palas * (sum(Fp_high_speed .* dT_high_speed));
ct_high_speed_BET = T_high_speed_BET / (rho_crucero * (rpm_high_speed / 60)^2 * Diametro^4);

Q_crucero_BET = n_palas * (sum(Fp_crucero .* dQ_crucero));
cq_crucero_BET = Q_crucero_BET / (rho_crucero * (rpm_crucero / 60)^2 * Diametro^5);
Q_ascenso_BET = n_palas * (sum(Fp_ascenso .* dQ_ascenso));
cq_ascenso_BET = Q_ascenso_BET / (1.225 * (rpm_ascenso / 60)^2 * Diametro^5);
Q_ascenso_final_BET = n_palas * (sum(Fp_ascenso_final .* dQ_ascenso_final));
cq_ascenso_final_BET = Q_ascenso_final_BET / (rho_crucero * (rpm_ascenso_final / 60)^2 * Diametro^5);
Q_high_speed_BET = n_palas * (sum(Fp_high_speed .* dQ_high_speed));
cq_high_speed_BET = Q_high_speed_BET / (rho_crucero * (rpm_high_speed / 60)^2 * Diametro^5);

P_crucero_BET = n_palas * (sum(Fp_crucero .* dP_crucero));
cp_crucero_BET = P_crucero_BET / (rho_crucero * (rpm_crucero / 60)^3 * Diametro^5);
P_ascenso_BET = n_palas * (sum(Fp_ascenso .* dP_ascenso));
cp_ascenso_BET = P_ascenso_BET / (1.225 * (rpm_ascenso / 60)^3 * Diametro^5);
P_ascenso_final_BET = n_palas * (sum(Fp_ascenso_final .* dP_ascenso_final));
cp_ascenso_final_BET = P_ascenso_final_BET / (rho_crucero * (rpm_ascenso_final / 60)^3 * Diametro^5);
P_high_speed_BET = n_palas * (sum(Fp_high_speed .* dP_high_speed));
cp_high_speed_BET = P_high_speed_BET / (rho_crucero * (rpm_high_speed / 60)^3 * Diametro^5);

% Eficiencia real de la helice
eficiencia_BET_crucero = J_crucero * ct_crucero_BET / cp_crucero_BET;
eficiencia_BET_ascenso = J_ascenso * ct_ascenso_BET / cp_ascenso_BET;
eficiencia_BET_ascenso_final = J_ascenso_final * ct_ascenso_final_BET / cp_ascenso_final_BET;
eficiencia_BET_high_speed = J_high_speed * ct_high_speed_BET / cp_high_speed_BET;

% Valores ascenso helice simulink
rpm_ascenso_vect = linspace(rpm_ascenso, rpm_ascenso_final, 100);
beta_ascenso_vect_val = linspace(0, deg2rad(1.5), 100);
T_ascenso_vect = 288.15 - 0.0065 * linspace(0, h, 100);
a_ascenso_vect = (sqrt(1.4 .* 287 .* T_ascenso_vect));
P_ascenso_vect = 101325 * (1 - 0.0065 * linspace(0, h, 100) ./ 288.15).^(9.81 / (287 * 0.0065));
rho_ascenso_vect = P_ascenso_vect ./ (287 * T_ascenso_vect);
rho_ascenso_vect(1) = 1.225;
v_ascenso_vect = sqrt(2 * W * cos(atan(8.35 / 100) + 0.036336) ./ (rho_ascenso_vect * S * 1.289354127680039 * cos(0.036336))); % 14715 es el valor de la sustentacion al final del despegue
M_ascenso_vect = v_ascenso_vect ./ a_ascenso_vect;
J_ascenso_vect = v_ascenso_vect ./ (Diametro .* rpm_ascenso_vect ./ 60);
Temperaturas_vector = [-20, -10, 0, 10, 20, 30, 40, 50, 60, 70, 80, 90] + 273.15;
mu_vector = [1.61, 1.67, 1.72, 1.76, 1.81, 1.86, 1.91, 1.95, 2.00, 2.05, 2.09, 2.13] * 1e-5;
mu_ascenso_vect = interp1(Temperaturas_vector, mu_vector, T_ascenso_vect);
exit_var = 0;
condicion = "ascenso_vect";
beta_ascenso_vect = zeros([length(v_ascenso_vect), length(r)]);
helix_angle_ascenso_vect = zeros([length(v_ascenso_vect), length(r)]);
alpha_i_ascenso_vect = zeros([length(v_ascenso_vect), length(r)]);
ve_ascenso_vect = zeros([length(v_ascenso_vect), length(r)]);
vr_ascenso_pala_vect = zeros([length(v_ascenso_vect), length(r)]);
M_ascenso_pala_vect = zeros([length(v_ascenso_vect), length(r)]);
AOA_ascenso_vect = zeros([length(v_ascenso_vect), length(r)]);
Re_ascenso_vect = zeros([length(v_ascenso_vect), length(r)]);
cl_ascenso_vect = zeros([length(v_ascenso_vect), length(r)]);
cd_ascenso_vect = zeros([length(v_ascenso_vect), length(r)]);
omega_ascenso_BET_vect = zeros([length(v_ascenso_vect), length(r)]);
dL_ascenso_vect = zeros([length(v_ascenso_vect), length(r)]);
dD_ascenso_vect = zeros([length(v_ascenso_vect), length(r)]);
dT_ascenso_vect = zeros([length(v_ascenso_vect), length(r)]);
dQ_ascenso_vect = zeros([length(v_ascenso_vect), length(r)]);
dP_ascenso_vect = zeros([length(v_ascenso_vect), length(r)]);
P_tip_ascenso_vect = zeros([length(v_ascenso_vect), length(r)]);
F_tip_ascenso_vect = zeros([length(v_ascenso_vect), length(r)]);
P_hub_ascenso_vect = zeros([length(v_ascenso_vect), length(r)]);
F_hub_ascenso_vect = zeros([length(v_ascenso_vect), length(r)]);
Fp_ascenso_vect = zeros([length(v_ascenso_vect), length(r)]);
T_ascenso_vect_BET = zeros([length(v_ascenso_vect), 1]);
ct_ascenso_vect_BET = zeros([length(v_ascenso_vect), 1]);
Q_ascenso_vect_BET = zeros([length(v_ascenso_vect), 1]);
cq_ascenso_vect_BET = zeros([length(v_ascenso_vect), 1]);
P_ascenso_vect_BET = zeros([length(v_ascenso_vect), 1]);
cp_ascenso_vect_BET = zeros([length(v_ascenso_vect), 1]);
eficiencia_BET_ascenso_vect = zeros([length(v_ascenso_vect), 1]);

for i = 1:length(v_ascenso_vect)
    v_ascenso_val = v_ascenso_vect(i);
    rpm_ascenso_val = rpm_ascenso_vect(i);
    J_ascenso_val = J_ascenso_vect(i);
    beta_ascenso_val = beta_ascenso + beta_ascenso_vect_val(i);
    a_ascenso_val = a_ascenso_vect(i);
    M_ascenso_val_vect = M_ascenso_vect(i);
    mu_ascenso_val_vect = mu_ascenso_vect(i);
    rho_ascenso_val = rho_ascenso_vect(i);

    [beta_ascenso_val_vect, helix_angle_ascenso_val, alpha_i_ascenso_val, ve_ascenso_val, vr_ascenso_val_pala, M_ascenso_val_pala, AOA_ascenso_val, Re_ascenso_val, cl_ascenso_val, cd_ascenso_val, omega_ascenso_val_BET] = iter_func(a_ascenso_val, v_ascenso_val, rpm_ascenso_val, r, omega_ascenso_BET, beta_ascenso_val, rho_ascenso_val, mu_ascenso_val_vect, c_y, n_palas, exit_var, M_ascenso_val_vect, condicion);
    beta_ascenso_vect(i,:) = beta_ascenso_val_vect;
    helix_angle_ascenso_vect(i,:) = helix_angle_ascenso_val;
    alpha_i_ascenso_vect(i,:) = alpha_i_ascenso_val;
    ve_ascenso_vect(i,:) = ve_ascenso_val;
    vr_ascenso_pala_vect(i,:) = vr_ascenso_val_pala;
    M_ascenso_pala_vect(i,:) = M_ascenso_val_pala;
    AOA_ascenso_vect(i,:) = AOA_ascenso_val;
    Re_ascenso_vect(i,:) = Re_ascenso_val;
    cl_ascenso_vect(i,:) = cl_ascenso_val;
    cd_ascenso_vect(i,:) = cd_ascenso_val;
    omega_ascenso_BET_vect(i,:) = omega_ascenso_val_BET;

    dL_ascenso_vect(i,:) = (1/2) * rho_ascenso_vect(i) * ve_ascenso_val.^2 .* S_pala .* cl_ascenso_val;
    dD_ascenso_vect(i,:) = (1/2) * rho_ascenso_vect(i) * ve_ascenso_val.^2 .* S_pala .* cd_ascenso_val;
    dT_ascenso_vect(i,:) = dL_ascenso_vect(i,:) .* cos(helix_angle_ascenso_val + alpha_i_ascenso_val) - dD_ascenso_vect(i,:) .* sin(helix_angle_ascenso_val + alpha_i_ascenso_val);
    dQ_ascenso_vect(i,:) = r.*(dL_ascenso_vect(i,:) .* sin(helix_angle_ascenso_val + alpha_i_ascenso_val) + dD_ascenso_vect(i,:) .* cos(helix_angle_ascenso_val + alpha_i_ascenso_val));
    dP_ascenso_vect(i,:) = ((rpm_ascenso_val * 2 * pi / 60) * r).*(dL_ascenso_vect(i,:) .* sin(helix_angle_ascenso_val + alpha_i_ascenso_val) + dD_ascenso_vect(i,:) .* cos(helix_angle_ascenso_val + alpha_i_ascenso_val));
    P_tip_ascenso_vect(i,:) = n_palas * ((Diametro / 2) - r) ./ (2 * r.* sin(helix_angle_ascenso_val));
    F_tip_ascenso_vect(i,:) = (2 / pi) * acos(exp(-P_tip_ascenso_vect(i,:)));
    P_hub_ascenso_vect(i,:) = n_palas * (r - R_hub) ./ (2 * r.* sin(helix_angle_ascenso_val));
    F_hub_ascenso_vect(i,:) = (2 / pi) * acos(exp(-P_hub_ascenso_vect(i,:)));
    Fp_ascenso_vect(i,:) = F_hub_ascenso_vect(i,:) .* F_tip_ascenso_vect(i,:);
    T_ascenso_vect_BET(i,1) = n_palas * (sum(Fp_ascenso_vect(i,:) .* dT_ascenso_vect(i,:)));
    ct_ascenso_vect_BET(i,1) = T_ascenso_vect_BET(i,1) / (rho_ascenso_vect(i) * (rpm_ascenso_val / 60)^2 * Diametro^4);
    Q_ascenso_vect_BET(i,1) = n_palas * (sum(Fp_ascenso_vect(i,:) .* dQ_ascenso_vect(i,:)));
    cq_ascenso_vect_BET(i,1) = Q_ascenso_vect_BET(i,1) / (rho_ascenso_vect(i) * (rpm_ascenso_val / 60)^2 * Diametro^5);
    P_ascenso_vect_BET(i,1) = n_palas * (sum(Fp_ascenso_vect(i,:) .* dP_ascenso_vect(i,:)));
    cp_ascenso_vect_BET(i,1) = P_ascenso_vect_BET(i,1) / (rho_ascenso_vect(i) * (rpm_ascenso_val / 60)^3 * Diametro^5);
    eficiencia_BET_ascenso_vect(i,1) = J_ascenso_vect(i) * ct_ascenso_vect_BET(i,1) / cp_ascenso_vect_BET(i,1);

    i =+ 1;
end
AOA_ascenso_vect_deg = rad2deg(AOA_ascenso_vect);
cd0_ascenso_vect = 0.020;%0.0165; % 0.0135
e_ascenso_vect = (1/(1.02 + 0.2 * cd0_ascenso_vect * pi * AR)) * (1 - (df/b)^2);
Kascenso_vect = (1 / (e_ascenso_vect * pi * AR));
cl_ascenso_vect = 1.289354127680039;
G_ascenso_vect = (16 * linspace(0, h, 100) / b).^2 ./ (1 + (16 * linspace(0, h, 100) / b).^2);
cd_ascenso_vect = cd0_ascenso_vect + G_ascenso_vect .* Kascenso_vect .* cl_ascenso_vect.^2;
D_ascenso_vect = (1/2) .* rho_ascenso_vect .* S .* cd_ascenso_vect .* v_ascenso_vect.^2;
L_ascenso_vect = (1/2) .* rho_ascenso_vect .* S .* cl_ascenso_vect .* v_ascenso_vect.^2;
T_ascenso_vect_necesario = D_ascenso_vect * cos(0.036336) + W * sin(atan(8.35/100) + 0.036336) - L_ascenso_vect * sin(0.036336);

velocidades = ["Velocidades"; transpose(v_ascenso_vect)];
rendimientos2 = ["rendimientos"; eficiencia_BET_ascenso_vect];
Empujes2 = ["Empujes"; T_ascenso_vect_BET];
Potencias2 = ["Potencias"; P_ascenso_vect_BET];
Torques2 = ["Torques"; Q_ascenso_vect_BET];
Empujes_necesarios2 = ["Empuje necesario"; transpose(T_ascenso_vect_necesario)];
Sustentacion_generada = ["Sustentacion_generada"; transpose(L_ascenso_vect)];
Resistencia_generada = ["Resistencia_generada"; transpose(D_ascenso_vect)];
tabla_ascenso = table([velocidades, rendimientos2, Empujes2, Empujes_necesarios2, Potencias2, Torques2, Resistencia_generada, Sustentacion_generada]);

% Contribucion resistiva de la helice
D_helice_despegue = transpose(n_palas * sum(dD_despegue_vect .* sin(helix_angle_despegue_vect + alpha_i_despegue_vect), 2));

% Parametros de resistencia en el despegue inicial (0-vr incluida)
cd0_init = 0.029; % 0.0255
% cd0_init = 0.0255; % sobre 0.025 para motoplaneador en despegue
% se desglosa como cd_landing_gear = 0.006 - 0.012 (0.009) + cd0_clean =
% 0.012-0.015 (0.015) + cd0_flaps = 0.003 - 0.008 (0.005) (apuntes DAS)
%cl_suelo = 0 + (1.942464 - 0) * (linspace(0,99,100)./(100 - 1)).^2;

% El perfil es el HORSTMANN AND QUAST HQ-17 (uno un poco mejor que este) +
% slotted flaps (var_cL = 1.3 cf/c, segun clmax unos 0.7 suman)
cl_suelo = ones([1,length(v_despegue_vect1)]) .* linspace(0.2, 1.1115, 100); % Segun Anderson cl approx 0.1 durante ground roll
L_suelo = (1/2) * (rho_despegue * S .* v_despegue_vect1.^2) .* cl_suelo;
e_1 = (1/(1.02 + 0.2 * cd0_init * pi * AR)) * (1 - (df/b)^2);
K1 = (1 / (e_1 * pi * AR));
h_ala_suelo = 0.93; % m altura del ala al suelo durante ground roll (del Stemme S12)
G = (16 * h_ala_suelo / b)^2 / (1 + (16 * h_ala_suelo / b)^2); % Constante del Anderson, pag 370
D_init_carrera = fric_suelo * (W - L_suelo) + (1/2) * rho_despegue * S * (cd0_init + G * K1 * cl_suelo.^2) .* (v_despegue_vect1.^2);% + D_helice_despegue(1,1:length(v_despegue_vect1)); % Ecuacion del Anderson
T_init_carrera_necesario = D_init_carrera;

% Parametros desde alpha 0 hasta alpha 4 y considerando que se levanta la
% aeronave los 3 ft
% Se levanta el morro 7.601 grados sin ascender a 2 grados por segundo (3.75 segundos) (AOA = 6.101 y gamma = 1.5)
tetha_vr_0ft = linspace(0, deg2rad(6.101 + 1.5), 16);
AOA_vr_0ft = linspace(0,deg2rad(6.101),13);
AOA_vr_0ft = [AOA_vr_0ft, deg2rad(6.101), deg2rad(6.101), deg2rad(6.101)];
gamma_vr_0ft = linspace(deg2rad(0.5), deg2rad(1.5), 3);
gamma_vr_0ft = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, gamma_vr_0ft];
cl_max_LF = ((2.8/0.855 - 1.3) + 0.7) * 0.855;
cl_alpha_0ft = ((cl_max_LF / 0.855 - 0.7) - (1.1115 / 0.855 - 0.7)) / ((13.76 - 0) * pi() / 180);
cl_vtr_0ft = (cl_alpha_0ft * deg2rad(6.101) + (1.1115 / 0.855)) * 0.855;
cl_pendiente = (cl_alpha_0ft * deg2rad(6.101) + (1.1115 / 0.855)) * 0.855;
cl_suelo_vtr_0ft = ones([1,16]) .* [linspace(1.1115, cl_pendiente, 13), cl_pendiente, cl_pendiente, cl_vtr_0ft]; 
L_suelo_vtr_0ft = (1/2) * (rho_despegue * S .* v_rot.^2) .* cl_suelo_vtr_0ft;
h_3ft = 3 * 0.3048; % m altura del obstaculo a superar
h_vector_0_3ft = ones([1,12]) * h_ala_suelo;
h_vector_0_3ft = [h_vector_0_3ft, linspace(h_ala_suelo, h_3ft + h_ala_suelo, 4)];
G_0_3ft = (16 * h_vector_0_3ft / b).^2 ./ (1 + (16 * h_vector_0_3ft / b).^2); % Constante del Anderson, pag 370
D_vtr_carrera_0ft = fric_suelo * (W - L_suelo_vtr_0ft) + (1/2) .* rho_despegue .* S .* (cd0_init + G_0_3ft .* K1 .* cl_suelo_vtr_0ft.^2) .* (v_rot.^2);
T_vtr_necesario_0ft = D_vtr_carrera_0ft .* cos(AOA_vr_0ft) + W * sin(tetha_vr_0ft) - L_suelo_vtr_0ft .* sin(AOA_vr_0ft);

% El avion acelera en vuelo nivelado a 3 ft hasta la velocidad de ascenso
v_3ft = [v_despegue_vect2(1), v_despegue_vect2, v_despegue_vect3(1,2:end)];
cl_3ft = (2 * W ./ (rho_despegue * S * v_3ft.^2));
cl_3ft(1) = cl_vtr_0ft;
AOA_vr_3ft = (cl_3ft/ 0.855 - 0.7 - (1.1115 / 0.855 - 0.7)) ./ cl_alpha_0ft;
gamma_vr_3ft = [linspace(deg2rad(1.5), 0, 2), zeros([1,length(AOA_vr_3ft) - 2])];
tetha_vr_3ft = AOA_vr_3ft + gamma_vr_3ft; % El morro esta levantado 5.5 grados y se vuela nivelado hasta alcanzar la velocidad de ascenso y AOA 0.5 grados(AOA = 4-0.5 y gamma = 1.5-0)
L_suelo_vr_3ft = (1/2) * (rho_despegue * S .* v_3ft.^2) .* cl_3ft;
G_3ft = (16 * (h_3ft + h_ala_suelo) / b).^2 ./ (1 + (16 * (h_3ft + h_ala_suelo) / b).^2); % Constante del Anderson, pag 370
D_vtr_carrera_3ft = (1/2) * rho_despegue * S * (cd0_init + G_3ft * K1 * cl_3ft.^2) .* (v_3ft.^2); % Ecuacion del Anderson
T_vtr_necesario_3ft = D_vtr_carrera_3ft .* cos(AOA_vr_3ft) + W * sin(tetha_vr_3ft) - L_suelo_vr_3ft .* sin(AOA_vr_3ft);

% Luego el avión asciende hasta superar el obstáculo de 15.24 metros
cd0_rot = 0.020;%0.0165; % lo mismo que antes, pero se retrae el tren (apuntes DAS) 
% (supongo 0.015 y 0.005 por motovelero de gran AR, no necesita tanto el flap)
cd0_rot_var = linspace(cd0_init, cd0_rot, 5);
AOA_vr_3_50ft = 0.036336; % Para que en el ascenso W*cos(gamma + AOA) = L * cos(AOA)
gamma_vr_3_50ft = linspace(deg2rad(0), atan(8.35/100), 5); % El morro esta levantado 0.473 grados y se asciende hasta alcanzar los 15.24 metros (2 grados por segundo) (AOA = 0.473 y gamma = 0-4.7731)
v_vertical = 8.35/100 * v_ascenso;
h_3ft_50 = ones([1,5]) * (h_3ft + h_ala_suelo);
iteracion = 5;
segundos_angulo = (rad2deg(atan(8.35/100)) / 2) / 5; % 2 grados por segundo es la velocidad de rotacion
h_obstaculo = 15.24;
while h_3ft_50(end) < h_obstaculo
    h_3ft_50_act = h_3ft_50(end);
    iteracion = iteracion + 1;
    h_3ft_50(1, iteracion) = h_3ft_50_act + v_vertical * segundos_angulo;
end
cd0_rot_var = [cd0_rot_var, ones([1,(length(h_3ft_50) - 5)]) * cd0_rot];
G_3_50ft = (16 * h_3ft_50 / b).^2 ./ (1 + (16 * h_3ft_50 / b).^2); % Constante del Anderson, pag 370
tetha_vr_3_50ft = [gamma_vr_3_50ft + AOA_vr_3_50ft, ones([1,(length(h_3ft_50) - 5)]) * (AOA_vr_3_50ft + atan(8.35/100))];
cl_3_50ft = ((1.1115 / 0.855) + cl_alpha_0ft * AOA_vr_3_50ft) * 0.855;
L_suelo_vr_3_50ft = (1/2) * (rho_despegue * S .* v_ascenso.^2) .* cl_3_50ft;

% Factor de eficiencia de Oswald segun Pastakia
e_3_50ft = (1./(1.02 + 0.2 * cd0_rot_var * pi * AR)) .* (1 - (df/b)^2);
K_3_50ft = (1 ./ (e_3_50ft * pi * AR));
D_vtr_carrera_3_50ft = (1/2) * rho_despegue * S * (cd0_rot_var + G_3_50ft .* K_3_50ft .* cl_3_50ft.^2) .* (v_ascenso.^2);% + D_helice_despegue(end); % Ecuacion del Anderson
T_vtr_necesario_3_50ft = D_vtr_carrera_3_50ft * cos(AOA_vr_3_50ft) + W * sin(tetha_vr_3_50ft) - L_suelo_vr_3_50ft * sin(AOA_vr_3_50ft);

% Resistencia a lo largo del despegue
D_despegue_final = [D_init_carrera, D_vtr_carrera_0ft(1:end), D_vtr_carrera_3ft(2:end), D_vtr_carrera_3_50ft(2:end)];
T_despegue_minimo_necesario = [T_init_carrera_necesario, T_vtr_necesario_0ft(1:end), T_vtr_necesario_3ft(2:end), T_vtr_necesario_3_50ft(2:end)];


% Resistencia ascenso (1 fase unica)
D_inicio_ascenso = D_despegue_final(end);
T_ascenso_necesario = D_inicio_ascenso * cos(AOA_vr_3_50ft) + W * sin(tetha_vr_3_50ft(end)) - L_suelo_vr_3_50ft * sin(AOA_vr_3_50ft); % minimo ascenso de 8.3 %
D_helice_ascenso = n_palas * sum(dD_ascenso .* sin(helix_angle_ascenso + alpha_i_ascenso),2);

% Resistencia de ascenso parte final
cd0_ascenso_fin = 0.020;
e_ascenso_fin = (1/(1.02 + 0.2 * cd0_ascenso_fin * pi * AR)) * (1 - (df/b)^2);
Kascenso_fin = (1 / (e_ascenso_fin * pi * AR));
cl_ascenso_fin = cl_3_50ft;
cd_ascenso_fin = cd0_ascenso_fin + Kascenso_fin * cl_ascenso_fin^2;
L_ascenso_fin = L_suelo_vr_3_50ft; % La sustentacion no varia
v_ascenso_fin = sqrt(2 * L_ascenso_fin / (rho_crucero * S * cl_3_50ft));
D_ascenso_fin = (1/2) * rho_crucero * S * cd_ascenso_fin * v_ascenso_fin^2;
T_ascenso_fin_necesario = D_ascenso_fin * cos(AOA_vr_3_50ft) + W * sin(atan(8.35/100) + AOA_vr_3_50ft) - L_ascenso_fin * sin(AOA_vr_3_50ft);
D_helice_ascenso_fin = n_palas * sum(dD_ascenso_final .* sin(helix_angle_ascenso_final + alpha_i_ascenso_final),2);


% Resistencia crucero
cl_crucero_valor = 2 * W / (rho_crucero * S * v_crucero^2);
cd0_crucero = 0.015; % valor en configuracion limpia (DAS) 
e_crucero = (1/(1.02 + 0.2 * cd0_crucero * pi * AR)) * (1 - (df/b)^2);
K_crucero = (1 / (e_crucero * pi * AR));
D_crucero = (1/2) * rho_crucero * S * v_crucero^2 * (cd0_crucero + K_crucero * cl_crucero_valor^2);
T_crucero_necesario = D_crucero;
D_helice_crucero = n_palas * sum(dD_crucero .* sin(helix_angle_crucero + alpha_i_crucero),2);

% Resistencia high_speed
cl_high_speed_valor = 2 * W / (rho_crucero * S * v_high_speed^2);
cd0_high_speed = 0.015; % valor en configuracion limpia (DAS) (mayor que en crucero) 
e_high_speed = (1/(1.02 + 0.2 * cd0_high_speed * pi * AR)) * (1 - (df/b)^2);
K_high_speed = (1 / (e_high_speed * pi * AR));
D_high_speed = (1/2) * rho_crucero * S * v_high_speed^2 * (cd0_high_speed + K_high_speed * cl_high_speed_valor^2);
T_high_speed_necesario = D_high_speed;
D_helice_high_speed = n_palas * sum(dD_high_speed .* sin(helix_angle_high_speed + alpha_i_high_speed),2);

% Tabla con los valores para ascenso, crucero, máxima velocidad
Condiciones = ["Condiciones"; "Ascenso"; "Ascenso_final"; "Crucero"; "Máxima velocidad"];
rendimientos = ["rendimientos"; eficiencia_BET_ascenso; eficiencia_BET_ascenso_final; eficiencia_BET_crucero; eficiencia_BET_high_speed];
Empujes = ["Empujes"; T_ascenso_BET; T_ascenso_final_BET; T_crucero_BET; T_high_speed_BET];
Potencias = ["Potencias"; P_ascenso_BET; P_ascenso_final_BET; P_crucero_BET; P_high_speed_BET];
Torques = ["Torques"; Q_ascenso_BET; Q_ascenso_final_BET; Q_crucero_BET; Q_high_speed_BET];
Empujes_necesarios = ["Empuje necesario"; T_ascenso_necesario; T_ascenso_fin_necesario; T_crucero_necesario; T_high_speed_necesario];
tabla1 = table([Condiciones, rendimientos, Empujes, Empujes_necesarios, Potencias, Torques]);

% Tabla con los valores para despegue
%velocidades = ["Velocidades"; transpose(v_despegue_vect)];
velocidades = ["Velocidades"; [transpose(v_despegue_vect1); transpose(v_rot * ones([1,16])); transpose(v_3ft(2:end)); transpose(v_ascenso * ones([1, length(h_3ft_50)-1]))]];
rendimientos2 = ["rendimientos"; [eficiencia_BET_despegue(1:100); transpose(eficiencia_BET_despegue(100) * ones([1,16])); eficiencia_BET_despegue(100:end); transpose(eficiencia_BET_despegue(end) * ones([1, length(h_3ft_50)-1]))]];
Empujes2 = ["Empujes"; [T_despegue_BET(1:100); transpose(T_despegue_BET(100) * ones([1,16])); T_despegue_BET(100:end); transpose(T_despegue_BET(end) * ones([1, length(h_3ft_50)-1]))]];
Potencias2 = ["Potencias"; [P_despegue_BET(1:100); transpose(P_despegue_BET(100) * ones([1,16])); P_despegue_BET(100:end); transpose(P_despegue_BET(end) * ones([1, length(h_3ft_50)-1]))]];
Torques2 = ["Torques"; [Q_despegue_BET(1:100); transpose(Q_despegue_BET(100) * ones([1,16])); Q_despegue_BET(100:end); transpose(Q_despegue_BET(end) * ones([1, length(h_3ft_50)-1]))]];
Empujes_necesarios2 = ["Empuje necesario"; transpose(T_despegue_minimo_necesario)];
tabla2 = table([velocidades, rendimientos2, Empujes2, Empujes_necesarios2, Potencias2, Torques2]);

% Parametros helice simulink

J_helice = [J_helice_despegue(1:100), J_helice_despegue(104), J_helice_despegue(101), J_helice_despegue(105), J_helice_despegue(102), J_ascenso_vect(1:24), J_helice_despegue(103), J_ascenso_vect(25:35), J_helice_despegue(106), J_ascenso_vect(36:83), J_helice_despegue(107), J_ascenso_vect(84:end), J_helice_despegue(108), J_crucero, J_high_speed];
ct_helice = [transpose(ct_despegue_BET(1:100)), ct_despegue_BET(104), transpose(ct_despegue_BET(101)), ct_despegue_BET(105), ct_despegue_BET(102), transpose(ct_ascenso_vect_BET(1:24)), ct_despegue_BET(103), transpose(ct_ascenso_vect_BET(25:35)), ct_despegue_BET(106), transpose(ct_ascenso_vect_BET(36:83)), ct_despegue_BET(107), transpose(ct_ascenso_vect_BET(84:end)), ct_despegue_BET(108), ct_crucero_BET, ct_high_speed_BET];
cp_helice = [transpose(cp_despegue_BET(1:100)), cp_despegue_BET(104), transpose(cp_despegue_BET(101)), cp_despegue_BET(105), cp_despegue_BET(102), transpose(cp_ascenso_vect_BET(1:24)), cp_despegue_BET(103), transpose(cp_ascenso_vect_BET(25:35)), cp_despegue_BET(106), transpose(cp_ascenso_vect_BET(36:83)), cp_despegue_BET(107), transpose(cp_ascenso_vect_BET(84:end)), cp_despegue_BET(108), cp_crucero_BET, cp_high_speed_BET];

% Potencias, voltajes e intensidades exigidos por el motor
B = 0.06654; % Nms/rad
km = 2.3558; % Vs/rad
kb = km; % mismo sistema de unidades SI
R = 0.147; % ohmios
Torque_coulomb = 5.3154;
Torque_breakaway = 6;
% Intensidades en Amperios, voltajes en Voltios y potencias en Wattios

% Valores de las curvas para el control del motor y la helice
rho_high_speed = rho_crucero;
rho_ascenso_final = rho_crucero;
rho_ascenso_inicio = rho_despegue;
valores_densidades = [rho_crucero, rho_ascenso_inicio];
valores_RPM = [[rpm_despegue2, rpm_despegue1];
    [rpm_ascenso_final, rpm_ascenso];
    [rpm_ascenso_final, rpm_ascenso];
    [rpm_crucero, rpm_ascenso_final];
    [rpm_high_speed, rpm_ascenso_final]];
valores_velocidades = [0, v_ascenso, v_ascenso_fin, v_crucero, v_high_speed];
valores_velocidades_IAS = [0, v_ascenso_vect(1), v_ascenso_fin * sqrt(rho_crucero / rho_despegue) + 0.01, v_crucero * sqrt(rho_crucero / rho_despegue), v_high_speed * sqrt(rho_crucero / rho_despegue)];

% Valores de las velocidades deseadas para el archivo mat
% Transformo la TAS en IAS
v_despegue_vect_IAS = v_despegue_vect .* sqrt(rho_despegue ./ 1.225);
t_despegue_vect_IAS = linspace(301, 338.22, length(v_despegue_vect_IAS));
v_ascenso_vect_IAS = v_ascenso_vect .* sqrt(rho_ascenso_vect ./ 1.225);
t_ascenso_vect_IAS = linspace(338.22, 1187.9, length(v_ascenso_vect_IAS));
v_crucero_IAS = v_crucero * sqrt(rho_crucero / 1.225);
v_deseadas_piloto = [0, 0, v_despegue_vect_IAS(1:end-1), v_ascenso_vect_IAS, v_crucero_IAS, v_crucero_IAS];
t_deseado_piloto = [0, 299.9, t_despegue_vect_IAS(1:end-1), t_ascenso_vect_IAS, 1197.9, 10000];

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%% Valores para el calculo del combustible de reserva %%%%%%%%%%%%

% Potencia para maxima potencia de crucero continua (v la de high_speed)
T_450 = 288.15 - 0.0065 * 450;
P_450 = 101325 * (1 - 0.0065 * 450 / 288.15)^(9.81/(287.05 * 0.0065));
rho_450 = P_450 / (287.05 * T_450);
a_max_cruise = sqrt(1.4 * 287 * T_450);
M_max_cruise = v_high_speed / a_max_cruise;
rpm_max_cruise = 1680;
J_max_cruise = v_high_speed / (Diametro * rpm_max_cruise / 60);

% Potencia para velocidad de espera (v la de perdida por 1.3)
v_espera = 1.4 * 83.68 / 3.6;
a_espera = sqrt(1.4 * 287 * T_450);
M_espera = v_espera / a_espera;
rpm_espera = 1600;
J_espera = v_espera / (Diametro * rpm_espera / 60);

% Valores max cruise
beta_max_cruise = beta_ascenso + deg2rad(9);
exit_var = 0;
condicion = "max_cruise";
[beta_max_cruise, helix_angle_max_cruise, alpha_i_max_cruise, ve_max_cruise, vr_max_cruise_pala, M_max_cruise_pala, AOA_max_cruise, Re_max_cruise, cl_max_cruise, cd_max_cruise, omega_max_cruise_BET] = iter_func(a_max_cruise, v_high_speed, rpm_max_cruise, r, omega_high_speed_BET, beta_max_cruise, rho_450, mu, c_y, n_palas, exit_var, M_max_cruise, condicion);

% Valores espera
beta_espera = beta_ascenso + deg2rad(0.5);
exit_var = 0;
condicion = "espera";
[beta_espera, helix_angle_espera, alpha_i_espera, ve_espera, vr_espera_pala, M_espera_pala, AOA_espera, Re_espera, cl_espera, cd_espera, omega_espera_BET] = iter_func(a_espera, v_espera, rpm_espera, r, omega_crucero_BET, beta_espera, rho_450, mu, c_y, n_palas, exit_var, M_espera, condicion);


% diferenciales de sustentacion y resistencia generado por cada segmento
dL_max_cruise = (1/2) * rho_450 * ve_max_cruise.^2 .* S_pala .* cl_max_cruise;
dD_max_cruise = (1/2) * rho_450 * ve_max_cruise.^2 .* S_pala .* cd_max_cruise;

dL_espera = (1/2) * rho_450 * ve_espera.^2 .* S_pala .* cl_espera;
dD_espera = (1/2) * rho_450 * ve_espera.^2 .* S_pala .* cd_espera;

% Diferenciales de empuje, torque y potencia de cada segmento
dT_max_cruise = dL_max_cruise .* cos(helix_angle_max_cruise + alpha_i_max_cruise) - dD_max_cruise .* sin(helix_angle_max_cruise + alpha_i_max_cruise);
dQ_max_cruise = r.*(dL_max_cruise .* sin(helix_angle_max_cruise + alpha_i_max_cruise) + dD_max_cruise .* cos(helix_angle_max_cruise + alpha_i_max_cruise));
dP_max_cruise = ((rpm_max_cruise * 2 * pi / 60) * r).*(dL_max_cruise .* sin(helix_angle_max_cruise + alpha_i_max_cruise) + dD_max_cruise .* cos(helix_angle_max_cruise + alpha_i_max_cruise));

dT_espera = dL_espera .* cos(helix_angle_espera + alpha_i_espera) - dD_espera .* sin(helix_angle_espera + alpha_i_espera);
dQ_espera = r.*(dL_espera .* sin(helix_angle_espera + alpha_i_espera) + dD_espera .* cos(helix_angle_espera + alpha_i_espera));
dP_espera = ((rpm_espera * 2 * pi / 60) * r).*(dL_espera .* sin(helix_angle_espera + alpha_i_espera) + dD_espera .* cos(helix_angle_espera + alpha_i_espera));

% Correcciones de perdidas en la punta y en el buje de Prandtl
P_tip_max_cruise = n_palas * ((Diametro / 2) - r) ./ (2 * r.* sin(helix_angle_max_cruise));
F_tip_max_cruise = (2 / pi) * acos(exp(-P_tip_max_cruise));
P_tip_espera = n_palas * ((Diametro / 2) - r) ./ (2 * r.* sin(helix_angle_espera));
F_tip_espera = (2 / pi) * acos(exp(-P_tip_espera));

P_hub_max_cruise = n_palas * (r - R_hub) ./ (2 * r.* sin(helix_angle_max_cruise));
F_hub_max_cruise = (2 / pi) * acos(exp(-P_hub_max_cruise));
P_hub_espera = n_palas * (r - R_hub) ./ (2 * r.* sin(helix_angle_espera));
F_hub_espera = (2 / pi) * acos(exp(-P_hub_espera));

Fp_max_cruise = F_hub_max_cruise .* F_tip_max_cruise;
Fp_espera = F_hub_espera .* F_tip_espera;

% Empujes, torques, potencias y sus coeficientes demandadas por la hélice al motor
T_max_cruise_BET = n_palas * (sum(Fp_max_cruise .* dT_max_cruise));
ct_max_cruise_BET = T_max_cruise_BET / (rho_450 * (rpm_max_cruise / 60)^2 * Diametro^4);
T_espera_BET = n_palas * (sum(Fp_espera .* dT_espera));
ct_espera_BET = T_espera_BET / (rho_450 * (rpm_espera / 60)^2 * Diametro^4);

Q_max_cruise_BET = n_palas * (sum(Fp_max_cruise .* dQ_max_cruise));
cq_max_cruise_BET = Q_max_cruise_BET / (rho_450 * (rpm_max_cruise / 60)^2 * Diametro^5);
Q_espera_BET = n_palas * (sum(Fp_espera .* dQ_espera));
cq_espera_BET = Q_espera_BET / (rho_450 * (rpm_espera / 60)^2 * Diametro^5);

P_max_cruise_BET = n_palas * (sum(Fp_max_cruise .* dP_max_cruise));
cp_max_cruise_BET = P_max_cruise_BET / (rho_450 * (rpm_max_cruise / 60)^3 * Diametro^5);
P_espera_BET = n_palas * (sum(Fp_espera .* dP_espera));
cp_espera_BET = P_espera_BET / (rho_450 * (rpm_espera / 60)^3 * Diametro^5);

% Eficiencia real de la helice
eficiencia_BET_max_cruise = J_max_cruise * ct_max_cruise_BET / cp_max_cruise_BET;
eficiencia_BET_espera = J_espera * ct_espera_BET / cp_espera_BET;

% Resistencia de potencia maxima de crucero continua
cl_max_cruise_valor = 2 * W / (rho_450 * S * v_high_speed^2);
cd0_max_cruise = 0.015; % valor en configuracion limpia (DAS) (mayor que en crucero) 
e_max_cruise = (1/(1.02 + 0.2 * cd0_max_cruise * pi * AR)) * (1 - (df/b)^2);
K_max_cruise = (1 / (e_max_cruise * pi * AR));
D_max_cruise = (1/2) * rho_450 * S * v_high_speed^2 * (cd0_max_cruise + K_max_cruise * cl_max_cruise_valor^2);% + n_palas * sum(dD_max_cruise .* sin(helix_angle_max_cruise + alpha_i_max_cruise),2);
T_max_cruise_necesario = D_max_cruise;

% Potencia consumida por el motor en potencia maxima de crucero continua
I_max_cruise = (B * (rpm_max_cruise * 2 * pi / 60) + Q_max_cruise_BET + Torque_coulomb) / km;
V_max_cruise = R * I_max_cruise + kb * (rpm_max_cruise * 2 * pi / 60);
P_max_cruise = I_max_cruise * V_max_cruise;

% Resistencia de velocidad de espera continua
cl_espera_valor = 2 * W / (rho_450 * S * v_espera^2);
cd0_espera = 0.015; % valor en configuracion limpia (DAS) 
e_espera = (1/(1.02 + 0.2 * cd0_espera * pi * AR)) * (1 - (df/b)^2);
K_espera = (1 / (e_espera * pi * AR));
D_espera = (1/2) * rho_450 * S * v_espera^2 * (cd0_espera + K_espera * cl_espera_valor^2);% + n_palas * sum(dD_espera .* sin(helix_angle_espera + alpha_i_espera),2);
T_espera_necesario = D_espera;

I_espera = (B * (rpm_espera * 2 * pi / 60) + Q_espera_BET + Torque_coulomb) / km;
V_espera = R * I_espera + kb * (rpm_espera * 2 * pi / 60);
P_espera = I_espera * V_espera;

% Bandera
v_L_D_max = sqrt(2 * W / (rho_despegue * S * sqrt(cd0_crucero / K_crucero))); % m/s
rpm_bandera = 0;
a_bandera = v_L_D_max / sqrt(1.4 * 287.05 * 288.15);
beta_bandera = beta_ascenso + deg2rad(-12.75); % -12.75
exit_var = 0;
condicion = "bandera";
[beta_bandera, helix_angle_bandera, alpha_i_bandera, ve_bandera, vr_bandera_pala, M_bandera_pala, AOA_bandera, Re_bandera, cl_bandera, cd_bandera, omega_bandera_BET] = iter_func(a_bandera, v_L_D_max, rpm_bandera, r, omega_crucero_BET, beta_bandera, rho_despegue, mu, c_y, n_palas, exit_var, M_espera, condicion);
dD_bandera = (1/2) * rho_despegue * ve_bandera.^2 .* S_pala .* cd_bandera;
D_bandera = n_palas * sum(dD_bandera .* sin(helix_angle_bandera + alpha_i_bandera),2);
var_cd_bandera = D_bandera / (1/2 * rho_despegue * S * v_L_D_max^2);