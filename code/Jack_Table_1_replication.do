********************************************************************************
* Replication of Table 1 from Jack et al. (2025),
* "Money (Not) to Burn: Payments for Ecosystem Services to Reduce Crop Residue Burning"

* This is *not* the full replication package from Jack et al. The analysis below uses
* table1_analysis.dta which was created from the authors' raw data and cleaning code, then 
* condensed with only the necessary variables to recreate Table 1. 
* Code was modified from original replication package for this purpose.

********************************************************************************

clear all
set more off
version 17.0

* Create output directory if it does not already exist
capture mkdir "output"

* Load minimal analysis dataset
use "data/table1_analysis.dta", clear


********************************************************************************
* TABLE 1
********************************************************************************

local outcomes ///
    monfq_qual_compliance ///
    rs_f_not_burned_bin_max ///
    rs_f_not_burned_bin_min ///
    el_stubble_technique_10 ///
    el_used_seeder

* Columns of R:
* 1 Standard PES coefficient
* 2 Standard PES SE
* 3 Up-front PES coefficient
* 4 Up-front PES SE
* 5 p-value: Standard PES = Up-front PES
* 6 Control mean
* 7 Standard PES mean
* 8 Up-front PES mean
* 9 N

matrix R = J(5,9,.)

local i = 1

foreach var of local outcomes {

    regress `var' ///
        i.pesonly i.pesuct ///
        i.rabovemed i.district_fix i.baseline_complete ///
        i.listing_not_complete i.vill_added_back, ///
        vce(cluster village_id)

    * Treatment effects and standard errors
    matrix R[`i',1] = _b[1.pesonly]
    matrix R[`i',2] = _se[1.pesonly]
    matrix R[`i',3] = _b[1.pesuct]
    matrix R[`i',4] = _se[1.pesuct]

    * Test equality of treatment effects
    quietly test _b[1.pesonly] = _b[1.pesuct]
    matrix R[`i',5] = r(p)

    * Group means within the regression estimation sample
    quietly summarize `var' if control == 1 & e(sample)
    matrix R[`i',6] = r(mean)

    quietly summarize `var' if pesonly == 1 & e(sample)
    matrix R[`i',7] = r(mean)

    quietly summarize `var' if pesuct == 1 & e(sample)
    matrix R[`i',8] = r(mean)

    * Number of observations
    matrix R[`i',9] = e(N)

    local ++i
}


********************************************************************************
* EXPORT CSV
********************************************************************************

file open csv using "output/table1_replication.csv", write replace

file write csv ///
    "Outcome,Complied with contract,Max. accuracy,Balanced accuracy,Baler,Seeder" _n

* Standard PES coefficients
file write csv "Standard PES"
forvalues i = 1/5 {
    local x = strtrim(string(R[`i',1], "%9.3f"))
    file write csv ",`x'"
}
file write csv _n

* Standard PES standard errors
file write csv "Standard PES (se)"
forvalues i = 1/5 {
    local x = strtrim(string(R[`i',2], "%9.3f"))
    file write csv ",(`x')"
}
file write csv _n

* Up-front PES coefficients
file write csv "Upfront PES"
forvalues i = 1/5 {
    local x = strtrim(string(R[`i',3], "%9.3f"))
    file write csv ",`x'"
}
file write csv _n

* Up-front PES standard errors
file write csv "Up-front PES (se)"
forvalues i = 1/5 {
    local x = strtrim(string(R[`i',4], "%9.3f"))
    file write csv ",(`x')"
}
file write csv _n

* Equality test
file write csv "p-value: standard PES = up-front PES"
forvalues i = 1/5 {
    local x = strtrim(string(R[`i',5], "%9.3f"))
    file write csv ",`x'"
}
file write csv _n

* Control mean
file write csv "Control mean"
forvalues i = 1/5 {
    local x = strtrim(string(R[`i',6], "%9.3f"))
    file write csv ",`x'"
}
file write csv _n

* Standard PES mean
file write csv "Standard PES mean"
forvalues i = 1/5 {
    local x = strtrim(string(R[`i',7], "%9.3f"))
    file write csv ",`x'"
}
file write csv _n

* Up-front PES mean
file write csv "Up-front PES mean"
forvalues i = 1/5 {
    local x = strtrim(string(R[`i',8], "%9.3f"))
    file write csv ",`x'"
}
file write csv _n

* Observations
file write csv "Observations"
forvalues i = 1/5 {
    local x = strtrim(string(R[`i',9], "%9.0f"))
    file write csv ",`x'"
}
file write csv _n

file close csv


********************************************************************************
* EXPORT LATEX
********************************************************************************

file open tex using "output/table1_replication.tex", write replace

file write tex "\begin{tabular}{l*{5}{c}}" _n
file write tex "\toprule" _n
file write tex ///
    " &\multicolumn{1}{c}{Complied with contract}" ///
    "&\multicolumn{1}{c}{Max. accuracy}" ///
    "&\multicolumn{1}{c}{Balanced accuracy}" ///
    "&\multicolumn{1}{c}{Baler}" ///
    "&\multicolumn{1}{c}{Seeder}\\" _n
file write tex ///
    " &\multicolumn{1}{c}{(1)}" ///
    "&\multicolumn{1}{c}{(2)}" ///
    "&\multicolumn{1}{c}{(3)}" ///
    "&\multicolumn{1}{c}{(4)}" ///
    "&\multicolumn{1}{c}{(5)}\\" _n
file write tex "\midrule" _n

* Standard PES
file write tex "Standard PES"
forvalues i = 1/5 {
    local x = strtrim(string(R[`i',1], "%9.3f"))
    file write tex "&`x'"
}
file write tex "\\" _n

file write tex " "
forvalues i = 1/5 {
    local x = strtrim(string(R[`i',2], "%9.3f"))
    file write tex "&(`x')"
}
file write tex "\\" _n

* Up-front PES
file write tex "Upfront PES"
forvalues i = 1/5 {
    local x = strtrim(string(R[`i',3], "%9.3f"))
    file write tex "&`x'"
}
file write tex "\\" _n

file write tex " "
forvalues i = 1/5 {
    local x = strtrim(string(R[`i',4], "%9.3f"))
    file write tex "&(`x')"
}
file write tex "\\" _n

file write tex "\midrule" _n

* P-value
file write tex "\textit{p}-value: standard PES = up-front PES"
forvalues i = 1/5 {
    local x = strtrim(string(R[`i',5], "%9.3f"))
    file write tex "&`x'"
}
file write tex "\\" _n

* Means
file write tex "Control mean"
forvalues i = 1/5 {
    local x = strtrim(string(R[`i',6], "%9.3f"))
    file write tex "&`x'"
}
file write tex "\\" _n

file write tex "Standard PES mean"
forvalues i = 1/5 {
    local x = strtrim(string(R[`i',7], "%9.3f"))
    file write tex "&`x'"
}
file write tex "\\" _n

file write tex "Up-front PES mean"
forvalues i = 1/5 {
    local x = strtrim(string(R[`i',8], "%9.3f"))
    file write tex "&`x'"
}
file write tex "\\" _n

* N
file write tex "Observations"
forvalues i = 1/5 {
    local x = strtrim(string(R[`i',9], "%9.0f"))
    file write tex "&`x'"
}
file write tex "\\" _n

file write tex "\bottomrule" _n
file write tex "\end{tabular}" _n

file close tex


********************************************************************************
* DONE
********************************************************************************

display as result "  output/table1_replication.csv"
display as result "  output/table1_replication.tex"
