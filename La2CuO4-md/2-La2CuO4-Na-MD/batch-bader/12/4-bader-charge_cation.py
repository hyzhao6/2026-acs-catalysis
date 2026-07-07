#!/usr/bin/python3
# -*- coding: UTF-8 -*-
import linecache
import os
line_1 = linecache.getline('ACF.dat', 415)
lines_1 = line_1.strip('\n').split()
charge = float(lines_1[4]) 
net_charge = 7 - charge
print(net_charge)
#file_name = os.path.dirname(os.getcwd()) + '/huizong.txt'
#with open(file_name, 'w') as output:
    #output.write(str(net_charge) + '\n')
   # output.close()

    
