# plottting

# Import numpy library for array operations
import numpy as np
import matplotlib.pyplot as plt

# Initialize an empty list to store the arrays
arrays1 = []
arrays2 = []

# Loop through the 10 text files
for i in range(1, 11):
    # Read the data from each file as a numpy array
    array1 = np.loadtxt(f"task2_output_simd_{i}.txt")
    # Append the array to the list
    arrays1.append(array1)

    # Read the data from each file as a numpy array
    array2 = np.loadtxt(f"task2_output_nosimd_{i}.txt")
    # Append the array to the list
    arrays2.append(array2)

# Convert the list of arrays to a 2D numpy array
arrays1 = np.array(arrays1)
arrays2 = np.array(arrays2)

# Calculate the average of each column and store it in a new array
average1 = np.mean(arrays1, axis=0)
average2 = np.mean(arrays2, axis=0)

# Print the average array
print(len(average1))
print(average1)

print(len(average2))
print(average2)


####### Time form C

t = range(1,11)

for element in t:
    print(element)


sumArrTime1 = []
sumArrTime2 = []

for i in range(len(t)):
    ii = i*2+1
    #ii = i*3+2
    sumArrTime1.append(average1[ii])
    sumArrTime2.append(average2[ii])

## Plot
# Create a figure with two subplots

fig = plt.figure()
plt.plot(t,sumArrTime1,"-ob",label = r"with the simd directive")
plt.plot(t,sumArrTime2,"-or",label = r"without the simd directive")

#plt.xscale("log", base=2) 

plt.xlabel("t")
plt.ylabel("time taken (ms)")
plt.title(r"The time taken by montecarlo function vs. t in linear–linear scale, n = $10^6$")
plt.legend(loc ="center right")
#plt.show()
plt.savefig('task2.pdf', dpi=2400)