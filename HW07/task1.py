import numpy as np
import matplotlib.pyplot as plt


####### Time form C
##My Data
npow = range(10,21)
n = np.power(2,npow)
task1_thrust_output = np.loadtxt("task1_thrust_output.txt")

task1_cub_output = np.loadtxt("task1_cub_output.txt")
sumArrTime1 = []
sumArrTime2 = []


for i in range(len(n)):
    ii = i*2+1
    sumArrTime1.append(task1_thrust_output[ii])
    sumArrTime2.append(task1_cub_output[ii])

## Piazza Data plot
# read data from given file
reduce4_256threads = np.loadtxt('reduce4_256threads.txt')
reduce4_1024threads = np.loadtxt('reduce4_1024threads.txt')

# extract x and y values
reduce4_256threads_x = reduce4_256threads[:, 0]
reduce4_256threads_y = reduce4_256threads[:, 1]
reduce4_1024threads_x = reduce4_1024threads[:, 0]
reduce4_1024threads_y = reduce4_1024threads[:, 1]


## Plot
fig = plt.figure()
#my data
plt.plot(n,sumArrTime1,"-ob",label = "HW07-task1_thrust_output")
plt.plot(n,sumArrTime2,"-or",label = "HW07-task1_cub_output")

#Piazza data
plt.plot(reduce4_256threads_x,reduce4_256threads_y,"-*m",label = "HW05-reduce4_256threads")
plt.plot(reduce4_1024threads_x,reduce4_1024threads_y,"-*c",label = "HW05-reduce4_1024threads")

plt.xscale("log", base=2)
#plt.xlim([2**10, 2**20]) 
#plt.ylim([0, 0.5]) 

plt.xlabel("n")
plt.ylabel("t (ms)")
plt.title(r"HW07 vs HW05")
plt.legend(loc ="upper left")
#plt.show()
plt.savefig('task1.pdf', dpi=2400)