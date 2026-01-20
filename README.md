# Rent Burden Analysis: Urban India (IHDS 2012)

Analysis of housing affordability among urban renters in India using the India Human Development Survey (IHDS-II, 2012). This project examines how rent burden varies across income levels, caste groups, and religions.

## Research Question

How does housing cost burden differ across economic classes and social groups in urban India?

## Key Concepts

**Rent Burden**: Monthly rent as a percentage of monthly household consumption expenditure. Higher percentages indicate greater housing affordability stress.

**MPCE (Monthly Per Capita Consumption Expenditure)**: Total household monthly expenditure divided by household size. Used to create income quintiles.

## Methodology

- **Survey design**: Accounts for complex survey structure (stratification, clustering, sampling weights)
- **Population**: Urban renter households in India
- **Outlier treatment**: Excluded households with rent burden > 100% (data quality issues)
- **Quintiles**: Based on all urban households (not just renters) to measure relative economic position

## Tools Used

- **Stata** (survey-weighted analysis, data manipulation, visualization)
- **Commands**: `svyset`, `svy`, `xtile`, `heatplot`, matrix operations

## Key Findings

1. Rent burden is highest among lower-income quintiles (Q1-Q2)
2. Significant variation in housing costs across caste and religious groups
3. Lower-income households face disproportionate housing affordability challenges

## Visualizations

The analysis produces two heatmaps showing rent burden patterns:
- By income quintile and caste
- By income quintile and religion

## Data Source

- **Dataset**: India Human Development Survey (IHDS-II), 2012
- **Sample**: Urban renter households
- **Variables**: Household consumption, rent payments, demographics

## How to Run

1. Download IHDS-II data from [IHDS website](https://ihds.umd.edu/)
2. Set working directory in Stata
3. Run `rent_burden_analysis.do`

**Requirements:**
- Stata 14 or later
- `heatplot` package (install using: `ssc install heatplot`)

## Files

- `rent_burden_analysis.do`: Main analysis script
- `visualizations/`: Output heatmaps

## Applications

This analysis is relevant for:
- Urban housing policy design
- Understanding inequality in housing markets
- Targeting rental assistance programs
- Studying housing affordability across demographic groups
```

## Additional file: `requirements.txt`
```
Stata Version: 14 or later
Required packages:
- heatplot (install: ssc install heatplot)
