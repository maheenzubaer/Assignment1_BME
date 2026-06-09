deg_data <- read.csv("deg_results-GSE9750")
# Search for your file
list.files(pattern = "deg_results", recursive = TRUE)
deg_data <- read.csv("deg_results-GSE9750.csv")
head(deg_data)

deg_data_clean <- deg_data[!is.na(deg_data$X), ]

deg_data_clean <- deg_data_clean[trimws(deg_data_clean$X) != "", ]

cat("Rows after cleaning:", nrow(deg_data_clean), "\n")
cat("Rows removed:", nrow(deg_data) - nrow(deg_data_clean), "\n")


filtered_genes <- deg_data[abs(deg_data$logFC) > 1.5 & deg_data$adj.P.Val < 0.05, ]
nrow(filtered_genes)

gene_list <- filtered_genes$X

gene_list <- gene_list[!is.na(gene_list)]

gene_list <- unique(gene_list)

gene_list <- gene_list[gene_list != ""]

cat("Final gene list for STRING:", length(gene_list), "genes\n")
# Save to a text file (one gene per line)
write.table(gene_list, 
            file = "DEGs_STRING.txt", 
            row.names = FALSE, 
            col.names = FALSE, 
            quote = FALSE)
# Check if file exists
list.files(pattern = "DEGs_STRING.txt")
sum(is.na(gene_list))

# Install BiocManager if not already installed
if (!require("BiocManager", quietly = TRUE))
  install.packages("BiocManager")

# Install required packages
BiocManager::install(c("clusterProfiler", "org.Hs.eg.db", "dplyr"))
BiocManager::install("enrichplot")

library(clusterProfiler)
library(org.Hs.eg.db)
library(dplyr)
library(enrichplot)
library(ggplot2)

node_table <- read.csv("node_table_with_clusters.csv")
# See what values are in the cluster column
table(node_table$MCODE..Clusters..1.)

module1_genes <- node_table[node_table$MCODE..Clusters..1. == "Cluster 1", "name"]
length(module1_genes)
print(module1_genes)

# Check how many genes in Cluster 1
sum(node_table$MCODE..Clusters..1. == "Cluster 1")

# Check how many genes in Cluster 2
sum(node_table$MCODE..Clusters..1. == "Cluster 2")

module2_genes <- node_table[node_table$MCODE..Clusters..1. == "Cluster 2", "name"]
length(module2_genes)
print(module2_genes)

module1_entrez <- bitr(module1_genes, 
                       fromType = "SYMBOL", 
                       toType = "ENTREZID", 
                       OrgDb = org.Hs.eg.db)

# View results
head(module1_entrez)

enrich_module1 <- enrichGO(gene = module1_entrez$ENTREZID,
                           OrgDb = org.Hs.eg.db,
                           keyType = "ENTREZID",
                           ont = "BP",
                           pAdjustMethod = "BH",
                           pvalueCutoff = 0.05,
                           qvalueCutoff = 0.2,
                           readable = TRUE)

# View top 10 results
head(enrich_module1, 10)
write.csv(as.data.frame(enrich_module1), 
          file = "GO_enrichment_Module1.csv", 
          row.names = FALSE)

print("Module 1 results saved!")

module2_entrez <- bitr(module2_genes, 
                       fromType = "SYMBOL", 
                       toType = "ENTREZID", 
                       OrgDb = org.Hs.eg.db)

# View results
head(module2_entrez)

enrich_module2 <- enrichGO(gene = module2_entrez$ENTREZID,
                           OrgDb = org.Hs.eg.db,
                           keyType = "ENTREZID",
                           ont = "BP",
                           pAdjustMethod = "BH",
                           pvalueCutoff = 0.05,
                           qvalueCutoff = 0.2,
                           readable = TRUE)

# View top 10 results
head(enrich_module2, 10)

write.csv(as.data.frame(enrich_module2), 
          file = "GO_enrichment_Module2.csv", 
          row.names = FALSE)

print("Module 2 results saved!")