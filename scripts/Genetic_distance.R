#Install required packages
if(!require(pacman)) install.packages("pacman")
pacman::p_load(tidyverse,
               here,
               ape)

#Import alignment
aln <- read.dna(here("SNP/ref_first_LSDV_only.fasta"),
                format = "fasta")

#Import metadata
meta1 <- read_csv(here("tree_files/metadata_merged.csv"))

# Remove sheeppox/goatpox from analysis
meta <- meta1 |> 
  filter(!Accession %in% c("NC_004003.1", "NC_004002.1"))

#Define regional categories
meta <- meta |>
  mutate(
    Region = case_when(
      Country %in% c("BD","IND","PAK","BH") ~ "SouthAsia",
      Country %in% c("ISR","KAZ","RUS","NAM","KEN","RSA","TRK") ~ "Reference",
      TRUE ~ "Other"
    )
  )


#Compute distance matrix
dist_mat <- dist.dna(aln, model = "raw", pairwise.deletion = TRUE)


#Summaries within/between categories

## Match row/colnames to metadata:
ids <- rownames(as.matrix(dist_mat))
meta <- meta |> filter(Accession %in% ids)

## Helper to get mean distance between two sets
mean_dist_between <- function(group1, group2) {
  i1 <- meta$Accession[meta$Region == group1]
  i2 <- meta$Accession[meta$Region == group2]
  m  <- as.matrix(dist_mat)[i1, i2, drop = FALSE]
  mean(m, na.rm = TRUE)
}

##Distance calculation
within_SA   <- mean_dist_between("SouthAsia", "SouthAsia")
within_ref  <- mean_dist_between("Reference", "Reference")
SA_vs_ref   <- mean_dist_between("SouthAsia", "Reference")
