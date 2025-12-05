#!/usr/bin/bash 

#this is a script that merges two strand specific bedfiles

file1=$1        #"./bedgraph/GSM3143800_m6AIP1.minus.bed"
file2=$2        #"./bedgraph/GSM3143800_m6AIP1.plus.bed" 


outfile=$3      #"./merged/800_merged_IP.bed" 

type="IP"
plus_strand="+" 
minus_strand="-"

awk -F "\t" -v column="$type" -v strand="$plus_strand" ' \
BEGIN { OFS="\t" } \
{print ($1,$2,$3,column,$4,strand) }' $file2 > $outfile


awk -F "\t" -v column="$type" -v strand="$minus_strand" ' \
BEGIN { OFS="\t" } \
{print ($1,$2,$3,column,$4,strand) }' $file1 >> $outfile

