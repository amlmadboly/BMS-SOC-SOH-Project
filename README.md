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

The algorithms are validated on the NASA Battery Prognostics Dataset (batteries B0005, B0006, B0007, and B0018). The dataset records repeated charge/discharge cycles under the following conditions:

Ambient Temperature: 24°C
End-of-Life (EOL) Criterion: 30% capacity fade from the rated value (2.0 Ah → 1.4 Ah)
Operation Types: Charge, discharge, and electrochemical impedance spectroscopy (EIS)
Measured Variables:
Voltage_measured — terminal voltage (V)
Current_measured — output current (A)
Temperature_measured — cell surface temperature (°C)
Capacity — discharge capacity to a 2.7 V cutoff (Ah)
Rectified_impedance — calibrated, smoothed internal impedance (Ω)

This dataset has been used in prior work for both Remaining Useful Charge (RUC) and Remaining Useful Life (RUL) prediction tasks, and it is adopted here for the same purposes.

 Tools & Environment
MATLAB / Simulink R2024b — MATLAB Function Blocks are used for custom algorithm implementation.
 Repository Structure

 Sample Results
*(Figures and plots will be added here upon publication)*
- SOC estimation accuracy vs. reference
- SOH degradation curve over 168 cycles
- 1RC model voltage response validation

Contact
For academic collaboration or PhD opportunities:
- Email: Amal.Abdelrahman01365_Postgraduate@techedu.helwan.edu.eg
- LinkedIn: https://www.linkedin.com/in/aml-madboly-281515250