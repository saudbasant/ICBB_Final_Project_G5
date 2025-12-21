---

# **README: Phylogenomic Analysis of Lumpy Skin Disease Virus (LSDV) in South Asia**

## **Project Title**

**Tracing the Evolutionary Origin of Lumpy Skin Disease Virus (LSDV) in South Asia Using Whole-Genome Phylogenetics**

---

## **📌 Project Overview**

This project investigates the evolutionary origins and genetic relationships of Lumpy Skin Disease Virus (LSDV) circulating in South Asia. Using whole-genome sequences from Bangladesh, India, Bhutan, and Pakistan combined with global reference genomes, the study reconstructs a maximum-likelihood phylogeny and computes genetic distances to determine:

1. **How South Asian isolates cluster in the global LSDV phylogeny**
2. **Whether the regional outbreaks emerged from single or multiple introduction events**
3. **How divergent the lineages are within South Asia compared to global references**

---

## **📁 Directory Structure**

```
ICBB_Final_Project_G5/
│
├── data_raw/             # Raw FASTA files from NCBI + downloaded reference genomes
├── data_qc/              # Length QC, N-content QC, filtering logs
├── metadata/             # South Asia metadata, reference metadata, merged metadata
├── aligned_data/         # MAFFT alignment and trimAl output
├── tree_files/           # IQ-TREE outputs (.treefile, .contree, bootstrap)
├── scripts/              # Bash and R scripts used in analysis
└── results/              # Figures (phylogenetic tree, distance tables, heatmaps)
```

---

## **🧬 Data Sources**

All whole-genome sequences and metadata were collected from:

**NCBI Virus Database:**
[https://www.ncbi.nlm.nih.gov/labs/virus/vssi/](https://www.ncbi.nlm.nih.gov/labs/virus/vssi/)

Reference sequences followed **Berman et al. 2023** and related literature.

---

## **🔧 Software & Tools Used**

**Command-line tools:**

* `seqkit` v2.x — QC, filtering, header cleaning
* `mafft` v7.526 — Multiple sequence alignment
* `trimal` v1.5 — Automated trimming
* `iqtree` v2 — Model selection + ML tree
* `curl + jq` — Metadata automated download

**R packages:**

* `ape` — Distance matrix, alignment handling
* `tidyverse` — Data wrangling
* `here` — File path management


---

## **📦 Reproducibility**

All scripts used in analysis are included in the `/Documentation` and `/scripts`,  directories, including:

* Full project documentation .qmd file
* `download_refseqs_curl.sh`
* R scripts for distance analysis and metadata management
* QC and alignment commands

---

## **📚 Citation**

If using this workflow, you may cite:

*Basant Saud (2025). A Phylogenomic Analysis to Trace the Origin of Lumpy Skin Disease Virus (LSDV) in South Asia.*

---

## **📝 Contact**

For questions or collaboration:
**Basant Saud**
Graduate Student, Veterinary Pathology
Email: *saudbasant.vet@gmail.com*
GitHub: * *

---
