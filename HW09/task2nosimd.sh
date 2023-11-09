#!/usr/bin/env zsh
#SBATCH --job-name=task2_job
#SBATCH --output=task2_output.log
#SBATCH --error=task2_error.txt
#SBATCH --partition=instruction

#SBATCH --cpus-per-task=10

#SBATCH --mem=20G
#SBATCH --time=00:30:00

# Load the CUDA modules
module load nvidia/cuda/11.8.0 gcc/.11.3.0_cuda

# Compile the CUDA program
g++ task2.cpp montecarlo.cpp -Wall -O3 -std=c++17 -o task2 -fopenmp -fno-tree-vectorize -march=native -fopt-info-vec

# Run Task1
n=$((10 ** 6))

for runnum in {1..10}; do

    for exp in {1..10}; do
        t=$exp 
        # Run task2
        ./task2 $n $t >> task2_output_nosimd_${runnum}.txt
    done
done

