library(rtracklayer)
library(GenomicRanges)
library(GenomicFeatures)
library(here)
library(txdbmaker)

library(TxDb.Hsapiens.UCSC.hg19.knownGene) 

cdshg19 <- cds(TxDb.Hsapiens.UCSC.hg19.knownGene)
utr5 <- fiveUTRsByTranscript(TxDb.Hsapiens.UCSC.hg19.knownGene, use.names=TRUE) 
utr3 <- threeUTRsByTranscript(TxDb.Hsapiens.UCSC.hg19.knownGene, use.names= TRUE) 
introns <- intronsByTranscript(TxDb.Hsapiens.UCSC.hg19.knownGene, use.names=TRUE)

#first define splice junction limits 
donor_sites <- flank(unlist(introns), width = 1, start = TRUE) 
acceptor_sites <- flank(unlist(introns), width = 1, start = FALSE) 

#extracting 100nt upstream of 5' utr and downstream of 3' utr. 
#sj_5_up100 <- promoters(donor_sites, upstream = 100, downstream = 0)
#sj_3_down100 <- promoters(acceptor_sites, upstream = 0, downstream = 100) 


#Transcription starting site and ending sites.
TES <- terminators(cdshg19, upstream = 3, downstream = 0, use.names = TRUE) #start codon
TSS <- promoters(cdshg19, upstream = 0, downstream = 3, use.names = TRUE)   #stop codon

#Create intervals 500bp around anchor points: 
sj_5_500 <-promoters(donor_sites, upstream = 500, downstream = 500)
sj_3_500 <-promoters(acceptor_sites, upstream = 500, downstream = 500) 
tss_500 <- flank(TSS, 500 , both = TRUE, use.names = TRUE) 
tes_500 <- flank(TES, 500, both = TRUE, use.names = TRUE) 


#Exporting to .bed

export(tss_500, here("./data/anchors/tss_500.bed"), format = "BED") 
export(tes_500, here("./data/anchors/tes_500.bed"), format = "BED") 
export(sj_3_500, here("./data/anchors/sj3_500.bed"), format = "BED") 
exort(sj_5_500, here("./data/anchors/sj_5_500.bed"), format = "BED") 


#export(sj_3_down100, here("./data/sj_3_down100.bed"), format = "BED")
#export(sj_5_up100, here("./data/sj_5_up100.bed"), format = "BED")
#export(unlist(utr3), here("./data/utr3.bed"), format = "BED")
#export(unlist(utr5), here("./data/utr5.bed"), format = "BED")
#export(unlist(introns), here("./data/introns.bed"), format = "BED")

