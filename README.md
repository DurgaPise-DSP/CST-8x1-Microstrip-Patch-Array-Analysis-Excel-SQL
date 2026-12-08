# 8x1 Microstrip Patch Array Using Corporate Feed — Simulation, VNA Measurement & Data Analysis (2.4 GHz)

## Project Overview
End-to-end design, 3D electromagnetic simulation, hardware fabrication, VNA measurement validation, and structured tabular/SQL analysis of an **8x1 linear microstrip patch antenna array with a 1-to-8 corporate feed network** operating in the **2.4 GHz** band.

## Hardware, Simulation & Analytical Workflow
* **Antenna & Feed Architecture:** 8 linear rectangular copper radiating patches (`1.5 cm × 1.3 cm` each, `2.5 cm` center-to-center spacing) on a `21.5 cm × 4.0 cm` **FR-4** substrate (`εr = 4.4`, thickness `1.57 mm`) fed by a symmetrical 1-to-8 corporate microstrip feed network with a `50 Ω` SMA connector.
* **3D EM Simulation & Prototyping:** Modeled and optimized in **CST Studio Suite**, exported to DXF for fabrication on FR-4, and measured across **1,001 frequency sweep points** (`0.0001 GHz` to `6.9111 GHz`) on a Rohde & Schwarz ZVH8 Vector Network Analyzer (`Bridge Mode: S11`).
* **Data Cleaning & Standardization:** Removed 45 instrument metadata header rows per CSV export, merged return loss and VSWR sweeps across matching frequencies, converted `Hz` to `GHz`, and cleared `1E+33` VSWR overflow values.
* **Microsoft Excel:** Built `Cleaned_Data` (`IF`, `AND` threshold flags for `Below_Minus10dB` and `Band_24GHz`) and `S11_Summary` (`COUNTA`, `MIN`, `COUNTIF`, `AVERAGEIF` summary tables and an $S_{11}$ vs. frequency chart).
* **SQL (SQLite / DBeaver):** Queried `Antenna_S11_Cleaned` to compute full-sweep KPIs, compare `2.35–2.45 GHz` band performance against out-of-band frequencies, rank top return loss points around `2.4 GHz`, and verify matched points meeting $\le -10\text{ dB}$.

## Key Results Summary
* **CST Simulation vs. VNA Validation:**
  * **Return Loss ($S_{11}$):** Simulated `-16.83 dB` at `2.393 GHz` vs. VNA measured `-16.15 dB` at `2.391 GHz` (Marker 1 readout at `2.3913 GHz`).
  * **VSWR & Impedance:** Measured VSWR of `1.47` at `2.391 GHz` with Smith Chart input impedance of `52.7 + j37.0 Ω`.
  * **3D Radiation Gain:** Simulated broadside peak gain of `15.57 dBi` at `2.373 GHz`.
* **Sweep & SQL Analysis (`1,001` points, `0.0001–6.9111 GHz`):**
  * **Full Sweep:** Overall minimum $S_{11}$ of `-30.07 dB`, average $S_{11}$ of `-5.55 dB`, and `152` points at or below `-10 dB`.
  * **Target Band (`2.35–2.45 GHz`):** All `14` sweep points in this band average `-15.09 dB` with a peak return loss of `-16.05 dB` (at `2.3775 GHz`).

## Repository Contents
* `Antenna_S11_Analysis.xlsx` — Excel workbook containing `S11_Summary` (KPIs, band breakdown, and $S_{11}$ chart) and `Cleaned_Data` (1,001 sweep rows and formulas).
* `Antenna_S11_Cleaned.csv` — Cleaned 1,001-row dataset imported into DBeaver for SQL analysis.
* `antenna_s11_queries.sql` — SQLite queries for sweep KPIs, `2.35–2.45 GHz` band comparison, top return loss frequencies, and $\le -10\text{ dB}$ points.

## Dashboard & Query Previews

### Excel Summary Dashboard
![Antenna S11 Excel Dashboard](antenna_s11_dashboard.png)

### SQL Query Previews (DBeaver)

**1. Overall Sweep KPIs**
![Query 1 Output](antenna_sql_query1.png)

**2. Target 2.35–2.45 GHz Band vs. Outside Band**
![Query 2 Output](antenna_sql_query2.png)

**3. Top 5 Best Return Loss Frequencies Around 2.4 GHz (2.30–2.50 GHz)**
![Query 3 Output](antenna_sql_query3.png)

**4. Points Meeting <= -10 dB Benchmark Around 2.4 GHz (2.30–2.50 GHz)**
![Query 4 Output](antenna_sql_query4.png)
