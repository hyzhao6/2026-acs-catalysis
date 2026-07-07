#!/bin/bash
filelist=`ls`
for dir in ${filelist};do
     if [ -d ${dir} ];then
         cd ${dir}
         echo $dir
 grep E0 OSZICAR| tail -1         
tail -2 OSZICAR         
cd ..     
fi
done
