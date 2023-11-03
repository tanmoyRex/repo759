import numpy as np
import matplotlib.pyplot as plt


####### Time form C
npow = range(1,11)
ts = np.power(2,npow)
t = range(1,21)


task3_ts_output = np.loadtxt("task3_ts_output.txt")
sumArrTime1 = []


for i in range(len(ts)):
    ii = i*3+2
    sumArrTime1.append(task3_ts_output[ii])


   
## Plot
fig = plt.figure()
plt.plot(ts,sumArrTime1,"-ob",label = "task3_ts_output")
plt.xscale("log", base=2) 

plt.xlabel("ts")
plt.ylabel("time taken (ms)")
plt.title(r"task3_ts output")
plt.legend(loc ="upper right")
#plt.show()
plt.savefig('task3_ts.pdf', dpi=2400)