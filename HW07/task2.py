import numpy as np
import matplotlib.pyplot as plt


####### Time form C
npow = range(5,21)
n = np.power(2,npow)
task2_output = np.loadtxt("task2_output.txt")
sumArrTime1 = []


for i in range(len(n)):
    ii = i*3+2
    sumArrTime1.append(task2_output[ii])
   
## Plot
fig = plt.figure()
plt.plot(n,sumArrTime1,"-ob",label = "task2_output")
plt.xscale("log", base=2) 

plt.xlabel("n")
plt.ylabel("t (ms)")
plt.title(r"task2 output")
plt.legend(loc ="upper left")
#plt.show()
plt.savefig('task2.pdf', dpi=2400)