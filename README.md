# Rankine Cycle Simulator (XSteam)

**Energy Systems | Thermodynamics | MATLAB**

## Overview

This project is a MATLAB-based thermodynamic simulator for analyzing steam power cycles using the **XSteam** water and steam property library. It provides a workflow for evaluating and comparing **ideal Rankine**, **reheat Rankine**, and **regenerative Rankine** cycle configurations.

## Project Objective

Develop a computational tool that uses steam-table properties to determine cycle state points and quantify the effects of different power-cycle configurations on turbine work, pump work, heat transfer, and thermal efficiency.

## Engineering Approach

The simulator uses MATLAB and XSteam to retrieve thermodynamic properties at relevant cycle states. Energy balances are applied to the turbine, pump, boiler, condenser, and, where applicable, reheat and regeneration processes.

The workflow supports three cycle configurations:

- **Ideal Rankine cycle:** Baseline steam power cycle with pumping, heat addition, expansion, and condensation.
- **Reheat Rankine cycle:** Includes reheating between turbine expansion stages for comparative performance analysis.
- **Regenerative Rankine cycle:** Incorporates feedwater heating to examine the effect of regeneration on cycle performance.

An interactive MATLAB workflow allows users to evaluate configurations and compare calculated outputs.

## Thermodynamic Calculations

For steady-flow components, the simulator uses state enthalpies to evaluate specific work and heat transfer. Representative performance relations include:

- Turbine specific work: `w_t = h_in - h_out`
- Pump specific work: `w_p = h_out - h_in`
- Net specific work: `w_net = w_t - w_p` (with appropriate mass-flow weighting for cycles with extraction or multiple stages)
- Thermal efficiency: `eta_th = w_net / q_in`

For reheat and regenerative configurations, the energy balances account for the relevant additional stages and flow paths. XSteam supplies the required water/steam properties from specified thermodynamic states.

## Results and Outcomes

The simulator enables repeatable calculations of thermodynamic state properties, turbine and pump work, heat transfer, and cycle thermal efficiency. It supports direct comparisons of ideal, reheat, and regenerative Rankine cycles under selected operating conditions.

This is a **computational analysis project**; the reported outcomes refer to model calculations rather than experimental power-plant validation.

## Tools and Methods

- MATLAB
- XSteam (water and steam thermodynamic properties)
- First-law energy balances
- Rankine cycle analysis
- Thermodynamic performance comparison

## Project Scope

The repository documents a thermodynamic simulation approach for studying steam power cycles. Specific input ranges, model assumptions, and run instructions should be checked against the MATLAB source files and the installed XSteam version.
