import numpy as np
#import time
import matplotlib.pyplot as plt


####### Time form C


#n = [2**7, 2**8, 2**9, 2**10, 2**11, 2**12]
npow = range(10,30)
n = np.power(2,npow)
timeTaken_C = np.loadtxt("task1.txt")
sumArrTime1 = []
#sumArrTime2 = []

for i in range(len(n)):
    ii = i*3
    sumArrTime1.append(timeTaken_C[ii])
    #sumArrTime2.append(timeTaken_C[ii+2])

#print(sumArrTime1)
#print(sumArrTime2)

fig1 = plt.figure()
plt.plot(n,sumArrTime1,"-b*",label = "Task 1")
#plt.plot(n,sumArrTime2,"-r",label = "sumArray2")
plt.xscale("log", base=2) 
#plt.yscale("log", base=10)
plt.xlabel("n")
plt.ylabel("t")
plt.title("Scaling Analysis")
plt.legend(loc ="upper left")
#plt.show()
plt.savefig('task1.pdf', dpi=2400)