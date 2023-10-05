import numpy as np
import matplotlib.pyplot as plt


####### Time form C
npow = range(5,14)
n = np.power(2,npow)
timeTaken_1024 = np.loadtxt("task1_output_1024.txt")
#sumArrTime1 = []
timeTaken_512 = np.loadtxt("task1_output_512.txt")
sumArrTime1 = []
sumArrTime2 = []

for i in range(len(n)):
    ii = i*2+1
    sumArrTime1.append(timeTaken_1024[ii])
    sumArrTime2.append(timeTaken_512[ii])

## Plot
fig = plt.figure()
plt.plot(n,sumArrTime1,"-ob",label = "1024 Threads per Block")
plt.plot(n,sumArrTime2,"-or",label = "512 Threads per Block")
plt.xscale("log", base=2) 

plt.xlabel("n")
plt.ylabel("t")
plt.title(r"1024 vs 512 $\frac{Threads}{Block}$")
plt.legend(loc ="upper left")
plt.show()
#plt.savefig('task1.pdf', dpi=2400)
