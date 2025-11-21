# Pathway Enrichment Analysis

## Task Description

In this, you are provided with a CSV file containing ORF identifiers of DEGs from Saccharomyces cerevisiae. Your objective is to build an R-based analysis pipeline that maps these genes to KEGG pathways and identifies statistically enriched pathways.

## Objective

Develop an R-based computational pipeline to:
* Read a CSV file containing differentially expressed gene ORF identifiers.
* Map ORFs to KEGG-recognized gene identifiers.
* Perform KEGG pathway enrichment, and generate an interactive summary table.
* Save results as a CSV file

## Implementation Requirements

* Code must be reproducible and well-documented

## Input

- A CSV file with a DE gene identifiers 

## Output

- A CSV file listing enriched KEGG pathways with metadata.
- A summary object indicating number of recognized genes and enriched pathways.


## Example

**Input:** `DE_genes.csv`

**Output (return value):**

```
Loaded ORFs:
 [1] "YPL028W"   "YER091C"   "YKR067W"   "YMR169C"   "YDR178W"   "YER026C"  
 [7] "YKL085W"   "YGR088W"   "YNL274C"   "YIL145C"   "YJR148W"   "YBL011W"  
[13] "YJR016C"   "YHR137W"   "YLR355C"   "YBR052C"   "YPL061W"   "YFR015C"  
[19] "YML110C"   "YER073W"   "YGR155W"   "YGR060W"   "YOR347C"   "YOR374W"  
[25] "YMR108W"   "YOR108W"   "YDR256C"   "YLR258W"   "YLL041C"   "YKL035W"  
[31] "YDR074W"   "YOR176W"   "YDR300C"   "YBR001C"   "YJL200C"   "YNR001C"  
[37] "YHR063C"   "YLR372W"   "YLL062C"   "YOR184W"   "YMR105C"   "YER141W"  
[43] "YAL054C"   "YKL067W"   "YPR145W"   "YIL094C"   "YCR073W-A" "YLR303W"  
[49] "YLR174W"  
Genes recognized by KEGG (preview):
     kegg     Path
1 YAL054C sce00010
2 YER073W sce00010
3 YMR105C sce00010
4 YMR169C sce00010
5 YOR347C sce00010
6 YOR374W sce00010
Enrichment Results Preview:
               ID                                Description GeneRatio
sce01110 sce01110      Biosynthesis of secondary metabolites     49/49
sce00770 sce00770          Pantothenate and CoA biosynthesis     10/49
sce01230 sce01230                Biosynthesis of amino acids     16/49
sce00380 sce00380                      Tryptophan metabolism      7/49
sce01210 sce01210            2-Oxocarboxylic acid metabolism      9/49
sce01240 sce01240                  Biosynthesis of cofactors     14/49
sce01200 sce01200                          Carbon metabolism     13/49
sce00280 sce00280 Valine, leucine and isoleucine degradation      6/49
sce00620 sce00620                        Pyruvate metabolism      9/49
sce00630 sce00630    Glyoxylate and dicarboxylate metabolism      7/49
               pvalue     p.adjust
sce01110 2.068378e-43 1.137608e-41
sce00770 2.805359e-12 7.714739e-11
sce01230 4.357027e-10 7.987883e-09
sce00380 4.341121e-08 5.629830e-07
sce01210 5.118027e-08 5.629830e-07
sce01240 8.329324e-08 7.272179e-07
sce01200 1.007616e-07 7.272179e-07
sce00280 1.057771e-07 7.272179e-07
sce00620 3.650723e-07 2.230997e-06
sce00630 7.652713e-07 4.208992e-06

$Recognized_Genes
[1] 315

$Enriched_Pathways
[1] 28
```

