import numpy as np
import matplotlib.pyplot as plt


####### Time form C
npow = range(5,14)
n = np.power(2,npow)
timeTaken_1024 = np.loadtxt("task1_output_1024.txt")
#sumArrTime1 = []
timeTaken_2048 = np.loadtxt("task1_output_2048.txt")
sumArrTime1 = []
sumArrTime2 = []

for i in range(len(n)):
    ii = i*2+1
    sumArrTime1.append(timeTaken_1024[ii])
    sumArrTime2.append(timeTaken_2048[ii])

## Plot
fig = plt.figure()
plt.plot(n,sumArrTime1,"-ob",label = "1024 Threads per Block")
plt.plot(n,sumArrTime2,"-or",label = "2048 Threads per Block")
plt.xscale("log", base=2) 

plt.xlabel("n")
plt.ylabel("t (ms)")
plt.title(r"1024 vs 2048 $\frac{Threads}{Block}$")
plt.legend(loc ="upper left")
#plt.show()
plt.savefig('task1.pdf', dpi=2400)
