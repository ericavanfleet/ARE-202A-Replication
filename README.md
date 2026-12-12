README: 
ARE 202A Replication Project
Erica Van Fleet

This repository contains code and data necessary to reproduce Table 1 from Jack et al. (2025), "Money (Not) to Burn: Payments for Ecosystem Services to Reduce Crop Residue Burning." 

Note: This is not the full replication package from Jack et al. The dataset included here was created using the raw data and cleaning code available in the replication package. The code was modified to only include the variables needed to reproduce Table 1, and does not include the entire dataset. 

To reproduce Table 1:

1. Download entire repository from GitHub

2. In Stata, change the working directory to the downloaded 'ARE-202A-Replication-main' folder. For example:

cd "/Users/yourusername/Desktop/ARE-202A-Replication-main"

3. Run the replication code with the command: do "code/Jack_Table_1_replication.do"

The do-file will load table1_analysis.dta from the 'data' folder and create two files in the 'output' folder. These reproduce Table 1 in two formats, csv and LaTeX (output/table1_replication.csv and output/table1_replication.tex).

These output files will overwrite the files downloaded in the repository.

** Nothing inside the do-file needs to be edited. **

4. To view the table in LaTeX, upload table1_replication.tex into an Overleaf project and compile. Suggested template:

\documentclass{article}
\usepackage{booktabs}
\usepackage[landscape]{geometry}

\begin{document}
\begin{table}[htbp]
\centering
\caption{Replication from Jack et al. (2025)}
\input{table1_replication.tex}
\end{table}

\end{document}

For the full replication package, see:
https://www.openicpsr.org/openicpsr/project/195486/version/V1/view?path=/openicpsr/195486/fcr:versions/V1/Replication-package_2024-09-20/README.pdf&type=file#

References: 
Jack, B. Kelsey, Seema Jayachandran, Namrata Kala, and Rohini Pande. 2025. "Money (Not) to Burn: Payments for Ecosystem Services to Reduce Crop Residue Burning." American Economic Review: Insights 7 (1): 39–55. DOI: 10.1257/aeri.20230431