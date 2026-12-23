# Hydrogen Fuel Cell Hybrid Aircraft Model

MATLAB and Simulink models for sizing and simulating an aircraft propulsion system combining a hydrogen fuel cell, battery, DC motor, and propeller.

The repository includes five MATLAB sizing scripts, eleven Simulink models, and MATLAB data (`.mat`) files containing flight profiles and simulation results.

## Requirements

- MATLAB/Simulink R2026a
- Simscape
- Stateflow

The models were created with MATLAB/Simulink R2026a and require the listed toolboxes and libraries to run.

## Repository Contents

### MATLAB scripts

| Script | Purpose |
| --- | --- |
| `helice_final_mas_despegue_nuevo_modif.m` | Propeller sizing and DC-motor parameters |
| `curvas_fuel_cell_nuevo.m` | Fuel-cell sizing and nominal operating conditions |
| `parametros_init_simulacion_v5_nuevo_modif.m` | Flight, fuel-cell, battery, heat-exchanger, and fan simulation parameters |
| `calculos_nuevo_modif.m` | Battery sizing, fuel-cell power-density and area calculations, and aircraft-range calculation |
| `fuel_cell_simulink_prueba_nuevo_modif.m` | Fuel-cell simulation parameters and thermal-control parameters |

### Simulink models

| Model | Purpose |
| --- | --- |
| `bateria_v8_comprobacion_new_mod.slx` | Battery model using Simscape and an equivalent Simulink-block model for comparison |
| `motor_DC_prueba_nuevo.slx` | DC-motor model using Simscape and an equivalent Simulink-block model for comparison |
| `pila_hidrogeno_vfinal_flujos_reac_edit_nuevo_modif.slx` | Fuel-cell model for nominal and degraded operation during takeoff, climb, recharge, cruise, and maximum-speed phases |
| `prueba_helice_1_nuevo.slx` | Propeller model configured with parameters from `helice_final_mas_despegue_nuevo_modif.m` |
| `prueba_helice_motor_juntos_simplificado_curvas_copia_new_mod.slx` | Standard combined propeller and motor model for flight and propulsion calculations |
| `prueba_helice_motor_juntos_simplificado_curvas_copia_new_mod_mejorado.slx` | Combined propeller and motor model for flight density, altitude, drag, airspeed, and demanded-power calculations |
| `union_pila_y_bateria_simplificado7_nuevo3_simp_mod.slx` | Base combined fuel-cell and battery model |
| `union_pila_y_bateria_simplificado7_nuevo3_simp_mod40.slx` | Combined model configured for an ambient temperature of 40 °C |
| `union_pila_y_bateria_simplificado7_nuevo3_simp_modSoC.slx` | Combined model configured with an initial battery state of charge of 98.5% |
| `union_pila_y_bateria_simplificado7_nuevo3_simp_modPEMFC.slx` | Combined model configured to simulate fuel-cell loss at 4200 s |
| `union_pila_y_bateria_simplificado7_nuevo3_simp_mod_bat.slx` | Combined model configured to simulate battery-cell loss |

For the battery-loss model, set the active-cell count in the **Battery (Table-based)** block to 93 or 72 to run the corresponding case.

### Flight data

| File | Contents |
| --- | --- |
| `altura_vuelo_nueva_modif.mat` | Aircraft-altitude profile |
| `densidad_vuelo_nueva_modif.mat` | Flight-envelope density profile |
| `potencia_motor_nueva_modif.mat` | DC-motor power demand |
| `velocidad_deseada_IAS_nuevo2.mat` | Desired-indicated-airspeed profile used by the propeller-and-motor model |
| `velocidad_deseada_nueva_modif.mat` | Desired-speed profile used by the combined fuel-cell and battery models |
| `velocidad_vuelo_nueva_modif.mat` | True-airspeed profile |

## Quick Start

1. Install MATLAB R2026a with Simscape and Stateflow.
2. Clone or download this repository.
3. Open MATLAB and set the repository directory as the current MATLAB folder.
4. Run the initialization and sizing script you need (when needed if changes are made), e.g.:

```matlab
run("parametros_init_simulacion_v5_nuevo_modif.m")
```

5. Open the desired `.slx` model and press **Run**.

Keep the MATLAB scripts, `.slx` models, and `.mat` files in the same directory unless their paths are updated explicitly.

## Recommended Execution Workflow

The Simulink files include a pre-execution of the matlab scripts required, therefore, the direct execution of the desired Simulink file is allowed:

1. Run `prueba_helice_motor_juntos_simplificado_curvas_copia_new_mod_mejorado.slx` to generate the flight-profile results.
2. Run `union_pila_y_bateria_simplificado7_nuevo3_simp_mod.slx` or one of its configuration variants.

The combined models use flight data supplied through `Signal Editor` blocks.

## Troubleshooting

### Signal Editor cannot find a `.mat` file

Open the model's **Signal Editor** block and verify that the data-file path points to the repository directory.

If a `Signal Editor` block from R2026a does not recognize or open the `.mat` file:

1. Remove the affected block.
2. Insert a new **Signal Editor** block from the Simulink Library Browser.
3. Point the new block to the appropriate `.mat` file.
4. Run the model again.

### Local MATLAB rejects a model filename

The full filename of `prueba_helice_motor_juntos_simplificado_curvas_copia_new_mod_mejorado.slx` can exceed the 260-character path limit on some local Windows installations. Move or rename the model to a shorter local path if needed, and remove the `_mejorado` suffix if it conflicts with the environment.

After renaming or moving a model, verify that all referenced `.mat` files and MATLAB initialization scripts use valid paths.

### Simulink model requires pre-execution of `.mat` files

If a Simulink model does not execute directly when the run button is pressed and the troubleshooting actions described before have been applied, the following execution workflow shall be followed:

1. Run `helice_final_mas_despegue_nuevo_modif.m` for propeller and motor parameters.
2. Run `calculos_nuevo_modif.m` for battery sizing.
3. Run `parametros_init_simulacion_v5_nuevo_modif.m` to initialize simulation parameters.
4. Run `fuel_cell_simulink_prueba_nuevo_modif.m` to initialize fuel-cell and thermal-control simulation parameters.
5. Run `prueba_helice_motor_juntos_simplificado_curvas_copia_new_mod_mejorado.slx` to generate the flight-profile results.
6. Run `union_pila_y_bateria_simplificado7_nuevo3_simp_mod.slx` or one of its configuration variants.

The combined models use flight data supplied through `Signal Editor` blocks.

## Authors

- Alejandro Fernández de Luco Villarán — alejandrofdezdeluco@gmail.com
- Pablo Venegas Bosom — pablo.venegas@cta.aero
- Adrián García Gutiérrez — a.gutierrez@unileon.es
- Gaizka Ansorena Pinedo — gaizka.ansorena@cta.aero
