# Biological Interpretation and Discussion

## Project Title
**Cross-Species Comparison of Amino Acid Patterns in Influenza-Binding Monoclonal Antibodies**

## 1. Research Objective

The objective of this project was to investigate whether monoclonal antibodies from different animal species that recognize similar influenza antigens share amino acid patterns within their antigen-binding regions.

Specifically, the project compared the heavy-chain complementarity-determining region 3 (CDR3) sequences of two human and two macaque monoclonal antibodies associated with influenza A hemagglutinin (HA) recognition.

CDR3 was selected because it is an important region involved in antigen recognition and can vary significantly between antibodies. By comparing these sequences, the project aimed to identify shared amino acid motifs and explore whether similarities in their chemical properties might contribute to recognition of related influenza antigens.

## 2. Methods

Four experimentally characterized monoclonal antibodies were selected from publicly available protein structure databases.

| Antibody | Species | PDB ID |
|---|---|---|
| 56.a.09 | Human | 5K9K |
| CR6261 | Human | 5C0S |
| 789-203-3C12 | Macaque | 6XSK |
| DH726.1 | Macaque | 9E6J |

Protein sequences were retrieved from the RCSB Protein Data Bank using Python and Biopython. Heavy-chain CDR3 sequences were obtained from annotations available through the Structural Antibody Database (SAbDab2).

Python was used to identify common amino acid patterns, including dipeptides, tripeptides, and tetrapeptides. The program also recorded how many antibodies contained each motif.

The results were exported as CSV files and analyzed using R. Three graphs were generated: a comparison of shared amino acid motifs, a heatmap showing motif occurrence across individual antibodies, and a comparison of amino acid frequencies between species.

## 3. Results

The analysis identified nine amino acid motifs shared between at least one human antibody and one macaque antibody. Eight were dipeptides, and one was a tripeptide.

The shared dipeptides were AK, AR, DV, FG, GI, IF, RE, and VI. The shared tripeptide was IFG.

The **IFG motif was particularly notable because it appeared in three of the four antibodies**. It was present in one of the two human antibodies and both macaque antibodies.

Further analysis revealed that the amino acid immediately following IFG differed between antibodies:

| Antibody | Four-amino-acid pattern |
|---|---|
| 56.a.09 | IFGI |
| 789-203-3C12 | IFGV |
| DH726.1 | IFGL |
| CR6261 | IFG not detected |

Although these sequences were not identical, the fourth amino acid was isoleucine (I), valine (V), or leucine (L), respectively.

These three amino acids share similar chemical properties because they are nonpolar and hydrophobic.

The amino acid composition graph also revealed differences in the relative frequencies of individual amino acids between the selected human and macaque antibody CDR3 sequences.

## 4. Biological Interpretation

One of the most interesting findings was the presence of the IFG motif in three antibodies from two different species.

Because the antibodies recognize related influenza HA targets, this similarity raises the possibility that certain amino acid features may be useful for interacting with the HA protein.

The IFG-containing sequences also shared a hydrophobic fourth residue. Hydrophobic amino acids can contribute to protein–protein interactions by forming favorable contacts with nonpolar surfaces.

This is potentially relevant to influenza hemagglutinin because some broadly neutralizing antibodies recognize relatively conserved regions of the HA stem containing hydrophobic surfaces.

The shared motif may therefore represent a candidate sequence feature worth investigating in relation to HA stem recognition.

However, identifying the same motif does not establish that it performs the same function in every antibody.

Antigen recognition depends on the three-dimensional arrangement of the antibody's binding regions, including contributions from other CDR loops and the light chain.

Furthermore, the presence of a particular motif in antibodies from different species does not automatically demonstrate evolutionary conservation. Similar sequence features may arise independently through selection for recognizing similar molecular targets, a phenomenon consistent with convergent antigen recognition.

Published structural and functional research would be necessary to determine whether the identified amino acids make equivalent contacts with influenza HA in each antibody.

## 5. Limitations

Several limitations should be considered when interpreting these results.

**Small sample size:** Only four antibodies were analyzed, with two representing each species. This is insufficient to determine whether the identified motifs are commonly conserved across human and macaque antibody repertoires.

**Differences in antigen recognition:** Although the antibodies recognize influenza HA, they do not necessarily bind identical epitopes or identical influenza strains. Similar disease associations do not guarantee identical antigen specificity.

**Analysis restricted to heavy-chain CDR3:** The investigation focused exclusively on heavy-chain CDR3 sequences. Other regions, including CDR1, CDR2, and the light-chain CDRs, also contribute to antigen recognition.

**Lack of control antibodies:** The project did not include antibodies targeting unrelated antigens. Consequently, it cannot determine whether IFG is specifically associated with influenza recognition or is a common pattern in other antibodies.

**Sequence patterns do not establish function:** The analysis identified shared motifs but did not directly test their contributions to antibody binding, neutralization, or protection against influenza infection.

Additionally, amino acid frequencies were calculated from a small set of sequences with different lengths, so the observed differences may reflect the selection of individual antibodies rather than broader differences between species.

## 6. Conclusion

This project identified several shared amino acid patterns within the heavy-chain CDR3 regions of human and macaque monoclonal antibodies associated with influenza HA recognition.

The most notable finding was the IFG tripeptide, which appeared in three of the four antibodies. Although the fourth amino acid differed between these antibodies, each contained a hydrophobic residue at that position.

These findings suggest that antibodies from different species can possess similar amino acid features while recognizing related viral antigens.

However, the results should be interpreted as preliminary sequence observations rather than definitive evidence of evolutionary conservation or a shared molecular binding mechanism.

The study demonstrates how bioinformatics tools can be used to identify and visualize similarities in antibody sequences and generate hypotheses about the relationship between protein sequence and antigen recognition.

## 7. Future Research

Future work could expand this project by including a larger number of experimentally characterized influenza-binding monoclonal antibodies from humans and other animal species.

Additional analyses could compare CDR1 and CDR2 sequences, investigate other conserved or recurring motifs, and incorporate protein structure data to examine whether shared residues interact with corresponding antigen surfaces.

Including antibodies that recognize unrelated antigens would also help determine whether particular motifs are associated with influenza HA recognition rather than being common across antibodies generally.

Another potential expansion would be to develop a program allowing users to select different diseases or antigen targets, retrieve associated antibody sequences, and automatically compare amino acid patterns across species.

Such a tool could support broader investigations of antibody sequence diversity, convergent antigen recognition, and the molecular features associated with immune responses to different pathogens.
