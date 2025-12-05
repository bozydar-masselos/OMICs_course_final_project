#!/usr/bin/bash

sample="m6AIP"  #"TNT_A0"      

#Input files
Input_merged_file="./merged/797_merged_In.bed"   #"./merged/939_A0_merged_In.bed"   #these two can be switched to cml inputs
IP_merged_file="./merged/800_merged_IP.bed"    #"./merged/943_A0_merged_IP.bed"              #these two can be switched to cml inputs

if [[ -f $Input_merged_file && -f $IP_merged_file ]]; then       #Check that input files exist
    continue
else 
    echo "Error: one of the input files is not valid! ...exiting" >&2
    exit
fi

#Define intermediate and output directories
anchor_dir="./anchors/anchors_50K" 
coverage_dir="./coverage/per_n/m6AIP"   #"./coverage/per_n/TNT_A0"    #Different output directory depending on the input(m6AIP or TNT)


echo "Creating coverage profile over anchor points for $sample sample."
echo "Will crete new output directories for signal"
echo "Coverage will be outputed at $coverage_dir" 

#Calculating coverage for all anchors using bedtools coverage
if [[ -d $coverage_dir ]] ; then 
    echo "Program will overwrite files in $coverage_dir ."
else 
    echo "Creating $coverage_dir directory." 
    mkdir $coverage_dir 
fi

for anchorfile in "$anchor_dir"/* ; do 
    echo $anchorfile 
    anchor_prefix="${anchorfile##*/}"
    echo "Calculating coverage for $anchor_prefix"
    bedtools coverage -bed -d -s -a $anchorfile -b $Input_merged_file > $coverage_dir/"$sample"_${anchor_prefix/.bed/""}_merged_In.bed ;
    bedtools coverage -bed -d -s -a $anchorfile -b $IP_merged_file > $coverage_dir/"$sample"_${anchor_prefix/.bed/""}_merged_IP.bed ; 

done 

#Calculating Ratio for all anchors using custom script

ratio_dir="./coverage/ratio/$sample"    #define and create output directory if needed
if [ -d $ratio_dir ]; then 
    echo "Program will overwrite files in $ratio_dir ."
else 
    echo "Creating $ratio_dir directory." 
    mkdir $ratio_dir 
fi

for anchorfile in "$anchor_dir"/* ; do  #calculate the ratio using custom script
    echo $anchorfile
    anchor_prefix="${anchorfile##*/}"
    echo "Calculating IP to Input ratio for $anchor_prefix ." 
    ./bedratio_per_n_IP_EL_to_Input.sh $coverage_dir/"$sample"_${anchor_prefix/.bed/""}_merged_IP.bed $coverage_dir/"$sample"_${anchor_prefix/.bed/""}_merged_In.bed $ratio_dir/$sample_${anchor_prefix/.bed/""}_merged_ratio.bed ; 
done 


#Summarise signal for each anchor based on the output of the previous part, custom script : signal_summary.sh

signal_dir="./signal_summaries/$sample"     #output directory

if [ -d $signal_dir ]; then 
    echo "Program will overwrite files in $signal_dir ."
else 
    echo "Creating $signal_dir directory. " 
    mkdir $signal_dir 
fi

for filepath in "$ratio_dir"/* ; do 
    echo $filepath
    file="${filepath##*/}"
    echo "Calculating summary for $file "
    ./signal_summary.sh $filepath $signal_dir/$sample_${file/merged_ratio.bed/summary}  ;
done