#!/bin/bash
filelist=`ls`
for dir in ${filelist};do
     if [ -d ${dir} ];then
         cp 1-bader-charge_La.py 2-bader-charge_Cu.py 3-bader-charge_O.py 4-bader-charge_cation.py ${dir}
         cd ${dir}
         echo $dir
         python 1-bader-charge_La.py 
         python 2-bader-charge_Cu.py
         python 3-bader-charge_O.py
         python 4-bader-charge_cation.py
         echo -e "\n"
         rm DOSCAR vasprun.xml PROCAR
         cd ..
     fi
done
