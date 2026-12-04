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
## 🏗️ System Architecture

```mermaid
graph TD
    subgraph BATTERY["🔋 Li-ion Battery — NASA B0005"]
        BAT["Charge/Discharge Cycles<br/>@ 24°C Ambient Temperature<br/>EOL Criterion: 2.0 Ah → 1.4 Ah"]
    end

    BAT -->|V_meas| DAQ
    BAT -->|I_sim| DAQ

    DAQ["📡 Data Acquisition Layer<br/>Voltage, Current, Temperature Sensors"]

    DAQ --> ECM

    subgraph ECM["⚡ 1RC Equivalent Circuit Model"]
        VOC["U_oc — Open Circuit Voltage"]
        RC["R₀ Ohmic + R₁C₁ Polarization<br/>Parameters: R₀, R₁, C₁"]
        VOC --> RC
    end

    ECM --> CC
    ECM --> EKFSOC
    ECM --> EKFSOH

    CC["📊 Coulomb Counting<br/>Baseline<br/>SOC = SOC₀ − ∫I dt / Cₙ"]
    EKFSOC["🔮 EKF — SOC Estimator<br/>State: SOC, V_c1<br/>Matrices: F, H, Q, R"]
    EKFSOH["🔮 EKF — SOH Estimator<br/>Tracks R₀ growth<br/>Links to capacity fade"]

    CC -->|SOC_baseline| VAL
    EKFSOC -->|SOC_EKF| VAL
    EKFSOH -->|SOH%, R₀_est| VAL

    VAL["✅ Validation & Comparison Layer<br/>• RMSE: Baseline vs EKF<br/>• Convergence analysis<br/>• Joule Heating: P = I²R₀<br/>• Safety risk assessment"]

    style BATTERY fill:#e1f5ff,stroke:#01579b,stroke-width:2px
    style ECM fill:#fff3e0,stroke:#e65100,stroke-width:2px
    style VAL fill:#e8f5e9,stroke:#1b5e20,stroke-width:2px
    style DAQ fill:#f3e5f5,stroke:#4a148c,stroke-width:1px
    style CC fill:#fce4ec,stroke:#880e4f,stroke-width:1px
    style EKFSOC fill:#fce4ec,stroke:#880e4f,stroke-width:1px
    style EKFSOH fill:#fce4ec,stroke:#880e4f,stroke-width:1px
```

*Figure 1: High-level architecture of the BMS estimation framework, showing the integration of 1RC ECM with EKF-based SOC/SOH estimators and Coulomb Counting baseline.*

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