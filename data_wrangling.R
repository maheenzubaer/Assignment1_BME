metadata<- read.csv(file.choose())
expr_matrix<- read.csv(file.choose())

install.packages("tidyverse")
library(tidyverse)

#compoment-1
#fix key mismatch

expr_matrix <- expr_matrix%>%
  rename(Patient_ID = Sample_Ref) %>%
  mutate(Patient_ID = str_replace_all(Patient_ID, "_", "-"))
expr_matrix$Patient_ID

#data type corruption

metadata <- metadata %>%
  mutate(Age = case_when(
    Age == "fifty-two"   ~ "52",
    Age == "sixty-seven" ~ "67",
    TRUE ~ Age  
  )) %>%
  mutate(Age = as.numeric(Age)) 

#fixing rows with missing values
names(metadata)
colSums(is.na(metadata))
sum(metadata$Condition == "")

metadata_clean <- metadata %>%
  filter(!is.na(Condition)) %>%      
  filter(Condition != "") %>%         
  filter(Condition != "NA") 

#joining

expr_long <- expr_matrix %>%
  pivot_longer(
    cols = starts_with("Gene_"),  
    names_to = "gene",             
    values_to = "expression"       
  )

data <- inner_join(
  expr_long,
  metadata_clean,
  by = "Patient_ID"
)
#ggplot boxplot

install.packages("ggplot2")
library(ggplot2)

# COMPONENT 2: Faceted Boxplots (Publication-Ready)

ggplot(data, aes(x = Condition, y = expression, fill = Condition)) +
  geom_boxplot(outlier.shape = 21, outlier.size = 2, alpha = 0.8) +
  facet_wrap(~ gene, scales = "free_y") +
  scale_fill_manual(values = c("Normal" = "#2980B9", "Tumor" = "#E74C3C")) +
  labs(
    title = "Gene Expression: Tumor vs Normal",
    x = "Condition",
    y = "log2 Expression",
    fill = "Condition"
  ) +
  theme_bw() +
  theme(legend.position = "bottom")

#polished overlay with geom_jitter

ggplot(data, aes(x = Condition, y = expression, fill = Condition, color = Condition)) +
  geom_boxplot(outlier.shape = 21, outlier.size = 2, alpha = 0.8) +
  geom_jitter(alpha = 0.6, width = 0.1, size = 2) +
  facet_wrap(~ gene, scales = "free_y") +
  scale_fill_manual(values = c("Normal" = "#2980B9", "Tumor" = "#E74C3C")) +
  scale_color_manual(values = c("Normal" = "#6C3483", "Tumor" = "#0E6655")) +
  labs(
    title = "Gene Expression: Tumor vs Normal",
    x = "Condition",
    y = "log2 Expression",
    fill = "Condition"
  ) +
  theme_bw() +
  theme(legend.position = "bottom")
