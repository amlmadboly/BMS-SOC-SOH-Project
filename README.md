Battery Management System (BMS) — SOC & SOH Estimation

Master's Thesis Project | MATLAB/Simulink R2024b
Overview

This work develops a Battery Management System (BMS) for Lithium-ion cells, with a focus on State of Charge (SOC) and State of Health (SOH) estimation under realistic operating conditions. The models and algorithms are implemented and validated in MATLAB/Simulink R2024b.

 Key Contributions
Equivalent Circuit Modeling (ECM): A first-order RC (1RC) model is used for parameter identification and extraction.
SOC Estimation: An Extended Kalman Filter (EKF) is implemented and evaluated against a Coulomb Counting baseline.
SOH Estimation: Capacity fade is tracked via Incremental Capacity Analysis (ICA).
Thermal Modeling: Electro-thermal coupling is incorporated to capture temperature-dependent behavior.
End-of-Life (EOL) Prediction: A data-driven model is applied to forecast capacity degradation.
 Dataset

Algorithms are validated on the NASA Battery Prognostics Dataset (B0005), which comprises charge/discharge cycles recorded across varying temperatures and load profiles.

 Tools & Environment
MATLAB / Simulink R2024b — MATLAB Function Blocks are used for custom algorithm implementation.
 Repository Structure