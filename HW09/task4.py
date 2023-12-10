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
# make the plot look more professional and scientific
plt.tick_params(direction='in', top=True, right=True)
plt.grid(True, which='both', linestyle='--')
plt.tight_layout()
# change font style and size
plt.rcParams["font.family"] = "Times New Roman"
plt.rcParams["font.size"] = 14
#show value at each data point 
for i in range(len(n)):
    plt.text(n[i], sumArrTime1[i], str(sumArrTime1[i]))
plt.show()
#plt.savefig('task4.pdf', dpi=2400)