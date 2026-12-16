1. Hardest question: Question 4, about pasilla being a splicing regulator, was the hardest because I realized that the whole gene-level analysis couldn't see the most direct effect of the knockdown. 

2. Realizing I was wrong: Answering the Question 1 follow-up, I realized my first answer had confused the PCA plot with the model, and that I'd left out the fold-change bias, which was the reason I had included type in the first place. The same thing happened on the heatmap question and in explaining what line 118 does. I saw that my report's "sequencing depth" explanation for treated1 contradicted my own code.

3. The thing to learn: I agree, because DEXSeq is the analysis that actually fits a splicing-regulator knockdown. I'd like to try and work through the DEXSeq vignette on the Pasilla data and compare its exon-level hits with my 1,095 genes to see which look like AS-NMD targets.

4. Redoing the analysis: I'd report the ps knockdown check, use lfcShrink (apeglm) for ranking, remove library type with removeBatchEffect on VST data for the heatmap, and filter on normalized counts with a minimum number of samples. 
