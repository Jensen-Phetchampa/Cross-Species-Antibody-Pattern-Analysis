install.packages(c("ggplot2", "tidyr"))

library(ggplot2)
library(tidyr)

# Read the Python results
data <- read.csv("expanded_motif_comparison.csv")

# Keep shared motifs
# Handle TRUE/FALSE values imported as text
data$shared_between_species <- tolower(
  trimws(as.character(data$shared_between_species))
)

# Keep shared patterns
shared <- data[
  data$shared_between_species == "true",
]

print(shared)

# Prepare for plotting
plot_data <- pivot_longer(
  shared,
  cols = c(human_antibodies, macaque_antibodies),
  names_to = "species",
  values_to = "count"
)

plot_data$species <- ifelse(
  plot_data$species == "human_antibodies",
  "Human",
  "Macaque"
)

# Create the comparison graph
ggplot(plot_data,
       aes(x = motif, y = count, fill = species)) +
  geom_col(position = "dodge") +
  facet_wrap(~ length, scales = "free_x") +
  labs(
    title = "Shared CDR3 Amino Acid Patterns",
    x = "Amino Acid Motif",
    y = "Number of Antibodies",
    fill = "Species"
  ) +
  theme_minimal()

ggsave("shared_motifs.png", width = 10, height = 6)



# GRAPH 2: Antibody motif heatmap

library(ggplot2)

heatmap_data <- read.csv("antibody_motif_heatmap.csv")

# Focus on the motifs shared between species
shared_motifs <- shared$motif

heatmap_filtered <- subset(
  heatmap_data,
  motif %in% shared_motifs
)

# Create heatmap
heatmap_plot <- ggplot(
  heatmap_filtered,
  aes(x = motif, y = antibody, fill = count)
) +
  geom_tile(color = "white") +
  scale_fill_gradient(
    low = "white",
    high = "steelblue"
  ) +
  labs(
    title = "Shared Amino Acid Motifs Across Antibodies",
    x = "Amino Acid Motif",
    y = "Antibody",
    fill = "Occurrences"
  ) +
  theme_minimal()

print(heatmap_plot)

ggsave(
  "antibody_motif_heatmap.png",
  plot = heatmap_plot,
  width = 10,
  height = 5
)

# GRAPH 3: Amino acid frequency comparison

library(ggplot2)

# Read amino acid frequencies from Python
aa_data <- read.csv("amino_acid_frequencies.csv")

# Create the graph
aa_plot <- ggplot(
  aa_data,
  aes(
    x = amino_acid,
    y = frequency,
    fill = species
  )
) +
  geom_col(position = "dodge") +
  labs(
    title = "Amino Acid Composition of Antibody CDR3 Regions",
    subtitle = "Human vs. Macaque Influenza Antibodies",
    x = "Amino Acid",
    y = "Frequency (%)",
    fill = "Species"
  ) +
  theme_minimal()

# Display graph
print(aa_plot)

# Save graph
ggsave(
  "amino_acid_frequencies.png",
  plot = aa_plot,
  width = 10,
  height = 6
)

print("Graph 3 saved successfully!")