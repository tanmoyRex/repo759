import numpy as np
import matplotlib.pyplot as plt


####### Time form C
npow = range(5,11)
n = np.power(2,npow)
timeTaken_50 = np.loadtxt("task1_output_50.txt")
#sumArrTime1 = []
#timeTaken_2048 = np.loadtxt("task1_output_2048.txt")
sumArrTime1 = []
#sumArrTime2 = []

for i in range(len(n)):
    ii = i
    sumArrTime1.append(timeTaken_50[ii])
    #sumArrTime2.append(timeTaken_2048[ii])

## Plot
fig = plt.figure()
plt.plot(n,sumArrTime1,"-ob",label = "50 Test Average")
#plt.plot(n,sumArrTime2,"-or",label = "2048 Threads per Block")
plt.xscale("log", base=2) 

plt.xlabel("n")
plt.ylabel("t (ms)")
plt.title("task1")
plt.legend(loc ="upper left")
#plt.show()
plt.savefig('task1.pdf', dpi=2400)
