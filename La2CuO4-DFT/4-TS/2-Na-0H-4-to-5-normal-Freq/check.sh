#!/bin/bash
filelist=`ls`
for dir in ${filelist};do
     if [ -d ${dir} ];then
         cd ${dir}
         echo $dir
 grep E0 OSZICAR| tail -1         
grep 'F   F   F'  POSCAR > 1 
##grep TIT POTCAR
#         echo -e "\n"
         cd ..
     fi
done
