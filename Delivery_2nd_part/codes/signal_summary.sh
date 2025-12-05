#!/usr/bin/bash 

#summarize the signal per nuceotide posiion (0-1000) by counted signal at every position through an array.

#awk -F "\t" '\
#BEGIN {} \
#{if ($8 != 0) counts[$7] += $8 } \
#END { for (n in counts) print(n "\t" counts[n]) }' $1 > $2

awk -F "\t" '\
BEGIN {} \
{ if ($8 != 0) counts[$7] += $8} \
{ if ($8 != 0) total[$7] += 1} \
{ grand_total[$7] += 1} \
END {for (n in counts) print(n "\t" counts[n] "\t" total[n]) "\t" grand_total[n]}' $1 > $2