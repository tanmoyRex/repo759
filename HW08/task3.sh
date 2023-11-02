#!/usr/bin/env zsh
#SBATCH --job-name=task3_job
#SBATCH --output=task3_output.log
#SBATCH --error=task3_error.txt
#SBATCH --partition=instruction

#SBATCH --cpus-per-task=20

#SBATCH --mem=20G
#SBATCH --time=00:30:00

# Load the CUDA modules
module load nvidia/cuda/11.8.0 gcc/.11.3.0_cuda

# Compile the CUDA program

g++ task3.cpp msort.cpp -Wall -O3 -std=c++17 -o task3 -fopenmp


# Run Task3

n = 10**6

# Run Task3_ts
t = 8
for exp in {1..20}; do
    ts=$((2 ** exp))

    # Run task3
    ./task3 $n $t $ts >> task3_ts_output.txt
    
done


# Run Task3_ts
ts = 2**10
for exp in {1..20}; do
    t=$exp

    # Run task3
    ./task3 $n $t $ts >> task3_t_output.txt
    
done