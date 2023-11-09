# for plotting purposes of Task1 output

# for plotting purposes of Task1 output

# Import numpy library for array operations
import numpy as np
import matplotlib.pyplot as plt

# Initialize an empty list to store the arrays
arrays = []

# Loop through the 10 text files
for i in range(1, 11):
    # Read the data from each file as a numpy array
    array = np.loadtxt(f"task1_output_{i}.txt")
    # Append the array to the list
    arrays.append(array)

# Convert the list of arrays to a 2D numpy array
arrays = np.array(arrays)

# Calculate the average of each column and store it in a new array
average = np.mean(arrays, axis=0)

# Print the average array
print(len(average))
print(average)

check1 = (5.11611 + 5.72642 + 5.45105 + 5.16797 + 5.11297 + 5.35478 + 5.13066 + 5.12052 + 5.12156 + 5.19763)/10
print(check1)


####### Time form C

t = range(1,11)

for element in t:
    print(element)


sumArrTime1 = []


for i in range(len(t)):
    ii = i*3+2
    sumArrTime1.append(average[ii])
   
## Plot
fig = plt.figure()
plt.plot(t,sumArrTime1,"-ob",label = "n = 5040000")
#plt.xscale("log", base=2) 

plt.xlabel("t")
plt.ylabel("time taken (ms)")
plt.title(r"Time taken by cluster function vs. t in linear–linear scale")
plt.legend(loc ="upper right")
plt.show()
#plt.savefig('task1.pdf', dpi=2400)