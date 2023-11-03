import numpy as np
import matplotlib.pyplot as plt


####### Time form C
npow = range(5,21)
n = np.power(2,npow)
t = range(1,21)

for element in t:
    print(element)

task1_output = np.loadtxt("task1_output.txt")
sumArrTime1 = []


for i in range(len(t)):
    ii = i*3+2
    sumArrTime1.append(task1_output[ii])
   
## Plot
fig = plt.figure()
plt.plot(t,sumArrTime1,"-ob",label = "task1_output")
#plt.xscale("log", base=2) 

plt.xlabel("t")
plt.ylabel("time taken (ms)")
plt.title(r"task1 output")
plt.legend(loc ="upper left")
#plt.show()
plt.savefig('task1.pdf', dpi=2400)