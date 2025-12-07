# --- Phase 1: Setup and Installation ---
if(!require(pacman)) install.packages("pacman")
pacman::p_load(ggplot2,
               ape,
               phangorn)

# ggtree is a Bioconductor package
if (!require("BiocManager", quietly = TRUE))
  install.packages("BiocManager")
BiocManager::install("ggtree")

#load ggtree
library(ggtree)


# Define the path to your alignment file
aln_filepath <- "\\\\wsl$\\Ubuntu-24.04\\home\\saudb\\ICBB_Final_Project_G5\\data\\lsdv_alignment.aln"


# Read the alignment file into R
# We must specify format = "fasta" because that is what MAFFT produces
alignment_data <- read.dna(aln_filepath, format = "fasta")


# --- Phase 3: Verify Data ---

# Print a summary of the alignment to the console
# This should show you the 25 (or so) sequences and the total alignment length
print(alignment_data)


# --- Phase 4: Reconstruct Phylogenetic Tree ---

# This step is computationally intensive
# It calculates the "distance" between all your sequences
# and builds a Maximum Likelihood (ML) tree

# First, convert the 'dna' object to a 'phyDat' object for phangorn
phyDat_data <- as.phyDat(alignment_data)

# Now, build the tree.
# GTR+G is a standard model for nucleotide evolution.
# This command will take a few minutes.
fit_ml_tree <- pml_bb(phyDat_data, model = "GTR+G", control = pml.control(trace = 0))

# Save your tree object to a file.
# This is CRUCIAL. It saves your work so you don't have to
# re-calculate the tree every time you open RStudio.
saveRDS(fit_ml_tree, file = "\\\\wsl$\\Ubuntu-24.04\\home\\saudb\\ICBB_Final_Project_G5\\results\\my_lsdv_tree.rds")

# Print the tree summary
print(fit_ml_tree)



# --- Phase 5: Visualize the Tree (Week 9 Topic) ---


# Set your file paths (replace 'saudb' if needed)
tree_path <- "\\\\wsl$\\Ubuntu-24.04\\home\\saudb\\ICBB_Final_Project_G5\\results\\my_lsdv_tree.rds"
metadata_path <- "\\\\wsl$\\Ubuntu-24.04\\home\\saudb\\ICBB_Final_Project_G5\\metadata\\metadata.csv"
output_plot_path <- "\\\\wsl$\\Ubuntu-24.04\\home\\saudb\\ICBB_Final_Project_G5\\results\\LSDV_Phylogenetic_Tree.png"

# --- Step 1: Load Your Saved Tree and Metadata ---

# Load the tree object you saved earlier
# We use fit_ml_tree$tree to get just the tree structure
tree <- readRDS(tree_path)$tree

# Load your metadata file
# This is the .csv file you created manually
metadata <- read.csv(metadata_path)

# --- Step 2: Create the Basic Tree Plot ---

# ggtree uses ggplot2 syntax (the '+' sign)
# The %<+% operator is a special ggtree function
# that links the 'tree' object to the 'metadata' dataframe.

p <- ggtree(tree_object$tree, layout = 'rectangular') %<+% metadata +
  
  # --- MODIFIED ---
  # Re-added aes(color = Country) to color the text labels
  geom_tiplab(aes(label = paste(label, Country, sep = "/"), color = Country), 
              align = TRUE, 
              size = 3.5, 
              offset = 0.0005) + 
  
  # --- MODIFIED ---
  # Re-added aes(color = Country) to color the tip points
  geom_tippoint(aes(color = Country), size = 1.5) +
  
  # Move the scale bar to the bottom-left
  geom_treescale(x = 0.001, y = 1, 
                 width = 0.001, 
                 fontsize = 4) +
  
  # Add a title
  labs(title = "Origin of LSDV in South Aisa") +
  
  # --- KEY ---
  # This line achieves your "no legend" requirement
  theme_tree2() +
  theme(legend.position = "none") + 
  
  # Keep the x-axis expansion
  ggplot2::xlim(NA, 0.02)

# --- Step 3: View and Save Your Plot ---
print(p)

# --- MODIFIED ---
# Increased 'height' from 9 to 15 to fix "congested" branches
# This gives each branch more vertical room.
ggsave(output_plot_path, 
       plot = p, 
       width = 12,  # Width in inches
       height = 10, # Height in inches
       dpi = 300)   # Resolution

print(paste("Plot saved to:", output_plot_path))

