# Intel Sustainability Impact Analysis

## Project Overview

This SQL data analytics project evaluates the environmental impact of device repurposing by analyzing 601,740 device records representing the year 2024.

The analysis focuses on estimated energy savings, CO₂ emission reductions, device characteristics, and regional sustainability trends.

This project was completed as part of the Global Career Accelerator Data Analytics program.

## Business Problem

Repurposing electronic devices can help reduce electronic waste, energy consumption, and carbon emissions by extending the useful life of existing devices.

The objective of this analysis is to identify which devices and regions should be prioritized to maximize the environmental benefits of a device repurposing program.

## Project Objectives

- Analyze the overall environmental impact of repurposed devices.
- Calculate estimated energy savings and CO₂ emission reductions.
- Compare sustainability performance between laptops and desktops.
- Analyze the relationship between device age and environmental impact.
- Evaluate sustainability trends across geographic regions.
- Develop data-driven business recommendations.

## Dataset Description

The project uses two relational database tables.

### intel.device_data

| Column | Description |
|---|---|
| device_id | Unique device identifier |
| device_type | Laptop or desktop |
| model_year | Device manufacturing year |

### intel.impact_data

| Column | Description |
|---|---|
| impact_id | Unique impact record identifier |
| device_id | Identifier linking the two tables |
| usage_purpose | Purpose of device repurposing |
| power_consumption | Device power consumption in watts |
| energy_savings_yr | Estimated annual energy savings in kWh |
| co2_saved_kg_yr | Estimated annual CO₂ savings in kilograms |
| recycling_rate | Percentage of the device that is recyclable |
| region | Geographic region |

The tables were joined using the device_id column.

## Tools and Technical Skills

- SQL
- Relational databases
- INNER JOIN
- Common Table Expressions (CTEs)
- CASE WHEN statements
- Aggregate functions: COUNT, SUM, AVG
- GROUP BY
- Data segmentation
- Window functions
- PARTITION BY
- KPI calculation
- Business data analysis

## Analysis Process

### 1. Data Preparation

- Joined the device and impact datasets.
- Calculated device age based on the manufacturing year.
- Classified devices into age categories using CASE WHEN statements.

### 2. Key Performance Indicators

- Calculated the total number of repurposed devices.
- Evaluated average annual energy savings per device.
- Calculated total estimated energy savings.
- Converted estimated CO₂ savings from kilograms to metric tons.

### 3. Exploratory Data Analysis

- Compared laptops and desktops.
- Analyzed sustainability metrics by device age.
- Investigated geographic differences in environmental impact.
- Used window functions to calculate percentage contributions by device type within each region.

## Key Findings

| Metric | Result |
|---|---:|
| Total devices analyzed | 601,740 |
| Laptops | 408,064 |
| Desktops | 193,676 |
| Average annual energy savings per device | 25.74 kWh |
| Estimated total annual energy savings | 15.49 million kWh |
| Estimated total annual CO₂ savings | 6,768.42 metric tons |

Laptops represented approximately 67.8% of the devices analyzed, making them the largest device category in the dataset.

The analysis illustrates the potential environmental benefits of extending the useful life of electronic devices through repurposing.

## Data Visualizations

The following visualizations were created using Microsoft Excel to communicate the previously reported analytical findings.

### Sustainability Impact Summary

![Sustainability Impact Summary](sustainability_kpi_summary.png)

### Device Distribution by Type

![Device Distribution](device_distribution.png)

Laptops account for approximately 67.8% of the device records, while desktops account for 32.2%.

### Regional CO₂ Savings Analysis

![Regional CO2 Savings](regional_co2_savings.png)

Asia has the highest reported average annual CO₂ savings per device among the three regions analyzed.

*Source: Global Career Accelerator educational dataset (2024). Environmental savings are hypothetical estimates. Visualizations are based on previously reported results, not newly executed SQL queries.*

## Business Recommendations

- Prioritize functional devices that can continue to be used effectively instead of recycling them prematurely.
- Evaluate device type, age, and geographic region when selecting devices for repurposing.
- Consider regions with higher estimated CO₂ savings when allocating repurposed devices.
- Monitor energy savings and CO₂ reduction metrics to evaluate program performance.
- Assess both total and per-device environmental savings before making prioritization decisions.

## Conclusion

This project demonstrates how SQL can be used to combine relational datasets, calculate sustainability metrics, identify trends, and support business decision-making.

It also highlights the potential role of data analytics in environmental sustainability and electronic waste reduction.

## Dataset Availability and Project Limitations

- The original dataset was provided through the Global Career Accelerator educational platform.
- The original database is no longer accessible to the author, and the raw dataset is not included in this repository.
- The SQL queries were reviewed and refined for portfolio presentation but have not been re-executed against the original database.
- The Excel workbook and visualizations were created using previously reported analytical results.
- The environmental savings presented in this project are hypothetical estimates, not independently verified environmental outcomes.
- Full reproduction of the SQL analysis requires access to the original database or an equivalent dataset.

  ## Repository Contents

| File | Description |
|---|---|
| [README.md](README.md) | Project overview, methodology, key findings, visualizations, and business recommendations. |
| [sustainability_analysis.sql](sustainability_analysis.sql) | SQL queries used for data preparation, KPI calculations, and exploratory data analysis. |
| [intel_sustainability_results.xlsx](intel_sustainability_results.xlsx) | Excel workbook containing summary data, formulas, charts, and KPI cards. |
| [sustainability_kpi_summary.png](sustainability_kpi_summary.png) | Visual summary of the four main sustainability KPIs. |
| [device_distribution.png](device_distribution.png) | Doughnut chart showing the distribution of laptops and desktops. |
| [regional_co2_savings.png](regional_co2_savings.png) | Bar chart comparing estimated average annual CO₂ savings per device across regions. |


## Disclaimer

This is an educational project completed through the Global Career Accelerator.

The dataset was designed to reflect key characteristics of Intel's data while protecting confidential and proprietary information. All findings are hypothetical and intended for illustrative purposes only.

This project does not represent professional employment with Intel or verified environmental outcomes.

## Author

Gertrude Vanessa Ngono Essono

Data Analytics | SQL | Python | Excel | Tableau

- [LinkedIn](https://www.linkedin.com/in/vanessa-essono-%F0%9F%93%8A-836779207/)
- [GitHub](https://github.com/vanessaessono20)
