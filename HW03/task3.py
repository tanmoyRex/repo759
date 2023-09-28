import numpy as np
import time
import matplotlib.pyplot as plt


####### Time form C
npow = range(10,29)
n = np.power(2,npow)
timeTaken_512 = np.loadtxt("output_512_threads.txt")
#sumArrTime1 = []
timeTaken_16 = np.loadtxt("output_16_threads.txt")
sumArrTime1 = []
sumArrTime2 = []

for i in range(len(n)):
    ii = i*3
    sumArrTime1.append(timeTaken_512[ii])
    sumArrTime2.append(timeTaken_16[ii])

#print(sumArrTime1[-1])
#print(sumArrTime2[-1])

fig = plt.figure()
plt.plot(n,sumArrTime1,"-ob",label = "512 Threads")
plt.plot(n,sumArrTime2,"-or",label = "16 Threads")
plt.xscale("log", base=2) 
#plt.yscale("log", base=10)
plt.xlabel("n")
plt.ylabel("t")
plt.title(r"512 vs 16 $\frac{Threads}{Block}$")
plt.legend(loc ="upper left")
#plt.show()
plt.savefig('task3.pdf', dpi=2400)
