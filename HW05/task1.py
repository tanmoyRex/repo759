import numpy as np
import matplotlib.pyplot as plt


####### Time form C
npow = range(5,11)
n = np.power(2,npow)
timeTaken_16 = np.loadtxt("task1_output_16.txt")
#sumArrTime1 = []
timeTaken_32 = np.loadtxt("task1_output_32.txt")

#block 16
sumArrTime1 = []
sumArrTime2 = []
sumArrTime3 = []

print(len(timeTaken_32))

for i in range(len(n)-2):
    ii = i*9+2
    sumArrTime1.append(timeTaken_16[ii])
    sumArrTime2.append(timeTaken_16[ii+3])
    sumArrTime3.append(timeTaken_16[ii+6])

## Plot 16
fig1 = plt.figure()
plt.plot(n[0:len(n)-2],sumArrTime1,"-ob",label = "int")
plt.plot(n[0:len(n)-2],sumArrTime2,"-or",label = "float")
plt.plot(n[0:len(n)-2],sumArrTime2,"-og",label = "double")
plt.xscale("log", base=2) 

plt.xlabel("n")
plt.ylabel("t (ms)")
plt.title("Algorithms for Block Dim 16")
plt.legend(loc ="upper left")
#plt.show()
plt.savefig('task1_16.pdf', dpi=2400)

#block 32
sumArrTime1 = []
sumArrTime2 = []
sumArrTime3 = []

for i in range(len(n)):
    ii = i*9+2
    sumArrTime1.append(timeTaken_32[ii])
    sumArrTime2.append(timeTaken_32[ii+3])
    sumArrTime3.append(timeTaken_32[ii+6])

## Plot 16
fig2 = plt.figure()
plt.plot(n,sumArrTime1,"-ob",label = "int")
plt.plot(n,sumArrTime2,"-or",label = "float")
plt.plot(n,sumArrTime2,"-og",label = "double")
plt.xscale("log", base=2) 

plt.xlabel("n")
plt.ylabel("t (ms)")
plt.title("Algorithms for Block Dim 32")
plt.legend(loc ="upper left")
#plt.show()
plt.savefig('task1_32.pdf', dpi=2400)