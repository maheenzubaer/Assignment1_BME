Section 1: Biomarker Identification

Task: State clearly which of the three target biomarkers (Gene_A, Gene_B, or Gene_C) 
exhibits a highly anomalous, split sub-distribution within the Normal control patient 
cohort.

Answer:Gene-C

Gene-A(Normal patients n=6)
1 PT-03            1.57
2 PT-06            1.87
3 PT-05            2.03
4 PT-04            2.28
5 PT-01            2.39
6 PT-02            2.42

Range:1.57-2.42
Distribution:Tight,Unimodal cluster
split present:No

Gene-B(Normal Patient n=6)
1 PT-06            4.68
2 PT-02            4.88
3 PT-03            5.19
4 PT-01            5.90
5 PT-04            5.91
6 PT-05            5.97

Range:4.68-5.97
Distribution:Tight,Unimodal cluster
Split present:No

Gene-C(Normal Patient n=6)
1 PT-04             1  
2 PT-01             1.1
3 PT-06             1.2
4 PT-02             1.3
5 PT-03             9.8
6 PT-05            10.2

Range: 1.0 – 10.2
Distribution: Bimodal split
Split Present: Yes
Detailed Gene_C Distribution:

Low Expression Subgroup (n = 4):
- PT-04: 1.0
- PT-01: 1.1
- PT-06: 1.2
- PT-02: 1.3

High Expression Subgroup (n = 2):
- PT-03: 9.8
- PT-05: 10.2
Gap between subgroups: ~8.5 log2 units (10-fold difference)
Conclusion:
Gene_C alone exhibits a highly anomalous split sub-distribution within the Normal control patient cohort.
This shows that 33% of Normal patients (2 out of 6) have the anomalous high expression pattern.


section:2
Task: Describe what you observe when you look closely at the individual patient data points (geom_jitter()) for this specific gene compared to its overall boxplot summary.

Guided Question: How do the majority of healthy individuals express this gene, and what happens to the specific subset of outlier patients within that same healthy group?

Answer:
For Gene_C, the boxplot and the individual jitter points reveal two completely different stories.

The boxplot for Gene_C in Normal patients shows a single box with a median of approximately 1.25. This gives the impression that most Normal patients have uniformly low expression of Gene_C.

The Individual Data Points:

Looking at the jittered points reveals that the "Normal" group is actually composed of two completely distinct patient subgroups:

Majority of healthy individuals (n=4, 67%): Express Gene_C at very low levels (1.0 – 1.3)

Subset of outlier patients (n=2, 33%): Express Gene_C at very high levels (9.8 – 10.2)

Conclusion:

The majority of healthy individuals express Gene_C at low baseline levels. However, a distinct subset of outlier patients within the same healthy group express Gene_C at tumor-like levels, despite being clinically diagnosed as Normal. This suggests these outlier patients may represent either:

-Undiagnosed early-stage disease
-A hidden molecular subtype not captured by clinical diagnosis
-False negatives in standard pathology

Section-3

Task: Suppose an inexperienced biomedical engineer calculates only the standard arithmetic mean average of this gene's expression to compare the Normal group against the Tumor group.

Answer:

Mathematical Flaw:

For Gene_C, Normal patients have bimodal distribution: 4 patients at 1.0-1.3 and 2 patients at 9.8-10.2.
The arithmetic mean of all Normal patients = (1.0+1.1+1.2+1.3+9.8+10.2) ÷ 6 = 4.1
This mean of 4.1 represents no actual patient. It falls in the empty gap between the low and high subgroups.

Clinical Consequence:

If a diagnostic cutoff is set at 4.1:

Low Expressors (n=4): Expression 1.0-1.3, Diagnosed as Healthy, Result: Correct

High Expressors (n=2): Expression 9.8-10.2, Diagnosed as Diseased, Result: False Positive

Tumor Patients (n=4): Expression ~9.0, Diagnosed as Diseased, Result: Correct

33% of healthy patients (2 out of 6) would receive false positive diagnoses. These individuals would suffer unnecessary anxiety, invasive follow-up procedures, potential harmful treatments, and increased healthcare costs.
In bimodal data, the mean falls into empty space between clusters. Biomedical engineers must visualize individual data points (geom_jitter()) before calculating summary statistics to detect bimodal distributions and avoid this dangerous flaw.
