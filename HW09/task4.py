# plotting

import numpy as np
import matplotlib.pyplot as plt


####### Time form C
##My Data
#npow = range(1,26)
n = [512, 1024, 2048, 4096]
task4_output = np.loadtxt("task4_output.txt")


sumArrTime1 = []


for i in range(len(n)):
    #ii = i*2+1
    sumArrTime1.append(task4_output[i])

print(len(n))

## Plot
fig = plt.figure()
#my data
plt.plot(n,sumArrTime1,"-ob",label = "task4_output")


#plt.xscale("log", base=2)
#plt.xlim([2**10, 2**20]) 
#plt.ylim([0, 0.5]) 

plt.xlabel("n")
plt.ylabel("t (ms)")
plt.title(r"task4_output")
plt.legend(loc ="upper left")
plt.show()
#plt.savefig('task1.pdf', dpi=2400)