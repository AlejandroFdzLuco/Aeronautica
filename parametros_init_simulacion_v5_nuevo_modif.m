run("calculos_nuevo_modif.m")
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%% Bateria equivalente %%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
SOC_dat_05C = 1 - [0.00000 0.02423 0.07431 0.12439 0.17932 0.23748 0.28918 0.34410 0.40065 0.46688 0.51535 0.56704 0.61874 0.66721 0.71405 0.75606 0.81583 0.87561 0.92407 0.95477 0.97577 0.98708 0.99677 0.99877 1.00000];
V_dat_05C = [4.21581 4.14465 4.06930 4.01070 3.95209 3.89349 3.84326 3.79302 3.74698 3.70512 3.67163 3.65070 3.62977 3.61721 3.59209 3.57116 3.54605 3.50419 3.45814 3.40372 3.34512 3.25721 3.16930 3.03535 2.70047];
SOC_dat_1C = 1 - [0.0000 0.00992 0.02935 0.05039 0.08274 0.12156 0.16360 0.20726 0.25577 0.29942 0.34307 0.38510 0.43198 0.49017 0.54675 0.61140 0.68413 0.74231 0.79888 0.85059 0.88940 0.92337 0.94119 0.96388 0.97528 0.98027 0.98687 0.99022];
V_dat_1C = [4.19441 4.14406 4.09371 4.05175 4.00559 3.95944 3.91329 3.87552 3.82517 3.78741 3.74965 3.72028 3.68671 3.64895 3.61538 3.58182 3.54406 3.51469 3.48951 3.47273 3.43497 3.38462 3.33007 3.25035 3.14545 2.98601 2.83497 2.70070];
SOC_dat_2C = 1 - [0.000 0.00352 0.01809 0.03914 0.06179 0.09738 0.15397 0.20732 0.26232 0.31891 0.38357 0.43853 0.50157 0.56136 0.61146 0.65994 0.71167 0.77310 0.82804 0.86684 0.90242 0.92670 0.94452 0.95750 0.96727 0.97542 0.98036 0.98528 0.98695];
V_dat_2C = [4.18693,4.17093,4.13230,4.08509,4.04216,3.99065,3.93056,3.88763,3.81037,3.75886,3.71163,3.67730,3.63437,3.60861,3.59574,3.56998,3.53563,3.49272,3.47125,3.44121,3.39828,3.34677,3.29096,3.23086,3.14072,3.05058,2.95185,2.86600,2.80591];

SOC_dat_25_05C = 1 - [0.00000 0.00551 0.03565 0.10278 0.15756 0.20549 0.25479 0.31095 0.39720 0.46701 0.55460 0.64082 0.71610 0.78728 0.85024 0.89816 0.93102 0.95571 0.97081 0.98321 0.99013 0.99154 0.99572 1.0];
V_dat_25_05C = [4.20000 4.16348 4.11966 4.03202 3.97116 3.92734 3.87378 3.81049 3.74232 3.70581 3.66685 3.63034 3.59625 3.55487 3.51592 3.48427 3.45019 3.39419 3.33820 3.25787 3.18483 3.13858 3.07285 3.01685];
SOC_dat_0_05C = 1 - [0.000 0.02206 0.05085 0.09742 0.16042 0.21931 0.27272 0.33845 0.40827 0.46713 0.54379 0.61768 0.68202 0.73677 0.79427 0.82030 0.84087 0.85461 0.86561 0.86841 0.87396 0.88087 0.88088 1.0];
V_dat_0_05C = [4.08558 4.03446 3.98090 3.92247 3.85431 3.79101 3.73745 3.67416 3.62060 3.58895 3.54270 3.51835 3.47940 3.45019 3.40393 3.36985 3.32116 3.26760 3.20918 3.15075 3.08258 3.01199 2.7 2.7];
SOC_dat_menos_10_05C = 1 - [0.00000, 0.00532, 0.00638, 0.00957, 0.02553, 0.04894, 0.07872, 0.10745, 0.13511, 0.16064, 0.19468, 0.22234, 0.25213, 0.27979, 0.30957, 0.33936, 0.36915, 0.39894, 0.42553, 0.45745, 0.49362, 0.52447, 0.55532, 0.59043, 0.61809, 0.64681, 0.67340, 0.70213, 0.72660, 0.74894, 0.77021, 0.78830, 0.80106, 0.81489, 0.82128, 0.83298, 1.0];
V_dat_menos_10_05C = [3.90471, 3.90428, 3.84412, 3.77914, 3.75508, 3.74064, 3.72380, 3.69973, 3.67567, 3.65401, 3.62513, 3.59626, 3.56497, 3.53850, 3.50722, 3.47834, 3.45187, 3.42781, 3.40856, 3.38209, 3.35802, 3.33636, 3.30989, 3.29064, 3.27139, 3.24973, 3.22326, 3.19439, 3.17032, 3.12701, 3.09091, 3.04519, 2.98021, 2.91765, 2.86230, 2.70588, 2.7];

SOC = [0.0 0.01 0.02 0.03 0.04 0.05 0.06 0.07 0.08 0.09 0.1 0.11 0.12 0.13 0.14 0.15 0.16 0.17 0.18 0.19 0.2 0.21 0.22 0.23 0.24 0.25 0.26 0.27 0.28 0.29 0.3 0.31 0.32 0.33 0.34 0.35 0.36 0.37 0.38 0.39 0.4 0.41 0.42 0.43 0.44 0.45 0.46 0.47 0.48 0.49 0.5 0.51 0.52 0.53 0.54 0.55 0.56 0.57 0.58 0.59 0.6 0.61 0.62 0.63 0.64 0.65 0.66 0.67 0.68 0.69 0.7 0.71 0.72 0.73 0.74 0.75 0.76 0.77 0.78 0.79 0.8 0.81 0.82 0.83 0.84 0.85 0.86 0.87 0.88 0.89 0.9 0.91 0.92 0.93 0.94 0.95 0.96 0.97 0.98 0.99 1]; % State of Charge
for indice = 3:length(SOC)
    R0_25(indice - 2) = (interp1(SOC_dat_05C, V_dat_05C, SOC(indice)) - interp1(SOC_dat_2C, V_dat_2C, SOC(indice))) / (2 * 75 - 0.5 * 75); % R0_25(indice - 2) = (interp1(SOC_dat_05C, V_dat_05C, SOC(indice)) - interp1(SOC_dat_2C, V_dat_2C, SOC(indice))) / (2 * 87 - 0.5 * 87);
    V1_25(indice - 2) = interp1(SOC_dat_05C, V_dat_05C, SOC(indice));
    SOC_25(indice - 2) = SOC(indice);
end
V0 = V1_25 + (0.5 * 75 * R0_25);

for indice = 3:length(SOC)
    R_0(indice - 2) = (V0(indice - 2) - interp1(SOC_dat_0_05C, V_dat_0_05C, SOC(indice))) / (75 * 0.5);%R_0(indice - 2) = (V0(indice - 2) - interp1(SOC_dat_0_05C, V_dat_0_05C, SOC(indice))) / (87 * 0.5);
    R_menos_10(indice - 2) = (V0(indice - 2) - interp1(SOC_dat_menos_10_05C, V_dat_menos_10_05C, SOC(indice))) / (75 * 0.5);
end
R0 = [transpose(R_menos_10), transpose(R_0), transpose(R0_25)];

V0 = [transpose(V0), transpose(V0), transpose(V0)];
V0 = N_celdas_serie * V0;
R0 = (N_celdas_serie/N_celdas_paralelo) * R0;
V_cut = N_celdas_serie * [2.7 Inf];
Q = N_celdas_paralelo * 75; % capacidad equivalente Ah
dV0 = [0 -2.002 -2.6261 -2.9216 -3.1236 -3.3257 -3.5223 -3.7133 -3.9044 -4.2968 -4.7603 -5.2239 -5.6645 -6.0494 -6.4343 -6.8192 -7.2041 -7.3674 -7.2786 -7.1898 -7.101 -7.1198 -7.4721 -7.8245 -8.1769 -8.5292 -8.8816 -9.2733 -9.5616 -9.7015 -9.8414 -9.9678 -10.0299 -10.0919 -10.154 -10.216 -10.2781 -10.3402 -10.4448 -10.5636 -10.6824 -10.8012 -10.9056 -10.9361 -10.9667 -10.9972 -11.0226 -11.0377 -11.0527 -11.0678 -11.0979 -11.1585 -11.2191 -11.2797 -11.3402 -11.3884 -11.4143 -11.4403 -11.4662 -11.4921 -11.5332 -11.5611 -11.5848 -11.6085 -11.6323 -11.6445 -11.6495 -11.6545 -11.6594 -11.6644 -11.6693 -11.6918 -11.7308 -11.7699 -11.8089 -11.848 -11.8797 -11.8797 -11.8797 -11.8797 -11.8872 -11.8994 -11.9116 -11.9238 -11.9426 -11.968 -11.9934 -12.0155 -12.0345 -12.0535 -12.0755 -12.0979]; % Cambio en el voltaje de circuito abierto equivalente porcentaje
dQ = [0 -0.361 -0.474 -0.527 -0.564 -0.6 -0.635 -0.67 -0.704 -0.775 -0.859 -0.942 -1.031 -1.128 -1.225 -1.322 -1.419 -1.461 -1.438 -1.416 -1.393 -1.398 -1.487 -1.576 -1.665 -1.754 -1.843 -1.942 -2.042 -2.141 -2.241 -2.331 -2.376 -2.42 -2.464 -2.508 -2.553 -2.597 -2.671 -2.756 -2.841 -2.926 -3 -3.048 -3.096 -3.144 -3.184 -3.208 -3.231 -3.255 -3.302 -3.398 -3.493 -3.588 -3.683 -3.759 -3.8 -3.841 -3.881 -3.922 -3.987 -4.061 -4.135 -4.21 -4.284 -4.323 -4.338 -4.354 -4.369 -4.385 -4.4 -4.47 -4.593 -4.715 -4.837 -4.96 -5.071 -5.071 -5.071 -5.071 -5.099 -5.145 -5.191 -5.237 -5.307 -5.403 -5.499 -5.582 -5.653 -5.725 -5.807 -5.892]; % Cambio en la capacidad equivalente en porcentaje
Qeol = 0.8 * Q; % la capacidad de fin de vida de una bateria es cuando 
% alcanza el 80% de su capacidad nominal
R1 = 1.5 * R0; % Se observa en el articulo
R1eol = 2 * R1; % En el articulo

T_bateria = [-10 0 25]; 
cp_bateria = 1000; % J/(kg K) del articulo de EHU
SOC_datos = [0, .1, .25, .5, .75, .9, 1];
Thermal_mass = N_celdas_serie * N_celdas_paralelo * cp_bateria * 1.58;% Masa térmica equivalente J/K de la bateria de base de matlab
tau_datos = [20 36 39; 31 45 39; 109 105 61; 36 29 26; 59 77 67; 40 33 29; 25 39 33]; % Dinamica de carga, constante de tiempos
tau = zeros([length(SOC(3:end)), length(T_bateria)]);
for indice = 1:length(T_bateria)
    
    tau(:, indice) = interp1(SOC_datos, tau_datos(:,indice), SOC(3:end));
    
end

R0eol = R0 * 2; % Asumo que la resistencia al final de vida ha crecido un 100% (artículo)

% Dinamica termica
v_bateria = [v_despegue_vect(1:end-1), v_ascenso]; % Vector de velocidades del aire m/s
Temperaturas_vector = [-20, -10, 0, 10, 20, 30, 40, 50, 60, 70, 80, 90];
mu_vector = [1.61, 1.67, 1.72, 1.76, 1.81, 1.86, 1.91, 1.95, 2.00, 2.05, 2.09, 2.13] * 1e-5;
Temperaturas_bateria_pared = Temperaturas_vector(1:9);
%rho_en_despegue = ones([1, length(v_despegue_vect(1:end-1))]) * rho_despegue; % kg/m3
%rho_aire = [rho_en_despegue, rho_despegue];
% La viscosidad varia poco con la presion, mucho con la temperatura
Temperatura_crucero = 288.15 - 0.0065 * h - 273.15; % ºC
%mu_despegue = ones([1, length(v_despegue_vect(1:end-1))]) * 1.785e-5; % viscosidad dinamica a 15ºC
%mu_aire = [mu_despegue, 1.785e-5]; % Ns/m2
cp_aire = 1007; % J/(kg K)
k_aire = 0.026; % W/(m K)
k_aire_simulink = [0.02211, 0.02288, 0.02364, 0.02439, 0.02514, 0.02588, 0.02662, 0.02735, 0.02808, 0.02881, 0.02953, 0.03024];

% Bus de 305 V y la peor condicion son 55000 W
T_peor_dia = 50 - 40;
rho_peor_dia = 101325 / (287.05 * (40 + 273.15));
I_bateria_max = (P_max_bat / (0.98 * 0.98)) / 305;
P_calor = I_bateria_max^2 * (0.0012 + 0.0018); % Por celda asumiendo la 
% celda degradada
alto_celda = 0.265; % m
ancho_celda = 0.268; % m
espesor_celda = 0.0116; % m
Area_celda = (alto_celda * ancho_celda + alto_celda * espesor_celda + ancho_celda * espesor_celda) * 2; % m^2
Area_celda_aire = alto_celda * ancho_celda * 2;
h_necesario_bat = P_calor / (Area_celda_aire * (T_peor_dia));

% Determinado el h necesario, calculo el flujo de aire que debe pasar
% Yunus Cengel: Heat and Mass Transfer: Fundamentals and Applications e
% Incropera

var_T_aire = 8; % Se permite que el aire se caliente 8 grados
L_celda = 5e-3; % m espacio entre celdas en serie
flujo_aire_bat = P_calor * N_celdas_serie * N_celdas_paralelo / (cp_aire * var_T_aire);
v_req_refrigeracion_bat = flujo_aire_bat / (rho_peor_dia * (L_celda * ancho_celda) * N_celdas_serie * N_celdas_paralelo);

% Ahora tengo que calcular el coeficiente de conveccion que tendre en cada
% instante

A_NACA_A_entrada = v_high_speed / 20; % Relacion areas toma NACA para vmax de 20 m/s en high_speed
var_P_aire = (1/2) * rho_peor_dia * (v_bateria * 1/A_NACA_A_entrada).^2 * 0.85; % ese 0.85 de eficiencia tomas NACA
Diam_h_bat = 4 * L_celda * ancho_celda / (2 * (L_celda + ancho_celda));
hueco = ancho_celda / L_celda;
if hueco > 8
    friccion_bat_coef = 96;
end
v_entre_celdas = var_P_aire ./ ((friccion_bat_coef * interp1(Temperaturas_vector, mu_vector, 40) / (rho_peor_dia * Diam_h_bat)) * (alto_celda / Diam_h_bat) * (rho_peor_dia / 2)); 
Re_bat = v_entre_celdas * rho_peor_dia * Diam_h_bat / interp1(Temperaturas_vector, mu_vector, 40);
Pr_bat = interp1(Temperaturas_vector, mu_vector, 40) .* cp_aire ./ k_aire;
% Se asume que la diferencia de viscosidades es negligible
for iteracion = 1:length(Re_bat)
    Re_estimacion = Re_bat(iteracion);
    v_estimacion = v_entre_celdas(iteracion);
    error = 2;
    while error > 1
    if Re_estimacion >= 10000
        f = 0.184 * Re_estimacion^(-0.2);
        Nu_bat(iteracion) = 0.023 * Re_estimacion^0.8 * Pr_bat^0.4; % Dittus-Boelter
    elseif Re_estimacion >=3000
        f = (0.790 * log(Re_estimacion) - 1.64)^(-2);
        Nu_bat(iteracion) = ((f/8) * (Re_estimacion - 1000) * Pr_bat) / (1 + 12.7 * (f/8)^(1/2) * (Pr_bat^(2/3) - 1)); %Gnielinsky
    elseif Re_estimacion >= 0
        Gz = Re_estimacion * Pr_bat * Diam_h_bat / alto_celda;
        f = friccion_bat_coef * interp1(Temperaturas_vector, mu_vector, 40) / (rho_peor_dia * Diam_h_bat * v_estimacion);
        Nu_bat(iteracion) = 1.86 * Gz^(1/3);
    end
    v_nueva = sqrt(var_P_aire(iteracion) / (f * (alto_celda / Diam_h_bat) * (rho_peor_dia / 2)));
    Re_nuevo = v_nueva * rho_peor_dia * Diam_h_bat / interp1(Temperaturas_vector, mu_vector, 40);
    error = Re_estimacion - Re_nuevo;
    Re_estimacion = Re_nuevo;
    v_estimacion = v_nueva;
    end
    if Re_estimacion >= 10000
        f = 0.184 * Re_estimacion^(-0.2);
        Nu_bat(iteracion) = 0.023 * Re_estimacion^0.8 * Pr_bat^0.4; % Dittus-Boelter
    elseif Re_estimacion >=3000
        f = (0.790 * log(Re_estimacion) - 1.64)^(-2);
        Nu_bat(iteracion) = ((f/8) * (Re_estimacion - 1000) * Pr_bat) / (1 + 12.7 * (f/8)^(1/2) * (Pr_bat^(2/3) - 1)); %Gnielinsky
    elseif Re_estimacion >= 0
        Gz = Re_estimacion * Pr_bat * Diam_h_bat / alto_celda;
        f = friccion_bat_coef * interp1(Temperaturas_vector, mu_vector, 40) / (rho_peor_dia * Diam_h_bat * v_estimacion);
        Nu_bat(iteracion) = 1.86 * Gz^(1/3);
    end
    v_nueva = sqrt(var_P_aire(iteracion) / (f * (alto_celda / Diam_h_bat) * (rho_peor_dia / 2)));
    Re_nuevo = v_nueva * rho_peor_dia * Diam_h_bat / interp1(Temperaturas_vector, mu_vector, 40);
    v_entre_celdas(iteracion) = v_nueva;
    Re_bat(iteracion) = Re_nuevo;
end
h_real_bat = Nu_bat * k_aire / Diam_h_bat;
long_carac = alto_celda * ancho_celda * espesor_celda / Area_celda_aire;
k_aluminio = 218; % W/(m K)
k_celda = 0.6; % W/(m K) paper de EHU
Biot = long_carac * h_real_bat / k_celda;
As = Area_celda_aire * N_celdas_serie * N_celdas_paralelo;
Tf_aire = 288.15; % El aire esta a 15ºC de normal

% Para la peor situacion, se calcula el ritmo de aumento de la temperatura
% de la bateria durante 237 segundos de arranque (sin cowl flaps)
ritmo_cambio_T_arranque = P_calor / (Thermal_mass / (N_celdas_serie * N_celdas_paralelo)); % ºC/s
var_T_arranque = ritmo_cambio_T_arranque * 237; % La variacion de temperatura por 
% celda en el arranque en las peores condiciones (la bateria alcanzaria 
% menos de los 57ºC, se necesitan cowl flaps)
flujo_aire_ascenso_bateria = rho_peor_dia * v_entre_celdas(end) * ancho_celda * L_celda;
I_bateria_ascenso = ((P_ascenso_bat + P_ascenso_final_bat)/2 / (0.98 * 0.98)) / 305;
P_calor_ascenso = I_bateria_ascenso^2 * (0.0015 + 0.0020); % Por celda asumiendo la 
% celda degradada
var_T_aire_ascenso_bateria = P_calor_ascenso / (flujo_aire_ascenso_bateria * cp_aire);
T_altitud_intermedia = (273.15 + 40) - 0.0065 * (h/2);
ritmo_cambio_T_ascenso = (P_calor_ascenso - h_real_bat(end) * Area_celda_aire * (T_peor_dia + 6 - var_T_aire_ascenso_bateria + (313.15 - T_altitud_intermedia))) / (Thermal_mass / (N_celdas_serie * N_celdas_paralelo));
var_T_ascenso = ritmo_cambio_T_ascenso * 850; % -8.9 ºC  (no habría ya
% problema y se completaría la fase

% Elaboracion de las tablas de datos %
v_vector_tablas = 0:0.1:v_high_speed;
vector_rho_bateria = linspace(rho_crucero, rho_despegue, 200);
% Temperatura de pelicula de 40ºC y valores del Cengel
mu_valor_simulink = 1.918e-5; % Pa s
k_aire_valor_simulink = 0.02662; % W / (m K)
cp_aire_valor_simulink = 1007; % J/(kg K)

for iteracion = 1:length(v_vector_tablas)
    for iteracion2 = 1:length(vector_rho_bateria)

        var_P_aire = (1/2) * vector_rho_bateria(iteracion2) * (v_vector_tablas(iteracion) * 1/A_NACA_A_entrada).^2 * 0.85; % ese 0.85 de eficiencia tomas NACA
        v_entre_celdas = var_P_aire ./ ((friccion_bat_coef * mu_valor_simulink / (vector_rho_bateria(iteracion2) * Diam_h_bat)) * (alto_celda / Diam_h_bat) * (vector_rho_bateria(iteracion2) / 2)); 
        Re_tabla(iteracion, iteracion2) = v_entre_celdas * vector_rho_bateria(iteracion2) * Diam_h_bat / mu_valor_simulink;
        Pr_bat = mu_valor_simulink .* cp_aire_valor_simulink ./ k_aire_valor_simulink;
        
        Re_estimacion = Re_tabla(iteracion, iteracion2);
        v_estimacion = v_entre_celdas;
        error = 2;
        while error > 1
            if Re_estimacion >= 10000
                f = 0.184 * Re_estimacion^(-0.2);
               
            elseif Re_estimacion >=3000
                f = (0.790 * log(Re_estimacion) - 1.64)^(-2);
                
            elseif Re_estimacion >= 0
                
                f = friccion_bat_coef * mu_valor_simulink / (vector_rho_bateria(iteracion2) * Diam_h_bat * v_estimacion);
                
            end
            v_nueva = sqrt(var_P_aire / (f * (alto_celda / Diam_h_bat) * (vector_rho_bateria(iteracion2) / 2)));
            Re_nuevo = v_nueva * vector_rho_bateria(iteracion2) * Diam_h_bat / mu_valor_simulink;
            error = Re_estimacion - Re_nuevo;
            Re_estimacion = Re_nuevo;
            v_estimacion = v_nueva;
        end
        
        v_nueva_tabla(iteracion, iteracion2) = sqrt(var_P_aire / (f * (alto_celda / Diam_h_bat) * (vector_rho_bateria(iteracion2) / 2)));
        Re_nuevo = v_nueva * vector_rho_bateria(iteracion2) * Diam_h_bat / mu_valor_simulink;
        Re_tabla(iteracion, iteracion2) = Re_nuevo;
    end
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%% Pila combustible %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

var_Temperatura = [72, 77, 50, 53, 68, 73, 72, 76, 72, 76, 69, 73];
T_pila = var_Temperatura + 273.15; % K
t_pila = T_pila / 1000;
hO2 = 31.32234 * t_pila - 20.23531 * t_pila.^2/2 + 57.86644 * t_pila.^3/3 - 36.50624 * t_pila.^4/4 + 0.007374./t_pila - 8.903471 + 0.0 - 0.0; % kJ/mol, h0(298.15) = 0
sO2 = 31.32234 * log(t_pila) - 20.23531 * t_pila + 57.86644 * t_pila.^2/2 - 36.50624 * t_pila.^3/3 + 0.007374./(2 * t_pila.^2) + 246.7945; % J/mol
cpO2 = 31.32234 - 20.23531 * t_pila + 57.86644 * t_pila.^2 - 36.50624 * t_pila.^3 - 0.007374./t_pila.^2; % kJ/mol
hH2 = 33.066178 * t_pila - 11.363417 * t_pila.^2/2 + 11.432816 * t_pila.^3/3 - 2.772874 * t_pila.^4/4 + 0.158558./t_pila - 9.980797 + 0.0 - 0.0; % kJ/mol, hH(298.15) = 0
sH2 = 33.066178 * log(t_pila) - 11.363417 * t_pila + 11.432816 * t_pila.^2/2 - 2.772874 * t_pila.^3/3 + 0.158558./(2 * t_pila.^2) + 172.707974; % J/mol
cpH2 = 33.066178 - 11.363417 * t_pila + 11.432816 * t_pila.^2 - 2.772874 * t_pila.^3 - 0.158558./t_pila.^2; % kJ/mol
hH2O = -203.6060 * t_pila + 1523.290 * t_pila.^2/2 - 3196.413 * t_pila.^3/3 + 2474.455 * t_pila.^4/4 - 3.855326./t_pila - 256.5478 + 285.8304 - 285.8; % kJ/mol, hH20(298.15) = -285.8 kJ/mol
sH2O = -203.6060 * log(t_pila) + 1523.290 * t_pila - 3196.413 * t_pila.^2/2 + 2474.455 * t_pila.^3/3 - 3.855326./(2 * t_pila.^2) - 488.7163; % J/mol
cpH2O = -203.6060 + 1523.290 * t_pila - 3196.413 * t_pila.^2 + 2474.455 * t_pila.^3 + 3.855326./t_pila.^2; % kJ/mol
var_h = hH2O - hH2 - (1/2) * hO2;
num_avogadro = 6.02214076e23; % moleculas
carga_electron = 1.6022e-19; % Coulomb
Faraday = num_avogadro * carga_electron; % culombios/mol
N_electron = 2; % numero electrones en la reaccion
Eh = - var_h / (N_electron * Faraday) * 1000; % voltaje reversible ideal (V)
var_s = sH2O - sH2 - (1/2) * sO2;
P_stack = [1.802, 1.801, 1.838, 1.833, 1.808, 1.803, 1.802, 1.801, 1.803, 1.802, 1.804, 1.802]; % presion del stack en bar absolutos
R = 8.3144621; % J/molK
% Humedad relativa deseada en cada fase
RH2 = 0.88; % Humedad relativa del 88%
RO2 = 0.98; % Humedad relativa del 98%
PH2O = 2; % bar
xO2 = 0.2095; % fraccion molar O2 en aire
Psat = 0.01 * 10.^(-1.69e-10 * T_pila.^4 + 3.85e-7 * T_pila.^3 - 3.39e-4 * T_pila.^2 + 0.143 * T_pila - 20.92); % presion de saturacion del agua bar
PO2 = xO2 * (P_stack - RO2 * Psat); % bar, RO2 * Psat es la Pv_cat
PH2 = P_stack; % bar
Er = - ((var_h * 1000) - T_pila .* var_s) / (N_electron * Faraday) + ((R*T_pila) / (N_electron * Faraday)) .* (log(PH2 / 1.01325) + 0.5 * log(PO2 / 1.01325)); % Voltaje Nernst V
eficiencia_i = Er ./ Eh; % Eficiencia termodinamica ideal

% Perdidas
% Perdidas activacion
na = 2; % numero de moles de electrones liberados en el anodo por mol de hidrogeno 
nc = 4; % numero de moles de electrones capturados en el catodo por mol de oxigeno 
i0 = 1e-4; % valor estandar de referencias, densidad de corriente de intercambio A/cm2
i = [ipmax_T, ipmax_Tmax, ipd_T, ipd_Tmax, ipd_ascenso_T, ipd_ascenso_Tmax, ipd_ascenso_final_T, ipd_ascenso_final_Tmax, ipd_recarga_T, ipd_recarga_Tmax, ipd_high_speed_T, ipd_high_speed_Tmax]; % densidad de corriente de la pila A/cm2
i_max = 2.2; % densidad de corriente que causa una caida de voltaje precipitada A/cm2
c1 = 10;
v0 = 0.279 - 8.5e-4 * (T_pila-298.15) + ((R*T_pila) / (N_electron * Faraday)) .* (log((PH2 - Psat) / 1.01325) + 0.5 * log(0.1173 * (PH2 - Psat) / 1.01325)); % V
va = (-1.618e-5 * T_pila + 1.618e-2) .* (PO2 / 0.1173 + Psat).^2 + (1.8e-4 * T_pila - 0.166) .* (PO2 / 0.1173 + Psat) + (-5.8e-4 * T_pila + 0.5736); % V
V_act = v0 + va .* (1 - exp(-c1 * i)); % perdidas de voltaje por la activacion V

% Perdidas ohmicas
RHm = (RH2 + RO2) / 2; % Humedad relativa membrana

% Masas moleculares
MO2 = 32e-3; % kg/mol
MH2 = 2.016e-3; % kg/mol
MN2 = 28e-3; % kg/mol
Mw = 18.02e-3; % kg/mol la del vapor de agua

% Humedades relativas
a_anodo = RH2; 
a_catodo = RO2; 
a_membrana = (a_anodo + a_catodo) / 2;
ai = min(a_anodo, a_catodo); % Cogemos el mas restrictivo
if ai < 1
    lambda_m = 0.043 + 17.81 * ai - 39.85 * ai^2 + 36 * ai^3; % contenido agua membrana
else
    lambda_m = 14 + 1.4 * (ai - 1);
end
b1 = 0.005139 * lambda_m - 0.00326;
b2 = 350; % parametros de la literatura
sigma_m = b1 * exp(b2 * (1/303 - 1./T_pila)); % conductividad de la membrana
tm = 0.00254; % para Nafion 211 cm
R_ohm = tm./sigma_m;
V_ohm = i .* R_ohm; % Perdidas ohmicas de voltaje V

% Perdidas concentracion
for indice_loop = 1:length(Psat)
    if (PO2(indice_loop) / 0.1173 + Psat(indice_loop)) < 2
        c2(indice_loop) = (7.16e-4 * T_pila(indice_loop) - 0.622) * (PO2(indice_loop) / 0.1173 + Psat(indice_loop)) + (-1.45e-3 * T_pila(indice_loop) + 1.68);
    else
        c2(indice_loop) = (8.66e-5 * T_pila(indice_loop) - 0.068) * (PO2(indice_loop) / 0.1173 + Psat(indice_loop)) + (-1.6e-4 * T_pila(indice_loop) + 0.54);
    end
end
c3 = 2;
V_conc = i .* (c2 .* i / i_max).^c3; % Perdidas de voltaje por concentracion V

% Voltaje real de una única celda
v = Er - V_act - V_ohm - V_conc; % V
v_deg = v - v * 0.1;
eficiencia_r = v./Er; % Eficiencia de voltaje
eficiencia_real = v./Eh; % Eficiencia real
p = i.*v;
p_deg = i .* v_deg;
p_req = [p(1), p_deg(2), p(3), p_deg(4), p(5), p_deg(6), p(7), p_deg(8), p(9), p_deg(10), p(11), p_deg(12)];
v_req = [v(1), v_deg(2), v(3), v_deg(4), v(5), v_deg(6), v(7), v_deg(8), v(9), v_deg(10), v(11), v_deg(12)];

%{
% Datos calculados en hoja y de curvas, y para pila
Aeff = 400; % Area efectiva de cada celda cm2
id = i(3); % densidad de corriente en operacion de diseño A/cm2
vd = v(3); % voltaje en operacion de diseño V 0.718
ipmax = i(1); % densidad de corriente en operacion de max potencia A/cm2
vpmax = v(1); % voltaje en operacion de max potencia V


% pila simple simulink %
Id = id * Aeff;
Ipmax = ipmax * Aeff;
I0 = i0 * Aeff;
R_equivalente_pila = (1 / (Ipmax - (log(Ipmax / I0) / log(Id / I0)) * Id)) * (Er(1) * N_celdas - vpmax * N_celdas - (log(Ipmax / I0) / log(Id / I0)) * (Er(1) * N_celdas - vd * N_celdas));
Tafel_slope = (Er(1) * N_celdas - vd * N_celdas - R_equivalente_pila * Id) / (log(Id / I0) * N_celdas);
R_equivalente_pila = R_equivalente_pila / N_celdas;
%Tafel_slope = V_act / log(id * Aeff / (i0 * Aeff)); % Pendiente de Tafel
%R_equivalente_pila = ((Er - Tafel_slope * log(id / i0)) - vd) / (id * Aeff); % resistencia equivalente para la pila de hidrogeno
% Pila compleja simulink %
%Tafel_slope = V_act / log(id * Aeff / (i0 * Aeff)) * log(10) * 298 / T_pila; % Pendiente de Tafel
%}
Aeff = 400; % Area efectiva de cada celda cm2
Ipmax = ipmax * Aeff;
I0 = i0 * Aeff;
N_celdas = N_celdas_pila_serie; % numero de pilas de combustible necesarias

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
RH2_in = [0.9, 0.9, 0.4, 0.4, 0.6, 0.6, 0.6, 0.6, 0.6, 0.6, 0.6, 0.6]; % humedad a la entrada del anodo
Pv_an_in = RH2_in .* Psat; % Presion parcial del vapor a la entrada del anodo

Pfuel = [3.2772, 3.5219, 2.1774, 2.2191, 2.7618, 2.9297, 2.8923, 3.041, 2.8935, 3.0422, 2.7905, 2.9286];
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
RO2_in = [0.45, 0.45, 0.99, 0.99, 0.6, 0.55, 0.5, 0.4, 0.55, 0.45, 0.6, 0.5]; % Humedad del aire de entrada 50%
mass_frac_O2 = xO2 * MO2 / (xO2 * MO2 + xN2 * MN2);
mass_frac_N2 = xN2 * MN2 / (xO2 * MO2 + xN2 * MN2);
flux_O2_react = SO2 * MO2 * i * Aeff * N_celdas / (Faraday * na); % flujo de O2 que reacciona en kg/s
flux_v_gen = Sv * Mw * i * Aeff * N_celdas / (Faraday * na); % flujo de vapor de agua que reacciona en kg/s
flux_N2_cat = flux_O2_react .* (mass_frac_N2 / mass_frac_O2); % flujo de N2 dentro del catodo para el flujo de O2 que reacciona kg/s
flux_a_in = [1.5, 1.5, 1.5, 1.5, 1.5, 1.5, 1.5, 1.5, 1.5, 1.5, 1.5, 1.5] .* (flux_N2_cat + flux_O2_react); % flujo de aire seco a la entrada del catodo kg/s
flux_O2_ca_in = [1.5, 1.5, 1.5, 1.5, 1.5, 1.5, 1.5, 1.5, 1.5, 1.5, 1.5, 1.5] .* flux_O2_react;
flux_N2_ca_in = flux_a_in - flux_O2_ca_in;
Pv_cat_in = RO2_in .* Psat; % presion de vapor a la entrada del catodo bar
Paire = [2.3927, 2.3175, 2.7045, 2.689, 2.4895, 2.4125, 2.4075, 2.315, 2.424, 2.335, 2.4735, 2.394];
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

% Potencia del compresor (la mas elevada) %
P1_pmax = 101325; % presion aire a SL Pa
P1_d = 101325 * (1 - 0.0065 * 2203.7/288.15)^(9.81 / (287 * 0.0065)); % presion del aire a 2203.7 m Pa
P2_d_a = Pa_cat_in * 101325; % presion del aire seco (para la potencia del compresor se humidifica despues) Pa
P2_d = P_cat_in * 101325; % presion del catodo (si se humidificase antes) Pa
T1_pmax = 288.15; % Temperatura del aire a SL K
T1_d = 288.15 - 0.0065 * 2203.7; % Temperatura del aire a 2203.7 m K
T1_si25d = 298.15 - 0.0065 * 2203.7;
T1_si25pmax = 298.15;
cp_aire = 1007; % J/(kg K)
gamma = 1.4;
rendimiento_comp = 0.8; % rendimiento del 80%
var_T_pmax = ((P2_d ./ P1_pmax).^((gamma - 1) / gamma) - 1) .* (T1_pmax / rendimiento_comp);
var_T_d = ((P2_d ./ P1_d).^((gamma - 1) / gamma) - 1) .* (T1_d / rendimiento_comp);
var_T_pmax_a = ((P2_d_a ./ P1_pmax).^((gamma - 1) / gamma) - 1) .* (T1_pmax / rendimiento_comp);
var_T_d_a = ((P2_d_a ./ P1_d).^((gamma - 1) / gamma) - 1) .* (T1_d / rendimiento_comp);
var_T25_pmax_a = ((P2_d_a ./ P1_pmax).^((gamma - 1) / gamma) - 1) .* (T1_si25pmax / rendimiento_comp);
var_T25_d_a = ((P2_d_a ./ P1_d).^((gamma - 1) / gamma) - 1) .* (T1_si25d / rendimiento_comp);
P_comp_aire = flux_ca_in .* cp_aire .* var_T_d_a / rendimiento_comp;
P_comp_suelo = flux_ca_in .* cp_aire .* var_T_pmax_a / rendimiento_comp;
P_comp_aire25 = flux_ca_in .* cp_aire .* var_T25_d_a / rendimiento_comp;
P_comp_suelo25 = flux_ca_in .* cp_aire .* var_T25_pmax_a / rendimiento_comp;

% Comprobacion flujos de agua
variacion_agua = zeros([1, length(flux_v_m)]);
for var = 1:length(flux_v_m)
    if flux_v_m(var) > 0
        % Iria del anodo al catodo
        variacion_agua(1, var) = flux_H20_in_an(var) - flux_v_m(var);
    else
        % Iria del catodo al anodo
        variacion_agua(1, var) = flux_v_gen(var) + flux_v_ca_in(var) + flux_v_m(var);
    end
end

% Fraccion molar maxima de vapor de agua
frac_mol_H2O = (Psat ./ P_stack) * 100;
Poperacion = linspace(1,2,11);
Toperacion = linspace(50 + 273.15,80 + 273.15,4);
Psaturacion = 0.01 * 10.^(-1.69e-10 * Toperacion.^4 + 3.85e-7 * Toperacion.^3 - 3.39e-4 * Toperacion.^2 + 0.143 * Toperacion - 20.92);

frac_mol_H2O_max = zeros([4,11]);
for indice1 = 1:4
    for indice2 = 1:11
        frac_mol_H2O_max(indice1, indice2) = (Psaturacion(indice1) ./ Poperacion(indice2)) * 100;
    end
end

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
% Valores buenos (entre 0.003 y 0.0005 positivos, nunca negativos de agua liquida)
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

% Masas termicas de la pila
Masa_pila = 35.395; % kg de informe
cp_aluminio = 896; % J/(kg K)
cp_agua_glicol = 3595.54; % J/(kg K)
cp_pila = cp_aluminio * 0.94 + cp_agua_glicol * 0.06; 
masa_termica_pila = Masa_pila * cp_pila; % J/K
coef_convec_liquido = 1000; % W/(m2 K)

% Ventiladores
% Liquido agua-glicol 50%
T_liq = [-20, 0, 20, 40, 60, 80, 100] + 273.15; % ºC
rho_liq = [1097.8, 1090, 1079, 1067, 1055, 1042, 1030]; % kg/m3
mu_liq = [0.022, 0.00957, 0.0039, 0.0020, 0.001225, 0.00085, 0.0007]; % Pas
T_pared = (T_liq + (40 + 273.15))/2; % Peor de las situaciones con 40ºC
for k_iter = 1:length(T_liq)
    mu_liq_pared(k_iter) = interp1(T_liq, mu_liq, T_pared(k_iter));
end
cp_liq = [3350.32, 3411.61, 3472.91, 3534.245, 3595.54, 3656.88, 3718.17]; % J/(kgK)
k_liq = [0.36, 0.385, 0.405, 0.415, 0.420, 0.422, 0.420]; % W/(mK)
Diam_h = 2.38e-3; % 0.003084; m
v_liq = 1; % m/s
Re_liq = rho_liq .* v_liq .* Diam_h ./ mu_liq;
Pr_liq = mu_liq .* cp_agua_glicol ./ k_liq;

for i_iter2 = 1:length(Re_liq)
if Re_liq(i_iter2) >= 10000
    Nu_liq(i_iter2) = 0.023 * Re_liq(i_iter2)^0.8 * Pr_liq(i_iter2)^0.3; % Dittus-Boelter
elseif Re_liq(i_iter2) >=2300
    f = (0.790 * log(Re_liq(i_iter2)) - 1.64)^(-2);
    Nu_liq(i_iter2) = ((f/8) * (Re_liq(i_iter2) - 1000) * Pr_liq(i_iter2)) / (1 + 12.7 * (f/8)^(1/2) * (Pr_liq(i_iter2)^(2/3) - 1)) * (mu_liq(i_iter2) / mu_liq_pared(i_iter2))^(0.14); %Gnielinsky
elseif Re_liq(i_iter2) >= 0
    Gz = Re_liq(i_iter2) * Pr_liq(i_iter2) * Diam_h / 0.9;
    if Gz > 2
        Nu_liq(i_iter2) = 1.86 * Gz^(1/3) * (mu_liq(i_iter2) / mu_liq_pared(i_iter2))^(0.14);
    else
        Nu_liq(i_iter2) = 7.54 * (mu_liq(i_iter2) / mu_liq_pared(i_iter2))^(0.14);
    end
end
end

h_liq = Nu_liq .* k_liq ./ Diam_h;

% Coeficiente de conveccion aire en radiador
% Pruebo radiador 1/8-15.61 en lugar de 1/4-11.1
% Divido en dos radiadores
t_aleta = 0.102e-3;% 0.152e-3; m
beta_aleta = 1548;% 1204; % m^2/m^3
beta_glicol = 1500; % m^2/m^3 no la tenia
b_aleta = 6.35e-3; %6.35e-3;
L_aleta = b_aleta / 2; % m
b_glicol = 2e-3;%1e-3; m 
Diam_h_glicol = b_glicol * 2;
a_aleta = 0.4e-3;%1.3e-3 la de antes 
alpha_aleta = beta_aleta * b_aleta / (b_aleta + b_glicol + 2 * t_aleta); %alpha_aleta = beta_aleta * b_aleta / (2 * b_aleta + 2 * a_aleta);
alpha_glicol = 2 / (b_aleta + b_glicol + 2 * t_aleta); 
Af_A = 0.809; % 0.756;
grosor = 0.07; % m, Fijo el grosor deseado
var_T_esperado_rad = 25; % K
Atransferencia = (77847/2) / (var_T_esperado_rad * 74); % El denominador se ajusta con el codigo
V_aleta = Atransferencia / alpha_aleta; % m^3
A_fr = V_aleta / grosor;
A_aire = alpha_aleta * V_aleta;
A_glicol = alpha_glicol * V_aleta;

T_aire_rad = [-20, 0, 20, 40, 60, 80, 100] + 273.15;
mu_aire_rad = [1.61, 1.72, 1.81, 1.91, 2.00, 2.09, 2.13] * 1e-5;
rho_aire_rad_suelo = 101325 ./ (287.05 * T_aire_rad);
rho_aire_rad_aire = (101325 * (1 - 0.0065 * h / 288.15)^(9.81/(287.05 *0.0065))) ./ (287.05 * T_aire_rad);
Pr_radiador = mu_aire_rad .* cp_aire ./ k_aire;

% Radiador 1/4-11.1 %
%Re_radiador_tablas = [500, 600, 800, 1000,1200, 1500, 2000, 2500, 3000, 4000, 5000, 6000, 8000];
%St_Pr_23_tablas = [0.0168, 0.0155, 0.0137, 0.0125, 0.0119, 0.0112, 0.0102, 0.00954, 0.00901, 0.00825, 0.00771, 0.00728, 0.00666];
%f_radiador_tablas = [0.085, 0.0772, 0.0670, 0.06, 0.0558, 0.0512, 0.0464, 0.0431, 0.0408, 0.0374, 0.0351, 0.0333, 0.0309];

% Radiador 1/8-15.61 %
Re_radiador_tablas = [300, 400, 500, 600, 800, 1000, 1200, 1500, 2000, 3000, 4000, 5000, 6000];
St_Pr_23_tablas = [0.0295, 0.0246, 0.0216, 0.0195, 0.0167, 0.0150, 0.0138, 0.0125, 0.0111, 0.00952, 0.00865, 0.00802, 0.00758];
f_radiador_tablas = [0.131, 0.104, 0.0880, 0.0772, 0.0645, 0.0569, 0.0519, 0.0467, 0.0420, 0.0376, 0.0355, 0.0343, 0.0336];

v_aeronave = linspace(0.5,v_ascenso,30);
v_aeronave = [v_aeronave(1:end-1), linspace(v_ascenso, v_ascenso_fin,4)];
v_aeronave = [v_aeronave(1:end-1), linspace(v_ascenso_fin, v_crucero, 6)];
v_aeronave = [v_aeronave(1:end-1), linspace(v_crucero, v_high_speed,19)];
v_front = v_aeronave * 0.2;% Tomas NACA, Efecto Meredith
sigma_aleta = alpha_aleta * Diam_h / 4; % Factor para hallar la velocidad interna
v_int = v_front ./ sigma_aleta;

Re_radiador = zeros([length(v_aeronave), length(T_aire_rad)]);
h_aire = zeros([length(v_aeronave), length(T_aire_rad)]);
eficiencia_aleta = zeros([length(v_aeronave), length(T_aire_rad)]);
h_aire_corregido = zeros([length(v_aeronave), length(T_aire_rad)]);
eficiencia_aleta_0 = zeros([length(v_aeronave), length(T_aire_rad)]);

for i_iter=1:length(v_aeronave)
    for j_iter = 1:length(T_aire_rad)
        if v_aeronave(i_iter) >= v_high_speed
            rho_aire_rad = rho_aire_rad_aire;
        else
            rho_aire_rad = rho_aire_rad_suelo;
        end
        Re_radiador(i_iter,j_iter) = Diam_h * rho_aire_rad(j_iter) * v_int(i_iter) / mu_aire_rad(j_iter);
        St_Pr_23_radiador = interp1(Re_radiador_tablas, St_Pr_23_tablas, Re_radiador(i_iter, j_iter),"linear","extrap");
        h_aire(i_iter, j_iter) = St_Pr_23_radiador * rho_aire_rad(j_iter) * v_int(i_iter) * cp_aire / Pr_radiador(j_iter)^(2/3);
        eficiencia_aleta(i_iter, j_iter) = tanh(sqrt(2 * h_aire(i_iter,j_iter) / (k_aluminio * t_aleta)) * L_aleta) / (sqrt(2 * h_aire(i_iter,j_iter) / (k_aluminio * t_aleta)) * L_aleta);
        eficiencia_aleta_0(i_iter, j_iter) = 1 - Af_A * (1 - eficiencia_aleta(i_iter, j_iter));
        h_aire_corregido_40(i_iter, j_iter) = 1./(A_aire./(h_liq(4) * A_glicol) + 1./(h_aire(i_iter, j_iter) * eficiencia_aleta_0(i_iter, j_iter)));
        h_aire_corregido_60(i_iter, j_iter) = 1./(A_aire./(h_liq(5) * A_glicol) + 1./(h_aire(i_iter, j_iter) * eficiencia_aleta_0(i_iter, j_iter)));
        h_aire_corregido_80(i_iter, j_iter) = 1./(A_aire./(h_liq(6) * A_glicol) + 1./(h_aire(i_iter, j_iter) * eficiencia_aleta_0(i_iter, j_iter)));
        h_aire_corregido_100(i_iter, j_iter) = 1./(A_aire./(h_liq(7) * A_glicol) + 1./(h_aire(i_iter, j_iter) * eficiencia_aleta_0(i_iter, j_iter)));
    end
end

% Situacion
rho_1 = interp1(T_aire_rad, rho_aire_rad_suelo, 40 + 273.15);
rho_2 = interp1(T_aire_rad, rho_aire_rad_suelo, 75 + 273.15);
rho_m = 2 * rho_1 * rho_2 / (rho_1 + rho_2);
Ac_aire = sigma_aleta * A_fr;
A_Ac = A_aire / Ac_aire; %grosor / (Diam_h/4);
Ancho_ventilador = 0.332;
Ac_glicol = (grosor * Ancho_ventilador) * (b_glicol / (b_glicol + b_aleta + 2 * t_aleta));

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
sigma_kc_laminar = [0.09148, 0.12369, 0.15388, 0.19211, 0.22230, 0.25650, 0.30076, 0.33897, 0.37116, 0.40536, 0.43752, 0.50187, 0.53201, 0.56016, 0.58831, 0.60840, 0.64254, 0.67873, 0.71690, 0.74903, 0.77515, 0.80729, 0.83941, 0.86954, 0.89765, 0.92574, 0.96791, 1.0000];
kc_laminar = [1.17968, 1.17657, 1.17346, 1.16731, 1.16420, 1.15807, 1.14890, 1.13674, 1.13061, 1.12147, 1.10933, 1.08805, 1.07291, 1.06078, 1.05166, 1.03956, 1.01839, 1.00322, 0.98204, 0.96087, 0.94574, 0.92457, 0.90039, 0.88224, 0.86109, 0.83692, 0.80670, 0.78553];
sigma_kc_2000 = [0.09718, 0.15555, 0.22196, 0.28232, 0.33060, 0.37083, 0.40904, 0.44322, 0.50154, 0.55180, 0.60807, 0.66031, 0.71857, 0.77281, 0.81900, 0.85715, 0.89329, 0.93747, 0.97560, 0.99969];
kc_2000 = [0.56591, 0.55970, 0.55045, 0.54122, 0.52903, 0.51987, 0.50771, 0.49556, 0.47731, 0.45608, 0.42882, 0.40157, 0.36828, 0.33500, 0.30476, 0.27755, 0.25036, 0.22012, 0.18690, 0.16877];
sigma_kc_3000 = [0.09913, 0.15951, 0.23397, 0.28024, 0.34260, 0.41299, 0.48136, 0.55172, 0.61201, 0.66024, 0.70845, 0.75265, 0.79684, 0.84102, 0.88117, 0.93137, 0.99962];
kc_3000 = [0.54785, 0.54163, 0.53236, 0.52318, 0.50793, 0.48663, 0.46534, 0.43502, 0.40774, 0.38351, 0.35327, 0.32905, 0.30183, 0.27159, 0.24137, 0.20510, 0.15072];
sigma_kc_5000 = [0.09907, 0.16347, 0.22383, 0.28217, 0.33246, 0.40085, 0.47727, 0.53557, 0.58382, 0.62802, 0.67624, 0.72043, 0.76463, 0.80681, 0.85299, 0.90922, 0.95138, 0.99954];
kc_5000 = [0.53281, 0.52357, 0.51434, 0.50211, 0.48991, 0.47163, 0.44731, 0.42605, 0.40483, 0.38061, 0.35337, 0.32615, 0.30193, 0.27471, 0.24147, 0.20517, 0.17194, 0.12966];
sigma_kc_10000 = [0.09898, 0.15533, 0.22376, 0.28209, 0.34246, 0.39675, 0.44904, 0.49528, 0.54152, 0.58976, 0.63598, 0.68822, 0.74247, 0.79872, 0.85493, 0.90110, 0.94124, 0.99947];
kc_10000 = [0.50874, 0.50254, 0.49629, 0.48105, 0.47183, 0.45359, 0.43837, 0.42017, 0.40196, 0.38074, 0.35652, 0.32927, 0.29900, 0.26572, 0.22341, 0.18715, 0.15392, 0.11161];

sigma_ke_laminar = [0.09784, 0.12177, 0.15569, 0.19559, 0.23549, 0.27542, 0.31734, 0.37527, 0.43920, 0.48516, 0.54520, 0.60120, 0.65326, 0.70332, 0.77145, 0.84160, 0.92182, 0.99809];
ke_laminar = [0.73740, 0.67715, 0.59580, 0.49939, 0.40299, 0.31560, 0.22220, 0.10166, -0.02792, -0.11834, -0.21481, -0.31127, -0.38666, -0.45904, -0.54351, -0.62798, -0.70948, -0.77292];
sigma_ke_2000 = [0.09807, 0.14405, 0.19205, 0.23403, 0.29405, 0.34408, 0.39813, 0.44825, 0.50033, 0.56449, 0.62066, 0.68489, 0.75315, 0.81544, 0.86970, 0.93604, 0.99838];
ke_2000 = [0.79757, 0.71017, 0.62577, 0.54740, 0.44792, 0.36953, 0.28812, 0.23078, 0.16141, 0.09200, 0.03766, -0.01370, -0.06508, -0.09838, -0.12564, -0.15294, -0.17120];
sigma_ke_3000 = [0.09807, 0.14603, 0.20404, 0.27205, 0.32008, 0.37415, 0.42221, 0.47231, 0.53646, 0.58459, 0.62673, 0.67088, 0.71705, 0.76124, 0.82956, 0.88986, 0.94818, 1.00048];
ke_3000 = [0.79757, 0.70114, 0.60467, 0.48710, 0.41173, 0.33332, 0.26697, 0.20363, 0.13121, 0.08291, 0.04365, 0.00740, -0.02885, -0.05608, -0.09241, -0.11969, -0.13794, -0.15014];
sigma_ke_5000 = [0.10007, 0.15603, 0.20804, 0.25605, 0.30406, 0.35011, 0.39017, 0.43425, 0.50241, 0.57261, 0.64283, 0.70707, 0.77136, 0.84770, 0.92209, 1.00256];
ke_5000 = [0.79456, 0.68606, 0.59563, 0.51423, 0.43284, 0.36650, 0.31221, 0.25490, 0.17946, 0.10702, 0.04360, -0.00776, -0.04408, -0.08645, -0.11378, -0.13210];
sigma_ke_10000 = [0.10007, 0.16604, 0.22608, 0.28209, 0.35218, 0.41426, 0.50044, 0.54656, 0.61680, 0.67701, 0.75131, 0.81562, 0.91011, 0.96441, 1.00064];
ke_10000 = [0.79456, 0.67098, 0.57451, 0.48105, 0.38154, 0.29408, 0.18849, 0.14020, 0.07979, 0.03145, -0.01994, -0.05325, -0.08967, -0.10490, -0.10803];

rho_52_5 = interp1(T_aire_rad, rho_aire_rad_suelo, 57.5 + 273.15);
mu_52_5 = interp1(T_aire_rad, mu_aire_rad, 57.5 + 273.15);
Re_a_52_5_grados = Diam_h * rho_52_5 * v_int / mu_52_5;
for i_iter3 = 1:length(Re_radiador(:,1))
    f_valor(1,i_iter3) = interp1(Re_radiador_tablas, f_radiador_tablas, Re_a_52_5_grados(1,i_iter3), "linear", "extrap");
    if Re_a_52_5_grados(1,i_iter3) >= 10000
        Kc_valor(1, i_iter3) = interp1(sigma_kc_10000, kc_10000, sigma_aleta);
        Ke_valor(1, i_iter3) = interp1(sigma_ke_10000, ke_10000, sigma_aleta);
    elseif Re_a_52_5_grados(1,i_iter3) >= 5000
        Kc_valor1 = interp1(sigma_kc_5000, kc_5000, sigma_aleta);
        Ke_valor1 = interp1(sigma_ke_5000, ke_5000, sigma_aleta);
        Kc_valor2 = interp1(sigma_kc_10000, kc_10000, sigma_aleta);
        Ke_valor2 = interp1(sigma_ke_10000, ke_10000, sigma_aleta);
        Kc_valor(1, i_iter3) = interp1([5000, 10000], [Kc_valor1, Kc_valor2], Re_a_52_5_grados(1,i_iter3));
        Ke_valor(1, i_iter3) = interp1([5000, 10000], [Ke_valor1, Ke_valor2], Re_a_52_5_grados(1,i_iter3));
    elseif Re_a_52_5_grados(1,i_iter3) >= 3000
        Kc_valor1 = interp1(sigma_kc_3000, kc_3000, sigma_aleta);
        Ke_valor1 = interp1(sigma_ke_3000, ke_3000, sigma_aleta);
        Kc_valor2 = interp1(sigma_kc_5000, kc_5000, sigma_aleta);
        Ke_valor2 = interp1(sigma_ke_5000, ke_5000, sigma_aleta);
        Kc_valor(1, i_iter3) = interp1([3000, 5000], [Kc_valor1, Kc_valor2], Re_a_52_5_grados(1,i_iter3));
        Ke_valor(1, i_iter3) = interp1([3000, 5000], [Ke_valor1, Ke_valor2], Re_a_52_5_grados(1,i_iter3));
    elseif Re_a_52_5_grados(1,i_iter3) >= 2000
        Kc_valor1 = interp1(sigma_kc_2000, kc_2000, sigma_aleta);
        Ke_valor1 = interp1(sigma_ke_2000, ke_2000, sigma_aleta);
        Kc_valor2 = interp1(sigma_kc_3000, kc_3000, sigma_aleta);
        Ke_valor2 = interp1(sigma_ke_3000, ke_3000, sigma_aleta);
        Kc_valor(1, i_iter3) = interp1([2000, 3000], [Kc_valor1, Kc_valor2], Re_a_52_5_grados(1,i_iter3));
        Ke_valor(1, i_iter3) = interp1([2000, 3000], [Ke_valor1, Ke_valor2], Re_a_52_5_grados(1,i_iter3));
    else
        Kc_valor1 = interp1(sigma_kc_laminar, kc_laminar, sigma_aleta);
        Ke_valor1 = interp1(sigma_ke_laminar, ke_laminar, sigma_aleta);
        Kc_valor2 = interp1(sigma_kc_2000, kc_2000, sigma_aleta);
        Ke_valor2 = interp1(sigma_ke_2000, ke_2000, sigma_aleta);
        Kc_valor(1, i_iter3) = interp1([0, 2000], [Kc_valor1, Kc_valor2], Re_a_52_5_grados(1,i_iter3));
        Ke_valor(1, i_iter3) = interp1([0, 2000], [Ke_valor1, Ke_valor2], Re_a_52_5_grados(1,i_iter3));
    end
end

% Asumidos de las graficas
for i_iter4 = 1:length(v_int)
    var_P(1,i_iter4) = (rho_1 * v_int(i_iter4))^2/(2 * rho_1) * ((Kc_valor(i_iter4) + 1 - sigma_aleta^2) + 2 * (rho_1 / rho_2 - 1) + f_valor(i_iter4) * A_Ac * (rho_1 / rho_m) - (1 - sigma_aleta^2 - Ke_valor(i_iter4)) .* (rho_1 / rho_2));
end

% Calor generado en cada fase 
Q_despegue_pila = ipmax_Tmax * Aeff * N_celdas_pila_serie * (Eh(2) - vpmax_Tmax);
Q_ascenso_pila = ipd_ascenso_Tmax * Aeff * N_celdas_pila_serie * (Eh(6) - vpd_ascenso_Tmax);
Q_ascenso_final_pila = ipd_ascenso_final_Tmax * Aeff * N_celdas_pila_serie * (Eh(8) - vpd_ascenso_final_Tmax);
Q_crucero_pila = ipd_Tmax * Aeff * N_celdas_pila_serie * (Eh(4) - vpd_Tmax);
Q_high_speed_pila = ipd_high_speed_Tmax * Aeff * N_celdas_pila_serie * (Eh(12) - vpd_high_speed_Tmax);
Q_despegue_calor = Q_despegue_pila - flux_H2_in(2) * (446000 + 14300 * (T_pila(2) - 20));
flujo_aire_despegue = (Q_despegue_calor / (1007 * 25)) / interp1(T_liq, rho_aire_rad_suelo, 65 + 273.15); % de 65 a 40ºC
Q_ascenso_calor = Q_ascenso_pila - flux_H2_in(6) * (446000 + 14300 * (T_pila(6) - 20));
flujo_aire_ascenso = (Q_ascenso_calor / (1007 * 13.5)) / interp1(T_liq, rho_aire_rad_suelo, 53.5 + 273.15); % de 53.5 a 40ºC
Q_ascenso_final_calor = Q_ascenso_final_pila - flux_H2_in(8) * (446000 + 14300 * (T_pila(8) - 20));
flujo_aire_ascenso_final = (Q_ascenso_final_calor / (1007 * (54 - (40 - 0.0065 * h)))) / interp1(T_liq, rho_aire_rad_aire, 54 + 273.15); % de 54 a 25.6ºC aprox
Q_crucero_calor = Q_crucero_pila - flux_H2_in(4) * (446000 + 14300 * (T_pila(4) - 20));
flujo_aire_crucero = (Q_crucero_calor / (1007 * (39.3 - (40 - 0.0065 * h)))) / interp1(T_liq, rho_aire_rad_aire, 39.3 + 273.15); % de 39.3 a 25.6ºC aprox
Q_high_speed_calor = Q_high_speed_pila - flux_H2_in(12) * (446000 + 14300 * (T_pila(12) - 20));
flujo_aire_high_speed = (Q_high_speed_calor / (1007 * (47.8 - (40 - 0.0065 * h)))) / interp1(T_liq, rho_aire_rad_aire, 47.8 + 273.15); % de 70 a 25.6ºC aprox

Disipacion_ventiladores = Q_ascenso_calor; % Es la potencia maxima que se 
% mantiene continua.
% Compruebo si disipando esto se podría diemnsionar el sistema

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%% Metodo epsilon-NTU %%%%%%%%%%%%%%%%%%%%%%%%%%%

T_liq_NTU = 40:5:100;
T_liq_NTU = T_liq_NTU + 273.15;
T_aire_NTU = -20:5:85;
T_aire_NTU = T_aire_NTU + 273.15;
altura_NTU = 0:250:h;
altura_NTU = [altura_NTU, 2203.7];
flujo_aire = 0.01:0.5:5.05;
flujo_aire = flujo_aire./ 2; % dos radiadores
var_T_glicol_max = 10;
flujo_max_glicol = Q_despegue_calor / (cp_liq(5) * var_T_glicol_max);
flujo_glicol = 0.01:0.3:(flujo_max_glicol + 0.26);
flujo_glicol = flujo_glicol ./ 2; % dos radiadores
L_glicol = A_fr / (2 * 0.332);% siendo 2 un factor para la longitud de los tubos de glicol y 0.332 su diametro
v_calculo_final = [0, v_aeronave];

% Perdidas aplicadas al flujo (perdidas del 5% del flujo por fugas)
Q_vent_interp_P = [0, 27.372262773722582, 54.744525547445164, 93.06569343065689, 142.33576642335765, 191.60583941605842, 235.40145985401455, 284.6715328467153, 333.94160583941607, 421.53284671532845, 514.5985401459853, 596.7153284671532, 717.1532846715328, 815.6934306569343, 919.7080291970802, 1029.197080291971, 1094.890510948905, 1171.5328467153286, 1281.0218978102193, 1357.6642335766423, 1412.4087591240873, 1472.6277372262775, 1543.7956204379561, 1631.3868613138688, 1724.4525547445255, 1806.5693430656934, 1894.160583941606, 1965.3284671532847, 2020.07299270073, 2085.7664233576643, 2145.985401459854, 2217.153284671533, 2260.9489051094893, 2315.6934306569347, 2375.912408759124,2447.080291970803, 2507.299270072993, 2572.992700729927, 2638.6861313868617, 2704.379562043796, 2759.1240875912413, 2813.868613138686, 2857.6642335766423,2906.9343065693433, 2956.2043795620443, 3005.4744525547444, 3065.6934306569347, 3120.43795620438, 3158.759124087591, 3208.0291970802923, 3257.2992700729933,3312.0437956204387, 3366.788321167883, 3416.0583941605846, 3476.2773722627735,3531.0218978102193, 3580.2919708029203, 3629.5620437956204, 3689.781021897811,3766.4233576642337, 3864.9635036496347, 3930.6569343065703, 4001.824817518248,4072.9927007299275, 4155.109489051095, 4226.2773722627735, 4302.919708029198] / 3600 * 0.95;
% perdidas aplicadas a la presion (0.9 por instalacion y hay que corregir
% con la densidad a una altura: var_P * rho_altura / rho_0)
P_vent_interp = [913.76147, 900.00000, 884.86239, 872.47706, 858.71560, 843.57798, 829.81651, 814.67890, 802.29358, 795.41284, 791.28440, 785.77982, 781.65138, 776.14679, 767.88991,761.00917,747.24771,725.22936,715.59633,704.58716,694.95413,681.19266,671.55963,666.05505,656.42202,646.78899,637.15596,628.89908,622.01835,609.63303,598.62385,582.11009,572.47706,562.84404,550.45872,538.07339,528.44037,517.43119,506.42202,495.41284,484.40367,473.39450,462.38532,448.62385,437.61468,423.85321,410.09174,399.08257,385.32110,368.80734,356.42202,339.90826,322.01835,308.25688,287.61468,269.72477,254.58716,233.94495,209.17431,178.89908,147.24771,122.47706,96.33028,72.93578,45.41284,24.77064,0.00000] * 0.9;
Q_vent_interp_I = [21.89781, 158.75912, 240.87591, 487.22628, 892.33577, 1122.26277, 1368.61314, 1669.70803, 1976.27737, 2233.57664, 2534.67153, 2852.18978, 3147.81022, 3416.05839, 3695.25547, 3941.60584, 4253.64964, 4313.86861] * 2 / 3600;
I_vent_interp = [39.15138, 36.94954, 35.02294, 33.71560, 33.64679, 32.13303, 31.72018, 31.23853, 30.82569, 31.72018, 32.68349, 32.75229, 32.68349, 32.68349, 31.23853, 30.34404, 29.44954, 28.83028] * 2;


NUT_valoresC0 = [0.00000, 0.12808, 0.22253, 0.33052, 0.49937, 0.76976, 1.15547, 1.60247, 2.00905, 2.65990, 3.18210, 3.68400, 4.32164, 4.74902, 5.13570];
efectividad_valores_C0 = [0.00000, 0.12112, 0.19870, 0.28172, 0.39333, 0.53762, 0.68331, 0.79635, 0.86585, 0.93134, 0.95869, 0.97787, 0.99029, 0.99449, 0.99732];
NUT_valores_C025 = [0.00000, 0.22933, 0.48598, 0.62119, 0.82412, 1.12198, 1.37933, 1.80620, 2.26035, 2.89089, 3.71828, 4.34909, 5.13599];
efectividad_valores_C025 = [0.00000, 0.19734, 0.36612, 0.43690, 0.52539, 0.62071, 0.68609, 0.76648, 0.82510, 0.88242, 0.92482, 0.94404, 0.95514];
NUT_valores_C050 = [0.00000, 0.23609, 0.49284, 0.74989, 0.98005, 1.25096, 1.56260, 1.95570, 2.58622, 3.29149, 4.12570, 4.69545, 5.11602];
efectividad_valores_C050 = [0.00000, 0.20006, 0.35524, 0.46551, 0.54040, 0.60850, 0.67253, 0.72978, 0.79118, 0.83491, 0.87187, 0.89107, 0.89799];
NUT_valores_C075 = [0.00000, 0.22932, 0.49293, 0.74331, 1.02773, 1.28514, 1.70531, 1.96969, 2.59346, 3.06136, 3.50219, 3.98374, 4.58738, 5.08252];
efectividad_valores_C075 = [0.00000, 0.19870, 0.34163, 0.43558, 0.51320, 0.57042, 0.63720, 0.66720, 0.72452, 0.75594, 0.77646, 0.79700, 0.82030, 0.83676];
NUT_valores_C100 = [0.00000, 0.22932, 0.53370, 0.77736, 1.05508, 1.38032, 1.78702, 2.15993, 2.64138, 3.13643, 3.56371, 4.16056, 4.59467, 5.11018];
efectividad_valores_C100 = [0.00000, 0.19870, 0.33212, 0.41654, 0.48192, 0.54051, 0.59368, 0.62644, 0.66058, 0.69065, 0.70981, 0.73310, 0.74547, 0.75921];


Numero_iteraciones = 0;
Numero_iteraciones1 = 0;
Numero_iteraciones2 = 0;
Numero_iteraciones3 = 0;
Numero_iteraciones4 = 0;
Numero_iteraciones5 = 0;
N_iteraciones_consecutivas = 0;

U_tabla = zeros(length(T_liq_NTU), length(T_aire_NTU), length(altura_NTU), length(flujo_aire), length(flujo_glicol));
h_aire_tabla = zeros(length(T_liq_NTU), length(T_aire_NTU), length(altura_NTU), length(flujo_aire), length(flujo_glicol));
h_glicol_tabla = zeros(length(T_liq_NTU), length(T_aire_NTU), length(altura_NTU), length(flujo_aire), length(flujo_glicol));
var_P_tabla = zeros(length(T_liq_NTU), length(T_aire_NTU), length(altura_NTU), length(flujo_aire), length(flujo_glicol));
Q_valor_tabla = zeros(length(T_liq_NTU), length(T_aire_NTU), length(altura_NTU), length(flujo_aire), length(flujo_glicol));
h_valor = zeros(length(flujo_aire), length(flujo_glicol));
flujo_aire_entrada_valor = zeros(length(flujo_aire), length(flujo_glicol));
efectividad_valor = zeros(length(flujo_aire), length(flujo_glicol));
P_necesaria = zeros(length(flujo_aire), length(flujo_glicol));
var_T_aire_valor = zeros(length(flujo_aire), length(flujo_glicol));
var_T_glicol_valor = zeros(length(flujo_aire), length(flujo_glicol));
Q_aire_entrada_ventilador = zeros(length(flujo_aire), length(flujo_glicol), length(v_calculo_final));
Q_valor_radiador = zeros(length(flujo_aire), length(flujo_glicol));
G_valor = zeros(length(flujo_aire), length(flujo_glicol));
Re_valor = zeros(length(flujo_aire), length(flujo_glicol));
eficiencia_valor = zeros(length(flujo_aire), length(flujo_glicol));

N_ventiladores_paralelo = 1;
N_ventiladores_serie = 1;
cd_cowl = 0.95;

%{

for j_iter1 = 1:length(T_liq_NTU)
    Numero_iteraciones1 = Numero_iteraciones1 + 1;
    for j_iter2 = 1:length(T_aire_NTU)
        Numero_iteraciones2 = Numero_iteraciones2 + 1;
        if T_aire_NTU(j_iter2) < T_liq_NTU(j_iter1)
            
            for j_iter3 = 1:length(altura_NTU)
                Numero_iteraciones3 = Numero_iteraciones3 + 1;
                for j_iter4 = 1:length(flujo_aire)
                    Numero_iteraciones4 = Numero_iteraciones4 + 1;
                    
                        
                        for j_iter5 = 1:length(flujo_glicol)
                            Numero_iteraciones5 = Numero_iteraciones5 + 1;
                            % Estimaciones iniciales de las T de salida
                            T_aire_min = T_aire_NTU(j_iter2);
                            T_aire_max = T_liq_NTU(j_iter1);
                            
                            cp_glicol_entrada = interp1(T_liq, cp_liq, T_liq_NTU(j_iter1));
                            cp_aire_entrada = cp_aire;
                            
                                                     
                            P_aire_entrada = 101325 * (1 - 0.0065 * altura_NTU(j_iter3) / 288.15)^(9.81 / (287.05 * 0.0065));
                            error = 1.2;

                            while error > 1
                                
                                T_aire_salida_guess = (T_aire_min + T_aire_max)/2;
                                Q_entrada_guess = flujo_aire(j_iter4) * cp_aire * (T_aire_salida_guess - T_aire_NTU(j_iter2));
                                T_liq_salida_guess = T_liq_NTU(j_iter1) - (Q_entrada_guess / (flujo_glicol(j_iter5) * cp_glicol_entrada));

                                T_aire_media = (T_aire_NTU(j_iter2) + T_aire_salida_guess) /2;
                                T_liq_media = (T_liq_NTU(j_iter1) + T_liq_salida_guess) /2;
                                rho_aire_entrada = P_aire_entrada / (287.05 * T_aire_NTU(j_iter2));
                                rho_aire_salida = P_aire_entrada / (287.05 * T_aire_salida_guess);
                                rho_media = 2 * rho_aire_entrada * rho_aire_salida / (rho_aire_entrada + rho_aire_salida);
                                rho_aire_mean = P_aire_entrada / (287.05 * T_aire_media);
                                rho_liq_mean = interp1(T_liq, rho_liq, T_liq_media);
                                mu_aire_mean = interp1(T_aire_rad, mu_aire_rad, T_aire_media);
                                mu_liq_mean = interp1(T_liq, mu_liq, T_liq_media);
                                mu_liq_pared_i = interp1(T_liq, mu_liq, (T_liq_NTU(j_iter1) + T_aire_NTU(j_iter2)) / 2);
                                k_liq_mean = interp1(T_liq, k_liq, T_liq_media);
                                cp_glicol_mean = interp1(T_liq, cp_liq, T_liq_media);

                                Re_liq_mean = 4 * flujo_glicol(j_iter5) * L_glicol / (mu_liq_mean * A_glicol);
                                Pr_liq_mean = mu_liq_mean * cp_glicol_mean / k_liq_mean;

                        
                                if Re_liq_mean >= 10000
                                    Nu_liq_mean = 0.023 * Re_liq_mean^0.8 * Pr_liq_mean^0.3; % Dittus-Boelter
                                elseif Re_liq_mean >=3000
                                    f = (0.790 * log(Re_liq_mean) - 1.64)^(-2);
                                    Nu_liq_mean = ((f/8) * (Re_liq_mean - 1000) * Pr_liq_mean) / (1 + 12.7 * (f/8)^(1/2) * (Pr_liq_mean^(2/3) - 1)) * (mu_liq_mean / mu_liq_pared_i)^(0.14); %Gnielinsky
                                elseif Re_liq_mean >= 0
                                    Gz = Re_liq_mean * Pr_liq_mean * Diam_h / L_glicol;
                                    if Gz > 2
                                        Nu_liq_mean = 1.86 * Gz^(1/3) * (mu_liq_mean / mu_liq_pared_i)^(0.14);
                                    else
                                        Nu_liq_mean = 7.54 * (mu_liq_mean / mu_liq_pared_i)^(0.14);
                                    end
                                end
                        

                                %Nu_liq = 0.023 * Re_liq.^0.8 .* Pr_liq.^0.3;
                                h_liq_mean = Nu_liq_mean * k_liq_mean / Diam_h;
                                if h_liq_mean < 0
                                    error = 0; 
                                    U_tabla(j_iter1, j_iter2, j_iter3, j_iter4, j_iter5) = 0;
                                    continue
                                end


                                Re_mean = Diam_h * flujo_aire(j_iter4) / (mu_aire_mean * Ac_aire);
                                St_Pr_23_mean = interp1(Re_radiador_tablas, St_Pr_23_tablas, Re_mean,"linear","extrap");
                                if St_Pr_23_mean < 0
                                    St_Pr_23_mean = 0;
                                end
                                Pr_mean = mu_aire_mean * cp_aire / k_aire;
                                h_aire_mean = St_Pr_23_mean * flujo_aire(j_iter4) * cp_aire / (Pr_mean^(2/3) * Ac_aire);
                                eficiencia_aleta_mean = tanh(sqrt(2 * h_aire_mean / (k_aluminio * t_aleta)) * L_aleta) / (sqrt(2 * h_aire_mean / (k_aluminio * t_aleta)) * L_aleta);
                                eficiencia_aleta_0mean = 1 - Af_A * (1 - eficiencia_aleta_mean);
                                h_aire_corregido_mean = 1./(A_aire./(h_liq_mean * A_glicol) + 1./(h_aire_mean * eficiencia_aleta_0mean));
                                if h_aire_corregido_mean < 0
                                    h_aire_corregido_mean = 0;
                                end

                                f_valor = interp1(Re_radiador_tablas, f_radiador_tablas, Re_mean, "linear", "extrap");

                                if Re_mean >= 10000
                                    Kc_valor = interp1(sigma_kc_10000, kc_10000, sigma_aleta);
                                    Ke_valor = interp1(sigma_ke_10000, ke_10000, sigma_aleta);
                                elseif Re_mean >= 5000
                                    Kc_valor1 = interp1(sigma_kc_5000, kc_5000, sigma_aleta);
                                    Ke_valor1 = interp1(sigma_ke_5000, ke_5000, sigma_aleta);
                                    Kc_valor2 = interp1(sigma_kc_10000, kc_10000, sigma_aleta);
                                    Ke_valor2 = interp1(sigma_ke_10000, ke_10000, sigma_aleta);
                                    Kc_valor = interp1([5000, 10000], [Kc_valor1, Kc_valor2], Re_mean);
                                    Ke_valor = interp1([5000, 10000], [Ke_valor1, Ke_valor2], Re_mean);
                                elseif Re_mean >= 3000
                                    Kc_valor1 = interp1(sigma_kc_3000, kc_3000, sigma_aleta);
                                    Ke_valor1 = interp1(sigma_ke_3000, ke_3000, sigma_aleta);
                                    Kc_valor2 = interp1(sigma_kc_5000, kc_5000, sigma_aleta);
                                    Ke_valor2 = interp1(sigma_ke_5000, ke_5000, sigma_aleta);
                                    Kc_valor = interp1([3000, 5000], [Kc_valor1, Kc_valor2], Re_mean);
                                    Ke_valor = interp1([3000, 5000], [Ke_valor1, Ke_valor2], Re_mean);
                                elseif Re_mean >= 2000
                                    Kc_valor1 = interp1(sigma_kc_2000, kc_2000, sigma_aleta);
                                    Ke_valor1 = interp1(sigma_ke_2000, ke_2000, sigma_aleta);
                                    Kc_valor2 = interp1(sigma_kc_3000, kc_3000, sigma_aleta);
                                    Ke_valor2 = interp1(sigma_ke_3000, ke_3000, sigma_aleta);
                                    Kc_valor = interp1([2000, 3000], [Kc_valor1, Kc_valor2], Re_mean);
                                    Ke_valor = interp1([2000, 3000], [Ke_valor1, Ke_valor2], Re_mean);
                                else
                                    Kc_valor1 = interp1(sigma_kc_laminar, kc_laminar, sigma_aleta);
                                    Ke_valor1 = interp1(sigma_ke_laminar, ke_laminar, sigma_aleta);
                                    Kc_valor2 = interp1(sigma_kc_2000, kc_2000, sigma_aleta);
                                    Ke_valor2 = interp1(sigma_ke_2000, ke_2000, sigma_aleta);
                                    Kc_valor = interp1([0, 2000], [Kc_valor1, Kc_valor2], Re_mean);
                                    Ke_valor = interp1([0, 2000], [Ke_valor1, Ke_valor2], Re_mean);
                                end

                                %Kc_valor = interp1(linspace(0,2000,length(Re_radiador(:,1))), Kc, Re_mean, "linear", "extrap");
                                %if Kc_valor < 0.41
                                %    Kc_valor = 0.395;
                                %end
                                %Ke_valor = interp1(linspace(0,2000,length(Re_radiador(:,1))), Ke, Re_mean, "linear", "extrap");
                                %if Ke_valor > 0.035
                                %    Ke_valor = 0.06;
                                %end
                                valor_G = flujo_aire(j_iter4) / Ac_aire;
                                var_P_necesario = (valor_G)^2/(2 * rho_aire_entrada) * ((Kc_valor + 1 - sigma_aleta^2) + 2 * (rho_aire_entrada / rho_aire_salida - 1) + f_valor * A_Ac * (rho_aire_entrada / rho_media) - (1 - sigma_aleta^2 - Ke_valor) .* (rho_aire_entrada / rho_aire_salida));
                                
                                cp_glicol_var = interp1(T_liq, cp_liq, T_liq_media);
                                                        
                                C_aire = flujo_aire(j_iter4) * cp_aire;
                                C_glicol = flujo_glicol(j_iter5) * cp_glicol_var;

                                C_min = min(C_aire, C_glicol);
                                C_max = max(C_aire, C_glicol);
                                relacc = C_min / C_max;
                                if relacc > 1
                                    relacc = 1;
                                end

                                NTU = h_aire_corregido_mean * A_aire/ C_min;
                                if NTU < 0
                                    efectividad = 0;
                                end

                                if relacc <= 0.25
                                    efectividad_0 = interp1(NUT_valoresC0, efectividad_valores_C0, NTU);
                                    efectividad_25 = interp1(NUT_valores_C025, efectividad_valores_C025, NTU);
                                    efectividad = interp1([0, 0.25], [efectividad_0, efectividad_25], relacc);
                                elseif relacc <= 0.5
                                    efectividad_25 = interp1(NUT_valores_C025, efectividad_valores_C025, NTU);
                                    efectividad_50 = interp1(NUT_valores_C050, efectividad_valores_C050, NTU);
                                    efectividad = interp1([0.25, 0.5], [efectividad_25, efectividad_50], relacc);
                                elseif relacc <= 0.75
                                    efectividad_50 = interp1(NUT_valores_C050, efectividad_valores_C050, NTU);
                                    efectividad_75 = interp1(NUT_valores_C075, efectividad_valores_C075, NTU);
                                    efectividad = interp1([0.5, 0.75], [efectividad_50, efectividad_75], relacc);
                                elseif relacc <= 1
                                    efectividad_75 = interp1(NUT_valores_C075, efectividad_valores_C075, NTU);
                                    efectividad_100 = interp1(NUT_valores_C100, efectividad_valores_C100, NTU);
                                    efectividad = interp1([0.75, 1], [efectividad_75, efectividad_100], relacc);
                                end
                                Q_max = C_min * (T_liq_NTU(j_iter1) - T_aire_NTU(j_iter2));
                                Q_real = efectividad * Q_max;
                                %T_aire_salida_ans = T_aire_salida;
                                T_aire_salida = T_aire_NTU(j_iter2) + Q_real / C_aire;

                                %T_liq_salida_ans = T_liq_salida;
                                %T_liq_salida = T_liq_NTU(j_iter1) - Q_real / C_glicol;
                                
                                if T_aire_salida_guess < T_aire_salida
                                    T_aire_min = T_aire_salida_guess;
                                else
                                    T_aire_max = T_aire_salida_guess;
                                end

                                error = max(abs(T_aire_salida - T_aire_salida_guess)); % abs(T_liq_salida - T_liq_salida_ans), 
                                
                                %if ((j_iter2 == 13 && j_iter1 == 10) && j_iter3 == 1) && (error < 0.1 || (N_iteraciones_consecutivas > 100000))
                                    %h_valor(j_iter4, j_iter5) = h_aire_corregido_mean;
                                    %flujo_aire_entrada_valor(j_iter4, j_iter5) = flujo_aire_entrada;
                                    %efectividad_valor(j_iter4, j_iter5) = efectividad;
                                    %P_necesaria(j_iter4, j_iter5) = var_P_necesario;
                                    %var_T_aire_valor(j_iter4, j_iter5) = T_aire_salida - T_aire_NTU(j_iter2);
                                    %var_T_glicol_valor(j_iter4, j_iter5) = T_liq_salida - T_liq_NTU(j_iter1);
                                %end
                                
                                Numero_iteraciones = Numero_iteraciones + 1;
                                N_iteraciones_consecutivas = N_iteraciones_consecutivas + 1;
                                if error < 1 || (N_iteraciones_consecutivas > 60000)
                                    %h_tabla(j_iter1, j_iter2, j_iter3, j_iter4, j_iter5) = h_aire_corregido_mean;
                                    %var_P_tabla(j_iter1, j_iter2, j_iter3, j_iter4, j_iter5) = var_P_necesario;
                                    N_iteraciones_consecutivas = 0;
                                    error = 0;
                                    
                                    %if ((j_iter2 == 13 && j_iter1 == 10) && j_iter3 == 1)
                                        %P_disponible_aire = (1/2) * rho_aire_entrada * v_calculo_final.^2 * 0.8;
                                        %for j_iter6 = 1:length(P_disponible_aire)
                                         %   Q_aire_entrada_ventilador(j_iter4, j_iter5, j_iter6) = interp1(P_vent_interp, Q_vent_interp_P, var_P_necesario - P_disponible_aire(j_iter6), "linear", "extrap"); % m3/s
                                        %end
                                    %end
                                    
                                    
                                end
                                
                            end



                            T_aire_salida = (T_aire_min + T_aire_max)/2;
                            cp_glicol_real = interp1(T_liq, cp_liq, T_liq_media);
                            Q_salida = flujo_aire(j_iter4) * cp_aire * (T_aire_salida - T_aire_NTU(j_iter2));
                            T_liq_salida = T_liq_NTU(j_iter1) - (Q_salida / (flujo_glicol(j_iter5) * cp_glicol_real));

                            T_aire_media = (T_aire_NTU(j_iter2) + T_aire_salida) /2;
                            T_liq_media = (T_liq_NTU(j_iter1) + T_liq_salida) /2;
                            rho_aire_entrada = P_aire_entrada / (287.05 * T_aire_NTU(j_iter2));
                            rho_aire_salida = P_aire_entrada / (287.05 * T_aire_salida);
                            rho_media = 2 * rho_aire_entrada * rho_aire_salida / (rho_aire_entrada + rho_aire_salida);
                            rho_aire_mean = P_aire_entrada / (287.05 * T_aire_media);
                            rho_liq_mean = interp1(T_liq, rho_liq, T_liq_media);
                            mu_aire_mean = interp1(T_aire_rad, mu_aire_rad, T_aire_media);
                            mu_liq_mean = interp1(T_liq, mu_liq, T_liq_media);
                            mu_liq_pared_i = interp1(T_liq, mu_liq, (T_liq_NTU(j_iter1) + T_aire_NTU(j_iter2)) / 2);
                            k_liq_mean = interp1(T_liq, k_liq, T_liq_media);
                            cp_glicol_mean = interp1(T_liq, cp_liq, T_liq_media);

                            Re_liq_mean = 4 * flujo_glicol(j_iter5) * L_glicol / (mu_liq_mean * A_glicol);
                            Pr_liq_mean = mu_liq_mean * cp_glicol_mean / k_liq_mean;

                        
                            if Re_liq_mean >= 10000
                                Nu_liq_mean = 0.023 * Re_liq_mean^0.8 * Pr_liq_mean^0.3; % Dittus-Boelter
                            elseif Re_liq_mean >=3000
                                f = (0.790 * log(Re_liq_mean) - 1.64)^(-2);
                                Nu_liq_mean = ((f/8) * (Re_liq_mean - 1000) * Pr_liq_mean) / (1 + 12.7 * (f/8)^(1/2) * (Pr_liq_mean^(2/3) - 1)) * (mu_liq_mean / mu_liq_pared_i)^(0.14); %Gnielinsky
                            elseif Re_liq_mean >= 0
                                Gz = Re_liq_mean * Pr_liq_mean * Diam_h / L_glicol;
                                if Gz > 2
                                    Nu_liq_mean = 1.86 * Gz^(1/3) * (mu_liq_mean / mu_liq_pared_i)^(0.14);
                                else
                                    Nu_liq_mean = 4.44 * (mu_liq_mean / mu_liq_pared_i)^(0.14);
                                end
                            end
                        

                            %Nu_liq = 0.023 * Re_liq.^0.8 .* Pr_liq.^0.3;
                            h_liq_mean = Nu_liq_mean * k_liq_mean / Diam_h;
                            if h_liq_mean < 0
                                
                                U_tabla(j_iter1, j_iter2, j_iter3, j_iter4, j_iter5) = 0;
                                
                            end


                            Re_mean = Diam_h * flujo_aire(j_iter4) / (mu_aire_mean * Ac_aire);
                            St_Pr_23_mean = interp1(Re_radiador_tablas, St_Pr_23_tablas, Re_mean,"linear","extrap");
                            if St_Pr_23_mean < 0
                                St_Pr_23_mean = 0;
                            end
                            Pr_mean = mu_aire_mean * cp_aire / k_aire;
                            h_aire_mean = St_Pr_23_mean * flujo_aire(j_iter4) * cp_aire / (Pr_mean^(2/3) * Ac_aire);
                            eficiencia_aleta_mean = tanh(sqrt(2 * h_aire_mean / (k_aluminio * t_aleta)) * L_aleta) / (sqrt(2 * h_aire_mean / (k_aluminio * t_aleta)) * L_aleta);
                            eficiencia_aleta_0mean = 1 - Af_A * (1 - eficiencia_aleta_mean);
                            h_aire_corregido_mean = 1./(A_aire./(h_liq_mean * A_glicol) + 1./(h_aire_mean * eficiencia_aleta_0mean));
                            if h_aire_corregido_mean < 0
                                h_aire_corregido_mean = 0;
                            end

                            f_valor = interp1(Re_radiador_tablas, f_radiador_tablas, Re_mean, "linear", "extrap");

                            if Re_mean >= 10000
                                Kc_valor = interp1(sigma_kc_10000, kc_10000, sigma_aleta);
                                Ke_valor = interp1(sigma_ke_10000, ke_10000, sigma_aleta);
                            elseif Re_mean >= 5000
                                Kc_valor1 = interp1(sigma_kc_5000, kc_5000, sigma_aleta);
                                Ke_valor1 = interp1(sigma_ke_5000, ke_5000, sigma_aleta);
                                Kc_valor2 = interp1(sigma_kc_10000, kc_10000, sigma_aleta);
                                Ke_valor2 = interp1(sigma_ke_10000, ke_10000, sigma_aleta);
                                Kc_valor = interp1([5000, 10000], [Kc_valor1, Kc_valor2], Re_mean);
                                Ke_valor = interp1([5000, 10000], [Ke_valor1, Ke_valor2], Re_mean);
                            elseif Re_mean >= 3000
                                Kc_valor1 = interp1(sigma_kc_3000, kc_3000, sigma_aleta);
                                Ke_valor1 = interp1(sigma_ke_3000, ke_3000, sigma_aleta);
                                Kc_valor2 = interp1(sigma_kc_5000, kc_5000, sigma_aleta);
                                Ke_valor2 = interp1(sigma_ke_5000, ke_5000, sigma_aleta);
                                Kc_valor = interp1([3000, 5000], [Kc_valor1, Kc_valor2], Re_mean);
                                Ke_valor = interp1([3000, 5000], [Ke_valor1, Ke_valor2], Re_mean);
                            elseif Re_mean >= 2000
                                Kc_valor1 = interp1(sigma_kc_2000, kc_2000, sigma_aleta);
                                Ke_valor1 = interp1(sigma_ke_2000, ke_2000, sigma_aleta);
                                Kc_valor2 = interp1(sigma_kc_3000, kc_3000, sigma_aleta);
                                Ke_valor2 = interp1(sigma_ke_3000, ke_3000, sigma_aleta);
                                Kc_valor = interp1([2000, 3000], [Kc_valor1, Kc_valor2], Re_mean);
                                Ke_valor = interp1([2000, 3000], [Ke_valor1, Ke_valor2], Re_mean);
                            else
                                Kc_valor1 = interp1(sigma_kc_laminar, kc_laminar, sigma_aleta);
                                Ke_valor1 = interp1(sigma_ke_laminar, ke_laminar, sigma_aleta);
                                Kc_valor2 = interp1(sigma_kc_2000, kc_2000, sigma_aleta);
                                Ke_valor2 = interp1(sigma_ke_2000, ke_2000, sigma_aleta);
                                Kc_valor = interp1([0, 2000], [Kc_valor1, Kc_valor2], Re_mean);
                                Ke_valor = interp1([0, 2000], [Ke_valor1, Ke_valor2], Re_mean);
                            end

                            %Kc_valor = interp1(linspace(0,2000,length(Re_radiador(:,1))), Kc, Re_mean, "linear", "extrap");
                            %if Kc_valor < 0.41
                            %    Kc_valor = 0.395;
                            %end
                            %Ke_valor = interp1(linspace(0,2000,length(Re_radiador(:,1))), Ke, Re_mean, "linear", "extrap");
                            %if Ke_valor > 0.035
                            %    Ke_valor = 0.06;
                            %end
                            valor_G = flujo_aire(j_iter4) / Ac_aire;
                            var_P_necesario = (valor_G)^2/(2 * rho_aire_entrada) * ((Kc_valor + 1 - sigma_aleta^2) + 2 * (rho_aire_entrada / rho_aire_salida - 1) + f_valor * A_Ac * (rho_aire_entrada / rho_media) - (1 - sigma_aleta^2 - Ke_valor) .* (rho_aire_entrada / rho_aire_salida));
                                
                            cp_glicol_var = interp1(T_liq, cp_liq, T_liq_media);
                                                        
                            C_aire = flujo_aire(j_iter4) * cp_aire;
                            C_glicol = flujo_glicol(j_iter5) * cp_glicol_var;

                            C_min = min(C_aire, C_glicol);
                            C_max = max(C_aire, C_glicol);
                            relacc = C_min / C_max;
                            if relacc > 1
                                relacc = 1;
                            end

                            NTU = h_aire_corregido_mean * A_aire/ C_min;
                            if NTU < 0
                                efectividad = 0;
                            end

                            if relacc <= 0.25
                                efectividad_0 = interp1(NUT_valoresC0, efectividad_valores_C0, NTU);
                                efectividad_25 = interp1(NUT_valores_C025, efectividad_valores_C025, NTU);
                                efectividad = interp1([0, 0.25], [efectividad_0, efectividad_25], relacc);
                            elseif relacc <= 0.5
                                efectividad_25 = interp1(NUT_valores_C025, efectividad_valores_C025, NTU);
                                efectividad_50 = interp1(NUT_valores_C050, efectividad_valores_C050, NTU);
                                efectividad = interp1([0.25, 0.5], [efectividad_25, efectividad_50], relacc);
                            elseif relacc <= 0.75
                                efectividad_50 = interp1(NUT_valores_C050, efectividad_valores_C050, NTU);
                                efectividad_75 = interp1(NUT_valores_C075, efectividad_valores_C075, NTU);
                                efectividad = interp1([0.5, 0.75], [efectividad_50, efectividad_75], relacc);
                            elseif relacc <= 1
                                efectividad_75 = interp1(NUT_valores_C075, efectividad_valores_C075, NTU);
                                efectividad_100 = interp1(NUT_valores_C100, efectividad_valores_C100, NTU);
                                efectividad = interp1([0.75, 1], [efectividad_75, efectividad_100], relacc);
                            end
                            Q_max = C_min * (T_liq_NTU(j_iter1) - T_aire_NTU(j_iter2));
                            Q_real = efectividad * Q_max;
                            
                        
                            if ((j_iter2 == 13 && j_iter1 == 10) && j_iter3 == 1) 
                                h_valor(j_iter4, j_iter5) = h_aire_corregido_mean;
                                Q_valor_radiador(j_iter4, j_iter5) = Q_real;
                                flujo_aire_entrada_valor(j_iter4, j_iter5) = flujo_aire(j_iter4);
                                efectividad_valor(j_iter4, j_iter5) = efectividad;
                                P_necesaria(j_iter4, j_iter5) = var_P_necesario;
                                var_T_aire_valor(j_iter4, j_iter5) = T_aire_salida - T_aire_NTU(j_iter2);
                                var_T_glicol_valor(j_iter4, j_iter5) = T_liq_salida - T_liq_NTU(j_iter1);
                                G_valor(j_iter4, j_iter5) = valor_G;
                                Re_valor(j_iter4, j_iter5) = Re_mean;
                                eficiencia_valor(j_iter4, j_iter5) = eficiencia_aleta_0mean;
                            end
                                
                            
                            U_tabla(j_iter1, j_iter2, j_iter3, j_iter4, j_iter5) = h_aire_corregido_mean;
                            var_P_tabla(j_iter1, j_iter2, j_iter3, j_iter4, j_iter5) = var_P_necesario;
                            Q_valor_tabla(j_iter1, j_iter2, j_iter3, j_iter4, j_iter5) = Q_real;
                            h_aire_tabla(j_iter1, j_iter2, j_iter3, j_iter4, j_iter5) = h_aire_mean * eficiencia_aleta_0mean;
                            h_glicol_tabla(j_iter1, j_iter2, j_iter3, j_iter4, j_iter5) = h_liq_mean;
                                                                    
                            if ((j_iter2 == 13 && j_iter1 == 10) && j_iter3 == 1)
                                P_disponible_aire = (1/2) * rho_aire_entrada * v_calculo_final.^2 * 0.8;
                                for j_iter6 = 1:length(P_disponible_aire)
                                    Q_aire_entrada_ventilador(j_iter4, j_iter5, j_iter6) = interp1(P_vent_interp, Q_vent_interp_P, var_P_necesario - P_disponible_aire(j_iter6), "linear", "extrap"); % m3/s
                                end
                            end
                                    
                            


                        end
                    
                end
            end
        end
    end
end
U_tabla(isnan(U_tabla)) = 0;
var_P_tabla(isnan(var_P_tabla)) = 0;
Q_valor_tabla(isnan(Q_valor_tabla)) = 0;

% Valores para la peor fase %
% El valor maximo a disipar de forma continua es el de la fase de ascenso 
% final

% Calculo el flujo de aire a esa velocidad
P_ascenso_final_altura = 101325 * (1 - 0.0065 * h / 288.15)^(9.81 / (287.05 * 0.0065));
T_ascenso_final_peor_condicion = (273.15 + 40) - 0.0065 * h;
rho_ascenso_final_peor_condicion = P_ascenso_final_altura / (287.05 * T_ascenso_final_peor_condicion);
flujo_aire_ascenso_final = v_front(33) * rho_ascenso_final_peor_condicion * A_fr; % El que llega a cada radiador
P_ram_ascenso_final = 0.85 * (1/2) * rho_ascenso_final_peor_condicion * v_aeronave(33)^2;
calor_ascenso_final_por_radiador = Q_ascenso_final_calor / 2;
for iteracion_valores = 1:length(flujo_aire)
    for iteracion_valores2 = 1:length(flujo_glicol)
        U_valores_ascenso_final(iteracion_valores, iteracion_valores2) = (U_tabla(9,10,end,iteracion_valores, iteracion_valores2) + U_tabla(10,10,end,iteracion_valores, iteracion_valores2))/2;
        Q_valores_ascenso_final(iteracion_valores, iteracion_valores2) = (Q_valor_tabla(9,10,end,iteracion_valores, iteracion_valores2) + Q_valor_tabla(10,10,end,iteracion_valores, iteracion_valores2))/2;
        P_valores_ascenso_final(iteracion_valores, iteracion_valores2) = (var_P_tabla(9,10,end,iteracion_valores, iteracion_valores2) + var_P_tabla(10,10,end,iteracion_valores, iteracion_valores2))/2;
    end
end
for iteracion_valores3 = 1:length(flujo_glicol)
    %Q_evacuado_radiador(iteracion_valores3) = interp1(flujo_aire, Q_valores_ascenso_final(:,iteracion_valores3), flujo_aire_ascenso_final);
    %P_valor_radiador(iteracion_valores3) = interp1(flujo_aire, P_valores_ascenso_final(:,iteracion_valores3), flujo_aire_ascenso_final);
    %U_valor_radiador(iteracion_valores3) = interp1(flujo_aire, U_valores_ascenso_final(:,iteracion_valores3), flujo_aire_ascenso_final);
    flujo_aire_valor_radiador_ascenso_final(iteracion_valores3) = interp1(P_valores_ascenso_final(:,iteracion_valores3), flujo_aire, P_ram_ascenso_final);
    Q_evacuado_radiador(iteracion_valores3) = interp1(flujo_aire, Q_valores_ascenso_final(:,iteracion_valores3), flujo_aire_valor_radiador_ascenso_final(iteracion_valores3));
    P_valor_radiador(iteracion_valores3) = interp1(flujo_aire, P_valores_ascenso_final(:,iteracion_valores3), flujo_aire_valor_radiador_ascenso_final(iteracion_valores3));
    U_valor_radiador(iteracion_valores3) = interp1(flujo_aire, U_valores_ascenso_final(:,iteracion_valores3), flujo_aire_valor_radiador_ascenso_final(iteracion_valores3));
end
% Los radiadores y los ventiladores deben estar dimensionados para esa fase y
% luego se comprueba que cumpla para el resto de fases

% Fase de despegue a max potencia
calor_despegue_por_radiador = Q_despegue_calor / 2;
T_despegue_peor_condicion = (273.15 + 40);
rho_despegue_peor_condicion = 101325 / (287.05 * T_despegue_peor_condicion);
for iteracion_valores = 1:length(flujo_aire)
    for iteracion_valores2 = 1:length(flujo_glicol)
        U_valores_despegue(iteracion_valores, iteracion_valores2) = (U_tabla(10,13,1,iteracion_valores, iteracion_valores2));
        Q_valores_despegue(iteracion_valores, iteracion_valores2) = (Q_valor_tabla(10,13,1,iteracion_valores, iteracion_valores2));
        P_valores_despegue(iteracion_valores, iteracion_valores2) = (var_P_tabla(10,13,1,iteracion_valores, iteracion_valores2));
    end
end
flujo_aire_necesario_despegue = interp1(Q_valores_despegue(:,7), flujo_aire, calor_despegue_por_radiador);
caudal_aire_necesario_despegue = flujo_aire_necesario_despegue / rho_despegue_peor_condicion;
Perdidas_presion_entrada_salida = 0.85; % 85%
P_aire_necesario_despegue = interp1(flujo_aire, P_valores_despegue(:,7), flujo_aire_necesario_despegue) / Perdidas_presion_entrada_salida;

N_ventiladores_serie = ceil(P_aire_necesario_despegue / (0.6 * max(P_vent_interp))); % 0.6 para estar en zona de maxima eficiencia
P_capa = P_aire_necesario_despegue / N_ventiladores_serie;
%Q_fan1 = max(Q_vent_interp_P) * sqrt(1 - P_capa / max(P_vent_interp));
Q_fan1 = interp1(P_vent_interp, Q_vent_interp_P, P_capa);
N_ventiladores_paralelo = ceil(caudal_aire_necesario_despegue/Q_fan1);
N_total = N_ventiladores_paralelo * N_ventiladores_serie;
% Hay dos radiadores, entonces hay 4 ventiladores en paralelo

% Ahora tengo que dimensionar los conductos de salida variables con la peor situacion
% (despegue). Serian algo similar a una toma sumergida NACA + control con
%tobera de geometria variable en salida

cd_cowl = 0.95; % Valor entre 0.93-1 para una tobera
var_P_salida_despegue = P_aire_necesario_despegue * 0.92 - interp1(flujo_aire, P_valores_despegue(:,7), flujo_aire_necesario_despegue);
A_max_cowl = (flujo_aire_necesario_despegue / (cd_cowl * sqrt(2 * rho_despegue_peor_condicion * var_P_salida_despegue))) * 1.2; % margen de seguridad del 20%

% Estos son uno por radiador y son los que regulan que el motor no se
% sobrecaliente en despegue ni se sobreenfrie en aterrizaje
%}

%{
rpm_max_vent = 4750;
rpm_min_vent = 1200;
% Creacion de la lookup table
coef = polyfit(Q_vent_interp_P, P_vent_interp, 2);
rpm_vect = 0:250:4750;
caudal_vect = 0:0.2:3;
matriz_P = zeros(length(rpm_vect), length(caudal_vect));
k_freno = 35; % coeficiente de obstruccion supuesto a 0 rpm


% Matriz de valores de la tabla de presiones
for i_iter10 = 1:length(rpm_vect)
    rpm_actual_vent = rpm_vect(i_iter10);
    for j_iter10 = 1:length(caudal_vect)
        caudal_actual_vent = caudal_vect(j_iter10);

        if rpm_actual_vent == 0
            matriz_P(i_iter10, j_iter10) = - k_freno * caudal_actual_vent^2;
        else
            caudal_equivalente = caudal_actual_vent * (rpm_max_vent / rpm_actual_vent);
            P_equivalente = polyval(coef, caudal_equivalente);
            P_teorica = P_equivalente * (rpm_actual_vent / rpm_max_vent)^2;
            matriz_P(i_iter10, j_iter10) = P_teorica;
        end
    end
end

factor_reduccion = rpm_vect ./ 4750; % factor de reduccion
for i_iter11 = 1:length(Q_vent_interp_P)
    for j_iter11 = 1:length(factor_reduccion)
        caudal_ventilador_nuevo(i_iter11, j_iter11) = Q_vent_interp_P(i_iter11) * N_ventiladores_paralelo * factor_reduccion(j_iter11); % rpm por columnas y caudales por filas y 1 ventiladores en paralelo
        presion_ventilador_nuevo(i_iter11, j_iter11) = P_vent_interp(i_iter11) * N_ventiladores_serie * factor_reduccion(j_iter11)^2;
    end
end
for i_iter12 = 1:length(caudal_vect)
    for j_iter12 = 1:length(rpm_vect)
        Q_base(i_iter12, j_iter12) = caudal_vect(i_iter12) * (rpm_max_vent / rpm_vect(j_iter12));
        if rpm_vect(j_iter12) >= rpm_min_vent
            if isbetween(Q_base(i_iter12, j_iter12), Q_vent_interp_P(1) * N_ventiladores_paralelo, Q_vent_interp_P(end) * 2) == 1
                P_base = interp1(Q_vent_interp_P * N_ventiladores_paralelo, P_vent_interp, Q_base(i_iter12, j_iter12));
                P_tabla_final(i_iter12, j_iter12) = P_base * N_ventiladores_serie * (rpm_vect(j_iter12) / rpm_max_vent)^2;
            else
                P_base = 0;
                P_tabla_final(i_iter12, j_iter12) = P_base * N_ventiladores_serie * (rpm_vect(j_iter12) / rpm_max_vent)^2;
            end
        else
            P_tabla_final(i_iter12, j_iter12) = 0;
        end
    end
end
%}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% Pesos %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
V_hueco_aire = A_aire * Diam_h / 4; % Kays y London
V_hueco_glicol = Ac_glicol * L_glicol;
V_solido = V_aleta - (V_hueco_aire + V_hueco_glicol);
rho_nucleo = 2700; % kg/m3 aluminio serie 6000
Peso_nucleo = V_solido * rho_nucleo; % Por radiador
Peso_colectores = 0.15 * Peso_nucleo; % Estimacion de Roskam, Shah y Sekulic
Peso_carcasa_anclajes = 0.1 * Peso_nucleo; % Estimacion Roskam
Peso_seco = Peso_nucleo + Peso_colectores + Peso_carcasa_anclajes;
Peso_glicol_radiador = V_hueco_glicol * interp1(T_liq, rho_liq, 70 + 273.15);
Peso_total_radiadores = (Peso_seco + Peso_glicol_radiador) * 2;
% El radiador solo dispone generalmente de entre el 25 y 40% del glicol
% total a llevar
Peso_ventiladores = N_ventiladores_paralelo * N_ventiladores_serie * 2 * 2.5; % Peso unitario es de 2.5 y 2 radiadores