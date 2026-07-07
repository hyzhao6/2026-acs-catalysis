#!/bin/bash
filelist=`ls`
for dir in ${filelist};do
     if [ -d ${dir} ];then
         cd ${dir}
         echo $dir
         chgsum.pl  AECCAR0  AECCAR2
         bader CHGCAR -ref CHGCAR_sum
         echo -e "\n"
         cd ..
     fi
done
