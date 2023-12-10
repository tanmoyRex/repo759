# plotting

import numpy as np
import matplotlib.pyplot as plt


####### Time form C
##My Data
npow = range(1,26)
n = np.power(2,npow)
task3_output = np.loadtxt("task3_output.txt")


sumArrTime1 = []


for i in range(len(n)):
    #ii = i*2+1
    sumArrTime1.append(task3_output[i])

print(len(n))

## Plot
fig = plt.figure()
#my data
plt.plot(n,sumArrTime1,"-ob",label = "task3_output")


plt.xscale("log", base=2)
#plt.xlim([2**10, 2**20]) 
#plt.ylim([0, 0.5]) 

plt.xlabel("n")
plt.ylabel("t (ms)")
plt.title(r"task3_output")
plt.legend(loc ="upper left")
#plt.show()
plt.savefig('task3.pdf', dpi=2400)