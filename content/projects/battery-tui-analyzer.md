
+++
title = "Battery TUI Analyzer"
date = 2026-12-02
draft = false
description = "CFD post-processing software for temperature uniformity analysis."
showToc = false
+++

{{< projecthero
  category="OPEN-SOURCE SOFTWARE / CFD / THERMAL ENGINEERING"
  heading="Battery Temperature Uniformity Analyzer"
  description="An open-source Python application for evaluating thermal uniformity, comparing CFD results, and analyzing individual battery cells."
  demo="https://battery-tui-analyzer.streamlit.app/"
  github="https://github.com/vamsi-tangirala/battery-tui-analyzer"
>}}

## Overview

Battery TUI Analyzer is a Python-based application built with Streamlit to simplify the post-processing of CFD temperature data.

It provides a unified workflow for evaluating thermal uniformity across individual simulation cases, multiple datasets, and battery cell zones.

## Key Capabilities

- **Temperature analysis:** Calculate minimum, maximum, mean, and standard deviation.
- **Uniformity assessment:** Evaluate TUI, coefficient of variation, and temperature difference.
- **Cell-wise analysis:** Examine temperature distributions across individual battery cells.
- **Case comparison:** Compare thermal performance across multiple simulations.
- **File compatibility:** CSV, supported ANSYS Fluent HDF5 datasets, and basic OpenFOAM scalar fields.
- **Results export:** Export calculated statistics as CSV.

## Technical Details

| Component | Technology |
|---|---|
| Programming language | Python |
| User interface | Streamlit |
| Data processing | NumPy, Pandas |
| HDF5 processing | h5py |
| Visualization | Matplotlib |
| Simulation data | ANSYS Fluent, OpenFOAM, CSV |



## Thermal Uniformity

The Temperature Uniformity Index (TUI) quantifies the uniformity of temperature distribution within a battery cell or system.

<div class="math-display">
\[
\mathrm{TUI} = \frac{1}{1+\frac{\sigma_T}{\overline{T}}}
\]
</div>

**Where:**

- <span class="math-inline">$\sigma_T$</span> = Standard deviation of temperature (K)
- <span class="math-inline">$\overline{T}$</span> = Mean absolute temperature (K)

A TUI value approaching **1** indicates a more uniform temperature distribution, while lower values indicate greater temperature variation.



## Applications

- Lithium-ion battery thermal management
- CFD simulation post-processing
- Battery pack temperature evaluation
- Cooling system comparison
- Thermal design optimization
