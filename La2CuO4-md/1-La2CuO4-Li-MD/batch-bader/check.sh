#!/bin/bash
filelist=`ls`
for dir in ${filelist};do
     if [ -d ${dir} ];then
         cd ${dir}
         echo $dir
  tail -2 OSZICAR      
         cd ..
     fi
done
