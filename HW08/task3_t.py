import numpy as np
import matplotlib.pyplot as plt


####### Time form C
npow = range(5,21)
n = np.power(2,npow)

t = range(1,21)


task3_t_output = np.loadtxt("task3_t_output.txt")
sumArrTime1 = []


for i in range(len(t)):
    ii = i*3+2
    sumArrTime1.append(task3_t_output[ii])
   
## Plot
fig = plt.figure()
plt.plot(t,sumArrTime1,"-ob",label = "task3_t_output")
#plt.xscale("log", base=2) 

plt.xlabel("t")
plt.ylabel("time taken (ms)")
plt.title(r"task3_t output for ts = $2^{10}$")
plt.legend(loc ="upper left")
#plt.show()
plt.savefig('task3_t.pdf', dpi=2400)