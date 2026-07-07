#!/bin/bash
filelist=`ls`
for dir in ${filelist};do
     if [ -d ${dir} ];then
         cp xyz2poscar.py ${dir}
         cp INCAR ${dir}
         cp POTCAR ${dir}
         cp KPOINTS ${dir}
         cp vasp.slurm ${dir}
         cd ${dir}
         echo $dir
         python3 xyz2poscar.py
         sbatch -J ${dir}-Na-bader vasp.slurm
         echo -e "\n"
         cd ..
     fi
done

