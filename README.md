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
├── SNP/                  # Reference-first FASTA, SNP matrices (optional)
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
* `ggplot2` — Visualization
* `here` — File path management
* `pheatmap` — Heatmaps (optional)

---

## **📜 Methods Summary**

### **1. Sequence Preparation**

* Combined South Asian FASTA files
* Downloaded reference genomes using a custom `curl` script
* Performed QC (length, ambiguous bases)
* Removed short/incomplete genomes
* Cleaned FASTA headers to retain only accession IDs

### **2. Multiple Sequence Alignment**

```
mafft --auto LSDV_merged_clean.fasta > LSDV_aligned.fasta
trimal -in LSDV_aligned.fasta -out LSDV_trimmed.fasta -automated1
```

### **3. Phylogenetic Tree Construction**

```
iqtree -s LSDV_trimmed.fasta -m MFP -bb 1000 -alrt 1000 -nt AUTO
```

Outputs:

* `.treefile`
* `.contree`
* `.iqtree` summary

### **4. Genetic Distance Analysis**

Performed in R:

```r
aln <- read.dna("ref_first.fasta", format="fasta")
dist_mat <- dist.dna(aln, model="raw")
```

Grouped metadata into:

* South Asia
* Global Reference
* Outgroups (removed before distance analysis)

Calculated:

* Within-SouthAsia distances
* Within-reference distances
* Between-region distances

---

## **📊 Key Results**

### **1. Phylogenetic Structure**

* South Asian LSDV splits into **two major clades**.
* **Bangladesh, India, Bhutan** cluster in **Clade 1.2** (epidemic field strains).
* **Pakistan isolates cluster in Clade 1.1**, closely related to **Neethling-like vaccine-derived strains**.
* Outgroups (SPPV, GTPV) root the tree correctly.

### **2. Genetic Distances**

| Comparison Group                | Mean p-distance |
| ------------------------------- | --------------- |
| Within South Asia               | **0.070**       |
| South Asia vs Global References | **0.042**       |
| Within Reference Strains        | **0.006**       |

Interpretation:

* South Asia shows the **highest internal diversity**, suggesting **multiple introductions**, not a single source outbreak.

---

## **📣 Interpretation & Significance**

* South Asian LSDV evolution is **not homogeneous**; Pakistan has a separate lineage compared to India, Bangladesh, and Bhutan.
* Results align with recent reports of **parallel introductions from Middle Eastern and African routes**.
* Emphasizes need for:

  * genomic surveillance
  * cross-border outbreak tracing
  * monitoring of vaccine-derived recombinant signatures

---

## **📦 Reproducibility**

All scripts used in analysis are included in the `/scripts` directory, including:

* `download_refseqs_curl.sh`
* R scripts for distance analysis and metadata management
* QC and alignment commands

---

## **📚 Citation**

If using this workflow, you may cite:

*Your Name (2025). A Phylogenomic Analysis to Trace the Origin of Lumpy Skin Disease Virus (LSDV) in South Asia.*

---

## **📝 Contact**

For questions or collaboration:
**Basant Saud**
Graduate Student, Veterinary Pathology
Email: *[your email]*
GitHub: *[your GitHub link]*

---

If you want, I can generate:
✅ a polished *Markdown-styled README*
✅ GitHub badges (R version, MAFFT version, project status)
✅ a project diagram (pipeline flowchart)
Just tell me.
