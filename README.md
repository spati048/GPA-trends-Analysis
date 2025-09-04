# STAT 200 Mini Project – GPA Analysis  

## Project Overview  
This project analyzes GPA data across UC campuses using **R**. The focus is on:  
- Cleaning and preparing institutional GPA data.  
- Exploring Riverside campus GPA distribution.  
- Comparing Riverside vs. Berkeley GPAs using a **two-sample t-test**.  
- Visualizing results with **histograms** and **boxplots**.  

## Tools & Libraries  
- **R** (Base R, ggplot2, dplyr)  
- **ggplot2** → data visualization  
- **dplyr** → data cleaning & manipulation  

## Dataset  
- **File used:** `FR_GPA_by_Inst_data.csv`  
- **Key Variables:**  
  - `Campus` – UC campus name  
  - `Fall.Term` – term/year of observation  
  - `Measure.Names` – GPA metrics  
  - `Measure.Values` – GPA values  

## Data Cleaning & Preparation  
Steps performed:  
1. Selected key variables (`Campus`, `Fall.Term`, `Measure.Names`, `Measure.Values`).  
2. Removed missing values.  
3. Converted GPA values to numeric.  
4. Filtered for **GPA-related measures** only.  

## Exploratory Analysis  

### 1. Riverside GPA Trends  
- Extracted GPA-related measures for Riverside campus.  
- Calculated **average GPA per term**.  
- Result: Riverside campus average GPA was ~**3.48**.  

### 2. Campus Comparison  
- Calculated average GPA for all campuses.  
- Identified the campus with the **highest GPA** overall.  

**Insight 1:** Distribution shows most Riverside students cluster around GPA ~3.4–3.6.  

**Insight 2:** Berkeley’s GPA distribution is consistently higher than Riverside.  

## Statistical Test – Riverside vs. Berkeley  

A **Two-Sample t-test** was performed:  

- **Null Hypothesis (H₀):** Mean GPA (Riverside) = Mean GPA (Berkeley)  
- **Alternative Hypothesis (H₁):** Mean GPA (Riverside) ≠ Mean GPA (Berkeley)  

**Results:**  
- t = -172.82  
- df ≈ 9682.5  
- p-value < 2.2e-16  
- 95% CI for mean difference: (-0.611, -0.598)  
- Mean Riverside GPA = **3.48**  
- Mean Berkeley GPA = **4.08**  

**Conclusion:** There is a **statistically significant difference** between Riverside and Berkeley GPAs. Berkeley’s average GPA is higher.  

## Key Takeaways  
- Riverside campus GPA distribution centers around **3.5**.  
- Berkeley students on average have significantly higher GPAs (**~4.08 vs. ~3.48**).  
- The difference is statistically significant (p < 0.001).  
