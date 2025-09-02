#!/bin/bash

ml R

# update file path and extension as necessary 

for file in ./*_rCRS_splitted.vcf; do 
    output_file=${file%%.vcf}_FILTERING_APPLIED.txt
    echo $output_file
    if [ -f $output_file ]; then
        echo "file already exists"
        continue
    fi
    echo "file does not yet exist"
    Rscript ./2025_final_filtering_script.R $file
done