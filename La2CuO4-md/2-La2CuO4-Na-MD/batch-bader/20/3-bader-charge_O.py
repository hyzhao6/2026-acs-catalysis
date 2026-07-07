#!/usr/bin/python3
# -*- coding: UTF-8 -*-
import linecache
import os
sum_charge = 0
with open('ACF.dat', 'r') as file:
    for line in file.readlines()[98:114]:
        lines = line.strip('\n').split()
        charge = float(lines[4])
        sum_charge = sum_charge + charge
net_charge = 96 - sum_charge
print(net_charge)
#file_name = os.path.dirname(os.getcwd()) + '/huizong.txt'
#with open(file_name, 'w') as output:
    #output.write(str(net_charge) + '\n')
   # output.close()

    

