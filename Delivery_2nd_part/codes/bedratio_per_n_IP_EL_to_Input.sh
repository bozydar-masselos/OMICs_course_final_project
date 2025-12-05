#!/usr/bin/bash 

#Define 2 input and one output files 
file1=$1    #IP
file2=$2    #Input 
newfile=$3 

#Normalize the ratio by the total number of reads in input / total numbet of reads in IP  
input_reads="./merged/797_merged_In.bed"   #"./merged/939_A0_merged_In.bed"      
ip_reads="./merged/800_merged_IP.bed"      #"./merged/943_A0_merged_IP.bed"         

total_reads_IP=$(cat $ip_reads | wc -l)         #Calculate total reads for the files used, this is example for the m6AIP
total_reads_input=$(cat  $input_reads | wc -l)


norm_factor=$(echo "$total_reads_input / $total_reads_IP" | bc -l)   #normalization factor 

echo "Input had $total_reads_input reads, IP/EL had $total_reads_IP reads."
echo "Signal ratio IP/input normalized by $norm_factor. "      
#Calculate ratio of IP to input for each interval
awk -v norm_factor="$norm_factor"  -v OFS='\t' '
    NR==FNR { a[NR]=$8; next }  # read file1 column 7 into array, line of file1 = NR while line of the second file is FNR
    {
        if ($8 != 0) {
            ratio = a[FNR] / $8         # This computes the IP/Input ratio or (file 1/file 2) ratio!
            $8 = ratio * norm_factor
            print
        }
        if ($8 == 0){
            print
        }
    }
' "$file1" "$file2" > "$newfile" 


