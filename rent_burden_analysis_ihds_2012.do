* ========================================
* Rent Burden Analysis - Urban India (IHDS 2012)
* Author: Shreya
* Date: November 2025
* ========================================

* ========================================
* 1. SETUP AND DATA LOADING
* ========================================
 
clear all

use "D:\APU\research\ihds dataset\ihds_household_data_2012.dta", clear
* ========================================
* 2. SURVEY DESIGN SPECIFICATION
* ========================================
 
svyset IDPSU [pweight = WT], strata(STATEID) singleunit(centered)

* ========================================
* 3. VARIABLE CREATION
* ========================================
* Urban Flag
gen is_urban = (URBAN2011 == 1)

* Renter Flag (CG1: 1=Owned, 2=Rented, 3=Other)
* We verify that the household is actually paying rent (CO30 > 0)
gen is_renter = (CG1 == 2 & CO30 > 0 & !missing(CO30))

* Combined Subpopulation for Analysis (Urban AND Renter)
gen subpop_urban_renter = (is_urban == 1 & is_renter == 1)

 * ========================================
* 4. RENT BURDEN CALCULATION
* ========================================
* -------------------------------------------------------
* CO30 is Monthly. COTOTAL is Annual.
* COTOTAL should be changed to monthly.
gen rent_monthly = CO30 

* hh monthy expenditure
gen hmce = COTOTAL/12 if COTOTAL >0

* Calculate burden
gen rent_burden = rent_monthly / hmce if is_renter == 1 & hmce > 0

count if rent_burden > 1 & subpop_urban_renter == 1

* Remove outliers (Burden > 100%)
replace rent_burden = . if rent_burden > 1

* Convert to percentage
gen rent_burden_pct = rent_burden * 100

* MPCE and Quintiles (Based on ALL Urban Households)
* -------------------------------------------------------
* We calculate richness based on the whole city (Owners + Renters)
gen mpce = hmce / NPERSONS if hmce > 0

* Create Quintiles for URBAN population only
* We use 'xtile' with weights, restricting valid rows to Urban
xtile mpce_q_urban = mpce if is_urban == 1 [pweight=WT], nq(5)

* ========================================
* 6. DESCRIPTIVE ANALYSIS
* ======================================== 
* Label Caste
label define caste 1 "Brahmin" 2 "General" 3 "OBC" 4 "SC" 5 "ST" 6 "Other", replace
label values ID13 caste

* Mean Rent Burden by MPCE Quintile (Urban Renters Only)
* We use the subpop of Urban Renters, but the Quintiles are based on All Urban
svy, subpop(subpop_urban_renter): mean rent_burden_pct, over(mpce_q_urban)

* Mean Rent Burden by Caste and Quintile
svy, subpop(subpop_urban_renter): mean rent_burden_pct, over(mpce_q_urban ID13)

* ========================================
* 7. VISUALIZATIONS
* ========================================
preserve
matrix M = r(table)'
clear
svmat M, names(col)
 

gen mpce_q = floor((_n-1)/6) + 1
gen caste_code = mod(_n-1, 6) + 1

keep mpce_q caste_code b
reshape wide b, i(mpce_q) j(caste_code)

mkmat b1 b2 b3 b4 b5 b6 , matrix(R)
heatplot R, ///
    xlabel(1 "Brahmin" 2 "General" 3 "OBC" 4 "SC" 5 "ST" 6 "Other") ///
    ylabel(1 "Q1" 2 "Q2" 3 "Q3" 4 "Q4" 5 "Q5") ///
    color(viridis) ///
    title("RB Heatmap: MPCE Quintile × Caste (2012)") ///
	note("RB = Rent Burden" "Data source: IHDS-II") ///
    legend(title("RB (%)")) ///
    name(rb_heatmap_Caste_2012, replace)
restore

svy, subpop(subpop_urban_renter): mean rent_burden_pct, over(mpce_q_urban ID11)

preserve
matrix M = r(table)'
clear
svmat M, names(col)
describe

gen mpce_q = floor((_n-1)/9) + 1
gen religion_code = mod(_n-1, 9) + 1

keep mpce_q religion_code b

reshape wide b, i(mpce_q) j(religion_code)

mkmat b1 b2 b3 b4 b5 b6 b7 b8 b9 , matrix(R)
heatplot R, ///
    xlabel(1 "Hindu" 2 "Muslim" 3 "Christian" 4 "Sikh" 5 "Buddhist" 6 "Jain" 7 "Tribal" 8 "Others" 9 "None", angle(45)) ///
    ylabel(1 "Q1" 2 "Q2" 3 "Q3" 4 "Q4" 5 "Q5") ///
    color(viridis) ///
    title("RB Heatmap: MPCE Quintile × Religion (2012)") ///
    note("RB = Rent Burden" "Data source: IHDS-II") ///
    legend(title("RB (%)")) ///
    name(rb_heatmap__Religion_2012, replace)

restore
* ========================================
* 8. CROSS-TABULATION ANALYSIS
* ========================================
* Create rent quintiles ONLY for the subpopulation of renters
xtile rent_q = CO30 if subpop_urban_renter == 1 [pweight=WT], nq(5)
* Cross-Tabulation to see the distribution WITHIN each economic class
svy, subpop(subpop_urban_renter): tab mpce_q_urban rent_q, row cell
  
 