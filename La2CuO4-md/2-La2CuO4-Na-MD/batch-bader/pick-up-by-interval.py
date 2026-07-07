#!/usr/bin/python3
# -*- coding: UTF-8 -*-
import linecache
import os
import shutil


number = int(linecache.getline('test-pos-1.xyz', 1))
linenum1 = 1
linenum2 = number + 2
n = 1
def cut(x, y):
    global n
    os.mkdir(str(n))
    output = open('init.xyz', 'w')
    output.write(str(number) + '\n')
    with open('test-pos-1.xyz', 'r') as file_bader:
        for line in file_bader.readlines()[x:y]:
            output.write(str(line))
    output.close()
    shutil.move(str(os.getcwd()) + '/init.xyz', str(os.getcwd()) + '/' + str(n))

while linecache.getline('test-pos-1.xyz', linenum1) != '':
    cut(linenum1, linenum2)
    linenum1 = linenum1 + 100*(number + 2)
    linenum2 = linenum2 + 100*(number + 2)
    n = n + 1
